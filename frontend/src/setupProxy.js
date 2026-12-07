const { createProxyMiddleware } = require('http-proxy-middleware');

module.exports = (app) => {
  app.use(createProxyMiddleware({
    pathFilter: '/api',
    target: process.env.SHELTER_BACKEND_URL || 'http://localhost:65534',
  }));
};
