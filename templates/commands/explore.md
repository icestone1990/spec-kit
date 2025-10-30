---
description: Explore technical architecture options through interactive discussion before creating the implementation plan.
scripts:
  sh: scripts/bash/check-prerequisites.sh --json --paths-only
  ps: scripts/powershell/check-prerequisites.ps1 -Json -PathsOnly
---

## User Input

```text
$ARGUMENTS
```

You **MUST** consider the user input before proceeding (if not empty).

## Outline

Goal: Facilitate structured exploration of technical architecture decisions through interactive discussion, documenting choices and rationales to guide implementation planning.

Note: This exploration workflow is optional and designed to run AFTER `/speckit.specify` (and optionally `/speckit.clarify`) but BEFORE `/speckit.plan`. It helps teams make informed technical decisions early in the process.

Execution steps:

1. **Setup**: Run `{SCRIPT}` from repo root **once** (combined `--json --paths-only` mode / `-Json -PathsOnly`). Parse minimal JSON payload fields:
   - `FEATURE_DIR`
   - `FEATURE_SPEC`
   - If JSON parsing fails, abort and instruct user to re-run `/speckit.specify` or verify feature branch environment.
   - For single quotes in args like "I'm Groot", use escape syntax: e.g 'I'\''m Groot' (or double-quote if possible: "I'm Groot").

2. **Load feature context**: Read the specification file at FEATURE_SPEC to deeply understand:
   - Functional requirements and user goals
   - Non-functional requirements (performance, scalability, security)
   - Constraints and dependencies
   - Existing technical context (if any)
   - Any clarifications already documented

3. **Identify decision points**: Analyze the specification to extract key technical decisions that need to be made. Common categories include:
   - **Backend framework/language**: Runtime, web framework, API design pattern
   - **Frontend technology**: Framework/library, state management, UI component approach
   - **Database selection**: Type (SQL/NoSQL), specific technology, schema approach
   - **Architecture patterns**: Microservices vs monolith, event-driven, layering
   - **Deployment strategy**: Cloud provider, containerization, CI/CD approach
   - **Third-party integrations**: External services, SDKs, APIs
   - **Security approach**: Authentication, authorization, data protection
   - **Testing strategy**: Unit/integration/e2e frameworks and approaches

   Generate (internally) a prioritized list of decision points based on:
   - Impact on architecture and implementation
   - Risk if decided incorrectly
   - Dependencies on other decisions
   - Explicit requirements from the spec
   - Common pain points for this type of feature

   Select up to 5 most critical decision points that materially affect the implementation plan.

4. **Interactive exploration** (sequential decision-making):
   
   For each decision point (one at a time, maximum 5 total):
   
   a. **Present the decision context**:
      - State the decision to be made clearly
      - Explain why this decision matters for this feature
      - Note any constraints from the specification
   
   b. **Analyze and present options**:
      - Research 2-3 viable options that fit the project context
      - For each option, provide:
        * Brief description
        * Key strengths/advantages
        * Potential drawbacks/limitations
        * Effort/complexity estimate (Low/Medium/High)
        * Fit with the specification requirements
      
      - **Determine your recommended option** based on:
        * Best practices for this type of feature
        * Alignment with spec requirements
        * Long-term maintainability
        * Common industry patterns
        * Risk mitigation
      
      - Present your recommendation prominently:
        ```
        **Recommended:** Option [X] - <clear reasoning in 1-2 sentences>
        ```
      
      - Then display all options in a comparison table:

      | Option | Description | Pros | Cons | Effort |
      |--------|-------------|------|------|--------|
      | A | <description> | <strengths> | <drawbacks> | <Low/Med/High> |
      | B | <description> | <strengths> | <drawbacks> | <Low/Med/High> |
      | C | <description> | <strengths> | <drawbacks> | <Low/Med/High> |
      | Custom | Provide your own alternative | - | - | - |

   c. **Capture the decision**:
      - Ask the user to choose an option: "You can reply with the option letter (e.g., 'A'), accept the recommendation by saying 'yes' or 'recommended', or provide your own custom choice."
      - If user says "yes", "recommended", or "ok", use your recommended option
      - If user provides a letter, use that option
      - If user provides custom text, validate it's reasonable and document it
      - Ask for optional additional rationale: "Would you like to add any specific reasoning for this choice? (or say 'continue' to proceed)"
   
   d. **Record the decision** in working memory:
      - Decision point
      - Selected option with full description
      - User's rationale (if provided) or default reasoning
      - Rejected alternatives
      - Trade-offs acknowledged
   
   e. **Move to next decision point** until:
      - All critical decisions (up to 5) are made, OR
      - User signals completion ("done", "that's enough"), OR
      - Remaining decisions can be deferred to planning phase

