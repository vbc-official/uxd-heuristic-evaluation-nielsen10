#!/usr/bin/env python3
"""Python runner and input validator for uxd-heuristic-evaluation-nielsen10."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "285",
  "slug": "uxd-heuristic-evaluation-nielsen10",
  "title": "Structured UX Audit Using Nielsen's 10 Usability Heuristics",
  "description": "Conducts a rigorous expert UX audit against Jakob Nielsen's 10 Usability Heuristics, scoring each finding by severity and pairing it with concrete remediation steps.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Audit Scope",
      "detail": "Specific user flows, screens, or feature modules to evaluate."
    },
    {
      "field": "User & Domain Context",
      "detail": "Who the users are, their expertise level, and critical business tasks."
    },
    {
      "field": "Access / Artifacts",
      "detail": "Live staging credentials, screen recordings, or annotated Figma flows."
    },
    {
      "field": "Design System Reference",
      "detail": "Existing pattern library or style guide to check internal consistency."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Flows & Evaluation Walkthrough",
      "actions": [
        "List the primary end-to-end tasks to inspect (e.g., first-time setup, core CRUD workflow, error recovery).",
        "Perform an initial unguided pass to experience the flow as a first-time user."
      ]
    },
    {
      "stepTitle": "Audit Against Nielsen's 10 Heuristics",
      "actions": [
        "Inspect each screen against H1-H5: Visibility of system status, Match with real world, User control & freedom, Consistency & standards, Error prevention.",
        "Inspect each screen against H6-H10: Recognition rather than recall, Flexibility & efficiency, Aesthetic & minimalist design, Error recovery, Help & documentation."
      ]
    },
    {
      "stepTitle": "Score Severity (0 to 4)",
      "actions": [
        "Rate each issue: 0 (not a usability problem), 1 (cosmetic), 2 (minor), 3 (major - high priority), 4 (usability catastrophe - must fix before release).",
        "Document exact screen location, reproduction steps, and user impact."
      ]
    },
    {
      "stepTitle": "Formulate Concrete Remediations",
      "actions": [
        "Write a specific UI/UX fix for each issue (e.g., add undo toast, disable invalid submit or show inline constraint, unify button placement).",
        "Highlight positive patterns worth preserving so teams do not accidentally regress working UX."
      ]
    },
    {
      "stepTitle": "Synthesize Executive Scorecard & Backlog",
      "actions": [
        "Aggregate issue counts by heuristic and severity to reveal systemic weaknesses (e.g., weak Error Prevention across forms).",
        "Deliver a prioritized remediation roadmap grouped into Immediate (Sev 4/3) and Next-Sprint (Sev 2/1)."
      ]
    }
  ],
  "rules": [
    "Severity Scale: 0 = No problem | 1 = Cosmetic | 2 = Minor | 3 = Major (high priority) | 4 = Catastrophic (release blocker).",
    "Severity Drivers: Frequency (common vs. rare) + Impact (easy to overcome vs. blocking) + Persistence (one-time vs. repeated).",
    "10 Heuristics Checklist: H1 Status, H2 Real-world match, H3 Control/Undo, H4 Consistency, H5 Error prevention, H6 Recognition, H7 Efficiency, H8 Minimalism, H9 Error recovery, H10 Help."
  ],
  "pitfalls": [
    "Using heuristic evaluation as a purely visual critique of colors and fonts while missing broken error recovery or missing undo.",
    "Marking every minor annoyance as Severity 4, diluting urgency for real blockers.",
    "Listing problems without proposing a concrete, implementable fix."
  ],
  "checklist": [
    "Heuristic scorecard summarizing findings across all 10 Nielsen heuristics.",
    "Detailed issue log with screen reference, heuristic ID, severity (0-4), impact, and recommended fix.",
    "Prioritized remediation roadmap separating Sev 3-4 blockers from Sev 1-2 polish.",
    "Cross-reference of systemic consistency gaps against the product's design system."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
