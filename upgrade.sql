-- POETIZE 功能升级 SQL 脚本
-- 此脚本为可选执行，用于初始化自定义CSS配置

-- 插入自定义CSS配置项（如果不存在）
INSERT INTO `sys_config` (`config_name`, `config_key`, `config_value`, `config_type`) 
SELECT '自定义CSS样式', 'website.custom.css', '', '2'
WHERE NOT EXISTS (
    SELECT 1 FROM `sys_config` WHERE `config_key` = 'website.custom.css'
);

-- 验证插入结果
SELECT * FROM `sys_config` WHERE `config_key` = 'website.custom.css';