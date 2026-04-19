import * as Joi from 'joi';

export const envValidationSchema = Joi.object({
  NODE_ENV: Joi.string()
    .valid('development', 'test', 'production')
    .default('development'),

  PORT: Joi.number().default(3000),

  DATABASE_URL: Joi.string().required(),

  APP_TIMEZONE: Joi.string().default('Asia/Kolkata'),

  JWT_SECRET: Joi.string().min(12).required(),

  GEMINI_API_KEY: Joi.string().allow('').optional(),
});