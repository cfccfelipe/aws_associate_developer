---
title: IAM Groups AWS
type: concept
importance: medium
complexity: low
priority: NaN
urgency: medium
category: AWS Identity and Access
status:
  - open
  - close
phase: active
version: 0.1
last_review: 2025-09-08
tags:
  - "#topic"
  - "#iam"
  - "#groups"
  - "#security"
  - "#accesscontrol"
audience:
  - Cloud Security Architect
  - DevOps Engineer
  - Compliance Officer
moc: AWS Permanent Access Control
moc_reason: part_of
moc_strength: core
previous: "[[IAM Users AWS]]"
next: "[[AWS Access Key Management]]"
next_reason: extends
created_date: 2025-09-07
created_time: 07:57
t_element:
  - "**Group Name** – Unique identifier for the group within the account."
  - "**Members** – IAM users assigned to the group."
  - "**Attached Policies** – Managed or inline policies granting permissions to all members."
  - "**Non-Nestable** – Groups cannot contain other groups."
  - "**Multiple Memberships** – A user can belong to multiple groups."
  - "**No Principal Role** – Groups cannot be directly referenced as principals in policies."
t_case_of_use:
  - "**Role-Based Access Control (RBAC)** – Create groups for roles like Admins, Developers, Auditors."
  - "**Departmental Access** – Assign permissions based on department (Finance, HR, Engineering)."
  - "**Project-Based Access** – Temporary groups for project teams."
t_choice:
  - Use groups to manage permissions for multiple users with similar roles.
  - Assign policies to groups instead of individual users.
t_judgment: Limit the number of groups per user to maintain clarity.
t_insight:
  - Groups simplify permission management and reduce errors.
  - Users inherit all permissions from all groups they belong to.
  - Groups are not authentication entities; they only manage permissions.
t_best_practice:
  - Use descriptive group names reflecting their purpose.
  - Regularly review group memberships and attached policies.
  - Combine groups with least privilege principles.
t_pitfall:
  - Overlapping group permissions causing unintended access.
  - Attaching overly broad policies to groups.
  - Not removing users from groups when roles change.
t_results:
  - Consistent, scalable permission management.
  - Reduced administrative overhead.
  - Improved compliance through structured access control.
t_challenge:
  - Managing group sprawl in large organizations.
  - Keeping group policies aligned with evolving business needs.
  - Auditing effective permissions when users belong to multiple groups.
t_step-name:
  - Create Group
  - Attach Policies
  - Add Users
  - Review and Audit
t_step-description:
  - Define group name and purpose in AWS Console, CLI, or IaC.
  - Assign managed or inline policies to the group.
  - Add IAM users to the group.
  - Periodically review group memberships and policies.
t_step-importance:
  - Establishes logical container for permissions.
  - Grants permissions to all members.
  - Applies group permissions to users.
  - Maintains least privilege.
t_step-result:
  - Group created with no members or policies.
  - Group permissions defined.
  - Users inherit group permissions.
  - Updated, secure group configuration.
t_step-pitfalls:
  - Using vague or generic names.
  - Attaching overly broad policies.
  - Adding users without verifying need.
  - Ignoring unused groups.
t_step-traceability:
  - Linked to IAM creation logs.
  - Linked to policy repository.
  - Linked to group membership logs.
  - Linked to audit reports.
t_step-example:
  - "`aws iam create-group --group-name Developers`"
  - Attach `AmazonS3ReadOnlyAccess` to `Auditors` group.
  - "`aws iam add-user-to-group --group-name Developers --user-name Alice`"
  - Quarterly review of `Admins` group membership.
t_context: IAM Groups AWS are collections of IAM users that allow you to manage permissions for multiple users at once. Groups simplify access control by letting you attach policies to the group instead of to each user individually. They are part of AWS Permanent Access Control because they manage long-term identities and their permissions.
t_summary: An IAM group is a logical container for IAM users. Permissions assigned to a group are inherited by all its members. Groups cannot be nested and cannot be used as principals in resource-based policies. They are a best practice for managing permissions consistently across multiple IAM users, reducing administrative overhead and the risk of inconsistent access.
t_example: A `Developers` group with read/write access to development S3 buckets and EC2 instances in the dev environment.
---

### Context

context:: [[IAM Groups AWS]] are collections of IAM users that allow you to manage permissions for multiple users at once. Groups simplify access control by letting you attach policies to the group instead of to each user individually. They are part of AWS Permanent Access Control because they manage long-term identities and their permissions.

