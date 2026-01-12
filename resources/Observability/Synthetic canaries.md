---
title: "[[Synthetic canaries]]"
category: "[[Monitoring]]"
moc: "[[Observability & events]]"
moc_stage: Operate
moc_verb: validate
tags:
  - "#topic"
  - "#synthetics"
  - "#canary"
  - "#monitoring"
audience:
  - sre
  - qa-engineer
  - devops-engineer
previous: "[[AppSpec hooks]]"
next: "[[Approvals & transitions]]"
importance: "4"
urgency: "3"
complexity: "2"
priority: 2.7
status: open
phase: draft
version: 0.1
last_review: 2025-10-01
created_date: 2025-10-01
created_time: 17:46
t_step-description:
  - The team decides to create their first canary. They navigate to the CloudWatch Synthetics console and use the "Heartbeat Blueprint." This simple blueprint creates a canary that just loads a single URL and checks for a 200 OK response. They configure it to check their application's homepage every 5 minutes.
  - Next, the team wants to create a more complex canary to test the checkout process. They use the "GUI Webdriver Script" blueprint, which provides a boilerplate Node.js script using the Puppeteer library. The script navigates to a product page, clicks the "Add to Cart" button, proceeds to checkout, and verifies that the final confirmation page is displayed.
  - The canary is configured to run every 15 minutes. Every time it runs, it automatically publishes a rich set of metrics to CloudWatch, such as `SuccessPercent` and `Duration`. It also creates detailed logs, error messages, and screenshots for each run.
  - The team creates a CloudWatch Alarm that is triggered if the `SuccessPercent` of the checkout canary drops below 100% for two consecutive runs. The alarm is configured to send a high-priority alert to the on-call engineer's PagerDuty.
t_step-traceability:
  - "The strategic decision is to start simple. A heartbeat canary provides a basic but valuable signal: is the site up or down? This provides an immediate baseline of availability monitoring."
  - The challenge is scripting a complex, multi-step user journey. Puppeteer is a powerful but complex tool. The Synthetics blueprints provide a starting point, and the built-in script editor allows the team to develop and test their script directly in the console, complete with screenshots at each step to help with debugging.
  - The system must provide rich diagnostic data. When a canary run fails, the team doesn't just get a "failed" status. They get a HAR file to analyze network requests, detailed logs, and, most importantly, a screenshot of the page at the moment of failure. This makes troubleshooting incredibly fast and intuitive.
  - The system must provide immediate notification of user-facing issues. By setting an alarm on the canary's success metric, the team ensures that they are paged the moment a critical user journey is broken, allowing them to respond before a significant number of real users are affected.
t_step-result:
  - A simple canary is created that continuously monitors the basic availability of the application homepage.
  - A sophisticated canary is created that simulates a real user completing a purchase, providing deep functional validation.
  - The canary provides not just a pass/fail signal, but a wealth of diagnostic artifacts for every execution.
  - An automated, proactive alerting system is in place for the application's most critical business transaction, providing a powerful safety net for the user experience.
