const careersSeed = [
  {
    name: 'Data Scientist',
    category: 'Data & AI',
    icon: 'chart_bubble',
    description: 'Transform complex raw data into predictive machine learning models, actionable business insights, and statistical evidence.',
    salaryRange: { min: 95000, max: 165000, currency: 'USD', display: '$95k - $165k / yr' },
    growthRate: 'High Growth (+36% by 2031)',
    demandLevel: 'Very High',
    workEnvironment: 'Hybrid / Tech Labs / Cross-functional AI teams',
    roles: {
      entryLevel: ['Junior Data Scientist', 'Associate Data Analyst'],
      midLevel: ['Data Scientist', 'Machine Learning Specialist'],
      seniorLevel: ['Lead Data Scientist', 'Principal AI Scientist', 'Head of Data Science']
    },
    educationRequirements: ["Bachelor's or Master's in Computer Science, Data Science, Statistics, Mathematics or related field"],
    requiredSkills: [
      { name: 'Python', requiredLevel: 85, weight: 1.2, category: 'Technical' },
      { name: 'Statistics & Probability', requiredLevel: 80, weight: 1.1, category: 'Analytical' },
      { name: 'Machine Learning', requiredLevel: 75, weight: 1.2, category: 'Technical' },
      { name: 'SQL', requiredLevel: 75, weight: 1.0, category: 'Technical' },
      { name: 'Data Visualization', requiredLevel: 70, weight: 0.9, category: 'Technical' },
      { name: 'Deep Learning', requiredLevel: 65, weight: 0.8, category: 'Technical' },
      { name: 'Problem Solving', requiredLevel: 85, weight: 1.0, category: 'Analytical' },
      { name: 'Business Communication', requiredLevel: 70, weight: 0.8, category: 'Soft Skills' }
    ],
    weights: { skills: 0.35, aptitude: 0.25, interests: 0.20, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 88, technical: 82, creativity: 65, communication: 68, leadership: 55, problemSolving: 85, adaptability: 75, research: 85 },
    interestTags: ['Data', 'Technology', 'Research', 'Problem Solving', 'Artificial Intelligence', 'Mathematics'],
    workPreferenceProfile: { independent: 70, team: 75, structured: 65, creative: 70, leadership: 50 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Foundations of Data & Programming',
        duration: '0-3 Months',
        description: 'Master core Python, NumPy, Pandas, SQL data wrangling, and descriptive statistics.',
        skills: ['Python', 'SQL', 'Statistics & Probability'],
        tasks: [
          { title: 'Python for Data Analysis (NumPy, Pandas)', type: 'learning', estimatedHours: 25 },
          { title: 'Relational Database Queries & Window Functions in SQL', type: 'practice', estimatedHours: 20 },
          { title: 'Applied Descriptive & Inferential Statistics Quiz', type: 'quiz', estimatedHours: 5 },
          { title: 'Exploratory Data Analysis on Real-World Datasets', type: 'project', estimatedHours: 30 },
          { title: 'Milestone 1: Cleaned & Visualized First Kaggle Dataset', type: 'milestone', estimatedHours: 10 }
        ]
      },
      {
        phase: 2,
        title: 'Machine Learning & Predictive Modeling',
        duration: '3-6 Months',
        description: 'Build supervised and unsupervised ML models with scikit-learn and model evaluation frameworks.',
        skills: ['Machine Learning', 'Data Visualization', 'Problem Solving'],
        tasks: [
          { title: 'Supervised Learning (Regression & Classification)', type: 'learning', estimatedHours: 30 },
          { title: 'Feature Engineering & Cross-Validation Techniques', type: 'practice', estimatedHours: 20 },
          { title: 'Unsupervised Clustering & Dimensionality Reduction Quiz', type: 'quiz', estimatedHours: 5 },
          { title: 'End-to-End Customer Churn Prediction App', type: 'project', estimatedHours: 35 },
          { title: 'Milestone 2: Deployed Scikit-Learn Model via Streamlit', type: 'milestone', estimatedHours: 10 }
        ]
      },
      {
        phase: 3,
        title: 'Advanced AI, Deep Learning & Production MLOps',
        duration: '6-9 Months',
        description: 'Train neural networks with PyTorch, NLP embeddings, and API deployment.',
        skills: ['Deep Learning', 'Python', 'Business Communication'],
        tasks: [
          { title: 'Neural Networks Architecture & PyTorch Fundamentals', type: 'learning', estimatedHours: 35 },
          { title: 'FastAPI Model Serving & Docker Containerization', type: 'practice', estimatedHours: 25 },
          { title: 'Applied Deep Learning Capstone Project', type: 'project', estimatedHours: 40 },
          { title: 'Milestone 3: Complete Production ML Portfolio Published', type: 'milestone', estimatedHours: 15 }
        ]
      }
    ]
  },
  {
    name: 'AI/ML Engineer',
    category: 'Data & AI',
    icon: 'psychology',
    description: 'Design, architect, train, and deploy large-scale artificial intelligence models, LLMs, and computer vision pipelines to production.',
    salaryRange: { min: 110000, max: 185000, currency: 'USD', display: '$110k - $185k / yr' },
    growthRate: 'Explosive Growth (+42% by 2031)',
    demandLevel: 'Very High',
    workEnvironment: 'AI Research Labs / Tech Unicorns / Autonomous Systems',
    roles: {
      entryLevel: ['Junior ML Engineer', 'Associate AI Developer'],
      midLevel: ['Machine Learning Engineer', 'Deep Learning Specialist'],
      seniorLevel: ['Senior ML Architect', 'Staff AI Systems Engineer', 'Director of AI Engineering']
    },
    educationRequirements: ["Bachelor's or Master's in Computer Science, AI, Robotics, or Electrical Engineering"],
    requiredSkills: [
      { name: 'Python', requiredLevel: 90, weight: 1.2, category: 'Technical' },
      { name: 'Deep Learning', requiredLevel: 85, weight: 1.3, category: 'Technical' },
      { name: 'PyTorch / TensorFlow', requiredLevel: 85, weight: 1.2, category: 'Tools & Frameworks' },
      { name: 'MLOps & Deployment', requiredLevel: 75, weight: 1.0, category: 'Technical' },
      { name: 'Algorithms & Data Structures', requiredLevel: 80, weight: 1.1, category: 'Technical' },
      { name: 'Mathematics & Linear Algebra', requiredLevel: 80, weight: 1.0, category: 'Analytical' },
      { name: 'System Architecture', requiredLevel: 70, weight: 0.9, category: 'Technical' }
    ],
    weights: { skills: 0.40, aptitude: 0.25, interests: 0.15, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 90, technical: 92, creativity: 70, communication: 60, leadership: 50, problemSolving: 90, adaptability: 80, research: 85 },
    interestTags: ['Artificial Intelligence', 'Technology', 'Deep Learning', 'Research', 'Robotics'],
    workPreferenceProfile: { independent: 75, team: 70, structured: 60, creative: 75, leadership: 45 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Core Math, Advanced Python & Classical ML',
        duration: '0-3 Months',
        description: 'Calculus, Linear Algebra, PyTorch setup, and scalable algorithm design.',
        skills: ['Python', 'Algorithms & Data Structures', 'Mathematics & Linear Algebra'],
        tasks: [
          { title: 'Vectorized Computing with PyTorch & Tensors', type: 'learning', estimatedHours: 30 },
          { title: 'Building Neural Networks from Scratch with Numpy', type: 'practice', estimatedHours: 25 },
          { title: 'Optimization & Backpropagation Mechanics Quiz', type: 'quiz', estimatedHours: 5 },
          { title: 'Custom CNN Image Classifier Project', type: 'project', estimatedHours: 35 }
        ]
      },
      {
        phase: 2,
        title: 'Transformers, LLMs & Advanced Architectures',
        duration: '3-6 Months',
        description: 'Fine-tuning Transformer architectures, LoRA, Vector Databases, and LangChain.',
        skills: ['Deep Learning', 'PyTorch / TensorFlow', 'MLOps & Deployment'],
        tasks: [
          { title: 'Transformer Architecture & Attention Mechanism Deep-Dive', type: 'learning', estimatedHours: 35 },
          { title: 'RAG Pipeline Implementation with Vector DB & LangChain', type: 'practice', estimatedHours: 30 },
          { title: 'Enterprise Generative AI Assistant Capstone', type: 'project', estimatedHours: 45 }
        ]
      }
    ]
  },
  {
    name: 'Software Engineer',
    category: 'Software Development',
    icon: 'laptop_chromebook',
    description: 'Design robust, modular, and maintainable software systems across diverse computing platforms and enterprise stacks.',
    salaryRange: { min: 85000, max: 150000, currency: 'USD', display: '$85k - $150k / yr' },
    growthRate: 'High Growth (+25% by 2030)',
    demandLevel: 'Very High',
    workEnvironment: 'Agile Tech Teams / Product Companies / Remote',
    roles: {
      entryLevel: ['Associate Software Engineer', 'Junior Developer'],
      midLevel: ['Software Engineer II', 'Core Platform Engineer'],
      seniorLevel: ['Senior Software Engineer', 'Staff Engineer', 'Principal Architect']
    },
    educationRequirements: ["Bachelor's in Computer Science, Software Engineering, or equivalent experience"],
    requiredSkills: [
      { name: 'Data Structures & Algorithms', requiredLevel: 85, weight: 1.2, category: 'Technical' },
      { name: 'Object-Oriented Design', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'System Design', requiredLevel: 75, weight: 1.0, category: 'Technical' },
      { name: 'Git & Version Control', requiredLevel: 85, weight: 0.9, category: 'Tools & Frameworks' },
      { name: 'Testing & CI/CD', requiredLevel: 70, weight: 0.8, category: 'Technical' },
      { name: 'Problem Solving', requiredLevel: 85, weight: 1.1, category: 'Analytical' }
    ],
    weights: { skills: 0.35, aptitude: 0.25, interests: 0.20, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 82, technical: 88, creativity: 60, communication: 65, leadership: 50, problemSolving: 88, adaptability: 75, research: 65 },
    interestTags: ['Technology', 'Programming', 'Software Architecture', 'Problem Solving'],
    workPreferenceProfile: { independent: 65, team: 80, structured: 75, creative: 65, leadership: 50 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Core Foundations & Algorithmic Problem Solving',
        duration: '0-3 Months',
        description: 'Master time/space complexity, core trees/graphs/dynamic programming, and Git workflows.',
        skills: ['Data Structures & Algorithms', 'Git & Version Control'],
        tasks: [
          { title: 'LeetCode / HackerRank DSA Mastery (100 Questions)', type: 'practice', estimatedHours: 50 },
          { title: 'Modular OOP Design Patterns in Java/TypeScript', type: 'learning', estimatedHours: 25 },
          { title: 'Algorithmic Efficiency & Big-O Benchmark Project', type: 'project', estimatedHours: 20 }
        ]
      }
    ]
  },
  {
    name: 'Frontend Developer',
    category: 'Software Development',
    icon: 'web',
    description: 'Craft stunning, responsive, and performant user interfaces for web and mobile using modern reactive frameworks.',
    salaryRange: { min: 75000, max: 135000, currency: 'USD', display: '$75k - $135k / yr' },
    growthRate: 'High Growth (+20%)',
    demandLevel: 'High',
    workEnvironment: 'Design & Product Squads / Digital Agencies / SaaS',
    roles: {
      entryLevel: ['Junior Frontend Developer', 'UI Engineer Trainee'],
      midLevel: ['Frontend Engineer', 'UI/UX Developer'],
      seniorLevel: ['Senior Frontend Architect', 'Design Systems Lead']
    },
    educationRequirements: ["Bachelor's in CS, Web Design, or verified portfolio"],
    requiredSkills: [
      { name: 'JavaScript / TypeScript', requiredLevel: 85, weight: 1.2, category: 'Technical' },
      { name: 'React / Next.js / Flutter', requiredLevel: 85, weight: 1.2, category: 'Tools & Frameworks' },
      { name: 'HTML & CSS / Tailwind', requiredLevel: 90, weight: 1.0, category: 'Technical' },
      { name: 'State Management', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'Responsive Web Design', requiredLevel: 85, weight: 0.9, category: 'Technical' },
      { name: 'Web Performance Optimization', requiredLevel: 70, weight: 0.8, category: 'Technical' }
    ],
    weights: { skills: 0.35, aptitude: 0.20, interests: 0.25, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 70, technical: 82, creativity: 82, communication: 75, leadership: 50, problemSolving: 80, adaptability: 80, research: 60 },
    interestTags: ['Design', 'Technology', 'Web Development', 'Mobile Apps', 'Creativity'],
    workPreferenceProfile: { independent: 60, team: 85, structured: 65, creative: 85, leadership: 45 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Modern Reactive Web & State Architecture',
        duration: '0-3 Months',
        description: 'TypeScript, Component Lifecycle, TailwindCSS, and client-side caching.',
        skills: ['JavaScript / TypeScript', 'React / Next.js / Flutter', 'HTML & CSS / Tailwind'],
        tasks: [
          { title: 'TypeScript Advanced Generics & Utility Types', type: 'learning', estimatedHours: 20 },
          { title: 'Interactive Dashboard with Component State & Dark Mode', type: 'project', estimatedHours: 30 }
        ]
      }
    ]
  },
  {
    name: 'Backend Developer',
    category: 'Software Development',
    icon: 'dns',
    description: 'Engineer high-throughput servers, microservices, secure authentication, and distributed relational/NoSQL databases.',
    salaryRange: { min: 85000, max: 155000, currency: 'USD', display: '$85k - $155k / yr' },
    growthRate: 'High Growth (+23%)',
    demandLevel: 'Very High',
    workEnvironment: 'Cloud & Infrastructure Teams / Enterprise Backend',
    roles: {
      entryLevel: ['Junior Backend Developer', 'API Developer'],
      midLevel: ['Backend Engineer', 'Microservices Engineer'],
      seniorLevel: ['Senior Backend Engineer', 'Principal Architect']
    },
    educationRequirements: ["Bachelor's in Computer Science or Software Engineering"],
    requiredSkills: [
      { name: 'Node.js / Go / Java', requiredLevel: 85, weight: 1.2, category: 'Technical' },
      { name: 'REST & GraphQL APIs', requiredLevel: 85, weight: 1.1, category: 'Technical' },
      { name: 'SQL & Database Indexing', requiredLevel: 80, weight: 1.1, category: 'Technical' },
      { name: 'MongoDB / Redis Caching', requiredLevel: 75, weight: 1.0, category: 'Tools & Frameworks' },
      { name: 'Authentication & Security', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'Microservices Architecture', requiredLevel: 70, weight: 0.8, category: 'Technical' }
    ],
    weights: { skills: 0.38, aptitude: 0.25, interests: 0.17, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 85, technical: 90, creativity: 55, communication: 65, leadership: 50, problemSolving: 88, adaptability: 70, research: 70 },
    interestTags: ['Technology', 'APIs', 'Databases', 'Cloud', 'System Architecture'],
    workPreferenceProfile: { independent: 70, team: 75, structured: 80, creative: 55, leadership: 45 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Server-Side Architecture & Database Mastery',
        duration: '0-3 Months',
        description: 'Node.js Express / NestJS, PostgreSQL indexing, JWT security, and Docker.',
        skills: ['Node.js / Go / Java', 'REST & GraphQL APIs', 'SQL & Database Indexing'],
        tasks: [
          { title: 'Secure RESTful API Engine with Rate Limiting & Auth', type: 'project', estimatedHours: 35 },
          { title: 'PostgreSQL Query Optimization & Database Sharding', type: 'practice', estimatedHours: 20 }
        ]
      }
    ]
  },
  {
    name: 'Full Stack Developer',
    category: 'Software Development',
    icon: 'devices',
    description: 'Bridge the complete software lifecycle from user-facing frontend experiences to cloud databases and scalable backends.',
    salaryRange: { min: 85000, max: 150000, currency: 'USD', display: '$85k - $150k / yr' },
    growthRate: 'High Growth (+27%)',
    demandLevel: 'Very High',
    workEnvironment: 'Startups / Product Squads / Fast-paced SaaS Companies',
    roles: {
      entryLevel: ['Junior Full Stack Developer'],
      midLevel: ['Full Stack Engineer'],
      seniorLevel: ['Senior Full Stack Architect', 'Engineering Lead']
    },
    educationRequirements: ["Bachelor's in CS or equivalent portfolio of shipped apps"],
    requiredSkills: [
      { name: 'JavaScript / TypeScript', requiredLevel: 85, weight: 1.2, category: 'Technical' },
      { name: 'React / Next.js / Flutter', requiredLevel: 80, weight: 1.0, category: 'Tools & Frameworks' },
      { name: 'Node.js / Express', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'SQL & NoSQL Databases', requiredLevel: 75, weight: 0.9, category: 'Technical' },
      { name: 'API Development & Integration', requiredLevel: 85, weight: 1.0, category: 'Technical' },
      { name: 'Cloud Deployment (AWS/Vercel)', requiredLevel: 70, weight: 0.8, category: 'Tools & Frameworks' }
    ],
    weights: { skills: 0.35, aptitude: 0.22, interests: 0.23, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 80, technical: 86, creativity: 75, communication: 72, leadership: 60, problemSolving: 85, adaptability: 85, research: 68 },
    interestTags: ['Technology', 'Full Stack', 'Web Development', 'Startups', 'Product Building'],
    workPreferenceProfile: { independent: 65, team: 80, structured: 65, creative: 75, leadership: 60 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Full Stack Web & Mobile App Delivery',
        duration: '0-3 Months',
        description: 'Ship complete end-to-end applications with state management, APIs, and cloud hosting.',
        skills: ['JavaScript / TypeScript', 'React / Next.js / Flutter', 'Node.js / Express'],
        tasks: [
          { title: 'Full Stack SaaS Application with Stripe Payments & Auth', type: 'project', estimatedHours: 45 }
        ]
      }
    ]
  },
  {
    name: 'Data Analyst',
    category: 'Data & AI',
    icon: 'analytics',
    description: 'Extract business insights from raw data, build interactive dashboards, and communicate trends to executive stakeholders.',
    salaryRange: { min: 65000, max: 115000, currency: 'USD', display: '$65k - $115k / yr' },
    growthRate: 'High Growth (+23%)',
    demandLevel: 'High',
    workEnvironment: 'Corporate Analytics / FinTech / E-commerce / Healthcare',
    roles: {
      entryLevel: ['Junior Data Analyst', 'BI Trainee'],
      midLevel: ['Senior Data Analyst', 'BI Developer'],
      seniorLevel: ['Lead Analytics Manager', 'Head of Business Intelligence']
    },
    educationRequirements: ["Bachelor's in Business Analytics, Statistics, Economics, CS, or Finance"],
    requiredSkills: [
      { name: 'SQL', requiredLevel: 85, weight: 1.3, category: 'Technical' },
      { name: 'Tableau / PowerBI', requiredLevel: 80, weight: 1.2, category: 'Tools & Frameworks' },
      { name: 'Excel & Advanced Formulas', requiredLevel: 85, weight: 1.0, category: 'Tools & Frameworks' },
      { name: 'Python for Data Analysis', requiredLevel: 70, weight: 0.9, category: 'Technical' },
      { name: 'Data Storytelling & Reporting', requiredLevel: 80, weight: 1.1, category: 'Soft Skills' }
    ],
    weights: { skills: 0.35, aptitude: 0.25, interests: 0.20, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 85, technical: 75, creativity: 68, communication: 82, leadership: 60, problemSolving: 80, adaptability: 70, research: 75 },
    interestTags: ['Data', 'Business', 'Finance', 'Analytics', 'Visualization'],
    workPreferenceProfile: { independent: 60, team: 80, structured: 80, creative: 65, leadership: 55 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'SQL, BI Dashboards & Business Metrics',
        duration: '0-3 Months',
        description: 'Advanced SQL queries, PowerBI dashboarding, KPI analysis, and executive reporting.',
        skills: ['SQL', 'Tableau / PowerBI', 'Excel & Advanced Formulas'],
        tasks: [
          { title: 'Interactive Sales & Retention BI Dashboard', type: 'project', estimatedHours: 25 }
        ]
      }
    ]
  },
  {
    name: 'Cybersecurity Analyst',
    category: 'Security & Infrastructure',
    icon: 'security',
    description: 'Protect enterprise infrastructure, detect cyber threats, perform vulnerability assessments, and implement zero-trust security.',
    salaryRange: { min: 80000, max: 145000, currency: 'USD', display: '$80k - $145k / yr' },
    growthRate: 'Very High Growth (+33% by 2030)',
    demandLevel: 'Very High',
    workEnvironment: 'Security Operations Center (SOC) / Defense / Banking / Remote',
    roles: {
      entryLevel: ['SOC Analyst Tier 1', 'Junior Security Specialist'],
      midLevel: ['Cyber Defense Analyst', 'Penetration Tester'],
      seniorLevel: ['Lead Security Architect', 'Chief Information Security Officer (CISO)']
    },
    educationRequirements: ["Bachelor's in Cybersecurity, Computer Networks, or relevant certifications (CompTIA Security+, CISSP, CEH)"],
    requiredSkills: [
      { name: 'Network Security & Protocols', requiredLevel: 85, weight: 1.2, category: 'Technical' },
      { name: 'Threat Hunting & SIEM Tools', requiredLevel: 80, weight: 1.1, category: 'Technical' },
      { name: 'Vulnerability Assessment', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'Linux System Administration', requiredLevel: 75, weight: 0.9, category: 'Technical' },
      { name: 'Incident Response & Forensics', requiredLevel: 75, weight: 1.0, category: 'Analytical' }
    ],
    weights: { skills: 0.35, aptitude: 0.28, interests: 0.17, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 88, technical: 86, creativity: 55, communication: 65, leadership: 55, problemSolving: 90, adaptability: 82, research: 80 },
    interestTags: ['Cybersecurity', 'Technology', 'Network Security', 'Problem Solving', 'Defense'],
    workPreferenceProfile: { independent: 70, team: 75, structured: 85, creative: 50, leadership: 55 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Network Fundamentals, Linux & Security Protocols',
        duration: '0-3 Months',
        description: 'TCP/IP, Wireshark packet analysis, Linux hardening, and SIEM monitoring.',
        skills: ['Network Security & Protocols', 'Linux System Administration'],
        tasks: [
          { title: 'SOC Lab: Investigating Malware Traffic & Packet Dumps', type: 'project', estimatedHours: 30 }
        ]
      }
    ]
  },
  {
    name: 'Cloud Engineer',
    category: 'Security & Infrastructure',
    icon: 'cloud',
    description: 'Design, configure, and scale secure cloud infrastructure, serverless systems, and multi-region architectures on AWS, Azure, or GCP.',
    salaryRange: { min: 90000, max: 160000, currency: 'USD', display: '$90k - $160k / yr' },
    growthRate: 'High Growth (+28%)',
    demandLevel: 'Very High',
    workEnvironment: 'Cloud Platform Squads / Enterprise IT / SaaS',
    roles: {
      entryLevel: ['Associate Cloud Engineer', 'Cloud Support Specialist'],
      midLevel: ['Cloud Solutions Architect', 'Cloud Infrastructure Engineer'],
      seniorLevel: ['Principal Cloud Architect', 'VP of Cloud Infrastructure']
    },
    educationRequirements: ["Bachelor's in CS, IT, or AWS/Azure/GCP Solutions Architect Certifications"],
    requiredSkills: [
      { name: 'AWS / Azure / GCP', requiredLevel: 85, weight: 1.3, category: 'Tools & Frameworks' },
      { name: 'Terraform & Infrastructure as Code', requiredLevel: 80, weight: 1.2, category: 'Technical' },
      { name: 'Docker & Kubernetes', requiredLevel: 75, weight: 1.0, category: 'Tools & Frameworks' },
      { name: 'Networking & Cloud Security', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'Linux & Shell Scripting', requiredLevel: 75, weight: 0.8, category: 'Technical' }
    ],
    weights: { skills: 0.38, aptitude: 0.24, interests: 0.18, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 84, technical: 89, creativity: 58, communication: 65, leadership: 50, problemSolving: 85, adaptability: 80, research: 70 },
    interestTags: ['Cloud', 'Technology', 'Infrastructure', 'DevOps', 'Scalability'],
    workPreferenceProfile: { independent: 70, team: 75, structured: 80, creative: 60, leadership: 50 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'AWS Core Services & Infrastructure as Code',
        duration: '0-3 Months',
        description: 'VPC, EC2, S3, IAM, Terraform automation, and serverless Lambda functions.',
        skills: ['AWS / Azure / GCP', 'Terraform & Infrastructure as Code'],
        tasks: [
          { title: 'Automated Multi-Tier Cloud Deployment via Terraform', type: 'project', estimatedHours: 35 }
        ]
      }
    ]
  },
  {
    name: 'DevOps Engineer',
    category: 'Security & Infrastructure',
    icon: 'all_inclusive',
    description: 'Automate build pipelines, container orchestration, monitoring, reliability engineering, and high-velocity delivery pipelines.',
    salaryRange: { min: 90000, max: 160000, currency: 'USD', display: '$90k - $160k / yr' },
    growthRate: 'High Growth (+26%)',
    demandLevel: 'Very High',
    workEnvironment: 'Site Reliability Engineering (SRE) / Continuous Delivery Teams',
    roles: {
      entryLevel: ['Junior DevOps Engineer', 'Build & Release Associate'],
      midLevel: ['DevOps Engineer', 'Site Reliability Engineer (SRE)'],
      seniorLevel: ['Lead DevOps Architect', 'Head of Platform Engineering']
    },
    educationRequirements: ["Bachelor's in CS, IT, or equivalent Linux/DevOps experience"],
    requiredSkills: [
      { name: 'CI/CD Pipelines (GitHub Actions / Jenkins)', requiredLevel: 85, weight: 1.2, category: 'Tools & Frameworks' },
      { name: 'Docker & Kubernetes', requiredLevel: 85, weight: 1.2, category: 'Tools & Frameworks' },
      { name: 'Linux System Administration', requiredLevel: 80, weight: 1.0, category: 'Technical' },
      { name: 'Monitoring & Observability (Prometheus/Grafana)', requiredLevel: 75, weight: 0.9, category: 'Tools & Frameworks' },
      { name: 'Python / Bash Scripting', requiredLevel: 80, weight: 0.9, category: 'Technical' }
    ],
    weights: { skills: 0.38, aptitude: 0.24, interests: 0.18, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 84, technical: 90, creativity: 55, communication: 68, leadership: 52, problemSolving: 88, adaptability: 82, research: 65 },
    interestTags: ['DevOps', 'Automation', 'Technology', 'Cloud', 'Infrastructure'],
    workPreferenceProfile: { independent: 65, team: 80, structured: 75, creative: 60, leadership: 50 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'CI/CD Pipelines & Container Orchestration',
        duration: '0-3 Months',
        description: 'Docker multi-stage builds, Kubernetes Helm charts, and automated testing pipelines.',
        skills: ['CI/CD Pipelines (GitHub Actions / Jenkins)', 'Docker & Kubernetes'],
        tasks: [
          { title: 'Zero-Downtime Blue/Green CI/CD Pipeline on Kubernetes', type: 'project', estimatedHours: 35 }
        ]
      }
    ]
  },
  {
    name: 'UI/UX Designer',
    category: 'Design & Product',
    icon: 'palette',
    description: 'Transform user needs and business requirements into intuitive, aesthetically delightful, and user-tested digital experiences.',
    salaryRange: { min: 70000, max: 130000, currency: 'USD', display: '$70k - $130k / yr' },
    growthRate: 'High Growth (+22%)',
    demandLevel: 'High',
    workEnvironment: 'Product Design Studios / SaaS Companies / Design Agencies',
    roles: {
      entryLevel: ['Junior UI/UX Designer', 'Product Design Intern'],
      midLevel: ['Product Designer', 'UX Researcher'],
      seniorLevel: ['Senior Design Lead', 'Design Director', 'VP of Design']
    },
    educationRequirements: ["Bachelor's in Design, Human-Computer Interaction (HCI), Fine Arts, or portfolio"],
    requiredSkills: [
      { name: 'Figma & Prototyping', requiredLevel: 90, weight: 1.3, category: 'Tools & Frameworks' },
      { name: 'User Research & Usability Testing', requiredLevel: 80, weight: 1.1, category: 'Analytical' },
      { name: 'Design Systems & UI Components', requiredLevel: 85, weight: 1.1, category: 'Technical' },
      { name: 'Wireframing & Information Architecture', requiredLevel: 85, weight: 1.0, category: 'Technical' },
      { name: 'Visual Hierarchy & Typography', requiredLevel: 85, weight: 1.0, category: 'Creative' }
    ],
    weights: { skills: 0.35, aptitude: 0.20, interests: 0.25, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 65, technical: 70, creativity: 94, communication: 82, leadership: 60, problemSolving: 80, adaptability: 80, research: 78 },
    interestTags: ['Design', 'Creativity', 'UI/UX', 'Art', 'Human-Computer Interaction'],
    workPreferenceProfile: { independent: 60, team: 85, structured: 60, creative: 95, leadership: 55 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Design Systems, Heuristics & Interactive Figma Prototypes',
        duration: '0-3 Months',
        description: 'Auto-layout, variables, WCAG accessibility, user interviews, and micro-interactions.',
        skills: ['Figma & Prototyping', 'Design Systems & UI Components'],
        tasks: [
          { title: 'Complete Mobile App Design System & High-Fidelity Prototype', type: 'project', estimatedHours: 35 }
        ]
      }
    ]
  },
  {
    name: 'Product Manager',
    category: 'Design & Product',
    icon: 'inventory_2',
    description: 'Own product vision, roadmap strategy, cross-functional engineering execution, and customer metrics from concept to market launch.',
    salaryRange: { min: 95000, max: 170000, currency: 'USD', display: '$95k - $170k / yr' },
    growthRate: 'High Growth (+20%)',
    demandLevel: 'Very High',
    workEnvironment: 'Cross-functional Agile Squads / Tech Companies / Startups',
    roles: {
      entryLevel: ['Associate Product Manager (APM)', 'Product Analyst'],
      midLevel: ['Product Manager', 'Technical PM'],
      seniorLevel: ['Senior Product Manager', 'Group PM', 'Chief Product Officer (CPO)']
    },
    educationRequirements: ["Bachelor's or Master's in Business, Computer Science, Engineering or MBA"],
    requiredSkills: [
      { name: 'Product Strategy & Roadmap', requiredLevel: 85, weight: 1.2, category: 'Domain' },
      { name: 'User Empathy & Customer Discovery', requiredLevel: 85, weight: 1.1, category: 'Soft Skills' },
      { name: 'Agile & Scrum Execution', requiredLevel: 80, weight: 1.0, category: 'Domain' },
      { name: 'Data Analysis & Metrics (A/B Testing)', requiredLevel: 75, weight: 1.0, category: 'Analytical' },
      { name: 'Stakeholder Communication & Leadership', requiredLevel: 90, weight: 1.2, category: 'Soft Skills' }
    ],
    weights: { skills: 0.30, aptitude: 0.28, interests: 0.22, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 80, technical: 70, creativity: 80, communication: 92, leadership: 90, problemSolving: 85, adaptability: 85, research: 75 },
    interestTags: ['Product Management', 'Business', 'Leadership', 'Technology', 'Strategy'],
    workPreferenceProfile: { independent: 50, team: 95, structured: 70, creative: 80, leadership: 90 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Product Discovery, PRD Writing & Metric Frameworks',
        duration: '0-3 Months',
        description: 'OKRs, user journey mapping, prioritization matrices (RICE/MoSCoW), and feature specs.',
        skills: ['Product Strategy & Roadmap', 'User Empathy & Customer Discovery'],
        tasks: [
          { title: 'Complete Product Requirement Document (PRD) & GTM Plan', type: 'project', estimatedHours: 30 }
        ]
      }
    ]
  },
  {
    name: 'Business Analyst',
    category: 'Business & Finance',
    icon: 'business_center',
    description: 'Bridge business strategy with technological solutions by analyzing organizational processes, financial models, and operational workflows.',
    salaryRange: { min: 70000, max: 125000, currency: 'USD', display: '$70k - $125k / yr' },
    growthRate: 'Moderate to High (+18%)',
    demandLevel: 'High',
    workEnvironment: 'Consulting Firms / Enterprise IT / Banking / Corporate Strategy',
    roles: {
      entryLevel: ['Junior Business Analyst', 'Process Associate'],
      midLevel: ['Business Systems Analyst', 'Operations Consultant'],
      seniorLevel: ['Senior BA Manager', 'Director of Business Architecture']
    },
    educationRequirements: ["Bachelor's in Business Administration, Finance, Information Systems, or Economics"],
    requiredSkills: [
      { name: 'Requirements Gathering & Process Modeling', requiredLevel: 85, weight: 1.2, category: 'Domain' },
      { name: 'Data Analysis & Excel/SQL', requiredLevel: 80, weight: 1.1, category: 'Technical' },
      { name: 'Business Communication', requiredLevel: 85, weight: 1.1, category: 'Soft Skills' },
      { name: 'Financial & ROI Modeling', requiredLevel: 75, weight: 1.0, category: 'Analytical' },
      { name: 'Agile Business Analysis', requiredLevel: 75, weight: 0.9, category: 'Domain' }
    ],
    weights: { skills: 0.32, aptitude: 0.28, interests: 0.20, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 84, technical: 72, creativity: 62, communication: 88, leadership: 75, problemSolving: 82, adaptability: 75, research: 75 },
    interestTags: ['Business', 'Finance', 'Strategy', 'Management', 'Problem Solving'],
    workPreferenceProfile: { independent: 55, team: 85, structured: 85, creative: 60, leadership: 70 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Business Process Mapping & Financial Feasibility',
        duration: '0-3 Months',
        description: 'BPMN process diagrams, gap analysis, cost-benefit models, and user story generation.',
        skills: ['Requirements Gathering & Process Modeling', 'Financial & ROI Modeling'],
        tasks: [
          { title: 'Enterprise Digital Transformation Business Case Study', type: 'project', estimatedHours: 30 }
        ]
      }
    ]
  },
  {
    name: 'Financial Analyst',
    category: 'Business & Finance',
    icon: 'account_balance',
    description: 'Perform valuation analysis, portfolio forecasting, risk management, and capital allocation models for investments and enterprises.',
    salaryRange: { min: 75000, max: 140000, currency: 'USD', display: '$75k - $140k / yr' },
    growthRate: 'Moderate Growth (+15%)',
    demandLevel: 'High',
    workEnvironment: 'Investment Banks / Wealth Management / Corporate Treasury',
    roles: {
      entryLevel: ['Junior Financial Analyst', 'Equity Research Associate'],
      midLevel: ['Senior Financial Analyst', 'Portfolio Strategist'],
      seniorLevel: ['VP of Finance', 'Chief Financial Officer (CFO)']
    },
    educationRequirements: ["Bachelor's in Finance, Economics, Accounting, Mathematics, or CFA Level 1+"],
    requiredSkills: [
      { name: 'Financial Modeling & DCF Valuation', requiredLevel: 85, weight: 1.3, category: 'Domain' },
      { name: 'Advanced Excel & Financial Functions', requiredLevel: 90, weight: 1.2, category: 'Tools & Frameworks' },
      { name: 'Accounting & Financial Statements', requiredLevel: 85, weight: 1.1, category: 'Domain' },
      { name: 'Market Research & Macroeconomics', requiredLevel: 80, weight: 1.0, category: 'Analytical' },
      { name: 'Python for Quant Finance', requiredLevel: 65, weight: 0.8, category: 'Technical' }
    ],
    weights: { skills: 0.35, aptitude: 0.30, interests: 0.15, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 90, technical: 75, creativity: 50, communication: 75, leadership: 65, problemSolving: 85, adaptability: 68, research: 82 },
    interestTags: ['Finance', 'Economics', 'Business', 'Investment', 'Mathematics'],
    workPreferenceProfile: { independent: 70, team: 70, structured: 90, creative: 45, leadership: 60 },
    roadmapTemplate: [
      {
        phase: 1,
        title: '3-Statement Financial Modeling & Valuation',
        duration: '0-3 Months',
        description: 'Income statement, balance sheet, cash flow integration, DCF valuation, and sensitivity tables.',
        skills: ['Financial Modeling & DCF Valuation', 'Advanced Excel & Financial Functions'],
        tasks: [
          { title: 'Discounted Cash Flow (DCF) Valuation Model of a Public Tech Firm', type: 'project', estimatedHours: 30 }
        ]
      }
    ]
  },
  {
    name: 'Research Scientist',
    category: 'Research & Science',
    icon: 'biotech',
    description: 'Conduct foundational scientific research, publish novel algorithmic discoveries, and push the state-of-the-art in academic and industrial labs.',
    salaryRange: { min: 100000, max: 190000, currency: 'USD', display: '$100k - $190k / yr' },
    growthRate: 'High Growth (+21%)',
    demandLevel: 'High',
    workEnvironment: 'Corporate R&D Labs (Google DeepMind, OpenAI, Microsoft Research) / Academic Universities',
    roles: {
      entryLevel: ['Research Assistant', 'Postdoctoral Fellow'],
      midLevel: ['Staff Research Scientist', 'Principal Investigator'],
      seniorLevel: ['Distinguished Scientist', 'Director of Research']
    },
    educationRequirements: ["Ph.D. or Master's with published peer-reviewed research in top conferences/journals"],
    requiredSkills: [
      { name: 'Scientific Methodology & Experimentation', requiredLevel: 95, weight: 1.3, category: 'Analytical' },
      { name: 'Mathematical Foundations & Proofs', requiredLevel: 90, weight: 1.2, category: 'Analytical' },
      { name: 'Academic Paper Writing & Peer Review', requiredLevel: 90, weight: 1.1, category: 'Soft Skills' },
      { name: 'Python / C++ Simulation', requiredLevel: 85, weight: 1.0, category: 'Technical' },
      { name: 'Deep Learning & Novel Architectures', requiredLevel: 85, weight: 1.1, category: 'Technical' }
    ],
    weights: { skills: 0.35, aptitude: 0.30, interests: 0.15, workPreferences: 0.10, challenge: 0.10 },
    aptitudeProfile: { analytical: 95, technical: 88, creativity: 85, communication: 75, leadership: 50, problemSolving: 95, adaptability: 75, research: 98 },
    interestTags: ['Research', 'Science', 'Mathematics', 'Artificial Intelligence', 'Academia'],
    workPreferenceProfile: { independent: 85, team: 65, structured: 60, creative: 85, leadership: 45 },
    roadmapTemplate: [
      {
        phase: 1,
        title: 'Literature Review, Experimental Design & Replication',
        duration: '0-3 Months',
        description: 'Read SOTA papers, replicate published benchmarks, formulate novel hypotheses, and write reproducible code.',
        skills: ['Scientific Methodology & Experimentation', 'Mathematical Foundations & Proofs'],
        tasks: [
          { title: 'Replication and Benchmark Analysis of a SOTA NeurIPS Paper', type: 'project', estimatedHours: 40 }
        ]
      }
    ]
  }
];

module.exports = careersSeed;
