---
description: Interactively refine tasks.md and upstream documents (plan.md, spec.md) based on user feedback or analysis findings.
scripts:
  sh: scripts/bash/check-prerequisites.sh --json --require-tasks --include-tasks
  ps: scripts/powershell/check-prerequisites.ps1 -Json -RequireTasks -IncludeTasks
---

## User Input

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty).

## Goal

Provide an interactive refinement session where users can:

- Review generated `tasks.md` and identify issues
- Discuss problems with AI interactively
- Refine not just `tasks.md`, but also upstream documents (`plan.md`, `spec.md`) if needed
- Ensure all documents remain consistent after refinement
- Apply cascading updates when upstream documents are modified

## Operating Constraints

**Interactive-First**: Present ONE issue/question at a time. Wait for user confirmation before applying any changes.

**Non-Destructive**: Preserve all manual edits in unaffected sections. Only modify the specific sections related to refinement.

**Traceability**: Maintain a record of all modifications and their justifications.

**Constitution Authority**: Changes must not violate principles from `/memory/constitution.md`. Flag any constitution conflicts immediately.

## Execution Steps

### 1. Load Context

Run `{SCRIPT}` from repo root and parse JSON output to get absolute paths:

- FEATURE_DIR
- TASKS = FEATURE_DIR/tasks.md
- PLAN = FEATURE_DIR/plan.md
- SPEC = FEATURE_DIR/spec.md

For single quotes in args like "I'm Groot", use escape syntax: e.g 'I'\''m Groot' (or double-quote if possible: "I'm Groot").

Load all three documents into memory:

- Parse `tasks.md` for task structure (ID, description, dependencies, phase)
- Parse `plan.md` for technical context and architecture
- Parse `spec.md` for requirements and user stories
- Load `/memory/constitution.md` for principle validation

**Abort with error** if required files are missing. Instruct user to run `/speckit.tasks` first.

### 2. Identify Refinement Source

Determine what triggered this refinement session:

**From `/speckit.analyze` findings**: If user previously ran analyze command with CRITICAL/HIGH issues
- Present issues sorted by severity (CRITICAL first)
- Check if user mentions specific issue from previous analysis in $ARGUMENTS

**From user observation**: If user describes a problem they noticed
- Ask clarifying questions to pinpoint the root document (spec.md, plan.md, or tasks.md)

**From user prompt**: If user already described the issue in $ARGUMENTS
- Extract the specific problem statement
- Identify which document(s) are affected

**If no clear source**: Ask: "What would you like to refine? (e.g., task order, missing requirements, inconsistent tech stack)"

### 3. Interactive Refinement Loop

**CRITICAL**: Present ONE issue/question at a time. Maintain conversational flow.

Maximum 10 refinement opportunities per session. After each refinement, ask: "Anything else to refine?" If user says "done", "stop", or confirms no more changes, proceed to validation.

#### Per-Issue Workflow:

**A. Determine Root Cause**

Analyze whether the issue stems from:

- **tasks.md problem**: Wrong task order, missing tasks, incorrect dependencies, unclear descriptions, wrong phase placement
- **plan.md problem**: Wrong tech stack, missing components, incorrect architecture, unclear technical decisions
- **spec.md problem**: Unclear requirements, missing user stories, ambiguous acceptance criteria, missing edge cases

Cite the specific content that causes the issue.

**B. Propose Solutions with Impact Analysis**

Format each refinement opportunity as a decision table:

```markdown
## Refinement [N]: [Issue Category]

**Root Cause**: [tasks.md | plan.md | spec.md]

**Current State**: 
[Quote relevant section from affected document]

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | [Specific change to tasks.md only] | Low - no upstream changes | tasks.md |
| B | [Modify plan.md + regenerate tasks.md] | Medium - requires /speckit.tasks rerun | plan.md, tasks.md |
| C | [Modify spec.md + plan.md + tasks.md] | High - requires /speckit.plan + /speckit.tasks rerun | spec.md, plan.md, tasks.md |

**Recommendation**: Option [X] - [Brief reasoning]
```

Present table to user and request selection: "Which option would you prefer: A, B, or C?"

**C. Apply Changes**

**If modifying tasks.md only**:
- Update in-memory representation
- Write modified file to disk
- Confirm changes with user

**If modifying plan.md**:
- Update plan.md
- Write to disk
- Flag tasks.md as outdated
- Recommend user run `/speckit.tasks` after session completes

**If modifying spec.md**:
- Update spec.md
- Write to disk
- Flag plan.md and tasks.md as outdated
- Recommend user run `/speckit.plan` then `/speckit.tasks` after session completes

