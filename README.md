# IT 运维智能工单系统

员工提交运维工单后，AI 自动完成故障分类、知识库检索与初步排查建议；运维人员在后台处理、更新状态与结果；管理员维护知识库；另有一个可调用工具查改工单的对话助手。

三端一体：**Vue 3 前端**（5173）· **SpringBoot 后端**（8080）· **FastAPI + LangChain Agent**（8000）。

---

## 目录结构

```
.
├── init.sql                  # MySQL 建库建表 + 演示账号 + 样例知识
├── 运维知识库管理.xlsx        # 知识库初始语料（20 条 SOP，用于批量导入）
├── IT运维智能工单系统.xmind   # 架构与功能脑图
├── 模块实现详解-工单.docx     # 各模块实现、设计取舍与已知问题
├── ticket-backend/           # SpringBoot 3.2 + MyBatis-Plus + Sa-Token + MySQL
├── ticket-agent/             # FastAPI + LangChain Agent + Milvus + Ollama
└── ticket-frontend/          # Vue 3 + Vite + Element Plus
```

## 依赖环境

| 组件 | 要求 | 说明 |
|---|---|---|
| JDK | 17+ | 后端编译运行 |
| Maven | 3.8+ | 后端构建 |
| Node.js | 20.19+ / 22.12+ | Vite 8 要求 |
| Python | 3.10+ | Agent 服务（实测 3.10.10 conda 环境） |
| MySQL | 8.x | 业务数据，库名 `ticket_agent` |
| Milvus | 2.x | 向量检索，默认 `127.0.0.1:19530` |
| Ollama | — | 本地 embedding，模型 `bge-m3`（1024 维） |
| 大模型 API | — | OpenAI 兼容协议（DeepSeek 等），在 `.env` 配置 |

## 快速启动

```bash
# 1. 数据库：创建库表、演示账号与样例知识
mysql -uroot -p < init.sql

# 2. 准备向量化模型（一次性）
ollama pull bge-m3

# 3. Agent 服务（8000）
cd ticket-agent
cp .env.example .env        # 填 OPENAI_API_KEY 等
pip install -r requirements.txt
python -m app.main

# 4. 后端（8080，context-path=/api）
cd ticket-backend
mvn spring-boot:run

# 5. 前端（5173）
cd ticket-frontend
npm install
npm run dev
```

浏览器打开 `http://localhost:5173`。

## 默认账号

| 账号 | 密码 | 角色 |
|---|---|---|
| `employee` | `123456` | 员工（提交工单） |
| `employee2` | `123456` | 员工 |
| `admin` | `admin123` | 管理员（可管理知识库） |

> 教学项目，密码为明文存储，切勿直接用于生产环境。

## 说明

- Agent 的向量维度写在 `ticket-agent/app/vector_store.py` 的 `VECTOR_DIM = 1024`，更换 embedding 模型时必须同步修改并重建 Milvus 集合。
- 知识库初始样例由 `init.sql` 写入 MySQL，向量需通过「知识库管理」新增或调用 `POST :8000/knowledge/add` 写入 Milvus。
- 更多实现细节与已知问题见 `模块实现详解-工单.docx`。