t_summary: How do you know your application is working when no one is using it? You can't wait for a customer to call to find out your login page is broken. CloudWatch Synthetics Canaries are your 24/7 robot users, constantly probing your application, simulating real user journeys, and alerting you the moment something goes wrong. They are the proactive guardians of your user experience, finding problems before your customers do.
t_case_of_use: An e-commerce company wants to ensure its critical user journeys—such as searching for a product, adding it to the cart, and completing a checkout—are always working in their production environment. They have monitoring and alarms, but these only tell them if a server is down, not if a subtle bug is preventing users from completing a purchase. The goal is to create an automated system that continuously validates the end-to-end user experience.
t_context: The primary objective is to proactively monitor the health and functionality of critical user workflows from an outside-in perspective. The priorities are early detection of user-facing issues, validation of business transactions, and reducing the reliance on real user traffic for monitoring. A key roadblock is the complexity of scripting and running these synthetic tests. The solution is to use CloudWatch Synthetics to create and manage canaries.
t_insight: Synthetic monitoring shifts you from a reactive posture (waiting for errors) to a proactive one (simulating user behavior to find errors).
t_lesson: Your canaries are living documentation of your application's most important user journeys. Keep their scripts version-controlled in a Git repository alongside your application code.
t_results: The company is now able to detect and fix user-facing issues, like a broken checkout button, before any customers are impacted. This has increased customer trust and protected revenue.
t_thought: We are using canaries to validate our production environment. How can we integrate these same canary scripts into our CI/CD pipeline to run against our staging environment *before* a deployment, effectively creating a synthetic quality gate?
t_element:
  - "[[CloudWatch Synthetics]] - A service that allows you to create configurable scripts (canaries) that run on a schedule to monitor your endpoints and APIs from the outside-in."
  - "[[Canary]] - A script that navigates your application, collects data, and reports on its health and performance. Canaries can be simple heartbeat monitors or complex, multi-step GUI workflows."
  - "[[Puppeteer]] - A Node.js library which provides a high-level API to control headless Chrome or Chromium. It is the engine behind GUI-based canaries."
  - "[[Blueprints]] - Pre-built templates for creating canaries, such as the Heartbeat Monitor, API Canary, and GUI Webdriver Script, which provide a starting point for your own scripts."
t_best_practice:
  - Don't just monitor your homepage. Create canaries for the 3-5 most critical business transactions in your application (e.g., login, search, checkout). These are the journeys that have the most impact on your users and your business.
  - Run your canaries from multiple geographic locations. A website might be fast in `us-east-1` but slow for users in `ap-southeast-2`. CloudWatch Synthetics makes it easy to run the same canary from different AWS regions.
t_pitfall:
  - A common mistake is creating canaries that are brittle and fail on minor UI changes. Use stable selectors (like `data-testid` attributes) in your canary scripts instead of relying on fragile CSS classes or XPath expressions.
  - Be careful with canaries that modify state. A canary that creates a new user on every run can pollute your database. Design your canaries to be read-only if possible, or have a strategy for cleaning up the data they create.
---
#### The Hook (Self-awareness)

summary:: How do you know your application is working when no one is using it? You can't wait for a customer to call to find out your login page is broken. CloudWatch Synthetics Canaries are your 24/7 robot users, constantly probing your application, simulating real user journeys, and alerting you the moment something goes wrong. They are the proactive guardians of your user experience, finding problems before your customers do.

---
#### The Core Story (Structured-critical Thinking)

case_of_use:: An e-commerce company wants to ensure its critical user journeys—such as searching for a product, adding it to the cart, and completing a checkout—are always working in their production environment. They have monitoring and alarms, but these only tell them if a server is down, not if a subtle bug is preventing users from completing a purchase. The goal is to create an automated system that continuously validates the end-to-end user experience.

context:: The primary objective is to proactively monitor the health and functionality of critical user workflows from an outside-in perspective. The priorities are early detection of user-facing issues, validation of business transactions, and reducing the reliance on real user traffic for monitoring. A key roadblock is the complexity of scripting and running these synthetic tests. The solution is to use CloudWatch Synthetics to create and manage canaries.