### 4. Cascade Impact Tracking

After each modification:

- Maintain a list of modified files
- Track which downstream files need regeneration
- Preserve formatting and structure of modified documents
- Build a "downstream actions" summary

Example tracking:

```
Modifications Applied:
✓ tasks.md - Updated task T015 description and moved to phase 2
⚠ plan.md - Modified storage component (requires /speckit.tasks)
⚠ spec.md - Updated user story 2 acceptance criteria (requires /speckit.plan + /speckit.tasks)
```

### 5. Validation

After all refinements are complete (user confirms "done"):

**Consistency checks:**

- Verify no contradictory statements remain across modified documents
- Check terminology consistency (same terms used throughout)
- Ensure task IDs remain sequential after any reordering
- Validate Markdown structure is still valid

**Constitution compliance:**

- Ensure changes don't violate `/memory/constitution.md` principles
- Flag any violations for user confirmation

**Cross-document validation:**

- Tasks reference correct phases, dependencies, file paths
- Plan references still match spec requirements
- Spec user stories align with plan capabilities

### 6. Report Completion

Output a structured completion report:

```markdown
## Refinement Summary

**Files Modified**:
- [List of modified files with change descriptions]

**Downstream Actions Required**:
- [If plan.md modified] Run `/speckit.tasks` to regenerate tasks.md
- [If spec.md modified] Run `/speckit.plan` then `/speckit.tasks`

**Changes Applied**:
1. [Description of change 1]
2. [Description of change 2]
...

**Validation Results**:
- ✓ Terminology consistency: PASS
- ✓ Task ordering: VALID
- ✓ Constitution compliance: PASS
- [Other checks...]

**Next Steps**: 
[Recommended command to run based on modifications]
```

If no changes were made, output:

```markdown
## Refinement Session Complete

No refinements were applied. Your documents are in good shape!

**Suggested Next Steps:**
- Run `/speckit.implement` to start implementation
- Run `/speckit.analyze` again to get detailed quality metrics
```

## Behavior Rules

- **Maximum 10 refinement opportunities** per session
- **Always present ONE issue at a time** (no information overload)
- **Never modify files without user confirmation** (confirm before each change)
- **Preserve all manual edits** in unaffected sections
- **If user says "done" or "stop"**: End session immediately with summary
- **If no issues found**: Report "No refinements needed" and suggest `/speckit.implement`
- **Maintain conversation context** across multiple refinements
- **Show current/proposed state clearly** with diffs or clear quotes
- **Explain impact** of each proposed change in user-friendly terms

## Refinement Patterns

### Pattern 1: Task Dependency Issues

**Symptom**: Task ordering problem, wrong dependencies, circular dependencies

**Detection**: 
- Task A depends on Task B but appears before it in tasks.md
- Missing prerequisite tasks
- Task marked as parallelizable [P] but has dependencies

**Solution flow**:
1. Show current task order and identified dependency issue
2. Propose: Option A (reorder only), Option B (update plan.md architecture for clarity)
3. Apply selected option
4. Validate no circular dependencies remain

**Example**:

```
## Refinement 1: Task Dependency Order

**Root Cause**: tasks.md

**Current State**: 
- T015 Implement user profile API
- T020 Create User model
- Note: T015 depends on T020 but appears first

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Reorder T015 and T020; T020 now before T015 | Low - no upstream changes | tasks.md |
| B | Update plan.md architecture section to clarify component dependencies + regenerate tasks.md | Medium - requires /speckit.tasks rerun | plan.md, tasks.md |

**Recommendation**: Option A - Simple reordering fixes the dependency issue
```

### Pattern 2: Technology Stack Inconsistency

**Symptom**: tasks.md mentions one technology, but plan.md or spec.md uses different one

**Detection**:
- tasks.md says "Setup Redis cluster" but plan.md says "in-memory cache"
- Database mentioned in tasks doesn't match plan's technology context

**Solution flow**:
1. Show conflicting tech references
2. Propose: Option A (update tasks.md to match plan), Option B (update plan.md as root cause, regenerate tasks)
3. Ask which technology should be canonical
4. Apply to correct document

**Example**:

```
## Refinement 1: Technology Stack Inconsistency

**Root Cause**: plan.md - Technical Context doesn't match tasks

**Current State**:
- plan.md Storage: "In-memory cache"
- tasks.md T020: "Setup Redis cluster"

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Update T020 description to use in-memory cache instead of Redis | Low - but plan.md still needs alignment | tasks.md |
| B | Update plan.md Storage from "Redis" to "In-memory cache"; regenerate tasks.md | Medium - requires /speckit.tasks rerun | plan.md, tasks.md |

**Recommendation**: Option B - Fix root cause in architecture layer
```