5. **Generate exploration.md**: After all decisions are made, create a comprehensive exploration document at `{FEATURE_DIR}/exploration.md` with the following structure:

   ```markdown
   # Technical Exploration: [Feature Name]

   **Created**: [YYYY-MM-DD HH:MM]
   **Feature Specification**: [Link to spec.md]

   ## Executive Summary

   This document captures key technical architecture decisions made during the exploration phase. These decisions will guide the implementation planning process.

   **Total Decisions**: [N]
   **Critical Path Items**: [List any decisions that block others]

   ## Decision Summary

   | # | Decision Point | Selected Option | Impact | Status |
   |---|----------------|-----------------|--------|--------|
   | 1 | [Category] | [Choice] | High/Medium/Low | Decided |
   | 2 | [Category] | [Choice] | High/Medium/Low | Decided |
   | ... | ... | ... | ... | ... |

   ---

   ## Detailed Decisions

   ### Decision 1: [Decision Point Title]

   **Category**: [Backend/Frontend/Database/Architecture/Deployment/Integration/Security/Testing]
   **Priority**: [High/Medium/Low]
   **Date Decided**: [YYYY-MM-DD]

   #### Context
   [Why this decision needed to be made, what problem it solves, relevant spec requirements]

   #### Options Considered

   **Option A: [Name]**
   - **Description**: [What it is]
   - **Pros**: [Advantages]
   - **Cons**: [Disadvantages]
   - **Effort**: [Low/Medium/High]

   **Option B: [Name]**
   - **Description**: [What it is]
   - **Pros**: [Advantages]
   - **Cons**: [Disadvantages]
   - **Effort**: [Low/Medium/High]

   [Additional options if applicable...]

   #### Selected Option

   **Choice**: Option [X] - [Name]

   **Rationale**: [Why this option was chosen - include user's reasoning if provided, otherwise use recommendation reasoning]

   **Trade-offs Accepted**: [What we're giving up or risks we're accepting]

   **Alternatives Rejected**: [Why other options weren't chosen]

   #### Implementation Implications

   - [Impact on architecture]
   - [Key dependencies this introduces]
   - [Required skills or learning curve]
   - [Integration points with other decisions]

   ---

   [Repeat for each decision...]

   ---

   ## Risk Assessment

   ### Technical Risks
   - [Risk 1]: [Mitigation strategy]
   - [Risk 2]: [Mitigation strategy]

   ### Dependencies
   - [External dependency 1]: [Impact if unavailable]
   - [External dependency 2]: [Impact if unavailable]

   ### Assumptions
   - [Assumption 1]: [Validation approach]
   - [Assumption 2]: [Validation approach]

   ## Next Steps

   1. Review this exploration document with stakeholders if needed
   2. Run `/speckit.plan` to create detailed implementation plan (this command will automatically load and incorporate these decisions as constraints)
   3. Validate decisions during Phase 0 research if any uncertainties remain

   ## Metadata

   - **Total Exploration Time**: [Approximate]
   - **Decisions Made**: [N]
   - **Deferred to Planning**: [List any decisions explicitly deferred]
   - **Blocked Items**: [Any decisions that need external input]
   ```

6. **Report completion**:
   - Display the path to the generated exploration.md file
   - Provide a summary of decisions made:
     ```
     ✓ Exploration complete!
     
     📁 Output: {FEATURE_DIR}/exploration.md
     
     📊 Summary:
     - [N] technical decisions documented
     - [N] alternatives evaluated
     - [N] risks identified
     
     🎯 Key Decisions:
     1. [Decision 1 summary]
     2. [Decision 2 summary]
     ...
     
     ➡️  Next: Run `/speckit.plan` to create implementation plan
         (The plan command will automatically use these decisions as constraints)
     ```

## Guidelines

- **Stay focused**: Only explore decisions that materially impact implementation
- **Be pragmatic**: Present realistic options suitable for the project context
- **Document thoroughly**: Capture not just what was decided, but why
- **Consider dependencies**: Note when decisions affect each other
- **Balance depth and speed**: 5 decisions maximum keeps exploration focused
- **Enable planning**: The output should make `/speckit.plan` more efficient and aligned
- **Respect constraints**: Honor any technical constraints already in the specification
- **Validate feasibility**: Ensure recommended options are actually viable for the use case

## Anti-patterns to Avoid

- Asking about implementation details better suited for planning phase
- Presenting options that contradict explicit spec requirements
- Getting lost in bikeshedding (cosmetic/trivial choices)
- Making decisions without explaining trade-offs
- Overwhelming with too many options (stick to 2-3 per decision)
- Forgetting to document the "why" behind choices

## Integration with Other Commands

- **Input from**: `/speckit.specify`, `/speckit.clarify` (optional)
- **Output to**: `/speckit.plan` (which will read exploration.md automatically)
- **Position in workflow**: Optional step between clarify and plan
- **Can be skipped**: If decisions are straightforward or already documented in spec
- **Can be re-run**: To revise decisions before planning if needed

