const express = require('express');
const router = express.Router();
const historyController = require('../controllers/historyController');
const ApiResponse = require('../utils/response');

// 基础健康检查
router.get('/ping', (req, res) => {
  ApiResponse.success(res, { timestamp: Date.now() }, 'pong');
});

// 历史记录路由
router.get('/history', historyController.getHistory);
router.post('/history', historyController.addHistory);

module.exports = router;