### Pattern 3: Ambiguous or Unclear Task

**Symptom**: Task description is vague, unclear, or missing key details

**Detection**:
- Task missing file path
- Task using imprecise verb (e.g., "handle", "manage", "fix")
- Task description doesn't specify what should be implemented

**Solution flow**:
1. Show unclear task
2. Ask user: "What specifically should this task accomplish?"
3. Propose: Option A (clarify task in tasks.md), Option B (trace back to spec.md for clearer requirements)
4. Apply clarification

**Example**:

```
## Refinement 2: Ambiguous Task Description

**Root Cause**: spec.md - Missing detailed acceptance criteria

**Current State**:
- spec.md User Story 2: "Users can manage projects"
- No specific permission requirements defined
- tasks.md T020: "Implement user permission check" (vague)

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Expand T020 description with assumed permissions | Low - but assumptions may be wrong | tasks.md |
| B | Update spec.md with detailed permission model; update plan.md; regenerate tasks.md | High - requires /speckit.plan + /speckit.tasks | spec.md, plan.md, tasks.md |

**Recommendation**: Option B - Clarify requirements first

**Clarification Questions**:
What permissions should users have?
- [ ] A - Role-based (Admin, Member, Viewer)
- [ ] B - Fine-grained (separate CRUD permissions)  
- [ ] C - Owner-based (only creator can manage)
```

### Pattern 4: Missing Requirements Coverage

**Symptom**: Requirement from spec.md has no corresponding task in tasks.md

**Detection**:
- User story or requirement not mapped to any task
- Feature in spec.md doesn't appear in tasks.md phases

**Solution flow**:
1. Show uncovered requirement
2. Propose: Option A (add tasks to tasks.md for this requirement), Option B (remove/defer requirement in spec.md)
3. If Option A: Ask which phase tasks should go in
4. Apply tasks

**Example**:

```
## Refinement 3: Missing Requirement Coverage

**Root Cause**: spec.md requirement not mapped to tasks

**Current State**:
- spec.md User Story 3: "Users can export projects as CSV"
- No corresponding tasks in tasks.md

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Add export functionality tasks to User Story 3 phase in tasks.md | Low - no upstream changes | tasks.md |
| B | Remove export feature from spec.md or defer to Phase 2 | Medium - reduces scope, but requires /speckit.tasks rerun | spec.md, tasks.md |

**Recommendation**: Option A - Add tasks to support the requirement
```

### Pattern 5: Phase Organization Issue

**Symptom**: Tasks in wrong phase, or phase structure doesn't align with dependencies

**Detection**:
- Setup tasks after foundational tasks
- User story tasks in wrong order
- Missing setup/foundational phase entirely

**Solution flow**:
1. Show phase structure and issue
2. Explain why phase ordering matters
3. Propose reorganization
4. Apply changes to tasks.md

**Example**:

```
## Refinement 4: Phase Organization Issue

**Root Cause**: tasks.md - Incorrect phase sequencing

**Current State**:
- Phase 1: Setup (3 tasks)
- Phase 2: User Story 2 (5 tasks)
- Phase 3: Foundational - Database setup (should be Phase 2!)
- Phase 4: User Story 1 (3 tasks)

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Reorder phases: Setup → Foundational → User Stories by priority | Low - task list reorganization | tasks.md |
| B | Review plan.md dependencies; verify phase order aligns with architecture | Medium - may require regeneration | plan.md, tasks.md |

**Recommendation**: Option A - Fix the ordering immediately
```

## Integration with Other Commands

### Workflow Position

```
/speckit.specify 
    ↓
/speckit.plan 
    ↓
/speckit.tasks 
    ↓
/speckit.analyze (optional - identify issues)
    ↓
/speckit.refine (NEW - fix identified issues)
    ↓
/speckit.implement (execute refined tasks)
```

### Cross-Command Guidance

- **After `/speckit.analyze`**: Use `/speckit.refine` to fix identified CRITICAL/HIGH issues
- **After `/speckit.refine` modifies plan.md**: User must run `/speckit.tasks` to regenerate tasks
- **After `/speckit.refine` modifies spec.md**: User must run `/speckit.plan` then `/speckit.tasks`
- **Before `/speckit.implement`**: `/speckit.refine` is optional but recommended if issues found

## Examples

### Example 1: Fixing Task Order

