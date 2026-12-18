-- ============================================================
-- IT运维工单智能Agent系统 —— MySQL 建表脚本
-- 教学项目：为方便演示，密码采用明文存储，仅供教学，请勿用于生产
-- ============================================================

CREATE DATABASE IF NOT EXISTS ticket_agent
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE ticket_agent;

-- ------------------------------------------------------------
-- 用户表：仅支持 2 种角色 employee(员工) / admin(运维管理员)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS t_user;
CREATE TABLE t_user (
    id          BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '用户ID',
    username    VARCHAR(50)  NOT NULL UNIQUE COMMENT '登录账号',
    password    VARCHAR(50)  NOT NULL COMMENT '密码（教学用明文）',
    real_name   VARCHAR(50)           COMMENT '真实姓名',
    role        VARCHAR(20)  NOT NULL DEFAULT 'employee' COMMENT '角色：employee/admin',
    create_time DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ------------------------------------------------------------
-- 工单表：员工提交故障工单的载体
-- ------------------------------------------------------------
DROP TABLE IF EXISTS t_ticket;
CREATE TABLE t_ticket (
    id               BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '工单ID',
    title            VARCHAR(200) NOT NULL COMMENT '工单标题',
    description      TEXT         NOT NULL COMMENT '故障详细描述',
    fault_type       VARCHAR(50)           COMMENT '故障类型：network/hardware/software/account',
    status           VARCHAR(20)  NOT NULL DEFAULT 'PENDING'
                     COMMENT '状态：PENDING/PROCESSING/RESOLVED/CLOSED',
    submitter_id     BIGINT       NOT NULL COMMENT '提交人ID',
    assignee_id      BIGINT                 COMMENT '处理人ID（管理员）',
    ai_suggestion      TEXT                  COMMENT 'Agent 生成的初步建议（JSON 字符串）',
    similar_tickets    TEXT                  COMMENT 'Agent 检索到的相似历史工单（JSON 字符串）',
    similar_knowledge  TEXT                  COMMENT 'Agent 检索到的知识库参考（JSON 字符串）',
    resolution         TEXT                  COMMENT '处理结果',
    create_time      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time      DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_submitter (submitter_id),
    INDEX idx_status    (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工单表';

-- ------------------------------------------------------------
-- 知识库表：存储运维知识原文（向量由 AI Agent 服务同步到 Milvus）
-- ------------------------------------------------------------
DROP TABLE IF EXISTS t_knowledge;
CREATE TABLE t_knowledge (
    id           BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT '知识ID',
    title        VARCHAR(200) NOT NULL COMMENT '知识标题',
    content      TEXT         NOT NULL COMMENT '知识内容',
    category     VARCHAR(50)           COMMENT '所属分类：network/hardware/software/account',
    creator_id   BIGINT                COMMENT '创建人ID',
    create_time  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='知识库表';

-- ============================================================
-- 初始数据：演示账号 + 几条知识库样例
-- ============================================================

-- 用户
INSERT INTO t_user (username, password, real_name, role) VALUES
('employee', '123456',  '张三', 'employee'),
('employee2','123456',  '李四', 'employee'),
('admin',    'admin123','王五', 'admin');

-- 知识库样例（仅作初始数据，便于演示效果）
INSERT INTO t_knowledge (title, content, category, creator_id) VALUES
('无法连接内网排查',
 '1. 先确认网线/WiFi 是否连接\n2. ipconfig 查看是否获取到内网 IP\n3. ping 内网网关\n4. 检查代理/VPN 客户端是否启动',
 'network', 3);

-- ============================================================
-- 若你之前已经跑过旧版 init.sql，请单独执行下面这行给已存在的表加列：
--   ALTER TABLE t_ticket ADD COLUMN similar_knowledge TEXT COMMENT '知识库参考（JSON 字符串）';
-- ============================================================
