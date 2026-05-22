class ApiResponse {
  static success(res, data = null, message = 'Success') {
    return res.status(200).json({
      code: 200,
      message,
      data
    });
  }

  static error(res, code = 400, message = 'Error', data = null) {
    return res.status(code).json({
      code,
      message,
      data
    });
  }
}

module.exports = ApiResponse;
