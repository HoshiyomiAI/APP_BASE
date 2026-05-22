const { db } = require('../db');
const ApiResponse = require('../utils/response');

exports.getHistory = (req, res) => {
  const query = 'SELECT * FROM history ORDER BY created_at DESC';
  db.all(query, [], (err, rows) => {
    if (err) {
      return ApiResponse.error(res, 500, 'Database error');
    }
    return ApiResponse.success(res, rows, 'History retrieved successfully');
  });
};

exports.addHistory = (req, res) => {
  const { user_id = 'default', action, result } = req.body;
  if (!action) {
    return ApiResponse.error(res, 400, 'Action is required');
  }

  const query = 'INSERT INTO history (user_id, action, result) VALUES (?, ?, ?)';
  db.run(query, [user_id, action, result], function(err) {
    if (err) {
      return ApiResponse.error(res, 500, 'Database error');
    }
    return ApiResponse.success(res, { id: this.lastID, user_id, action, result }, 'History added');
  });
};
