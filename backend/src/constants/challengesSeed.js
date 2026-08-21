const challengesSeed = [
  {
    careerName: 'Data Scientist',
    title: 'Customer Churn Diagnostic & Feature Strategy',
    description: 'Analyze an e-commerce subscription dataset where churn spiked by 14% last quarter. Identify the root statistical driver and propose ML features.',
    scenario: `Scenario Context:
You are the Lead Data Scientist at a subscription SaaS platform with 500,000 active users. Over the last 90 days, monthly churn jumped from 2.1% to 3.8%.
The analytics warehouse reveals:
- Feature usage for core workflow decreased by 28% after the latest UI update.
- Users who submitted >2 customer support tickets within 14 days had an 82% churn probability.
- Annual plan users showed a 0.8% churn rate, while monthly plan users showed 7.2%.

Your Mission:
1. Identify the top 3 predictive feature signals for an early-warning churn model.
2. Outline how you would handle class imbalance (96% retained vs 4% churned).
3. Recommend two high-impact data-driven retention interventions for the product team.`,
    type: 'analysis',
    difficulty: 'Intermediate',
    estimatedMinutes: 20,
    starterCode: '',
    promptQuestions: [
      'What are the 3 strongest predictive feature signals from this dataset?',
      'How would you address dataset class imbalance (e.g. SMOTE, focal loss, class weights)?',
      'What concrete product retention actions should be triggered when user churn risk exceeds 70%?'
    ],
    evaluationCriteria: {
      problemSolvingWeight: 0.35,
      technicalWeight: 0.30,
      reasoningWeight: 0.20,
      communicationWeight: 0.15
    }
  },
  {
    careerName: 'Software Engineer',
    title: 'Debugging High-Concurrency Race Condition',
    description: 'Diagnose and fix an asynchronous race condition in a high-traffic inventory checkout endpoint where double-spending occurred.',
    scenario: `Scenario Context:
During a flash sale with 10,000 requests/second, multiple users were able to purchase the final inventory item simultaneously, resulting in negative stock (-4 items).

Flawed Code Sample:
\`\`\`javascript
async function purchaseItem(userId, itemId) {
  const item = await db.collection('products').findOne({ _id: itemId });
  if (item.stock > 0) {
    await sleep(50); // Simulate payment gateway call
    await db.collection('products').updateOne(
      { _id: itemId },
      { $set: { stock: item.stock - 1 } }
    );
    return { success: true };
  }
  return { success: false, message: 'Out of stock' };
}
\`\`\`

Your Mission:
1. Explain precisely why the race condition occurs under concurrent load.
2. Provide a thread-safe / atomic solution (e.g., MongoDB atomic conditional update or distributed Redis lock).
3. Explain how to test this fix with automated stress tests.`,
    type: 'code',
    difficulty: 'Intermediate',
    estimatedMinutes: 20,
    starterCode: `// Refactor the function below to be 100% atomic and race-condition free:
async function purchaseItemAtomic(userId, itemId) {
  // Your solution here
}`,
    promptQuestions: [
      'What causes the race condition between the read and update steps?',
      'Write the atomic database query / lock pattern that guarantees no overselling.',
      'How would you verify this under a 5,000 req/sec k6 or Artillery load test?'
    ],
    evaluationCriteria: {
      problemSolvingWeight: 0.35,
      technicalWeight: 0.40,
      reasoningWeight: 0.15,
      communicationWeight: 0.10
    }
  },
  {
    careerName: 'UI/UX Designer',
    title: 'Mobile Checkout Flow Usability Overhaul',
    description: 'Audit a 4-step mobile checkout screen with a 68% cart abandonment rate and design a high-conversion 1-screen checkout experience.',
    scenario: `Scenario Context:
User telemetry on an e-commerce mobile app shows:
- 68% of users abandon the checkout flow at Step 3 (Shipping & Payment entry).
- User session recordings show users repeatedly tapping disabled buttons, getting confused by hidden fees added at the final step, and struggling with small text inputs on mobile keyboards.

Your Mission:
1. Identify 3 critical WCAG / Nielsen Norman usability heuristics violated in this flow.
2. Structure an optimized frictionless checkout flow (e.g. Apple Pay / Google Pay 1-tap, progressive disclosure, upfront transparent pricing).
3. Describe the layout, micro-interactions, and visual feedback that will reduce cognitive load.`,
    type: 'structured',
    difficulty: 'Intermediate',
    estimatedMinutes: 15,
    starterCode: '',
    promptQuestions: [
      'What are the 3 major heuristic violations causing user dropoff?',
      'Outline your proposed step-by-step layout structure for mobile checkout.',
      'How will you measure and validate success after shipping the redesign?'
    ],
    evaluationCriteria: {
      problemSolvingWeight: 0.30,
      technicalWeight: 0.20,
      reasoningWeight: 0.25,
      communicationWeight: 0.25
    }
  },
  {
    careerName: 'Cybersecurity Analyst',
    title: 'Incident Response: Investigating Malicious Access Logs',
    description: 'Inspect an enterprise Apache/Nginx web server access log for indicators of compromise (IoC), SQL injection attempts, and unauthorized data exfiltration.',
    scenario: `Scenario Context:
At 02:14 UTC, security alarms fired for anomalous outbound traffic from the web cluster.
Log Excerpt:
\`\`\`text
198.51.100.45 - - [21/Aug/2026:02:12:04 +0000] "GET /api/users?id=1%27%20UNION%20SELECT%20null,username,password_hash%20FROM%20admin-- HTTP/1.1" 200 4821 "Mozilla/5.0"
198.51.100.45 - - [21/Aug/2026:02:13:22 +0000] "POST /api/upload HTTP/1.1" 200 312 "Mozilla/5.0" (payload: shell.php)
198.51.100.45 - - [21/Aug/2026:02:14:01 +0000] "GET /uploads/shell.php?cmd=cat%20/etc/shadow HTTP/1.1" 200 8920
\`\`\`

Your Mission:
1. Identify the specific attack vectors used by the adversary across the 3 log lines.
2. Outline immediate containment steps (firewall, credentials, process isolation).
3. Recommend long-term preventative hardening measures for the application stack.`,
    type: 'analysis',
    difficulty: 'Intermediate',
    estimatedMinutes: 20,
    starterCode: '',
    promptQuestions: [
      'What 3 distinct attack techniques are present in the access logs?',
      'What emergency containment actions should the SOC engineer execute immediately in minute 1-15?',
      'What architectural controls (WAF, parameterized queries, upload restrictions) prevent recurrence?'
    ],
    evaluationCriteria: {
      problemSolvingWeight: 0.35,
      technicalWeight: 0.35,
      reasoningWeight: 0.15,
      communicationWeight: 0.15
    }
  },
  {
    careerName: 'Product Manager',
    title: 'Feature Prioritization Matrix for B2B SaaS Retention',
    description: 'Apply RICE prioritization framework to 4 competing engineering initiatives with limited 2-sprint engineering capacity.',
    scenario: `Scenario Context:
You have a team of 4 engineers for a 4-week development cycle. Enterprise churn is threatening quarterly renewal targets.
Competing Initiatives:
A. One-Click Slack Integration (Requested by 40% of trial users).
B. Multi-Tenant Role-Based Access Control (RBAC) (Required by 3 Fortune 500 prospects worth $450k ARR).
C. Complete App UI Dark Mode (Popular on user feedback forum).
D. Automated PDF Invoice Generator (Requested by customer support to save 10 hours/week).

Your Mission:
1. Score each initiative using the RICE framework (Reach, Impact, Confidence, Effort).
2. Justify your team sprint allocation and sequencing.
3. Explain how you will communicate your decision to disappointed stakeholders whose feature was de-prioritized.`,
    type: 'structured',
    difficulty: 'Intermediate',
    estimatedMinutes: 20,
    starterCode: '',
    promptQuestions: [
      'Provide your RICE scores and ranking for the 4 initiatives.',
      'What is your final 4-week sprint delivery roadmap?',
      'Draft your stakeholder communication strategy for de-prioritized requests.'
    ],
    evaluationCriteria: {
      problemSolvingWeight: 0.30,
      technicalWeight: 0.20,
      reasoningWeight: 0.25,
      communicationWeight: 0.25
    }
  }
];

module.exports = challengesSeed;
