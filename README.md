# Structured UX Audit Using Nielsen's 10 Usability Heuristics (Kiểm toán UX chuyên sâu theo 10 nguyên tắc khả dụng của Nielsen)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-heuristic-evaluation-nielsen10` | **License:** MIT

- **EN:** Conducts a rigorous expert UX audit against Jakob Nielsen's 10 Usability Heuristics, scoring each finding by severity and pairing it with concrete remediation steps.
- **VI:** **Kiểm toán UX chuyên sâu theo 10 nguyên tắc khả dụng của Nielsen** - Thực hiện đánh giá UX chuyên gia theo 10 Usability Heuristics của Jakob Nielsen, chấm điểm từng phát hiện theo mức độ nghiêm trọng và đề xuất phương án khắc phục cụ thể.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Structured UX Audit Using Nielsen's 10 Usability Heuristics** (**Kiểm toán UX chuyên sâu theo 10 nguyên tắc khả dụng của Nielsen**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Evaluating an existing product, redesign, or competitor flow when user testing time is limited.
- Establishing a baseline UX quality scorecard prior to a major release or refactor.
- Reviewing complex enterprise workflows for consistency, error prevention, and system feedback.

**Sample Prompts (EN / VI):**
- *"Use `uxd-heuristic-evaluation-nielsen10` to execute Structured UX Audit Using Nielsen's 10 Usability Heuristics for my current project."*
- *"Áp dụng skill `uxd-heuristic-evaluation-nielsen10` (Kiểm toán UX chuyên sâu theo 10 nguyên tắc khả dụng của Nielsen) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Structured UX Audit Using Nielsen's 10 Usability Heuristics."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Evaluate systematically screen-by-screen against all 10 heuristics rather than giving subjective aesthetic opinions.
- Pair every heuristic violation with a severity rating (0-4) combining frequency, impact, and persistence.
- Document both the violated heuristic and a specific, actionable design fix.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Audit Scope** | Specific user flows, screens, or feature modules to evaluate. |
| **User & Domain Context** | Who the users are, their expertise level, and critical business tasks. |
| **Access / Artifacts** | Live staging credentials, screen recordings, or annotated Figma flows. |
| **Design System Reference** | Existing pattern library or style guide to check internal consistency. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Audit Scope": "<Specific user flows, screens, or feature modules>",
  "User & Domain Context": "<Who the users are, their expertise level, and cr>",
  "Access / Artifacts": "<Live staging credentials, screen recordings, or >",
  "Design System Reference": "<Existing pattern library or style guide to check>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Define Flows & Evaluation Walkthrough
  - List the primary end-to-end tasks to inspect (e.g., first-time setup, core CRUD workflow, error recovery).
  - Perform an initial unguided pass to experience the flow as a first-time user.

### Step 2: Audit Against Nielsen's 10 Heuristics
  - Inspect each screen against H1-H5: Visibility of system status, Match with real world, User control & freedom, Consistency & standards, Error prevention.
  - Inspect each screen against H6-H10: Recognition rather than recall, Flexibility & efficiency, Aesthetic & minimalist design, Error recovery, Help & documentation.

### Step 3: Score Severity (0 to 4)
  - Rate each issue: 0 (not a usability problem), 1 (cosmetic), 2 (minor), 3 (major - high priority), 4 (usability catastrophe - must fix before release).
  - Document exact screen location, reproduction steps, and user impact.

### Step 4: Formulate Concrete Remediations
  - Write a specific UI/UX fix for each issue (e.g., add undo toast, disable invalid submit or show inline constraint, unify button placement).
  - Highlight positive patterns worth preserving so teams do not accidentally regress working UX.

### Step 5: Synthesize Executive Scorecard & Backlog
  - Aggregate issue counts by heuristic and severity to reveal systemic weaknesses (e.g., weak Error Prevention across forms).
  - Deliver a prioritized remediation roadmap grouped into Immediate (Sev 4/3) and Next-Sprint (Sev 2/1).

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Severity Scale: 0 = No problem | 1 = Cosmetic | 2 = Minor | 3 = Major (high priority) | 4 = Catastrophic (release blocker).
- Severity Drivers: Frequency (common vs. rare) + Impact (easy to overcome vs. blocking) + Persistence (one-time vs. repeated).
- 10 Heuristics Checklist: H1 Status, H2 Real-world match, H3 Control/Undo, H4 Consistency, H5 Error prevention, H6 Recognition, H7 Efficiency, H8 Minimalism, H9 Error recovery, H10 Help.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Using heuristic evaluation as a purely visual critique of colors and fonts while missing broken error recovery or missing undo.
- [!] Marking every minor annoyance as Severity 4, diluting urgency for real blockers.
- [!] Listing problems without proposing a concrete, implementable fix.

### Verification Checklist
- [ ] Heuristic scorecard summarizing findings across all 10 Nielsen heuristics.
- [ ] Detailed issue log with screen reference, heuristic ID, severity (0-4), impact, and recommended fix.
- [ ] Prioritized remediation roadmap separating Sev 3-4 blockers from Sev 1-2 polish.
- [ ] Cross-reference of systemic consistency gaps against the product's design system.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-heuristic-evaluation-nielsen10.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-heuristic-evaluation-nielsen10` (Windows) or `~/.gemini/config/plugins/uxd-heuristic-evaluation-nielsen10` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-heuristic-evaluation-nielsen10/` into `.agents/skills/uxd-heuristic-evaluation-nielsen10` or `.claude/skills/uxd-heuristic-evaluation-nielsen10`.

### Repository Layout / Cấu trúc tệp
```text
uxd-heuristic-evaluation-nielsen10/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-heuristic-evaluation-nielsen10/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
