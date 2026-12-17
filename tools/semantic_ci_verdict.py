#!/usr/bin/env python3
"""Require one VERIFIED outcome per binding, distinguishing errors from refutations."""

import json
import os
import sys

CHECK_JSON = "semantica-check.json"

REQUIRED = {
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
    "calaw-oas-2-payment-period",
    "calaw-oas-3-1b-full-pension-1977-cohort",
    "calaw-oas-3-1c-forty-years",
    "calaw-oas-3-2-partial-pension-eligibility",
    "calaw-oas-3-4-rounding",
    "calaw-oas-4-1-legal-status",
    "calaw-oas-5-1-payment-prerequisites",
    "calaw-oas-5-1-prior-period",
    "calaw-oas-5-3-incarceration",
    "calaw-oas-6-census-information",
    "calaw-oas-7-4-index-reduction",
    "calaw-oas-7.1-4-deferral-limit",
    "calaw-oas-2.1-1-full-amount",
    "calaw-oas-3-1a-pensioner-1977",
    "calaw-oas-3-5-later-residence",
    "calaw-oas-4-2-legal-residence-regulations",
    "calaw-oas-4.1-presumption",
    "calaw-oas-5-2-deemed-application",
    "calaw-oas-5-4-waiver",
    "calaw-oas-5-5-notice-of-intent",
    "calaw-oas-5-6-inaccuracies",
    "calaw-oas-5-7-declining-waiver",
    "calaw-oas-5-8-cancellation-of-waiver",
    "calaw-oas-5.1-1-withdrawal",
    "calaw-oas-5.1-2-withdrawn-application",
    "calaw-oas-2-first-adjustment-quarter",
    "calaw-oas-2-second-adjustment-quarter",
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
