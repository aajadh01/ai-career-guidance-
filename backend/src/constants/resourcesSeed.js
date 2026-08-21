const resourcesSeed = [
  // --- Data & AI Resources ---
  {
    title: 'Machine Learning Specialization by Andrew Ng',
    description: 'Master fundamental machine learning concepts, supervised learning, neural networks, and decision trees.',
    type: 'Courses',
    careerCategory: 'Data & AI',
    skills: ['Machine Learning', 'Python', 'Statistics & Probability'],
    difficulty: 'Beginner',
    provider: 'DeepLearning.AI / Coursera',
    url: 'https://www.coursera.org/specializations/machine-learning-introduction',
    estimatedDuration: '8 Weeks',
    rating: 4.9,
    isFree: false
  },
  {
    title: 'Deep Learning with PyTorch: A 60 Minute Blitz',
    description: 'Official hands-on walkthrough of PyTorch tensor operations, autograd, and neural network training.',
    type: 'Practice',
    careerCategory: 'Data & AI',
    skills: ['PyTorch / TensorFlow', 'Deep Learning', 'Python'],
    difficulty: 'Intermediate',
    provider: 'PyTorch Official Docs',
    url: 'https://pytorch.org/tutorials/beginner/deep_learning_60min_blitz.html',
    estimatedDuration: '4 Hours',
    rating: 4.8,
    isFree: true
  },
  {
    title: 'Practical Statistics for Data Scientists (2nd Ed)',
    description: 'Essential statistical techniques for machine learning practitioners, exploratory data analysis, and significance testing.',
    type: 'Books',
    careerCategory: 'Data & AI',
    skills: ['Statistics & Probability', 'Data Visualization'],
    difficulty: 'Intermediate',
    provider: "O'Reilly Media",
    url: '',
    estimatedDuration: '3 Weeks',
    rating: 4.7,
    isFree: false
  },
  {
    title: 'End-to-End Customer Churn Machine Learning Pipeline',
    description: 'Build a production-grade churn prediction engine using XGBoost, FastAPI, Docker, and Streamlit dashboard.',
    type: 'Projects',
    careerCategory: 'Data & AI',
    skills: ['Machine Learning', 'Python', 'MLOps & Deployment'],
    difficulty: 'Intermediate',
    provider: 'Kaggle & GitHub Open Source',
    url: '',
    estimatedDuration: '20 Hours',
    rating: 4.9,
    isFree: true
  },

  // --- Software & Full Stack Development Resources ---
  {
    title: 'CS50: Introduction to Computer Science',
    description: 'Harvard University flagship introduction to the intellectual enterprises of computer science and art of programming.',
    type: 'Courses',
    careerCategory: 'Software Development',
    skills: ['Data Structures & Algorithms', 'Problem Solving', 'C', 'Python', 'SQL'],
    difficulty: 'Beginner',
    provider: 'Harvard University / edX',
    url: 'https://pll.harvard.edu/course/cs50-introduction-computer-science',
    estimatedDuration: '10 Weeks',
    rating: 4.95,
    isFree: true
  },
  {
    title: 'Full Stack Open: Deep Dive Into Modern Web Development',
    description: 'University of Helsinki comprehensive course covering React, Redux, Node.js, Express, MongoDB, GraphQL, and TypeScript.',
    type: 'Courses',
    careerCategory: 'Software Development',
    skills: ['React / Next.js / Flutter', 'Node.js / Express', 'JavaScript / TypeScript', 'REST & GraphQL APIs'],
    difficulty: 'Intermediate',
    provider: 'University of Helsinki',
    url: 'https://fullstackopen.com/en/',
    estimatedDuration: '12 Weeks',
    rating: 4.9,
    isFree: true
  },
  {
    title: 'Designing Data-Intensive Applications by Martin Kleppmann',
    description: 'The definitive guide to distributed systems, replication, partitioning, transactions, and stream processing.',
    type: 'Books',
    careerCategory: 'Software Development',
    skills: ['System Design', 'SQL & Database Indexing', 'Microservices Architecture'],
    difficulty: 'Advanced',
    provider: "O'Reilly Media",
    url: '',
    estimatedDuration: '6 Weeks',
    rating: 4.98,
    isFree: false
  },
  {
    title: 'Building a Real-Time Collaborative Whiteboard App',
    description: 'Construct a full-stack canvas app with WebSockets, CRDT synchronization, Node.js cluster, and React/Flutter client.',
    type: 'Projects',
    careerCategory: 'Software Development',
    skills: ['Full Stack Development', 'Node.js / Express', 'JavaScript / TypeScript'],
    difficulty: 'Advanced',
    provider: 'GitHub Open Source',
    url: '',
    estimatedDuration: '25 Hours',
    rating: 4.85,
    isFree: true
  },

  // --- Design & Product Resources ---
  {
    title: 'Google UX Design Professional Certificate',
    description: 'Learn foundations of UX research, wireframing in Figma, design systems, usability testing, and cross-platform UI design.',
    type: 'Courses',
    careerCategory: 'Design & Product',
    skills: ['Figma & Prototyping', 'User Research & Usability Testing', 'Design Systems & UI Components'],
    difficulty: 'Beginner',
    provider: 'Google / Coursera',
    url: 'https://www.coursera.org/professional-certificates/google-ux-design',
    estimatedDuration: '6 Months',
    rating: 4.8,
    isFree: false
  },
  {
    title: 'Refactoring UI by Adam Wathan & Steve Schoger',
    description: 'Learn how to design beautiful user interfaces yourself using specific tactics explained from a developer perspective.',
    type: 'Books',
    careerCategory: 'Design & Product',
    skills: ['Visual Hierarchy & Typography', 'Design Systems & UI Components'],
    difficulty: 'All Levels',
    provider: 'Tailwind Labs',
    url: '',
    estimatedDuration: '2 Weeks',
    rating: 4.9,
    isFree: false
  },
  {
    title: 'Product Management Fundamentals: From Idea to PRD',
    description: 'Step-by-step masterclass on user interview synthesis, RICE feature prioritization, and engineering PRD documentation.',
    type: 'Videos',
    careerCategory: 'Design & Product',
    skills: ['Product Strategy & Roadmap', 'User Empathy & Customer Discovery'],
    difficulty: 'Intermediate',
    provider: 'Reforge / Mind the Product',
    url: '',
    estimatedDuration: '8 Hours',
    rating: 4.75,
    isFree: true
  },

  // --- Security & Infrastructure Resources ---
  {
    title: 'AWS Certified Solutions Architect Associate Prep',
    description: 'Architecting resilient, high-performing, secure, and cost-optimized architectures on Amazon Web Services.',
    type: 'Courses',
    careerCategory: 'Security & Infrastructure',
    skills: ['AWS / Azure / GCP', 'Networking & Cloud Security', 'Terraform & Infrastructure as Code'],
    difficulty: 'Intermediate',
    provider: 'Stephane Maarek / Udemy',
    url: '',
    estimatedDuration: '6 Weeks',
    rating: 4.9,
    isFree: false
  },
  {
    title: 'Docker & Kubernetes: The Complete Guide',
    description: 'Master containerization from development to multi-node Kubernetes clusters with automated CI/CD deployments.',
    type: 'Courses',
    careerCategory: 'Security & Infrastructure',
    skills: ['Docker & Kubernetes', 'CI/CD Pipelines (GitHub Actions / Jenkins)'],
    difficulty: 'Intermediate',
    provider: 'Stephen Grider / Udemy',
    url: '',
    estimatedDuration: '4 Weeks',
    rating: 4.85,
    isFree: false
  },
  {
    title: 'OverTheWire: Bandit & Natas Wargames',
    description: 'Interactive gamified security challenges to master Linux command line security, SSH, and web vulnerability exploits.',
    type: 'Practice',
    careerCategory: 'Security & Infrastructure',
    skills: ['Linux System Administration', 'Network Security & Protocols', 'Vulnerability Assessment'],
    difficulty: 'Beginner',
    provider: 'OverTheWire Security Community',
    url: 'https://overthewire.org/wargames/',
    estimatedDuration: '15 Hours',
    rating: 4.95,
    isFree: true
  },

  // --- Business & Finance Resources ---
  {
    title: 'Financial Markets by Robert Shiller (Yale University)',
    description: 'An overview of the ideas, methods, and institutions that permit human society to manage risks and foster enterprise.',
    type: 'Courses',
    careerCategory: 'Business & Finance',
    skills: ['Financial Modeling & DCF Valuation', 'Market Research & Macroeconomics'],
    difficulty: 'Beginner',
    provider: 'Yale University / Coursera',
    url: 'https://www.coursera.org/learn/financial-markets-global',
    estimatedDuration: '7 Weeks',
    rating: 4.85,
    isFree: true
  },
  {
    title: 'Corporate Valuation Modeling in Excel',
    description: 'Build complete DCF, LBO, and M&A sensitivity models step-by-step using Wall Street institutional methodologies.',
    type: 'Practice',
    careerCategory: 'Business & Finance',
    skills: ['Financial Modeling & DCF Valuation', 'Advanced Excel & Financial Functions'],
    difficulty: 'Intermediate',
    provider: 'Corporate Finance Institute (CFI)',
    url: '',
    estimatedDuration: '20 Hours',
    rating: 4.8,
    isFree: false
  }
];

module.exports = resourcesSeed;