### Summary

summary:: An IAM group is a logical container for IAM users. Permissions assigned to a group are inherited by all its members. Groups cannot be nested and cannot be used as principals in resource-based policies. They are a best practice for managing permissions consistently across multiple IAM users, reducing administrative overhead and the risk of inconsistent access.

### Elements 

- element:: **Group Name** – Unique identifier for the group within the account.
- element:: **Members** – IAM users assigned to the group.
- element:: **Attached Policies** – Managed or inline policies granting permissions to all members.
- element:: **Non-Nestable** – Groups cannot contain other groups.
- element:: **Multiple Memberships** – A user can belong to multiple groups.
- element:: **No Principal Role** – Groups cannot be directly referenced as principals in policies.

### Cases of Use

- case_of_use:: **Role-Based Access Control (RBAC)** – Create groups for roles like Admins, Developers, Auditors.
- case_of_use:: **Departmental Access** – Assign permissions based on department (Finance, HR, Engineering).
- case_of_use:: **Project-Based Access** – Temporary groups for project teams.

example:: A `Developers` group with read/write access to development S3 buckets and EC2 instances in the dev environment.

### Decision-Making

- choice:: Use groups to manage permissions for multiple users with similar roles.
- choice:: Assign policies to groups instead of individual users.
- judgment:: Limit the number of groups per user to maintain clarity.

### Takeaways

- insight:: Groups simplify permission management and reduce errors.
- insight:: Users inherit all permissions from all groups they belong to.
- insight:: Groups are not authentication entities; they only manage permissions.

### Best Practices

- best_practice:: Use descriptive group names reflecting their purpose.
- best_practice:: Regularly review group memberships and attached policies.
- best_practice:: Combine groups with least privilege principles.

### Pitfalls

- pitfall:: Overlapping group permissions causing unintended access.
- pitfall:: Attaching overly broad policies to groups.
- pitfall:: Not removing users from groups when roles change.

### Expected Results

- results:: Consistent, scalable permission management.
- results:: Reduced administrative overhead.
- results:: Improved compliance through structured access control.

### Challenges

- challenge:: Managing group sprawl in large organizations.
- challenge:: Keeping group policies aligned with evolving business needs.
- challenge:: Auditing effective permissions when users belong to multiple groups.

### Steps Workflow

- step-name:: Create Group
  - step-description:: Define group name and purpose in AWS Console, CLI, or IaC.
  - step-importance:: Establishes logical container for permissions.
  - step-result:: Group created with no members or policies.
  - step-pitfalls:: Using vague or generic names.
  - step-traceability:: Linked to IAM creation logs.
  - step-example:: `aws iam create-group --group-name Developers`

- step-name:: Attach Policies
  - step-description:: Assign managed or inline policies to the group.
  - step-importance:: Grants permissions to all members.
  - step-result:: Group permissions defined.
  - step-pitfalls:: Attaching overly broad policies.
  - step-traceability:: Linked to policy repository.
  - step-example:: Attach `AmazonS3ReadOnlyAccess` to `Auditors` group.

- step-name:: Add Users
  - step-description:: Add IAM users to the group.
  - step-importance:: Applies group permissions to users.
  - step-result:: Users inherit group permissions.
  - step-pitfalls:: Adding users without verifying need.
  - step-traceability:: Linked to group membership logs.
  - step-example:: `aws iam add-user-to-group --group-name Developers --user-name Alice`

- step-name:: Review and Audit
  - step-description:: Periodically review group memberships and policies.
  - step-importance:: Maintains least privilege.
  - step-result:: Updated, secure group configuration.
  - step-pitfalls:: Ignoring unused groups.
  - step-traceability:: Linked to audit reports.
  - step-example:: Quarterly review of `Admins` group membership.

### Reference

[AWS IAM Groups Documentation](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_groups.html)  
[LearnAWS – IAM Users vs Groups vs Roles](https://www.learnaws.org/2022/09/27/aws-iam-roles-vs-groups/)

### Glossary

[[IAM Group]]: Collection of IAM users sharing permissions via attached policies.  
[[Managed Policy]]: Reusable policy created and maintained by AWS or the customer.  
[[Inline Policy]]: Policy embedded directly in a single IAM identity.

### Concepts

[[AWS Permanent Access Control]]  
[[IAM Users AWS]]  
[[AWS MFA]]  



title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control

category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
category:: AWS Access Management
moc:: AWS Permanent Access Control
title:: IAM Groups AWS
