import express from 'express';
import { healthRouter } from './routes/health.js';
import { errorHandler } from './lib/errors.js';

export const app = express();

// Middleware
app.use(express.json());

// Routes
app.use('/health', healthRouter);

// Error handling
app.use(errorHandler);

// 404 handler
app.use((_req, res) => {
  res.status(404).json({
    error: {
      code: 'NOT_FOUND',
      message: 'Endpoint not found',
    },
  });
});
