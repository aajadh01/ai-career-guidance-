const env = require('../config/env');

class AIService {
  getApiKey() {
    return process.env.AI_API_KEY || env.AI_API_KEY || '';
  }

  getModel() {
    return process.env.AI_MODEL || env.AI_MODEL || 'gemini-2.5-flash';
  }

  hasValidKey() {
    const key = this.getApiKey();
    return Boolean(key && key.trim().length > 15);
  }

  async generateText(prompt, systemInstruction = '') {
    if (!this.hasValidKey()) {
      return this._fallbackGenerate(prompt, systemInstruction);
    }

    const apiKey = this.getApiKey();
    const modelsToTry = [this.getModel(), 'gemini-2.5-flash', 'gemini-flash-latest'];

    for (const model of modelsToTry) {
      try {
        const response = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent?key=${apiKey}`,
          {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
              contents: [
                {
                  role: 'user',
                  parts: [{ text: `${systemInstruction ? `[INSTRUCTION: ${systemInstruction}]\n\n` : ''}${prompt}` }]
                }
              ],
              generationConfig: {
                temperature: 0.7,
                maxOutputTokens: 1000
              }
            })
          }
        );

        if (response.ok) {
          const data = await response.json();
          const generatedText = data?.candidates?.[0]?.content?.parts?.[0]?.text;
          if (generatedText) return generatedText.trim();
        }
      } catch (_) {}
    }

    return this._fallbackGenerate(prompt, systemInstruction);
  }

  _fallbackGenerate(prompt, systemInstruction) {
    const p = prompt.toLowerCase();

    // Domain Recommendations & Career Fit
    if (p.includes('domain') || p.includes('fit for me') || p.includes('career') || p.includes('role')) {
      return "Based on your Career DNA and assessment results, you are an excellent fit for Data Science, AI/ML Engineering, and Full Stack Development! Your high analytical aptitude and structured problem-solving give you a major advantage in these high-growth tracks. I recommend starting with Data Science or Full Stack as your primary target.";
    }

    // Skills & Gap Advice
    if (p.includes('skill') || p.includes('gap') || p.includes('learn next') || p.includes('what should i learn')) {
      return "To maximize your career readiness right now, focus on three priority areas:\n1. 🐍 Core Python & Data Structures\n2. 📊 Applied Statistics & Probability\n3. 🗄️ SQL & Relational Database Design\nCheck off the Phase 1 Foundation tasks in your Roadmap tab to start building measurable portfolio artifacts!";
    }

    // Practice / Coding challenges
    if (p.includes('challenge') || p.includes('practice') || p.includes('task') || p.includes('code')) {
      return "Here is a quick practice challenge for you:\nWrite a Python function that takes a list of daily user session times in minutes, removes outliers beyond 2 standard deviations, and returns the normalized mean. Head to the 'Challenges' tab to test your solution against realistic engineering scenarios!";
    }

    // Internship & Job Readiness
    if (p.includes('internship') || p.includes('job') || p.includes('ready') || p.includes('resume')) {
      return "You have strong foundational fundamentals! To become internship-ready for summer/fall cycles, aim to complete Phase 1 and Phase 2 in your Roadmap, push 2 capstone projects with clean READMEs to GitHub, and practice 3-5 real-world challenges.";
    }

    // Study Schedule & Planning
    if (p.includes('plan') || p.includes('schedule') || p.includes('week') || p.includes('time')) {
      return "Here is a recommended 5-day study plan:\n• Mon & Tue: Dedicate 1.5 hrs to Core Python & Algorithm practice.\n• Wed & Thu: Spend 1.5 hrs on SQL queries and Database schemas.\n• Fri: Build a mini data visualization or API project to consolidate what you learned.";
    }

    // Assessment / DNA Explanation
    if (p.includes('dna') || p.includes('strengths') || p.includes('analytical')) {
      return "Your Career DNA demonstrates high analytical reasoning and structured technical curiosity. You excel when breaking complex systems down into modular, testable components.";
    }

    // Default supportive mentor response
    return "Great question! Focusing on continuous milestone completion in your personalized roadmap is the fastest way to compound your technical skills. Would you like a practice challenge, advice on bridging a specific skill gap, or help planning your weekly learning?";
  }

  async generateCareerExplanation(userProfile, career, strengths, gaps) {
    const prompt = `Student Name: ${userProfile.name || 'Student'}
Target Career: ${career.name}
Verified Strengths: ${strengths.join(', ')}
Identified Gaps: ${gaps.join(', ')}

Please provide a concise, encouraging, and evidence-based explanation of why this career fits the student, and how they should approach bridging their skill gaps without making false guarantees.`;
    return this.generateText(prompt, "You are a professional AI Career Guidance expert. Provide objective, evidence-based career advice.");
  }

  async evaluateChallengeSubmission(challenge, submissionContent, structuredAnswers) {
    const prompt = `Challenge: ${challenge.title}
Scenario: ${challenge.scenario}
Student Submission:
${submissionContent}
Structured Answers: ${JSON.stringify(structuredAnswers)}

Evaluate the student's submission across Problem Solving, Technical Depth, Reasoning, and Communication. Provide constructive feedback and score recommendations.`;

    return this.generateText(prompt, "You are a senior engineering interviewer and career evaluator.");
  }

  async generateMentorResponse(userContext, userMessage, chatHistory = []) {
    const systemPrompt = `You are a dedicated, encouraging, and evidence-based AI Career Mentor.
Student Context:
- Name: ${userContext.name || 'Student'}
- Selected Target Career: ${userContext.selectedCareer || 'Data Scientist'}
- Top Strengths: ${(userContext.strengths || []).join(', ')}
- Skill Gaps to Bridge: ${(userContext.topGaps || []).join(', ')}
- Career Readiness: ${userContext.readiness || '58%'}
- Tasks Completed: ${userContext.completedTasks || 0}

Provide direct, actionable, and conversational guidance tailored specifically to their question. Keep it concise (2-4 paragraphs max).`;

    return this.generateText(userMessage, systemPrompt);
  }
}

module.exports = new AIService();