Workflow Steps:

  - step-description:: The team decides to create their first canary. They navigate to the CloudWatch Synthetics console and use the "Heartbeat Blueprint." This simple blueprint creates a canary that just loads a single URL and checks for a 200 OK response. They configure it to check their application's homepage every 5 minutes.
  - step-traceability:: The strategic decision is to start simple. A heartbeat canary provides a basic but valuable signal: is the site up or down? This provides an immediate baseline of availability monitoring.
  - step-result:: A simple canary is created that continuously monitors the basic availability of the application homepage.

  - step-description:: Next, the team wants to create a more complex canary to test the checkout process. They use the "GUI Webdriver Script" blueprint, which provides a boilerplate Node.js script using the Puppeteer library. The script navigates to a product page, clicks the "Add to Cart" button, proceeds to checkout, and verifies that the final confirmation page is displayed.
  - step-traceability:: The challenge is scripting a complex, multi-step user journey. Puppeteer is a powerful but complex tool. The Synthetics blueprints provide a starting point, and the built-in script editor allows the team to develop and test their script directly in the console, complete with screenshots at each step to help with debugging.
  - step-result:: A sophisticated canary is created that simulates a real user completing a purchase, providing deep functional validation.

  - step-description:: The canary is configured to run every 15 minutes. Every time it runs, it automatically publishes a rich set of metrics to CloudWatch, such as `SuccessPercent` and `Duration`. It also creates detailed logs, error messages, and screenshots for each run.
  - step-traceability:: The system must provide rich diagnostic data. When a canary run fails, the team doesn't just get a "failed" status. They get a HAR file to analyze network requests, detailed logs, and, most importantly, a screenshot of the page at the moment of failure. This makes troubleshooting incredibly fast and intuitive.
  - step-result:: The canary provides not just a pass/fail signal, but a wealth of diagnostic artifacts for every execution.

  - step-description:: The team creates a CloudWatch Alarm that is triggered if the `SuccessPercent` of the checkout canary drops below 100% for two consecutive runs. The alarm is configured to send a high-priority alert to the on-call engineer's PagerDuty.
  - step-traceability:: The system must provide immediate notification of user-facing issues. By setting an alarm on the canary's success metric, the team ensures that they are paged the moment a critical user journey is broken, allowing them to respond before a significant number of real users are affected.
  - step-result:: An automated, proactive alerting system is in place for the application's most critical business transaction, providing a powerful safety net for the user experience.

---
#### The Resolution (Strategic Retention)

insight:: Synthetic monitoring shifts you from a reactive posture (waiting for errors) to a proactive one (simulating user behavior to find errors).
lesson:: Your canaries are living documentation of your application's most important user journeys. Keep their scripts version-controlled in a Git repository alongside your application code.
results:: The company is now able to detect and fix user-facing issues, like a broken checkout button, before any customers are impacted. This has increased customer trust and protected revenue.
thought:: We are using canaries to validate our production environment. How can we integrate these same canary scripts into our CI/CD pipeline to run against our staging environment *before* a deployment, effectively creating a synthetic quality gate?

---
#### The Toolkit (Knowledge Application)

element:: [[CloudWatch Synthetics]] - A service that allows you to create configurable scripts (canaries) that run on a schedule to monitor your endpoints and APIs from the outside-in.
element:: [[Canary]] - A script that navigates your application, collects data, and reports on its health and performance. Canaries can be simple heartbeat monitors or complex, multi-step GUI workflows.
element:: [[Puppeteer]] - A Node.js library which provides a high-level API to control headless Chrome or Chromium. It is the engine behind GUI-based canaries.
element:: [[Blueprints]] - Pre-built templates for creating canaries, such as the Heartbeat Monitor, API Canary, and GUI Webdriver Script, which provide a starting point for your own scripts.
best_practice:: Don't just monitor your homepage. Create canaries for the 3-5 most critical business transactions in your application (e.g., login, search, checkout). These are the journeys that have the most impact on your users and your business.
best_practice:: Run your canaries from multiple geographic locations. A website might be fast in `us-east-1` but slow for users in `ap-southeast-2`. CloudWatch Synthetics makes it easy to run the same canary from different AWS regions.
pitfall:: A common mistake is creating canaries that are brittle and fail on minor UI changes. Use stable selectors (like `data-testid` attributes) in your canary scripts instead of relying on fragile CSS classes or XPath expressions.
pitfall:: Be careful with canaries that modify state. A canary that creates a new user on every run can pollute your database. Design your canaries to be read-only if possible, or have a strategy for cleaning up the data they create.
