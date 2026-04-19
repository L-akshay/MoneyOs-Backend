export default () => ({
  app: {
    nodeEnv: process.env.NODE_ENV ?? 'development',
    port: parseInt(process.env.PORT ?? '3000', 10),
    timezone: process.env.APP_TIMEZONE ?? 'Asia/Kolkata',
  },
  database: {
    url: process.env.DATABASE_URL ?? '',
  },
  auth: {
    jwtSecret: process.env.JWT_SECRET ?? '',
  },
  ai: {
    geminiApiKey: process.env.GEMINI_API_KEY ?? '',
  },
});