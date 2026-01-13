`AWS Identity and Access Management (AWS IAM)` provides fine-grained access control across all of AWS. With IAM, you can control access to services and resources under specific conditions. Use IAM policies to manage permissions for your workforce and systems to ensure least privilege. IAM is offered at no additional charge. For more information, see [What is IAM?](https://docs.aws.amazon.com/IAM/latest/UserGuide/introduction.html). [IAM roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles.html) provide a way to access AWS by relying on temporary security credentials. Each role has a set of permissions for making AWS service requests, and a role is not associated with a specific user or group. Instead, trusted entities such as identity providers or AWS services assume roles. [IAM policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html) define permissions for the entities you attach them to. For example, to grant access to an IAM role, attach a policy to the role. The permissions defined in the policy determine whether requests are allowed or denied. You also can attach policies to some resources, such as Amazon S3 buckets, to grant direct, cross-account access. You can also attach policies to an AWS organization or organizational unit to restrict access across multiple accounts.

---

#### The Goal of the Task

The goal of this task is to configure role chaining using two roles, allowing one dedicated role to assume another role with read-only access.

---

#### Task Resources

Region-specific resources are created in the `${aws_region}` region. For more details about regional services, see [AWS Services by Region](https://aws.amazon.com/about-aws/global-infrastructure/regional-product-services/).

The following roles have been created for you:

- **Assume Role `${assume_role}`**: This role should be assumed by any user in your AWS account.
- **Read-Only Role `${readonly_role}`**: This role should be assumed only by the `${assume_role}` role.

---

#### Task Flow

Your task is to:

1. Configure proper permissions for the `${assume_role}` role, allowing it to assume the `${readonly_role}` role. Do not grant full administrator access!
2. Grant full read-only access for the `${readonly_role}` role. Please use an existing AWS policy; do not create your own.
3. Configure the correct trust policy for the `${readonly_role}` role to allow it to be assumed by the `${assume_role}` role.

One "move" is the _creation_, _updating_, or _deletion_ of an AWS resource. Some verification steps may pass without any action, but to complete the task, you must ensure that all the steps are passed.

---

#### Verification

To make sure everything is set up correctly, use the AWS policy simulator for the roles and check that:

- The `${assume_role}` role can assume other roles.
- The `${readonly_role}` role can perform read-only actions and is not allowed to perform write actions.

**Optionally:** Instead of using the AWS policy simulator, you can assume the `${assume_role}` role and then assume the `${readonly_role}` role with this role. Next, try to execute any command that requires read-only access; it should be successful. Then, try to execute a command that requires write access; it should return an error message.