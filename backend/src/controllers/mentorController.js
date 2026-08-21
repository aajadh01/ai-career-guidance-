const aiService = require('../services/aiService');
const inMemoryStore = require('../utils/inMemoryStore');

// @desc   Send message to AI Mentor and receive contextual response
// @route  POST /api/mentor/chat
// @access Private
const chatWithMentor = async (req, res, next) => {
  try {
    const { message } = req.body;
    const user = req.user;

    if (!message || message.trim().length === 0) {
      return res.status(400).json({ success: false, error: 'Message cannot be empty' });
    }

    const assessment = inMemoryStore.assessments.filter(a => a.userId === user._id).pop();
    const progress = inMemoryStore.progresses.find(p => p.userId === user._id);
    const selectedCareerName = user.selectedCareerId ? (inMemoryStore.careers.find(c => c._id === user.selectedCareerId)?.name || 'Data Scientist') : 'Data Scientist';

    const userContext = {
      name: user.name,
      selectedCareer: selectedCareerName,
      strengths: assessment ? assessment.strengths : ['Analytical Problem Solving', 'Logic'],
      topGaps: ['Statistics & Probability', 'Machine Learning', 'Deep Learning'],
      readiness: progress ? `${progress.careerReadinessScore}%` : '58%',
      completedTasks: progress ? progress.completedTasksCount : 2
    };

    const userMsg = {
      _id: `msg_${Date.now()}`,
      userId: user._id,
      role: 'user',
      content: message,
      createdAt: new Date()
    };
    inMemoryStore.chatMessages.push(userMsg);

    const userHistory = inMemoryStore.chatMessages.filter(m => m.userId === user._id).slice(-8);

    const mentorReplyText = await aiService.generateMentorResponse(userContext, message, userHistory);

    const assistantMsg = {
      _id: `msg_${Date.now() + 1}`,
      userId: user._id,
      role: 'assistant',
      content: mentorReplyText,
      createdAt: new Date()
    };
    inMemoryStore.chatMessages.push(assistantMsg);

    res.json({
      success: true,
      data: {
        reply: mentorReplyText,
        message: assistantMsg
      }
    });
  } catch (error) {
    next(error);
  }
};

// @desc   Get chat history with AI mentor
// @route  GET /api/mentor/history
// @access Private
const getChatHistory = async (req, res, next) => {
  try {
    const messages = inMemoryStore.chatMessages.filter(m => m.userId === req.user._id);

    res.json({
      success: true,
      count: messages.length,
      data: messages
    });
  } catch (error) {
    next(error);
  }
};

module.exports = {
  chatWithMentor,
  getChatHistory
};
