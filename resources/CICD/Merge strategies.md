---
title: "[[Merge strategies]]"
category: "[[Git workflows]]"
moc: "[[CI/CD discipline]]"
moc_stage: "Plan"
moc_verb: "justify"
tags: ["#topic", "#git", "#merge", "#workflow"]
audience: ["developer", "devops-engineer", "team-lead"]
previous: "[[CI/CD toolchain]]"
next: "[[CodeGuru review]]"
importance: "3"
urgency: "3"
complexity: "3"
priority: 2.5
status: "open"
phase: "draft"
version: 0.1
last_review: "2025-10-01"
created_date: "2025-10-01"
created_time: "17:46"
---
#### The Hook (Self-awareness)

summary:: How you merge your code is a reflection of your team's philosophy. It's a choice that impacts the clarity of your project's history, the ease of your code reviews, and the simplicity of your release process. Do you prefer a clean, linear story (fast-forward or squash), or a detailed, historically accurate novel with all its subplots (three-way merge)? Understanding the trade-offs between these strategies is key to maintaining a healthy and understandable codebase.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: A software development team is struggling with a messy and confusing Git history in their main branch. It's filled with small, trivial commits ("fix typo," "oops") and complex merge bubbles, making it difficult to understand what changed and when. This complicates code archaeology and makes generating release notes a painful manual process. The goal is to establish a clear and consistent merge strategy for the team.

context:: The primary objective is to create a clean, meaningful, and auditable Git history. The priorities are traceability, review efficiency, and ease of generating changelogs. A key roadblock is the differing opinions and habits of developers regarding their Git workflow. The solution involves a team discussion to evaluate and agree upon a single merge strategy for their pull requests.

Workflow Steps:

  - step-description:: The team first evaluates the **Three-Way Merge** (also known as a non-fast-forward merge). This is the default behavior in Git. It creates a new "merge commit" that ties the histories of the feature branch and the main branch together. This preserves the exact history of the feature branch, including all its individual commits.
  - step-traceability:: The strategic advantage of this approach is maximum traceability. You can easily see the full context of how a feature was developed, commit by commit. The disadvantage is that it can lead to a cluttered and non-linear history, often called "merge bubbles."
  - step-result:: The team decides this strategy is too noisy for their main branch, as the individual development steps are less important than the completed feature.

  - step-description:: Next, the team considers the **Squash and Merge** strategy. Before merging, this strategy combines all the commits from the feature branch into a single, new commit on the main branch. The original commits from the feature branch are discarded.
  - step-traceability:: The challenge is to craft a good commit message for the squashed commit. The advantage is a perfectly linear and clean history on the main branch. Each commit represents a complete, self-contained feature or fix. This makes it incredibly easy to read the project's history and generate release notes.
  - step-result:: The team likes the cleanliness of this approach. They decide it's a great fit for their workflow, as it makes the main branch history a high-level summary of the project's evolution.

  - step-description:: Finally, the team looks at the **Rebase and Fast-Forward Merge** strategy. This involves `rebasing` the feature branch on top of the latest changes from the main branch, which replays the feature branch's commits one by one. The main branch can then be "fast-forwarded" to include these new commits, without a merge commit.
  - step-traceability:: The dilemma is the trade-off between a clean history and the risk of re-writing history. Rebasing creates a perfectly linear history like squash, but it preserves the individual (and hopefully well-crafted) commits of the feature branch. However, force-pushing a rebased branch can be confusing and dangerous if multiple people are working on it.
  - step-result:: The team decides that while rebasing is a powerful tool for individual developers to clean up their work, enforcing it as a team-wide merge strategy is too complex and risky for their current workflow. They decide to adopt the **Squash and Merge** strategy for all pull requests.

---
#### The Resolution (Strategic Retention)

insight:: Your `main` branch history should tell a story. The merge strategy you choose determines the narrative style of that story.
lesson:: There is no single "best" merge strategy. The right choice depends on your team's goals for history readability, traceability, and workflow complexity.
results:: The team adopted the Squash and Merge strategy. Their main branch history is now clean and easy to read. Generating release notes is now a simple matter of reviewing the commit log since the last release.
thought:: Now that we have a clean commit history, how can we enforce a commit message standard (like Conventional Commits) to make our history even more machine-readable and to automate the generation of changelogs?

---
#### The Toolkit (Knowledge Application)

element:: [[Three-Way Merge]] - Creates a new merge commit, preserving the history of both branches. The history becomes a graph.
element:: [[Squash and Merge]] - Combines all commits from a feature branch into a single commit on the main branch. Results in a clean, linear history.
element:: [[Rebase and Merge]] - Re-writes the feature branch's history on top of the main branch, resulting in a linear history that preserves the feature branch's individual commits. Can be complex to manage.
element:: [[Conventional Commits]] - A specification for adding human and machine-readable meaning to commit messages. It provides a simple set of rules for creating an explicit commit history, which makes it easier to write automated tools on top of.
best_practice:: As a team, agree on one merge strategy and configure your Git provider (e.g., GitHub, GitLab) to enforce it in the repository settings. This ensures consistency.
best_practice:: When using a squash merge, take the time to write a clean, descriptive commit message for the final squashed commit. This message is what will live on in the main branch's history.
pitfall:: A common mistake with rebasing is to rebase a branch that is being collaborated on by multiple people. This re-writes the history that others have based their work on, leading to complex and frustrating merge conflicts. Only rebase branches that you are working on alone.
pitfall:: Don't use a squash merge if the individual commits within your feature branch are important for historical context or for a detailed code review. In that case, a three-way merge or a rebase might be more appropriate.
