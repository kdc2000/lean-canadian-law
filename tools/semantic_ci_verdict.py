#!/usr/bin/env python3
"""Require one VERIFIED outcome per binding, distinguishing errors from refutations."""

import json
import os
import sys

CHECK_JSON = "semantica-check.json"

REQUIRED = {
    "calaw-cc-10-1-gate",
    "calaw-cc-10-2-gate",
    "calaw-cc-10-3-gate",
    "calaw-cc-11-gate",
    "calaw-cc-12-gate",
    "calaw-cc-14-gate",
    "calaw-cc-15-gate",
    "calaw-cc-16-1-gate",
    "calaw-cc-16-2-gate",
    "calaw-cc-16-3-gate",
    "calaw-cc-17-gate",
    "calaw-cc-18-gate",
    "calaw-cc-2-ag-gate",
    "calaw-cc-2-cf-gate",
    "calaw-cc-2-clp-gate",
    "calaw-cc-2-ind-gate",
    "calaw-cc-2-md-gate",
    "calaw-cc-2-mv-gate",
    "calaw-cc-2-org-gate",
    "calaw-cc-2-prop-gate",
    "calaw-cc-2-rep-gate",
    "calaw-cc-2-so-gate",
    "calaw-cc-2-victim-gate",
    "calaw-cc-2-vs-gate",
    "calaw-cc-2-wpn-gate",
    "calaw-cc-2.1-gate",
    "calaw-cc-2.2-1-gate",
    "calaw-cc-2.2-2-gate",
    "calaw-cc-2.3-1-gate",
    "calaw-cc-2.3-2-gate",
    "calaw-cc-2.3-3-gate",
    "calaw-cc-20-gate",
    "calaw-cc-21-1-gate",
    "calaw-cc-21-2-gate",
    "calaw-cc-22-1-gate",
    "calaw-cc-22-3-gate",
    "calaw-cc-22.1-negl-gate",
    "calaw-cc-22.2-fault-gate",
    "calaw-cc-222-2-gate",
    "calaw-cc-222-3-gate",
    "calaw-cc-222-4-gate",
    "calaw-cc-223-1-gate",
    "calaw-cc-223-2-gate",
    "calaw-cc-224-gate",
    "calaw-cc-225-gate",
    "calaw-cc-226-gate",
    "calaw-cc-227-1-gate",
    "calaw-cc-227-2-gate",
    "calaw-cc-227-3-gate",
    "calaw-cc-227-4-gate",
    "calaw-cc-227-5-maid-gate",
    "calaw-cc-227-5-mp-gate",
    "calaw-cc-227-5-np-gate",
    "calaw-cc-228-gate",
    "calaw-cc-23-1-gate",
    "calaw-cc-23.1-fgc-gate",
    "calaw-cc-235-1-gate",
    "calaw-cc-24-1-gate",
    "calaw-cc-24-2-gate",
    "calaw-cc-25-1-gate",
    "calaw-cc-25-3-gate",
    "calaw-cc-25-4-gate",
    "calaw-cc-25-5-gate",
    "calaw-cc-264-1-gate",
    "calaw-cc-264-3-gate",
    "calaw-cc-264-6-gate",
    "calaw-cc-3-gate",
    "calaw-cc-3.1-1-gate",
    "calaw-cc-3.1-2-gate",
    "calaw-cc-33.1-1-gate",
    "calaw-cc-33.1-2-gate",
    "calaw-cc-33.1-3-gate",
    "calaw-cc-33.1-4-gate",
    "calaw-cc-34-1-gate",
    "calaw-cc-34-2-gate",
    "calaw-cc-34-3-gate",
    "calaw-cc-35-1-gate",
    "calaw-cc-35-2-gate",
    "calaw-cc-35-3-gate",
    "calaw-cc-380-1-gate",
    "calaw-cc-380-11-gate",
    "calaw-cc-380-1a-gate",
    "calaw-cc-380-1b-gate",
    "calaw-cc-4-1-gate",
    "calaw-cc-4-2-gate",
    "calaw-cc-4-3-gate",
    "calaw-cc-4-4-gate",
    "calaw-cc-4-5-gate",
    "calaw-cc-4-6-gate",
    "calaw-cc-4-61-gate",
    "calaw-cc-4-7-gate",
    "calaw-cc-4-8-gate",
    "calaw-cc-43-gate",
    "calaw-cc-45-gate",
    "calaw-cc-46-1-gate",
    "calaw-cc-46-2-gate",
    "calaw-cc-46-3-gate",
    "calaw-cc-46-4-gate",
    "calaw-cc-47-1-gate",
    "calaw-cc-47-3-gate",
    "calaw-cc-5-gate",
    "calaw-cc-6-1-gate",
    "calaw-cc-6-1b-gate",
    "calaw-cc-6-2-gate",
    "calaw-cc-6-3-gate",
    "calaw-cc-7-1-gate",
    "calaw-cc-7-10-gate",
    "calaw-cc-7-11-gate",
    "calaw-cc-7-2-gate",
    "calaw-cc-7-2.01-gate",
    "calaw-cc-7-2.02-conv-gate",
    "calaw-cc-7-2.1-gate",
    "calaw-cc-7-2.2-gate",
    "calaw-cc-7-2.21-gate",
    "calaw-cc-7-2.3-gate",
    "calaw-cc-7-2.31-gate",
    "calaw-cc-7-2.33-gate",
    "calaw-cc-7-2.34-agr-gate",
    "calaw-cc-7-2.34-ccm-gate",
    "calaw-cc-7-2.34-cmps-gate",
    "calaw-cc-7-2.34-fe-gate",
    "calaw-cc-7-2.34-ps-gate",
    "calaw-cc-7-2.34-sf-gate",
    "calaw-cc-7-2.34-ss-gate",
    "calaw-cc-7-2.35-gate",
    "calaw-cc-7-2.36-gate",
    "calaw-cc-7-2.37-gate",
    "calaw-cc-7-2.38-agr-gate",
    "calaw-cc-7-2.38-ccm-gate",
    "calaw-cc-7-2.38-cmps-gate",
    "calaw-cc-7-2.38-fe-gate",
    "calaw-cc-7-2.38-lg-gate",
    "calaw-cc-7-2.38-ps-gate",
    "calaw-cc-7-2.38-sf-gate",
    "calaw-cc-7-3-gate",
    "calaw-cc-7-3.1-gate",
    "calaw-cc-7-3.7-gate",
    "calaw-cc-7-3.71-gate",
    "calaw-cc-7-3.72-gate",
    "calaw-cc-7-3.73-gate",
    "calaw-cc-7-3.74-gate",
    "calaw-cc-7-3.75-gate",
    "calaw-cc-7-4-gate",
    "calaw-cc-7-4.1-gate",
    "calaw-cc-7-4.11-gate",
    "calaw-cc-7-4.2-gate",
    "calaw-cc-7-4.3-gate",
    "calaw-cc-7-5-gate",
    "calaw-cc-7-5.1-gate",
    "calaw-cc-7-6-gate",
    "calaw-cc-7-8-flight-gate",
    "calaw-cc-7-8-inflight-gate",
    "calaw-cc-7-9-inservice-gate",
    "calaw-cc-718-gate",
    "calaw-cc-8-1-gate",
    "calaw-cc-8-2-gate",
    "calaw-cc-8-3-gate",
    "calaw-cc-9-gate",
    "calaw-cwb-122.7-1.1-gate",
    "calaw-cwb-122.7-1.2-gate",
    "calaw-cwb-122.71-gate",
    "calaw-cwb-d-ani-gate",
    "calaw-cwb-d-child-252-gate",
    "calaw-cwb-d-cohab-1226-gate",
    "calaw-cwb-d-cohab-gate",
    "calaw-cwb-d-dei-1186-gate",
    "calaw-cwb-d-dei-gate",
    "calaw-cwb-d-edep-gate",
    "calaw-cwb-d-espouse-gate",
    "calaw-cwb-d-iind-gate",
    "calaw-cwb-d-parent-252-gate",
    "calaw-cwb-d-qstud-1186-gate",
    "calaw-cwb-d-wi-gate",
    "calaw-oasp-2-allowance-gate",
    "calaw-oasp-2-applicant-gate",
    "calaw-oasp-2-application-gate",
    "calaw-oasp-2-benefit-gate",
    "calaw-oasp-2-cpi-gate",
    "calaw-oasp-2-first-adj-q-gate",
    "calaw-oasp-2-minister-gate",
    "calaw-oasp-2-payment-period-gate",
    "calaw-oasp-2-payment-quarter-gate",
    "calaw-oasp-2-pension-gate",
    "calaw-oasp-2-pensioner-gate",
    "calaw-oasp-2-prescribed-gate",
    "calaw-oasp-2-second-adj-q-gate",
    "calaw-oasp-2-supplement-gate",
    "calaw-oasp-2.1-1-gate",
    "calaw-oasp-3-1a-gate",
    "calaw-oasp-3-1b-gate",
    "calaw-oasp-3-1c-gate",
    "calaw-oasp-3-2-gate",
    "calaw-oasp-3-4-gate",
    "calaw-oasp-3-5-gate",
    "calaw-oasp-4-1-gate",
    "calaw-oasp-4-2-gate",
    "calaw-oasp-4.1-gate",
    "calaw-oasp-5-1a-gate",
    "calaw-oasp-5-1b-gate",
    "calaw-oasp-5-2-gate",
    "calaw-oasp-5-3-gate",
    "calaw-oasp-5-4-gate",
    "calaw-oasp-5-5-gate",
    "calaw-oasp-5-6-gate",
    "calaw-oasp-5-7-gate",
    "calaw-oasp-5-8-gate",
    "calaw-oasp-5.1-1-gate",
    "calaw-oasp-5.1-2-gate",
    "calaw-oasp-6-gate",
    "calaw-oasp-7-4-gate",
    "calaw-oasp-7.1-4-gate",
    "calaw-cc-13-under-twelve",
    "calaw-cc-7-7-consent-deadline",
    "calaw-cc-19-ignorance",
    "calaw-cc-22-2-consequent-offence",
    "calaw-clc-230-1",
    "calaw-clc-230-1.1",
    "calaw-clc-230-2.2",
    "calaw-clc-230-3",
    "calaw-cwb-122.7-2-single-arithmetic",
    "calaw-oas-7-3-floor",
    "calaw-cc-222-1-homicide",
    "calaw-cc-222-causation",
    "calaw-cc-222-5-pathways",
    "calaw-cc-222-outcome",
    "calaw-cwb-122.7-2-family-arithmetic",
    "calaw-oas-7-2-indexation-floor",
    "calaw-oas-3-3-partial-pension",
    "calaw-oas-7-1-basic-amount",
    "calaw-oas-7-5-age-75-increase",
    "calaw-oas-7.1-1-deferred-full",
    "calaw-oas-7.1-2-deferred-partial",
    "calaw-oas-7.1-3-greatest-amount",
    "calaw-oas-7.1-5-age-75-deferred-full",
    "calaw-oas-7.1-6-age-75-deferred-partial",
    "calaw-oas-8-1-earlier-effective-date",
    "calaw-oas-8-2-retroactive-approval",
    "calaw-oas-9-1-absence-suspension",
    "calaw-oas-9-2-twenty-years-absence",
    "calaw-oas-9-3-non-residence-suspension",
    "calaw-oas-9-4-twenty-years-non-residence",
    "calaw-oas-9.1-4-reinstatement",
    "calaw-oas-8-1-commencement",
    "calaw-oas-8-2.1-incarcerated-commencement",
    "calaw-oas-9-1-resumption-on-return",
    "calaw-oas-9-3-resumption-on-residence",
    "calaw-oas-9-5-non-compliance-suspension",
    "calaw-oas-9-5-resumption-on-compliance",
    "calaw-oas-9.1-1-cessation-request",
    "calaw-oas-9.1-2-cessation",
    "calaw-oas-9.1-3-reinstatement-request",
    "calaw-oas-9.2-resumption-after-release",
    "calaw-oas-9.3-1-cancellation-request",
    "calaw-oas-9.3-2a-application-deemed-never-made",
    "calaw-oas-9.3-2b-pension-deemed-not-payable",
    "calaw-oas-gis-2-common-law-partner",
    "calaw-oas-gis-2-specially-qualified-individual",
    "calaw-oas-gis-2.1-1-full-monthly-pension",
    "calaw-oas-gis-2.1-2-monthly-pension",
    "calaw-oas-gis-11-2-application-required",
    "calaw-oas-gis-11-3-deemed-application",
    "calaw-oas-gis-11-3.1-waiver-at-65",
    "calaw-oas-gis-11-3.3-inaccuracies",
    "calaw-oas-gis-11-3.4-declining-waiver",
    "calaw-oas-gis-11-3.5-cancellation-of-waiver",
    "calaw-oas-gis-11-5-notice-of-subsequent-application",
    "calaw-oas-gis-11-6-cancellation-notice",
    "calaw-oas-gis-11-7-limitations",
    "calaw-oas-gis-11-8-sponsorship-exception",
    "calaw-oas-gis-12.1-3-indexation-gate",
    "calaw-oas-gis-14-7-estimate-payment-bar",
    "calaw-oas-gis-15-2-application-on-hold",
    "calaw-oas-gis-15-2.4-spouse-inaccuracies",
    "calaw-oas-gis-15-3-direction",
    "calaw-oas-gis-15-3.2-incarcerated-spouse-direction",
    "calaw-oas-gis-15-4.1-separated-spouses",
    "calaw-oas-gis-15-4.2-partner-lost-otherwise-than-by-death",
    "calaw-oas-gis-15-5-review-before-july-1999",
    "calaw-oas-gis-15-5.1-review-after-june-1999",
    "calaw-oas-gis-15-6.1-partner-gained",
    "calaw-oas-gis-15-7.1-spouse-lost",
    "calaw-oas-gis-15-7.2-partner-died",
    "calaw-oas-gis-15-9-notification-of-change",
    "calaw-oas-gis-16-2-notification-of-applicant",
    "calaw-oas-gis-2-income",
    "calaw-oas-gis-11-1-supplement-payable",
    "calaw-oas-gis-11-3.2-notice-of-intent",
    "calaw-oas-gis-11-4-waiver-on-earlier-application",
    "calaw-oas-gis-12-4-no-adjustment-on-fall",
    "calaw-oas-gis-12.1-5-no-adjustment-on-fall",
    "calaw-oas-gis-14-1.01-waiver-of-statement",
    "calaw-oas-gis-14-1.1-estimate-of-income",
    "calaw-oas-gis-14-1.2-statement-after-estimate",
    "calaw-oas-gis-14-2-additional-statement-retirement",
    "calaw-oas-gis-14-3-additional-statement-last-month",
    "calaw-oas-gis-14-4-additional-statement-pension-loss",
    "calaw-oas-gis-14-5-additional-statement-earlier-retirement",
    "calaw-oas-gis-14-6-additional-statement-earlier-pension-loss",
    "calaw-oas-gis-15-1.1-statement-if-application-waived",
    "calaw-oas-gis-15-2.1-waiver-joint-application",
    "calaw-oas-gis-15-2.2-waiver-of-partner-statement",
    "calaw-oas-gis-15-2.3-notice-of-intent-to-partner",
    "calaw-oas-gis-15-3.1-cancel-direction",
    "calaw-oas-gis-15-3.3-cancel-direction",
    "calaw-oas-gis-17-payment-in-arrears-exception",
    "calaw-oas-gis-18.1-cessation-on-request",
    "calaw-oas-gis-18.2-1-request-for-cancellation",
    "calaw-oas-gis-18.2-2-effect-of-cancellation",
    "calaw-oas-gis-2-first-adjustment-quarter",
    "calaw-oas-gis-2-second-adjustment-quarter",
    "calaw-oas-gis-2-payment-period",
    "calaw-cc-222-6-changes",
    "calaw-cwb-122.7-3a",
    "calaw-cwb-122.7-3b",
    "calaw-cwb-122.7-3c",
    "calaw-cwb-122.7-1.3a",
    "calaw-cwb-122.7-1.3b",
    "calaw-cwb-122.72-1",
    "calaw-cwb-d-eind",
    "calaw-cwb-122.72-2",
    "calaw-cwb-122.72-3a",
    "calaw-cwb-122.72-3b",
    "calaw-cwb-122.72-4",
    "calaw-cwb-122.72-5",
    "calaw-cwb-122.72-6",
    "calaw-cwb-122.72-7",
    "calaw-cwb-122.7-5a",
    "calaw-cwb-122.7-5b",
    "calaw-cwb-122.7-10a",
    "calaw-cwb-122.7-10b",
    "calaw-cwb-122.7-11a",
    "calaw-cwb-122.7-11b",
    "calaw-cwb-122.7-12a",
    "calaw-cwb-122.7-12b",
    "calaw-cwb-122.7-12c",
    "calaw-cwb-122.7-12d",
    "calaw-cwb-d-roi",
}