```
User Input:
/speckit.refine T015 depends on T020 but T015 is listed first

AI Output:
## Refinement 1: Task Dependency Order

**Root Cause**: tasks.md

**Current State**: 
- T015 Implement user profile API  
- T020 Create User model

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Reorder: Move T020 before T015 | Low - no upstream changes | tasks.md |
| B | Update plan.md architecture; regenerate tasks.md | Medium - requires /speckit.tasks | plan.md, tasks.md |

**Recommendation**: Option A

User: A

AI continues:
✓ Updated tasks.md
  - Moved T020 (Create User model) before T015
  - Updated dependency markers
  - Verified no new conflicts
```

### Example 2: Technology Stack Inconsistency

```
User Input:
/speckit.refine tasks.md mentions Redis but plan.md doesn't have Redis in tech stack

AI Output:
## Refinement 1: Technology Stack Inconsistency

**Root Cause**: plan.md - Technical Context missing Redis

**Current State**:
- plan.md Storage: "In-memory cache with periodic snapshots"
- tasks.md T020: "Setup Redis cluster"

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Update T020 to use in-memory cache pattern | Low - matches plan | tasks.md |
| B | Update plan.md Storage to include Redis; regenerate tasks.md | Medium - changes architecture | plan.md, tasks.md |

**Recommendation**: Option B - Fix architecture first

User: B

AI continues:
✓ Updated plan.md
  - Changed Storage from "In-memory cache" to "Redis cluster with persistence"
  - Updated Complexity Tracking

⚠️ Action Required:
Please run `/speckit.tasks` to regenerate tasks.md with updated architecture
```

### Example 3: Clarifying Vague Requirements

```
User Input:
/speckit.refine T020 "Implement user permission check" is too vague

AI Output:
## Refinement 1: Ambiguous Task Description

**Root Cause**: spec.md - User story lacks specific permission model

**Current State**:
- spec.md User Story 2: "Users can manage projects"
- No specific permission requirements defined
- tasks.md T020: "Implement user permission check"

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Expand T020 with example permissions | Low - assumes permission model | tasks.md |
| B | Define permission model in spec.md; regenerate plan.md and tasks.md | High - requires /speckit.plan + /speckit.tasks | spec.md, plan.md, tasks.md |

**Recommendation**: Option B - Clarify requirements first

**Clarification Questions**:
What permission model should users have?

| Option | Model |
|--------|-------|
| A | Role-based: Admin, Member, Viewer |
| B | Fine-grained: Separate CRUD permissions per resource |
| C | Owner-based: Only project creator can modify |

User: A

AI continues:
✓ Updated spec.md
  - Added "Permission Model" section to User Story 2
  - Defined three roles with specific capabilities

⚠️ Action Required:
1. Run `/speckit.plan` to update technical architecture
2. Run `/speckit.tasks` to regenerate tasks with permission-related subtasks
```

### Example 4: Missing Requirement Coverage

```
User Input:
/speckit.refine spec.md mentions "export as PDF" but there are no tasks for it

AI Output:
## Refinement 1: Missing Requirement Coverage

**Root Cause**: Requirement in spec.md not yet mapped to tasks

**Current State**:
- spec.md User Story 3: "Users can export projects as PDF"
- No corresponding tasks in tasks.md

**Proposed Solutions**:

| Option | Changes Required | Impact | Files Modified |
|--------|------------------|--------|----------------|
| A | Add export tasks to User Story 3 phase | Low - adds 3-4 tasks | tasks.md |
| B | Mark as deferred feature; remove from spec.md Phase 1 | Medium - reduces MVP scope | spec.md, tasks.md |

**Recommendation**: Option A - Add tasks to implement the feature

User: A

AI continues:
✓ Updated tasks.md
  - Added T018 [P] [US3] Setup PDF library in requirements.txt
  - Added T019 [US3] Create PDF export service in src/services/pdf_exporter.py
  - Added T020 [US3] Add export endpoint in src/routes/projects.py
  - Added T021 [US3] Test PDF export with sample projects

Phase 3 (User Story 3) now has 7 total tasks
```

## Key Principles

### Spec-Driven Refinement

/speckit.refine embodies the core principle: when users find problems, trace them to their root cause. Don't just fix symptoms—fix the source document.

### Cascading Consistency

- Modifications to **spec.md** require regeneration of **plan.md** and **tasks.md**
- Modifications to **plan.md** require regeneration of **tasks.md**
- Modifications to **tasks.md** only affect that file

This maintains the integrity of the document dependency chain:

```
spec.md → plan.md → tasks.md → implementation
```

### One Issue at a Time

Present a single refinement opportunity, wait for user decision, apply change, then offer the next. This prevents cognitive overload and maintains clear decision history.

### User in Control

Every modification requires explicit user confirmation. The refinement session remains conversational and transparent.

## Context

{ARGS}

