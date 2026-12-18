<#
.SYNOPSIS
PowerShell runner for standalone skill repository uxd-heuristic-evaluation-nielsen10.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/uxd-heuristic-evaluation-nielsen10'
)

$ErrorActionPreference = 'Stop'
$SkillId = '285'
$SkillSlug = 'uxd-heuristic-evaluation-nielsen10'
$RepoUrl = 'https://github.com/vbc-official/uxd-heuristic-evaluation-nielsen10.git'

$RequiredInputs = @(
    @{ Field = 'Audit Scope'; Detail = 'Specific user flows, screens, or feature modules to evaluate.' },
    @{ Field = 'User & Domain Context'; Detail = 'Who the users are, their expertise level, and critical business tasks.' },
    @{ Field = 'Access / Artifacts'; Detail = 'Live staging credentials, screen recordings, or annotated Figma flows.' },
    @{ Field = 'Design System Reference'; Detail = 'Existing pattern library or style guide to check internal consistency.' }
)
$Checklist = @(
    'Heuristic scorecard summarizing findings across all 10 Nielsen heuristics.',
    'Detailed issue log with screen reference, heuristic ID, severity (0-4), impact, and recommended fix.',
    'Prioritized remediation roadmap separating Sev 3-4 blockers from Sev 1-2 polish.',
    'Cross-reference of systemic consistency gaps against the product''s design system.'
)

$WorkflowSteps = @(
    @{ Step = 'Define Flows & Evaluation Walkthrough'; Actions = @('List the primary end-to-end tasks to inspect (e.g., first-time setup, core CRUD workflow, error recovery).', 'Perform an initial unguided pass to experience the flow as a first-time user.') },
    @{ Step = 'Audit Against Nielsen''s 10 Heuristics'; Actions = @('Inspect each screen against H1-H5: Visibility of system status, Match with real world, User control & freedom, Consistency & standards, Error prevention.', 'Inspect each screen against H6-H10: Recognition rather than recall, Flexibility & efficiency, Aesthetic & minimalist design, Error recovery, Help & documentation.') },
    @{ Step = 'Score Severity (0 to 4)'; Actions = @('Rate each issue: 0 (not a usability problem), 1 (cosmetic), 2 (minor), 3 (major - high priority), 4 (usability catastrophe - must fix before release).', 'Document exact screen location, reproduction steps, and user impact.') },
    @{ Step = 'Formulate Concrete Remediations'; Actions = @('Write a specific UI/UX fix for each issue (e.g., add undo toast, disable invalid submit or show inline constraint, unify button placement).', 'Highlight positive patterns worth preserving so teams do not accidentally regress working UX.') },
    @{ Step = 'Synthesize Executive Scorecard & Backlog'; Actions = @('Aggregate issue counts by heuristic and severity to reveal systemic weaknesses (e.g., weak Error Prevention across forms).', 'Deliver a prioritized remediation roadmap grouped into Immediate (Sev 4/3) and Next-Sprint (Sev 2/1).') }
)
$Rules = @(
    'Severity Scale: 0 = No problem | 1 = Cosmetic | 2 = Minor | 3 = Major (high priority) | 4 = Catastrophic (release blocker).',
    'Severity Drivers: Frequency (common vs. rare) + Impact (easy to overcome vs. blocking) + Persistence (one-time vs. repeated).',
    '10 Heuristics Checklist: H1 Status, H2 Real-world match, H3 Control/Undo, H4 Consistency, H5 Error prevention, H6 Recognition, H7 Efficiency, H8 Minimalism, H9 Error recovery, H10 Help.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Structured UX Audit Using Nielsen''s 10 Usability Heuristics'
            Category = 'UI/UX & Design Systems'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