def main() -> int:
    lines = []

    def emit(text=""):
        lines.append(text)
        print(text)

    def finish(code):
        summary = os.environ.get("GITHUB_STEP_SUMMARY")
        if summary:
            with open(summary, "a", encoding="utf-8") as fh:
                fh.write("\n".join(lines) + "\n")
        return code

    emit("## Semantic checks")
    emit("")

    try:
        with open(CHECK_JSON, encoding="utf-8") as fh:
            payload = json.load(fh)
        outcomes = payload["bindings"]
        if not isinstance(outcomes, list) or not all(
            isinstance(row, dict) and isinstance(row.get("semantic_id"), str)
            for row in outcomes
        ):
            raise ValueError("invalid bindings array")
    except Exception as exc:  # missing file, bad JSON, wrong shape
        emit(f"ERROR: no readable check output at {CHECK_JSON} ({exc}).")
        emit("The run broke before or during the check. This is an")
        emit("operational error, not a refutation of any binding.")
        return finish(1)

    if not outcomes:
        emit("ERROR: the check reported no bindings at all.")
        emit("semantic/bindings.json should have produced outcomes;")
        emit("treat this as an operational error, not a refutation.")
        return finish(1)

    seen = set()
    refuted = []
    errors = []
    for outcome in outcomes:
        semantic_id = outcome.get("semantic_id")
        state = outcome.get("state")
        emit(f"- {semantic_id}: {state} ({outcome.get('action')})")
        if semantic_id in seen:
            errors.append((semantic_id, "duplicate"))
        seen.add(semantic_id)
        if state == "REFUTED":
            refuted.append(semantic_id)
        elif state != "VERIFIED":
            errors.append((semantic_id, state))
        if state != "VERIFIED":
            for reason in outcome.get("reasons") or []:
                emit(f"  - {str(reason)[:500]}")

    emit("")
    errors.extend((sid, "missing") for sid in sorted(REQUIRED - seen))
    if refuted:
        emit(f"FAIL: REFUTED: {', '.join(refuted)}.")
        emit("A meaning proof broke: the code and the recorded")
        emit("interpretation disagree. The reasons above name the case.")
        return finish(1)
    if errors:
        detail = ", ".join(f"{sid} ({state})" for sid, state in errors)
        emit(f"FAIL (error, not a refutation): {detail}.")
        return finish(1)
    emit("PASS: all required bindings verified.")
    return finish(0)


if __name__ == "__main__":
    sys.exit(main())
