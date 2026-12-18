"""Prepare a closed Lake workspace and replay the complete Semantica v2 inventory."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import hashlib
from importlib.resources import files
import json
from pathlib import Path
import re
import shutil
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))
from tools.semantic_ci_verdict import REQUIRED

SEM = ROOT / "semantic"
PROJECT = ROOT / ".lake/semantic-v2"
RULES = ("CanadaWorkersBenefit", "CanadaWorkersBenefitAdvances",
         "CanadaWorkersBenefitCoordination", "CanadaWorkersBenefitFilingAndDeath",
         "Labour", "HomicideCausation", "OasPensionEligibilityAmount", "OasPensionPayment",
         "PartiesDefences", "FoundationsGeneral", "ExtraterritorialJurisdiction",
         "CcAppealsCommissionOperations",
         "CcArsonFalseAlarms",
         "CcAttendanceEvidenceA",
         "CcParoleIneligibilityReviewApplication",
         "CcConditionalSentenceConditions",
         "CustodySentenceCalculation",
         "CcJuryIndictmentPreferral",
         "ParoleIneligibilityReviewHearing",
         "CcSummaryConvictionCommencement",
         "ExtraordinaryRemediesEntry",
         "AlternativeMeasuresA",
         "AlternativeMeasuresB",
         "CcAnimalOffencesOrders",
         "CcAppealsCommissionEstablishment",
         "CcAppealsIndictablePowers",
         "CcAppealsIndictableProcedure",
         "CcAppealsIndictableRights",
         "MiscarriagesOfJustice",
         "CcAppealsSupremeCourt",
         "CcAssaults",
         "AttendanceEvidenceB",
         "AttendanceEvidence",
         "AttendanceProcessA",
         "CcAttendanceProcessB",
         "AuthorityPeaceOfficers",
         "BodilyHarmThreats",
         "CcConditionalSentenceEligibility",
         "CcConditionalSentenceModificationTransfer",
         "CcConditionalSentenceSupervisionBreach",
         "ConjugalMarriage",
         "CcCustodyAdministration",
         "DefamatoryLibel",
         "DutiesNegligence",
         "ExtraordinaryRemediesReview",
         "FalsePretences",
         "ForgeryDocuments",
         "HateConversionTherapy",
         "KidnappingTraffickingAbduction",
         "MaidSuicideOrgans",
         "CcMaritimePropertyBoundaries",
         "CcMentalDisorderAppeals",
         "CcMentalDisorderAssessmentOrders",
         "CcMentalDisorderDefinitions",
         "CcMentalDisorderDispositionReviews",
         "CcMentalDisorderDispositionTerms",
         "CcMentalDisorderEnforcement",
         "CcMentalDisorderFitness",
         "CcMentalDisorderHearingRecords",
         "CcMentalDisorderHighRiskDualStatus",
         "CcMentalDisorderInitialHearings",
         "CcMentalDisorderInterprovincialTransfers",
         "CcMentalDisorderPublicationOrders",
         "CcMentalDisorderReportPrivilege",
         "CcMentalDisorderStays",
         "CcMentalDisorderTreatmentOrders",
         "CcMentalDisorderVerdictsBoards",
         "CcMischiefGeneral",
         "MurderManslaughter",
         "CcPartXiProtectedPremisesRecording",
         "RecognizancesDefaultEnforcement",
         "RecordsAdmissibility",
         "RecordsProduction",
         "CcRemediationAgreementsApproval",
         "CcRemediationAgreementsB",
         "CcRemoteAttendanceA",
         "SentencingDischarge",
         "SentencingFines",
         "ProbationAdministration",
         "ProbationConditions",
         "Restitution",
         "SentencingSurcharges",
         "SentencingPrinciples",
         "SentencingProcedureCommencement",
         "SentencingHearings",
         "SentencingImpactStatements",
         "SentencingProofOrders",
         "SexualActivityEvidence",
         "SexualCommodification",
         "CcSexualOffences",
         "CcSpecialTheftRules",
         "TheftDevicesMisappropriation",
         "TheftRobbery",
         "UndertakingsContinuity",
         "EiBenefitRepayment",
         )


def read(path):
    return json.loads(path.read_text(encoding="utf-8"))


def resolve(semantic, revision):
    """Resolve only local interpretation IDs. External dependencies stay blocking."""
    contexts = read(semantic / "bundles/contexts.json")
    bindings = read(semantic / "bindings.json")
    if (len(bindings) != len(REQUIRED) or {b["semantic_id"] for b in bindings} != REQUIRED
            or set(contexts) != REQUIRED):
        raise ValueError("binding and context inventories must match the required IDs")
    bundles = {}
    for path in (semantic / "interpretations").glob("*.json"):
        bundle = read(path)
        key = bundle["interpretation_bundle_id"]
        if key in bundles:
            raise ValueError(f"duplicate interpretation {key}")
        bundles[key] = (bundle, hashlib.sha256(path.read_bytes()).hexdigest())
    snapshots = {}
    for binding in bindings:
        sid = binding["semantic_id"]
        context = contexts[sid]
        key = binding["interpretation_bundle_id"]
        if binding.get("dependencies") or binding.get("domain") or binding.get("assumptions"):
            raise ValueError(f"{sid}: unencoded premises or external dependencies")
        if key not in bundles or context["bundle"] != key:
            raise ValueError(f"{sid}: unresolved interpretation {key}")
        bundle, digest = bundles[key]
        if digest != context["sha256"] or bundle["snapshot_revision"] != revision:
            raise ValueError(f"{sid}: changed interpretation or revision")
        pins = []
        for span in bundle["spans"]:
            source, lang = span["source_id"], span["language"]
            raw = span["text"].encode("utf-8")
            if (not re.fullmatch(r"laws-lois-xml:(?:[A-Z]-[0-9.]+:[0-9.()]+|C-46:XXV)", source)
                    or lang not in {"en", "fr"} or not re.fullmatch("[0-9a-f]{7}", revision)
                    or hashlib.sha256(raw).hexdigest() != span["sha256"]):
                raise ValueError(f"{sid}: invalid source span")
            name = Path(source) / revision / (lang + ".txt")
            if snapshots.setdefault(name, raw) != raw:
                raise ValueError(f"{sid}: conflicting source snapshots")
            pins.append(dict(source_id=source, revision=revision, language=lang, sha256=span["sha256"]))
        if pins != binding["sources"] or {p["language"] for p in pins} != {"en", "fr"}:
            raise ValueError(f"{sid}: inconsistent bilingual pins")
    return snapshots


def prepare(project):
    # Only the semantic import closure is part of the certificate. Unrelated
    # generated rule blocks and prior envelopes must never enter the workspace.
    revision = (ROOT / "docs/source-commit.txt").read_text().strip()[:7]
    snapshots = resolve(SEM, revision)
    project.mkdir(parents=True, exist_ok=False)
    files = ["lean-toolchain", "lake-manifest.json", "semantica.toml",
             "CaLawSemantics.lean", "CaLaw/Rules.lean", "Rules/CriminalCode.lean",
             "semantic/bindings.json"]
    files.extend(f"CaLaw/Rules/{name}.lean" for name in RULES)
    for name in files:
        (project / name).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(ROOT / name, project / name)
    for folder in ("vendor/LawLib", "CaLaw/Semantics", "semantic/bundles", "semantic/interpretations"):
        shutil.copytree(ROOT / folder, project / folder, ignore=shutil.ignore_patterns("__pycache__"))
    lake = (ROOT / "lakefile.toml").read_text()
    if lake.count('defaultTargets = ["CaLaw"]') != 1:
        raise ValueError("review changed Lake defaults")
    # The generated F6 pilot uses global names also defined by other adapters.
    # Build its proof as a separate target so those names never share an import.
    (project / "lakefile.toml").write_text(lake.replace(
        'defaultTargets = ["CaLaw"]',
        'defaultTargets = ["CaLawSemantics", "CaLaw.Semantics.CriminalPilot"]',
    ))
    for name, raw in snapshots.items():
        path = project / "semantic/sources" / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(raw)
    print(f"Resolved {len(REQUIRED)} bindings and {len(snapshots)} source snapshots")


def check_inputs(project):
    """Reject a previously prepared workspace after a source or manifest edit."""
    with tempfile.TemporaryDirectory() as tmp:
        current = Path(tmp) / "current"
        prepare(current)
        for source in current.rglob("*"):
            if source.is_file():
                name = source.relative_to(current)
                if source.read_bytes() != (project / name).read_bytes():
                    raise ValueError(f"{name}: stale workspace, prepare a clean project")


def check_schema(package):
    # A source checkout links this file into schemas/ outside the package.
    # A partial archive can import successfully but fingerprint a different checker.
    schema = package.joinpath("binding.schema.json")
    if not schema.is_file():
        raise ValueError("missing Semantica binding schema, install the complete pinned package")


def replay(project, regenerate, jobs=1):
    from semantica.api import SemanticProject

    check_schema(files("semantica"))
    check_inputs(project)
    expected = {sid + ".json" for sid in REQUIRED}
    issued = project / "semantic/certificates"
    committed = SEM / "certificates"
    for directory in ([issued] if regenerate else [issued, committed]):
        if {p.name for p in directory.glob("*.json")} != expected:
            raise ValueError(f"{directory}: incomplete or unexpected certificate set")
    workspace = SemanticProject.open(project)
    envelopes = []
    for name in sorted(expected):
        envelope = read(issued / name)
        if not regenerate:
            stored = read(committed / name)
            if envelope != stored:
                changed = [key for key in sorted(set(stored) | set(envelope))
                           if stored.get(key) != envelope.get(key)]
                raise ValueError(f"{name}: fresh verification differs in {changed}")
        if (envelope["binding_id"] + ".json" != name or envelope["state"] != "VERIFIED"
                or envelope["schema"] != "semantica-certificate-envelope/2"
                or envelope["proof"]["protocol"] != "semantica-leanproof/2"
                or not envelope["proof"]["proof_identity"]):
            raise ValueError(f"{name}: missing positive v2 proof")
        envelopes.append(envelope)
    # Every worker calls the same pinned SDK on a separate temporary Lean checker.
    # No certificate is published until every independent replay has succeeded.
    with ProcessPoolExecutor(max_workers=jobs) as pool:
        results = pool.map(workspace.replay_binding, envelopes)
        for envelope, (ok, problems) in zip(envelopes, results, strict=True):
            name = envelope["binding_id"]
            if not ok:
                raise ValueError(f"{name}: {problems}")
            print(f"Replayed {name}", flush=True)
    if regenerate:
        committed.mkdir(exist_ok=True)
        for name in expected:
            shutil.copyfile(issued / name, committed / name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["prepare", "replay", "regenerate"])
    parser.add_argument("--project", type=Path, default=PROJECT)
    parser.add_argument("--jobs", type=int, default=1, help="parallel replay workers")
    args = parser.parse_args()
    if args.action == "prepare":
        prepare(args.project)
    else:
        replay(args.project, args.action == "regenerate", args.jobs)
