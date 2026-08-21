const env = require('./env');

const getAIConfig = () => {
  return {
    apiKey: env.AI_API_KEY,
    model: env.AI_MODEL,
    hasApiKey: Boolean(env.AI_API_KEY && env.AI_API_KEY.trim().length > 0)
  };
};

module.exports = {
  getAIConfig
};
