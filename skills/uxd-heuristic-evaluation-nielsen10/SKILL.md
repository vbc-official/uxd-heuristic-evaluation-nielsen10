---
name: uxd-heuristic-evaluation-nielsen10
description: >-
  Use when: Evaluating an existing product, redesign, or competitor flow when user testing time is limited. Conducts a rigorous expert UX audit against Jakob Nielsen's 10 Usability Heuristics, scoring each finding by severity and pairing it with concrete remediation steps. Produces: Heuristic scorecard summarizing findings across all 10 Nielsen heuristics. | Kích hoạt khi cần: Kiểm toán UX chuyên sâu theo 10 nguyên tắc khả dụng của Nielsen - Thực hiện đánh giá UX chuyên gia theo 10 Usability Heuristics của Jakob Nielsen, chấm điểm từng phát hiện theo mức độ nghiêm trọng và đề xuất phương án khắc phục cụ thể..
---

# Structured UX Audit Using Nielsen's 10 Usability Heuristics (Kiểm toán UX chuyên sâu theo 10 nguyên tắc khả dụng của Nielsen)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-heuristic-evaluation-nielsen10`
> **VI Summary:** Thực hiện đánh giá UX chuyên gia theo 10 Usability Heuristics của Jakob Nielsen, chấm điểm từng phát hiện theo mức độ nghiêm trọng và đề xuất phương án khắc phục cụ thể.

## 1. When to Use / Khi nào kích hoạt
- Evaluating an existing product, redesign, or competitor flow when user testing time is limited.
- Establishing a baseline UX quality scorecard prior to a major release or refactor.
- Reviewing complex enterprise workflows for consistency, error prevention, and system feedback.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Evaluate systematically screen-by-screen against all 10 heuristics rather than giving subjective aesthetic opinions.
- Pair every heuristic violation with a severity rating (0-4) combining frequency, impact, and persistence.
- Document both the violated heuristic and a specific, actionable design fix.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Audit Scope** | Specific user flows, screens, or feature modules to evaluate. |
| **User & Domain Context** | Who the users are, their expertise level, and critical business tasks. |
| **Access / Artifacts** | Live staging credentials, screen recordings, or annotated Figma flows. |
| **Design System Reference** | Existing pattern library or style guide to check internal consistency. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Severity Scale: 0 = No problem | 1 = Cosmetic | 2 = Minor | 3 = Major (high priority) | 4 = Catastrophic (release blocker).
- Severity Drivers: Frequency (common vs. rare) + Impact (easy to overcome vs. blocking) + Persistence (one-time vs. repeated).
- 10 Heuristics Checklist: H1 Status, H2 Real-world match, H3 Control/Undo, H4 Consistency, H5 Error prevention, H6 Recognition, H7 Efficiency, H8 Minimalism, H9 Error recovery, H10 Help.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Using heuristic evaluation as a purely visual critique of colors and fonts while missing broken error recovery or missing undo.
- [!] Marking every minor annoyance as Severity 4, diluting urgency for real blockers.
- [!] Listing problems without proposing a concrete, implementable fix.

### Verification Checklist
- [ ] Heuristic scorecard summarizing findings across all 10 Nielsen heuristics.
- [ ] Detailed issue log with screen reference, heuristic ID, severity (0-4), impact, and recommended fix.
- [ ] Prioritized remediation roadmap separating Sev 3-4 blockers from Sev 1-2 polish.
- [ ] Cross-reference of systemic consistency gaps against the product's design system.
