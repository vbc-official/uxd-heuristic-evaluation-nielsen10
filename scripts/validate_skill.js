#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
