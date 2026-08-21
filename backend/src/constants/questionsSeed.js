const questionsSeed = [
  // --- APTITUDE: LOGICAL & ANALYTICAL (1-10) ---
  {
    text: "When diagnosing a complex system outage, what is your initial approach?",
    category: "aptitude",
    subCategory: "analytical",
    type: "single_choice",
    order: 1,
    options: [
      { text: "Break the problem into isolated component logs and trace root cause with binary search", scoreValue: 5, dimensionWeights: { analytical: 5, technical: 4, problemSolving: 5 } },
      { text: "Consult with senior teammates and review recent team changes", scoreValue: 4, dimensionWeights: { communication: 4, leadership: 3, adaptability: 4 } },
      { text: "Try quick rollbacks and heuristic fixes based on intuition", scoreValue: 3, dimensionWeights: { adaptability: 3, problemSolving: 2 } },
      { text: "Document all user symptom reports before touching code", scoreValue: 3, dimensionWeights: { analytical: 3, communication: 3 } }
    ]
  },
  {
    text: "If a sequence follows 2, 6, 12, 20, 30, what is the next logical number?",
    category: "aptitude",
    subCategory: "analytical",
    type: "single_choice",
    order: 2,
    options: [
      { text: "42 (Difference increases by 2 each step: +4, +6, +8, +10, +12)", scoreValue: 5, dimensionWeights: { analytical: 5, problemSolving: 5 } },
      { text: "40", scoreValue: 2, dimensionWeights: { analytical: 2 } },
      { text: "38", scoreValue: 1, dimensionWeights: { analytical: 1 } },
      { text: "44", scoreValue: 2, dimensionWeights: { analytical: 2 } }
    ]
  },
  {
    text: "How comfortable are you extracting insights from probabilistic data where outcomes are uncertain?",
    category: "aptitude",
    subCategory: "analytical",
    type: "scale_1_5",
    order: 3,
    options: [
      { text: "Very Comfortable - I naturally apply Bayesian thinking and confidence intervals", scoreValue: 5, dimensionWeights: { analytical: 5, research: 5 } },
      { text: "Comfortable - I can interpret distributions and standard deviations", scoreValue: 4, dimensionWeights: { analytical: 4, research: 3 } },
      { text: "Neutral - I prefer clean deterministic facts", scoreValue: 3, dimensionWeights: { analytical: 3 } },
      { text: "Slightly Uncomfortable", scoreValue: 2, dimensionWeights: { analytical: 2 } },
      { text: "Very Uncomfortable", scoreValue: 1, dimensionWeights: { analytical: 1 } }
    ]
  },
  {
    text: "You notice two variables are strongly correlated in a dataset. What is your immediate conclusion?",
    category: "aptitude",
    subCategory: "research",
    type: "single_choice",
    order: 4,
    options: [
      { text: "Investigate potential confounders and causal mechanisms before claiming causality", scoreValue: 5, dimensionWeights: { analytical: 5, research: 5, problemSolving: 4 } },
      { text: "Assume variable A causes variable B if A occurred earlier in time", scoreValue: 2, dimensionWeights: { analytical: 2 } },
      { text: "Immediately present the correlation as a key driver to stakeholders", scoreValue: 1, dimensionWeights: { communication: 2 } },
      { text: "Discard the data if the correlation coefficient is below 0.9", scoreValue: 1, dimensionWeights: { analytical: 1 } }
    ]
  },
  {
    text: "How quickly can you learn and apply an abstract mathematical or algorithmic concept to code?",
    category: "aptitude",
    subCategory: "technical",
    type: "scale_1_5",
    order: 5,
    options: [
      { text: "Extremely fast - I enjoy translating proofs and pseudo-code into algorithms", scoreValue: 5, dimensionWeights: { technical: 5, analytical: 5, problemSolving: 5 } },
      { text: "Fast with good documentation and sample implementations", scoreValue: 4, dimensionWeights: { technical: 4, analytical: 4 } },
      { text: "Moderate - Takes a few practice projects", scoreValue: 3, dimensionWeights: { technical: 3, adaptability: 3 } },
      { text: "Slow - I prefer higher-level intuitive tooling", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "Very difficult for me", scoreValue: 1, dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "Given an algorithm with time complexity O(N^2) processing 1 million records, what should you do?",
    category: "aptitude",
    subCategory: "technical",
    type: "single_choice",
    order: 6,
    options: [
      { text: "Redesign using hash maps, sorting, or divide-and-conquer to target O(N log N) or O(N)", scoreValue: 5, dimensionWeights: { technical: 5, problemSolving: 5 } },
      { text: "Scale the cloud server to a 64-core CPU machine", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "Split the loop across multiple threads without algorithmic change", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Wait for the job to complete overnight", scoreValue: 1, dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "When facing a completely ambiguous project brief with no clear specifications, what is your strength?",
    category: "aptitude",
    subCategory: "problemSolving",
    type: "single_choice",
    order: 7,
    options: [
      { text: "Interview stakeholders, define core hypotheses, and build a rapid proof of concept", scoreValue: 5, dimensionWeights: { problemSolving: 5, leadership: 4, creativity: 4 } },
      { text: "Design a comprehensive technical architecture covering all possible edge cases", scoreValue: 4, dimensionWeights: { technical: 4, analytical: 4 } },
      { text: "Search for existing templates and replicate a proven solution", scoreValue: 3, dimensionWeights: { adaptability: 3 } },
      { text: "Wait until the client gives an exact specification sheet", scoreValue: 1, dimensionWeights: { adaptability: 1 } }
    ]
  },
  {
    text: "How do you evaluate whether a new architectural pattern should replace an existing working codebase?",
    category: "aptitude",
    subCategory: "analytical",
    type: "single_choice",
    order: 8,
    options: [
      { text: "Quantify trade-offs in maintenance cost, throughput, developer velocity, and migration risk", scoreValue: 5, dimensionWeights: { analytical: 5, leadership: 4, technical: 4 } },
      { text: "Adopt it immediately if it is trending in the tech community", scoreValue: 1, dimensionWeights: { adaptability: 2 } },
      { text: "Never rewrite legacy code if it is currently functioning", scoreValue: 2, dimensionWeights: { adaptability: 1 } },
      { text: "Let individual junior engineers decide on their own modules", scoreValue: 2, dimensionWeights: { leadership: 1 } }
    ]
  },
  {
    text: "How easily do you spot subtle visual inconsistencies, alignment flaws, or color dissonance in a UI?",
    category: "aptitude",
    subCategory: "creativity",
    type: "scale_1_5",
    order: 9,
    options: [
      { text: "Instantly - I have an eagle eye for 4px padding shifts and contrast ratios", scoreValue: 5, dimensionWeights: { creativity: 5, technical: 3 } },
      { text: "Easily - I notice aesthetic imperfections after reviewing", scoreValue: 4, dimensionWeights: { creativity: 4 } },
      { text: "Moderate - Only if pointed out", scoreValue: 3, dimensionWeights: { creativity: 3 } },
      { text: "Rarely - I focus purely on code functionality", scoreValue: 2, dimensionWeights: { technical: 3, creativity: 1 } },
      { text: "Not at all", scoreValue: 1, dimensionWeights: { creativity: 1 } }
    ]
  },
  {
    text: "When presenting complex technical findings to non-technical executives, your strategy is:",
    category: "aptitude",
    subCategory: "communication",
    type: "single_choice",
    order: 10,
    options: [
      { text: "Focus on business impact, ROI, actionable options, and visual executive summaries", scoreValue: 5, dimensionWeights: { communication: 5, leadership: 5, analytical: 3 } },
      { text: "Explain every technical line of code and mathematical equation in detail", scoreValue: 2, dimensionWeights: { technical: 3, communication: 1 } },
      { text: "Send a 50-page technical paper and let them read on their own", scoreValue: 1, dimensionWeights: { communication: 1 } },
      { text: "Summarize with one sentence without backing metrics", scoreValue: 2, dimensionWeights: { communication: 2 } }
    ]
  },

  // --- INTERESTS & DOMAINS (11-25) ---
  {
    text: "Which of the following topics excites you most during your free time?",
    category: "interests",
    subCategory: "domainInterest",
    type: "single_choice",
    order: 11,
    options: [
      { text: "Training neural networks, LLMs, and computer vision models", scoreValue: 5, interestTag: "Artificial Intelligence", dimensionWeights: { technical: 5, research: 5 } },
      { text: "Crafting beautiful interactive user interfaces and micro-animations", scoreValue: 5, interestTag: "Design", dimensionWeights: { creativity: 5, technical: 4 } },
      { text: "Finding hidden business patterns and predictive trends in massive datasets", scoreValue: 5, interestTag: "Data", dimensionWeights: { analytical: 5, research: 4 } },
      { text: "Ethical hacking, penetration testing, and breaking cyber defenses", scoreValue: 5, interestTag: "Cybersecurity", dimensionWeights: { problemSolving: 5, technical: 5 } }
    ]
  },
  {
    text: "How interested are you in building cloud infrastructure, automation pipelines, and scalable networks?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 12,
    options: [
      { text: "Extremely Interested - I love Docker, Kubernetes, and Cloud Architecture", scoreValue: 5, interestTag: "Cloud", dimensionWeights: { technical: 5, problemSolving: 4 } },
      { text: "Very Interested", scoreValue: 4, interestTag: "DevOps", dimensionWeights: { technical: 4 } },
      { text: "Neutral", scoreValue: 3, interestTag: "Technology", dimensionWeights: { technical: 3 } },
      { text: "Slightly Interested", scoreValue: 2, interestTag: "Technology", dimensionWeights: { technical: 2 } },
      { text: "Not Interested", scoreValue: 1, interestTag: "Other", dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "How interested are you in product roadmaps, user psychology, and market strategy?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 13,
    options: [
      { text: "Passionate - I love deciding what features to build and why customers buy", scoreValue: 5, interestTag: "Product Management", dimensionWeights: { leadership: 5, communication: 5, creativity: 4 } },
      { text: "High Interest", scoreValue: 4, interestTag: "Business", dimensionWeights: { leadership: 4, communication: 4 } },
      { text: "Moderate Interest", scoreValue: 3, interestTag: "Business", dimensionWeights: { leadership: 3 } },
      { text: "Low Interest", scoreValue: 2, interestTag: "Technology", dimensionWeights: { technical: 3 } },
      { text: "No Interest - I only want to write code", scoreValue: 1, interestTag: "Programming", dimensionWeights: { technical: 4 } }
    ]
  },
  {
    text: "Which type of challenge sounds most rewarding to you?",
    category: "interests",
    subCategory: "domainInterest",
    type: "single_choice",
    order: 14,
    options: [
      { text: "Publishing a novel algorithm at a top conference (NeurIPS/ICML)", scoreValue: 5, interestTag: "Research", dimensionWeights: { research: 5, analytical: 5 } },
      { text: "Scaling a distributed database to handle 100,000 requests per second", scoreValue: 5, interestTag: "Software Architecture", dimensionWeights: { technical: 5, problemSolving: 5 } },
      { text: "Designing a consumer app used by millions of delighted everyday users", scoreValue: 5, interestTag: "Design", dimensionWeights: { creativity: 5, communication: 4 } },
      { text: "Managing a corporate investment fund or optimizing enterprise profit margins", scoreValue: 5, interestTag: "Finance", dimensionWeights: { analytical: 5, leadership: 4 } }
    ]
  },
  {
    text: "How much do you enjoy conducting user interviews and usability testing?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 15,
    options: [
      { text: "Love it - Empathizing with real users is the heart of great products", scoreValue: 5, interestTag: "UI/UX", dimensionWeights: { communication: 5, creativity: 4, research: 4 } },
      { text: "Enjoy it as part of design cycles", scoreValue: 4, interestTag: "Design", dimensionWeights: { communication: 4, creativity: 3 } },
      { text: "Neutral", scoreValue: 3, interestTag: "General", dimensionWeights: { communication: 3 } },
      { text: "Prefer quantitative telemetry over talking to users", scoreValue: 2, interestTag: "Data", dimensionWeights: { analytical: 4 } },
      { text: "Dislike user interviews", scoreValue: 1, interestTag: "Programming", dimensionWeights: { technical: 3 } }
    ]
  },
  {
    text: "How interested are you in analyzing financial markets, stock valuation, and macroeconomic trends?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 16,
    options: [
      { text: "Very High - I follow market indicators, DCF valuation, and earnings calls", scoreValue: 5, interestTag: "Finance", dimensionWeights: { analytical: 5, research: 4 } },
      { text: "High", scoreValue: 4, interestTag: "Business", dimensionWeights: { analytical: 4 } },
      { text: "Moderate", scoreValue: 3, interestTag: "Business", dimensionWeights: { analytical: 3 } },
      { text: "Low", scoreValue: 2, interestTag: "Technology", dimensionWeights: { technical: 3 } },
      { text: "None", scoreValue: 1, interestTag: "Other", dimensionWeights: { creativity: 2 } }
    ]
  },
  {
    text: "Which software ecosystem do you find most fascinating to build in?",
    category: "interests",
    subCategory: "domainInterest",
    type: "single_choice",
    order: 17,
    options: [
      { text: "Modern reactive mobile & web frameworks (Flutter, React, Next.js)", scoreValue: 5, interestTag: "Web Development", dimensionWeights: { technical: 4, creativity: 4 } },
      { text: "High-performance backend systems (Go, Rust, Node.js microservices)", scoreValue: 5, interestTag: "APIs", dimensionWeights: { technical: 5, analytical: 4 } },
      { text: "Machine learning frameworks (PyTorch, TensorFlow, Hugging Face)", scoreValue: 5, interestTag: "Artificial Intelligence", dimensionWeights: { technical: 5, research: 5 } },
      { text: "Security and virtualization tooling (Kali Linux, Wireshark, Docker)", scoreValue: 5, interestTag: "Cybersecurity", dimensionWeights: { technical: 4, problemSolving: 5 } }
    ]
  },
  {
    text: "How enthusiastic are you about leading cross-functional teams and mentoring teammates?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 18,
    options: [
      { text: "Very enthusiastic - I naturally step up to organize, unblock, and guide", scoreValue: 5, interestTag: "Leadership", dimensionWeights: { leadership: 5, communication: 5 } },
      { text: "Enthusiastic with small teams", scoreValue: 4, interestTag: "Management", dimensionWeights: { leadership: 4, communication: 4 } },
      { text: "Comfortable when needed", scoreValue: 3, interestTag: "General", dimensionWeights: { leadership: 3 } },
      { text: "Prefer individual contributor work", scoreValue: 2, interestTag: "Technology", dimensionWeights: { technical: 4 } },
      { text: "Strongly prefer working alone in isolation", scoreValue: 1, interestTag: "Technology", dimensionWeights: { technical: 4, leadership: 1 } }
    ]
  },
  {
    text: "How much do you enjoy diving into mathematical proofs, linear algebra, and calculus?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 19,
    options: [
      { text: "Passionate - Math is my strongest intellectual driver", scoreValue: 5, interestTag: "Mathematics", dimensionWeights: { analytical: 5, research: 5 } },
      { text: "Enjoy applied math in algorithms and graphics", scoreValue: 4, interestTag: "Data", dimensionWeights: { analytical: 4, technical: 4 } },
      { text: "Neutral - Practical math is fine", scoreValue: 3, interestTag: "Technology", dimensionWeights: { analytical: 3 } },
      { text: "Dislike pure math", scoreValue: 2, interestTag: "Design", dimensionWeights: { creativity: 4 } },
      { text: "Strongly avoid math", scoreValue: 1, interestTag: "Design", dimensionWeights: { creativity: 4, analytical: 1 } }
    ]
  },
  {
    text: "What motivates you most in a long-term career?",
    category: "interests",
    subCategory: "domainInterest",
    type: "single_choice",
    order: 20,
    options: [
      { text: "Solving unsolved technical puzzles and advancing scientific knowledge", scoreValue: 5, interestTag: "Research", dimensionWeights: { research: 5, problemSolving: 5 } },
      { text: "Building impactful software products that millions use daily", scoreValue: 5, interestTag: "Product Building", dimensionWeights: { technical: 4, creativity: 4, leadership: 3 } },
      { text: "High financial compensation, equity, and strategic business influence", scoreValue: 5, interestTag: "Finance", dimensionWeights: { analytical: 4, leadership: 5 } },
      { text: "Protecting critical digital assets and national cyber safety", scoreValue: 5, interestTag: "Cybersecurity", dimensionWeights: { problemSolving: 5, technical: 4 } }
    ]
  },

  // --- SKILLS & CONFIDENCE (21-35) ---
  {
    text: "Rate your current proficiency in Python programming (scripts, OOP, libraries):",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 21,
    options: [
      { text: "Advanced - Write production APIs, data pipelines, and async code", scoreValue: 5, dimensionWeights: { technical: 5 } },
      { text: "Proficient - Comfortable with Pandas, functions, and standard libraries", scoreValue: 4, dimensionWeights: { technical: 4 } },
      { text: "Intermediate - Basic scripts, loops, and data structures", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner - Understand syntax basics", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "No Experience", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your proficiency in SQL (joins, subqueries, indexing, window functions):",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 22,
    options: [
      { text: "Advanced - Complex CTEs, window functions, and query plan tuning", scoreValue: 5, dimensionWeights: { technical: 5, analytical: 4 } },
      { text: "Proficient - Multi-table joins, aggregations, and grouping", scoreValue: 4, dimensionWeights: { technical: 4, analytical: 3 } },
      { text: "Intermediate - Basic SELECT, WHERE, INSERT queries", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your confidence in Data Structures & Algorithms (Trees, Graphs, DP, Sorting):",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 23,
    options: [
      { text: "Advanced - Solve LeetCode Medium/Hard consistently", scoreValue: 5, dimensionWeights: { technical: 5, problemSolving: 5 } },
      { text: "Proficient - Solid grasp of Big-O, stacks, queues, binary trees", scoreValue: 4, dimensionWeights: { technical: 4, problemSolving: 4 } },
      { text: "Intermediate - Know arrays, lists, basic recursion", scoreValue: 3, dimensionWeights: { technical: 3, problemSolving: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your UI/UX design and prototyping skills in Figma:",
    category: "skills",
    subCategory: "creativity",
    type: "scale_1_5",
    order: 24,
    options: [
      { text: "Advanced - Design systems, auto-layout, interactive variables, components", scoreValue: 5, dimensionWeights: { creativity: 5, technical: 3 } },
      { text: "Proficient - Clean mockups, responsive layouts, prototyping", scoreValue: 4, dimensionWeights: { creativity: 4 } },
      { text: "Intermediate - Basic wireframes and icons", scoreValue: 3, dimensionWeights: { creativity: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { creativity: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { creativity: 0 } }
    ]
  },
  {
    text: "Rate your knowledge of Cloud Platforms (AWS, Azure, or GCP):",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 25,
    options: [
      { text: "Advanced - Multi-region VPCs, IAM security, Kubernetes, Terraform IaC", scoreValue: 5, dimensionWeights: { technical: 5, problemSolving: 4 } },
      { text: "Proficient - Deploy apps on EC2/S3, configure databases and serverless", scoreValue: 4, dimensionWeights: { technical: 4 } },
      { text: "Intermediate - Basic hosting and static site deployments", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your experience with Machine Learning & Deep Learning frameworks:",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 26,
    options: [
      { text: "Advanced - Train PyTorch models, fine-tune Transformers, deploy MLOps", scoreValue: 5, dimensionWeights: { technical: 5, research: 5 } },
      { text: "Proficient - Scikit-learn pipelines, regression, classification, clustering", scoreValue: 4, dimensionWeights: { technical: 4, analytical: 4 } },
      { text: "Intermediate - Run tutorials and basic Kaggle models", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your ability to create executive dashboards and data stories in Tableau / PowerBI:",
    category: "skills",
    subCategory: "analytical",
    type: "scale_1_5",
    order: 27,
    options: [
      { text: "Advanced - Build automated KPI executive dashboards with DAX/LOD", scoreValue: 5, dimensionWeights: { analytical: 5, communication: 4 } },
      { text: "Proficient - Interactive charts, filters, and clean layouts", scoreValue: 4, dimensionWeights: { analytical: 4, communication: 3 } },
      { text: "Intermediate - Standard bar/line charts and spreadsheets", scoreValue: 3, dimensionWeights: { analytical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { analytical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { analytical: 0 } }
    ]
  },
  {
    text: "Rate your knowledge of Cybersecurity principles (Firewalls, OWASP Top 10, SIEM):",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 28,
    options: [
      { text: "Advanced - Threat modeling, vulnerability exploits, Wireshark packet analysis", scoreValue: 5, dimensionWeights: { technical: 5, problemSolving: 5 } },
      { text: "Proficient - Understanding HTTPS, encryption, auth flows, common CVEs", scoreValue: 4, dimensionWeights: { technical: 4, problemSolving: 4 } },
      { text: "Intermediate - Basic password security and firewall rules", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your confidence in writing clean, documented RESTful or GraphQL APIs:",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 29,
    options: [
      { text: "Advanced - Microservice endpoints, JWT auth, rate limiting, OpenAPI/Swagger", scoreValue: 5, dimensionWeights: { technical: 5 } },
      { text: "Proficient - CRUD endpoints with Express / FastAPI / Spring", scoreValue: 4, dimensionWeights: { technical: 4 } },
      { text: "Intermediate - Basic HTTP GET/POST handling", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "Rate your proficiency in Financial Modeling, DCF, and balance sheet analysis:",
    category: "skills",
    subCategory: "analytical",
    type: "scale_1_5",
    order: 30,
    options: [
      { text: "Advanced - 3-statement models, DCF valuation, scenario analysis", scoreValue: 5, dimensionWeights: { analytical: 5, research: 4 } },
      { text: "Proficient - Reading P&L statements, calculating margins and ROI", scoreValue: 4, dimensionWeights: { analytical: 4 } },
      { text: "Intermediate - Basic personal finance and cost tracking", scoreValue: 3, dimensionWeights: { analytical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { analytical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { analytical: 0 } }
    ]
  },

  // --- WORK PREFERENCES & COLLABORATION (31-40) ---
  {
    text: "Which working environment allows you to produce your highest quality output?",
    category: "workPreferences",
    subCategory: "workStyle",
    type: "single_choice",
    order: 31,
    options: [
      { text: "Deep, uninterrupted solo focus on hard mathematical or code problems", scoreValue: 5, dimensionWeights: { analytical: 5, technical: 4 } },
      { text: "High-energy collaborative brainstorms with designers, PMs, and developers", scoreValue: 5, dimensionWeights: { communication: 5, creativity: 5 } },
      { text: "Structured corporate environment with well-defined sprints and metrics", scoreValue: 4, dimensionWeights: { adaptability: 3, leadership: 3 } },
      { text: "Fast-moving early startup where everyone wears multiple hats", scoreValue: 5, dimensionWeights: { adaptability: 5, problemSolving: 5 } }
    ]
  },
  {
    text: "When a teammate disagrees with your proposed technical approach, how do you respond?",
    category: "workPreferences",
    subCategory: "communication",
    type: "single_choice",
    order: 32,
    options: [
      { text: "Listen objectively, benchmark both options with data, and align on project goals", scoreValue: 5, dimensionWeights: { communication: 5, leadership: 4, adaptability: 4 } },
      { text: "Defend my solution passionately because I know it is technically superior", scoreValue: 2, dimensionWeights: { technical: 3, communication: 1 } },
      { text: "Immediately concede to avoid any confrontation", scoreValue: 2, dimensionWeights: { communication: 2 } },
      { text: "Escalate to the engineering manager immediately", scoreValue: 2, dimensionWeights: { leadership: 2 } }
    ]
  },
  {
    text: "How do you handle shifting priorities and sudden pivots in a project?",
    category: "workPreferences",
    subCategory: "adaptability",
    type: "scale_1_5",
    order: 33,
    options: [
      { text: "Thrive on it - I love dynamic environments and quick learning curves", scoreValue: 5, dimensionWeights: { adaptability: 5, problemSolving: 4 } },
      { text: "Adapt quickly once the new rationale is communicated", scoreValue: 4, dimensionWeights: { adaptability: 4 } },
      { text: "Moderate - Takes a few days to recalibrate", scoreValue: 3, dimensionWeights: { adaptability: 3 } },
      { text: "Frustrated by frequent scope changes", scoreValue: 2, dimensionWeights: { adaptability: 2 } },
      { text: "Cannot function without strict permanent plans", scoreValue: 1, dimensionWeights: { adaptability: 1 } }
    ]
  },
  {
    text: "Would you rather build 10 small exploratory prototypes or 1 ultra-scalable system?",
    category: "workPreferences",
    subCategory: "workStyle",
    type: "single_choice",
    order: 34,
    options: [
      { text: "10 rapid prototypes to validate creative ideas and product-market fit", scoreValue: 5, dimensionWeights: { creativity: 5, adaptability: 4 } },
      { text: "1 hardened, bulletproof system optimized for 99.999% uptime", scoreValue: 5, dimensionWeights: { technical: 5, analytical: 4 } },
      { text: "A balanced balance depending on business stage", scoreValue: 4, dimensionWeights: { leadership: 4, problemSolving: 4 } },
      { text: "Neither - I prefer research and documentation", scoreValue: 3, dimensionWeights: { research: 4 } }
    ]
  },
  {
    text: "How comfortable are you taking ownership of high-stakes technical decisions with incomplete info?",
    category: "workPreferences",
    subCategory: "leadership",
    type: "scale_1_5",
    order: 35,
    options: [
      { text: "Very Comfortable - I make calculated risk decisions and own the outcome", scoreValue: 5, dimensionWeights: { leadership: 5, problemSolving: 5 } },
      { text: "Comfortable after peer review", scoreValue: 4, dimensionWeights: { leadership: 4 } },
      { text: "Moderate", scoreValue: 3, dimensionWeights: { leadership: 3 } },
      { text: "Hesitant - I prefer decisions made by superiors", scoreValue: 2, dimensionWeights: { leadership: 2 } },
      { text: "Uncomfortable taking responsibility", scoreValue: 1, dimensionWeights: { leadership: 1 } }
    ]
  },

  // --- ADDITIONAL COMPREHENSIVE QUESTIONS (36-50) ---
  {
    text: "When reading scientific research papers or documentation, you prefer:",
    category: "aptitude",
    subCategory: "research",
    type: "single_choice",
    order: 36,
    options: [
      { text: "Deeply scrutinizing methodology, mathematical proofs, and experimental replication", scoreValue: 5, dimensionWeights: { research: 5, analytical: 5 } },
      { text: "Skimming the abstract and GitHub repo for quick copy-paste code snippets", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "Looking at charts and visual architecture diagrams", scoreValue: 3, dimensionWeights: { creativity: 3, analytical: 3 } },
      { text: "I rarely read papers or docs", scoreValue: 1, dimensionWeights: { research: 1 } }
    ]
  },
  {
    text: "How do you rate your curiosity for uncovering zero-day security vulnerabilities?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 37,
    options: [
      { text: "Extremely High - I love reverse engineering binary code and testing exploits", scoreValue: 5, interestTag: "Cybersecurity", dimensionWeights: { technical: 5, problemSolving: 5 } },
      { text: "High", scoreValue: 4, interestTag: "Cybersecurity", dimensionWeights: { technical: 4 } },
      { text: "Moderate", scoreValue: 3, interestTag: "Technology", dimensionWeights: { technical: 3 } },
      { text: "Low", scoreValue: 2, interestTag: "Technology", dimensionWeights: { technical: 2 } },
      { text: "None", scoreValue: 1, interestTag: "Other", dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "Rate your ability to write clear, engaging technical documentation or blogs:",
    category: "skills",
    subCategory: "communication",
    type: "scale_1_5",
    order: 38,
    options: [
      { text: "Advanced - Published technical articles with diagrams and code examples", scoreValue: 5, dimensionWeights: { communication: 5, research: 4 } },
      { text: "Proficient - Write clear READMEs and architecture specs", scoreValue: 4, dimensionWeights: { communication: 4 } },
      { text: "Intermediate - Basic function comments", scoreValue: 3, dimensionWeights: { communication: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { communication: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { communication: 1 } }
    ]
  },
  {
    text: "How do you approach learning a completely new programming language?",
    category: "aptitude",
    subCategory: "adaptability",
    type: "single_choice",
    order: 39,
    options: [
      { text: "Understand memory model, type system, idioms, and build a full project in 1 week", scoreValue: 5, dimensionWeights: { adaptability: 5, technical: 5 } },
      { text: "Follow a step-by-step video tutorial over a few weeks", scoreValue: 3, dimensionWeights: { adaptability: 3 } },
      { text: "Copy code snippets until it works without deep syntax comprehension", scoreValue: 2, dimensionWeights: { adaptability: 2 } },
      { text: "I avoid learning new languages unless strictly forced", scoreValue: 1, dimensionWeights: { adaptability: 1 } }
    ]
  },
  {
    text: "When choosing between solving a complex math problem or designing an app interface:",
    category: "interests",
    subCategory: "domainInterest",
    type: "single_choice",
    order: 40,
    options: [
      { text: "Complex math problem and algorithmic optimization", scoreValue: 5, interestTag: "Mathematics", dimensionWeights: { analytical: 5, technical: 4 } },
      { text: "Designing an elegant, intuitive app interface", scoreValue: 5, interestTag: "Design", dimensionWeights: { creativity: 5, communication: 3 } },
      { text: "Connecting both through full-stack implementation", scoreValue: 5, interestTag: "Full Stack", dimensionWeights: { technical: 4, adaptability: 4 } },
      { text: "Neither - analyzing business revenue models instead", scoreValue: 5, interestTag: "Business", dimensionWeights: { leadership: 4, analytical: 4 } }
    ]
  },
  {
    text: "How proficient are you with Linux terminal commands and shell scripting?",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 41,
    options: [
      { text: "Advanced - Bash scripts, awk/sed, systemd services, permissions, cron", scoreValue: 5, dimensionWeights: { technical: 5 } },
      { text: "Proficient - Navigation, grep, curl, ssh, package management", scoreValue: 4, dimensionWeights: { technical: 4 } },
      { text: "Intermediate - Basic cd, ls, mkdir", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None - Use GUI only", scoreValue: 1, dimensionWeights: { technical: 0 } }
    ]
  },
  {
    text: "How do you rate your skills in conducting A/B experiments and user funnels?",
    category: "skills",
    subCategory: "analytical",
    type: "scale_1_5",
    order: 42,
    options: [
      { text: "Advanced - Sample size sizing, hypothesis testing, p-values, funnel dropoff", scoreValue: 5, dimensionWeights: { analytical: 5, research: 4 } },
      { text: "Proficient - Event tracking and conversion rate analysis", scoreValue: 4, dimensionWeights: { analytical: 4 } },
      { text: "Intermediate - Basic pageview counting", scoreValue: 3, dimensionWeights: { analytical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { analytical: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { analytical: 0 } }
    ]
  },
  {
    text: "When bugs happen in production on a Friday evening, what is your composure level?",
    category: "workPreferences",
    subCategory: "adaptability",
    type: "scale_1_5",
    order: 43,
    options: [
      { text: "Calm, methodical, and laser-focused on restoring service safely", scoreValue: 5, dimensionWeights: { adaptability: 5, problemSolving: 5, leadership: 4 } },
      { text: "Focused with teammate support", scoreValue: 4, dimensionWeights: { adaptability: 4, problemSolving: 3 } },
      { text: "Slightly stressed but manageable", scoreValue: 3, dimensionWeights: { adaptability: 3 } },
      { text: "Very panicked", scoreValue: 2, dimensionWeights: { adaptability: 2 } },
      { text: "Refuse to respond until Monday", scoreValue: 1, dimensionWeights: { adaptability: 1 } }
    ]
  },
  {
    text: "Rate your ability to conduct market competitor research and SWOT analysis:",
    category: "skills",
    subCategory: "analytical",
    type: "scale_1_5",
    order: 44,
    options: [
      { text: "Advanced - In-depth moat analysis, pricing strategy, value propositions", scoreValue: 5, dimensionWeights: { analytical: 4, leadership: 4, communication: 4 } },
      { text: "Proficient - Feature comparison matrices and user review scraping", scoreValue: 4, dimensionWeights: { analytical: 3, research: 4 } },
      { text: "Intermediate - Basic web search comparisons", scoreValue: 3, dimensionWeights: { research: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { research: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { research: 1 } }
    ]
  },
  {
    text: "How much do you enjoy automating repetitive manual tasks with scripts?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 45,
    options: [
      { text: "Obsessed - If I do something twice, I automate it with a script", scoreValue: 5, interestTag: "DevOps", dimensionWeights: { technical: 5, problemSolving: 5 } },
      { text: "Enjoy writing helper automations", scoreValue: 4, interestTag: "Technology", dimensionWeights: { technical: 4 } },
      { text: "Neutral", scoreValue: 3, interestTag: "General", dimensionWeights: { technical: 3 } },
      { text: "Rarely write automation", scoreValue: 2, interestTag: "General", dimensionWeights: { technical: 2 } },
      { text: "Prefer doing things manually", scoreValue: 1, interestTag: "Other", dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "When collaborating with remote international teams across time zones, you prioritize:",
    category: "workPreferences",
    subCategory: "communication",
    type: "single_choice",
    order: 46,
    options: [
      { text: "Asynchronous clarity: detailed PR descriptions, recorded Loom walkthroughs, and clear specs", scoreValue: 5, dimensionWeights: { communication: 5, adaptability: 4 } },
      { text: "Insisting on constant real-time Zoom meetings", scoreValue: 2, dimensionWeights: { communication: 2 } },
      { text: "Working independently and only pinging when blockers arise", scoreValue: 3, dimensionWeights: { adaptability: 3 } },
      { text: "Letting others lead communication", scoreValue: 2, dimensionWeights: { leadership: 1 } }
    ]
  },
  {
    text: "Rate your confidence in writing automated unit tests and integration tests:",
    category: "skills",
    subCategory: "technical",
    type: "scale_1_5",
    order: 47,
    options: [
      { text: "Advanced - TDD, mock dependencies, coverage reports, end-to-end tests", scoreValue: 5, dimensionWeights: { technical: 5 } },
      { text: "Proficient - Write unit tests for core business logic", scoreValue: 4, dimensionWeights: { technical: 4 } },
      { text: "Intermediate - Basic assertions", scoreValue: 3, dimensionWeights: { technical: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { technical: 2 } },
      { text: "None - I test manually", scoreValue: 1, dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "How interested are you in decentralized computing, cryptography, and zero-knowledge proofs?",
    category: "interests",
    subCategory: "domainInterest",
    type: "scale_1_5",
    order: 48,
    options: [
      { text: "High Interest - Fascinated by elliptic curves, hashing, and cryptography", scoreValue: 5, interestTag: "Cybersecurity", dimensionWeights: { technical: 5, analytical: 5 } },
      { text: "Moderate Interest", scoreValue: 4, interestTag: "Technology", dimensionWeights: { technical: 4 } },
      { text: "Neutral", scoreValue: 3, interestTag: "Technology", dimensionWeights: { technical: 3 } },
      { text: "Low Interest", scoreValue: 2, interestTag: "Other", dimensionWeights: { technical: 2 } },
      { text: "No Interest", scoreValue: 1, interestTag: "Other", dimensionWeights: { technical: 1 } }
    ]
  },
  {
    text: "How do you rate your ability to decompose a massive 1-year product into 2-week milestones?",
    category: "skills",
    subCategory: "leadership",
    type: "scale_1_5",
    order: 49,
    options: [
      { text: "Advanced - Expert at critical path analysis, dependency graphs, and de-risking", scoreValue: 5, dimensionWeights: { leadership: 5, problemSolving: 5 } },
      { text: "Proficient - Can organize user stories and sprint backlogs", scoreValue: 4, dimensionWeights: { leadership: 4, problemSolving: 4 } },
      { text: "Intermediate - Can follow Jira tasks", scoreValue: 3, dimensionWeights: { leadership: 3 } },
      { text: "Beginner", scoreValue: 2, dimensionWeights: { leadership: 2 } },
      { text: "None", scoreValue: 1, dimensionWeights: { leadership: 1 } }
    ]
  },
  {
    text: "Overall, what is your primary career superpower that sets you apart?",
    category: "aptitude",
    subCategory: "problemSolving",
    type: "single_choice",
    order: 50,
    options: [
      { text: "Relentless problem solving & algorithmic depth", scoreValue: 5, dimensionWeights: { problemSolving: 5, technical: 5, analytical: 5 } },
      { text: "Creative visual vision & unmatched user empathy", scoreValue: 5, dimensionWeights: { creativity: 5, communication: 5 } },
      { text: "Strategic execution, leadership & business acumen", scoreValue: 5, dimensionWeights: { leadership: 5, communication: 5, analytical: 4 } },
      { text: "Scientific rigor, mathematical proofs & deep research", scoreValue: 5, dimensionWeights: { research: 5, analytical: 5 } }
    ]
  }
];

module.exports = questionsSeed;
