-- 饥荒联机版防具模组主文件
-- Don't Starve Together Armor Mod Main

-- 声明全局变量
local require = GLOBAL.require
local STRINGS = GLOBAL.STRINGS
local Ingredient = GLOBAL.Ingredient
local RECIPETABS = GLOBAL.RECIPETABS
local TECH = GLOBAL.TECH

-- 预制体文件列表（替换为你的防具名称）
PrefabFiles = {
    "my_armor",  -- 防具预制体文件名
}

-- 资源文件列表
Assets = {
    -- 物品栏图标
    Asset("ATLAS", "images/inventoryimages/my_armor.xml"),
    Asset("IMAGE", "images/inventoryimages/my_armor.tex"),
    
    -- 如果有自定义动画，添加以下内容
    -- Asset("ANIM", "anim/my_armor.zip"),
}

-- 将物品图标添加到小地图
AddMinimapAtlas("images/inventoryimages/my_armor.xml")

-- 获取配置选项
local armor_durability = GetModConfigData("armor_durability") or 1000
local armor_defense = GetModConfigData("armor_defense") or 0.8

-- 物品名称和描述
STRINGS.NAMES.MY_ARMOR = "我的防具"
STRINGS.RECIPE_DESC.MY_ARMOR = "一件强大的防具"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MY_ARMOR = "这看起来很结实！"

-- 可选：为不同角色添加特殊描述
STRINGS.CHARACTERS.WILSON.DESCRIBE.MY_ARMOR = "科学的力量！"
STRINGS.CHARACTERS.WILLOW.DESCRIBE.MY_ARMOR = "希望它不会着火。"
STRINGS.CHARACTERS.WOLFGANG.DESCRIBE.MY_ARMOR = "强壮的盔甲！"

-- 制作配方
--[[
常用制作栏 (RECIPETABS):
- RECIPETABS.WAR        战斗
- RECIPETABS.ARMOUR     防具（部分版本）
- RECIPETABS.SURVIVAL   生存
- RECIPETABS.TOOLS      工具
- RECIPETABS.LIGHT      照明
- RECIPETABS.MAGIC      魔法
- RECIPETABS.DRESS      服装
- RECIPETABS.ANCIENT    远古

科技等级 (TECH):
- TECH.NONE             无需科技
- TECH.SCIENCE_ONE      科学机器 (一本)
- TECH.SCIENCE_TWO      炼金引擎 (二本)
- TECH.MAGIC_TWO        暗影操纵者 (魔法二本)
- TECH.MAGIC_THREE      远古伪科学站 (魔法三本)
- TECH.ANCIENT_TWO      远古科技
- TECH.CELESTIAL_ONE    天体科技

常用材料 (Ingredient):
- rope                  草绳
- goldnugget            金块
- log                   木头
- cutstone              石砖
- silk                  蜘蛛丝
- pigskin               猪皮
- beefalowool           牛毛
- livinglog             活木
- nightmarefuel         噩梦燃料
- thulecite             铥矿石
- horrorfuel            恐惧燃料
]]

AddRecipe2(
    "my_armor",  -- 物品名称（必须与预制体名称一致）
    {
        Ingredient("rope", 3),  -- 草绳 x3
        Ingredient("goldnugget", 5),  -- 金块 x5
        Ingredient("silk", 6),  -- 蜘蛛丝 x6
    },
    TECH.SCIENCE_TWO,  -- 需要炼金引擎
    {
        placer = nil,
        min_spacing = 0,
        atlas = "images/inventoryimages/my_armor.xml",
        image = "my_armor.tex",
    },
    {"ARMOUR", "WAR"}  -- 出现在防具和战斗栏
)

-- 可选：添加到角色起始物品
-- AddPrefabPostInit("wilson", function(inst)
--     inst.components.inventory:GiveItem(SpawnPrefab("my_armor"))
-- end)

-- 可选：修改防具属性（如果需要动态调整）
AddPrefabPostInit("my_armor", function(inst)
    if inst.components.armor then
        inst.components.armor.maxcondition = armor_durability
        inst.components.armor.condition = armor_durability
        inst.components.armor.absorb_percent = armor_defense
    end
end)

-- 可选：添加自定义功能
-- AddPrefabPostInit("my_armor", function(inst)
--     -- 穿戴时的效果
--     if inst.components.equippable then
--         local old_onequip = inst.components.equippable.onequipfn
--         inst.components.equippable:SetOnEquip(function(inst, owner)
--             if old_onequip then
--                 old_onequip(inst, owner)
--             end
--             -- 添加自定义效果，例如：
--             -- owner.components.locomotor:SetExternalSpeedMultiplier(inst, "my_armor", 1.1)
--         end)
--         
--         local old_onunequip = inst.components.equippable.onunequipfn
--         inst.components.equippable:SetOnUnequip(function(inst, owner)
--             if old_onunequip then
--                 old_onunequip(inst, owner)
--             end
--             -- 移除自定义效果
--             -- owner.components.locomotor:RemoveExternalSpeedMultiplier(inst, "my_armor")
--         end)
--     end
-- end)

print("我的防具模组已加载！")
