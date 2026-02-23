-- 饥荒联机版防具模组信息文件
-- Don't Starve Together Armor Mod Info

-- 模组基本信息
name = "我的防具模组"  -- 模组显示名称
description = "一个自定义的防具模组"  -- 模组描述
author = "作者名"  -- 作者名称
version = "1.0.0"  -- 版本号

-- 论坛帖子链接（可选）
forumthread = ""

-- API 版本（DST 当前版本为 10）
api_version = 10

-- 游戏兼容性
dst_compatible = true  -- 联机版兼容
dont_starve_compatible = false  -- 单机版不兼容
reign_of_giants_compatible = false  -- 巨人的统治 DLC 不兼容
shipwrecked_compatible = false  -- 海难 DLC 不兼容

-- 模组类型
all_clients_require_mod = true  -- 所有客户端都需要此模组
client_only_mod = false  -- 不是纯客户端模组

-- 模组图标
icon_atlas = "modicon.xml"
icon = "modicon.tex"

-- 服务器筛选标签
server_filter_tags = {
    "armor",  -- 防具标签
    "equipment"  -- 装备标签
}

-- 配置选项（可选）
configuration_options = {
    {
        name = "armor_durability",
        label = "防具耐久度",
        options = {
            {description = "低", data = 500},
            {description = "中", data = 1000},
            {description = "高", data = 2000},
        },
        default = 1000,
    },
    {
        name = "armor_defense",
        label = "防御值(%)",
        options = {
            {description = "50%", data = 0.5},
            {description = "70%", data = 0.7},
            {description = "80%", data = 0.8},
            {description = "95%", data = 0.95},
        },
        default = 0.8,
    },
}
