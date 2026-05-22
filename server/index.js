const app = require('./src/app');
const db = require('./src/db');
require('dotenv').config();

const PORT = process.env.PORT || 3000;

// 初始化数据库后启动服务
db.initDb().then(() => {
  app.listen(PORT, () => {
    console.log(`Server is running on http://localhost:${PORT}`);
  });
}).catch(err => {
  console.error('Failed to initialize database:', err);
});
