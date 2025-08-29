
-- gAchievementType.xlsx 成就类型表
local gAchievementType = {};

-- 数量
gAchievementType.count = 85;

-- key数组
gAchievementType.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,100,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84};

gAchievementType.hireHero=1
gAchievementType.passChapter=2
gAchievementType.towerFloor=3
gAchievementType.heroLevel=4
gAchievementType.trainCount=5
gAchievementType.openBox=6
gAchievementType.splitEquipCount=7
gAchievementType.composeEquipCount=8
gAchievementType.recastEquipCount=9
gAchievementType.enhanceEquipCount=10
gAchievementType.epicEquip=11
gAchievementType.legendEquip=12
gAchievementType.mythEquip=13
gAchievementType.costGold=14
gAchievementType.killMonster=15
gAchievementType.costDiamond=16
gAchievementType.unlockWarehouse=17
gAchievementType.signCount=18
gAchievementType.achievementCount=100
gAchievementType.openEpicBox=19
gAchievementType.openWeaponBox=20
gAchievementType.boxLevelUp=21
gAchievementType.boxRefresh=22
gAchievementType.wearEquip=23
gAchievementType.wearLevel2Equip=24
gAchievementType.wearGoodEquip=25
gAchievementType.wearEpicEquip=26
gAchievementType.wearLegendEquip=27
gAchievementType.wearMythEquip=28
gAchievementType.goAdventure=29
gAchievementType.adventureCamp=30
gAchievementType.adventureSpring=31
gAchievementType.goExplore=32
gAchievementType.goAbyss=33
gAchievementType.costTalentPoint=34
gAchievementType.skinLevelUp=35
gAchievementType.wearRune=36
gAchievementType.runeRefresh=37
gAchievementType.collectAtlas=38
gAchievementType.buyMarketEquipment=39
gAchievementType.guildShopBuy=40
gAchievementType.guildHuntingJoin=41
gAchievementType.joinGuild=42
gAchievementType.buyRuneBox=43
gAchievementType.passPlace=44
gAchievementType.maxHeroLevel=45
gAchievementType.totalRuneLevel=46
gAchievementType.normalTrainCount=47
gAchievementType.highTrainCount=48
gAchievementType.arenaChallengeCount=49
gAchievementType.haloUpgradeCount=50
gAchievementType.openEggCount=51
gAchievementType.getBPetCount=52
gAchievementType.getAPetCount=53
gAchievementType.getSPetCount=54
gAchievementType.dispatchCount=55
gAchievementType.fishCount=56
gAchievementType.adventureLevel=57
gAchievementType.boxLevelUpMin=58
gAchievementType.arenaWinCount=59
gAchievementType.haloGloryCost=60
gAchievementType.kfArenaWinCount=61
gAchievementType.huntDamageTotal=62
gAchievementType.trainLevel=63
gAchievementType.highTrainLevel=64
gAchievementType.partEnhanceLevel=65
gAchievementType.activeSkin=66
gAchievementType.getPetCount=67
gAchievementType.professionLevel=68
gAchievementType.professionTower=69
gAchievementType.guildBless=70
gAchievementType.enterGameHub=71
gAchievementType.professionTowerMopCount=72
gAchievementType.guildExpeditionBattleCount=73
gAchievementType.adventureMopCount=74
gAchievementType.dayChallengeBattleCount=75
gAchievementType.legendArenaWinCount=76
gAchievementType.rankContestBattleCount=77
gAchievementType.wingBoxCount=78
gAchievementType.joinGameHub=79
gAchievementType.likeGameHub=80
gAchievementType.commentGameHub=81
gAchievementType.dailyRechargeAmount=82
gAchievementType.gameSharingCount=83
gAchievementType.shopDailyBuy=84



gAchievementType[1] = {
	 -- 键
	id =  1,
	 -- 名称
	name =  "hireHero",
	 -- 描述
	describe =  "大领主",
	 -- 内容
	content =  "",
	 -- 排序
	order =  1,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_1.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_1.png"
};

gAchievementType[2] = {
	 -- 键
	id =  2,
	 -- 名称
	name =  "passChapter",
	 -- 描述
	describe =  "冒险家",
	 -- 内容
	content =  "",
	 -- 排序
	order =  2,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_2.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_2.png"
};

gAchievementType[3] = {
	 -- 键
	id =  3,
	 -- 名称
	name =  "towerFloor",
	 -- 描述
	describe =  "猎杀者",
	 -- 内容
	content =  "",
	 -- 排序
	order =  12,
	 -- 显示条件
	showCondition =  {1,1008},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_3.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_3.png"
};

gAchievementType[4] = {
	 -- 键
	id =  4,
	 -- 名称
	name =  "heroLevel",
	 -- 描述
	describe =  "历险者",
	 -- 内容
	content =  "",
	 -- 排序
	order =  3,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_4.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_4.png"
};

gAchievementType[5] = {
	 -- 键
	id =  5,
	 -- 名称
	name =  "trainCount",
	 -- 描述
	describe =  "训练大师",
	 -- 内容
	content =  "",
	 -- 排序
	order =  11,
	 -- 显示条件
	showCondition =  {2,10},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_5.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_5.png"
};

gAchievementType[6] = {
	 -- 键
	id =  6,
	 -- 名称
	name =  "openBox",
	 -- 描述
	describe =  "鉴定家",
	 -- 内容
	content =  "",
	 -- 排序
	order =  4,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_6.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_6.png"
};

gAchievementType[7] = {
	 -- 键
	id =  7,
	 -- 名称
	name =  "splitEquipCount",
	 -- 描述
	describe =  "分解大师",
	 -- 内容
	content =  "",
	 -- 排序
	order =  7,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_7.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_7.png"
};

gAchievementType[8] = {
	 -- 键
	id =  8,
	 -- 名称
	name =  "composeEquipCount",
	 -- 描述
	describe =  "合成大师",
	 -- 内容
	content =  "",
	 -- 排序
	order =  8,
	 -- 显示条件
	showCondition =  {3,8},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_8.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_8.png"
};

gAchievementType[9] = {
	 -- 键
	id =  9,
	 -- 名称
	name =  "recastEquipCount",
	 -- 描述
	describe =  "重铸大师",
	 -- 内容
	content =  "",
	 -- 排序
	order =  9,
	 -- 显示条件
	showCondition =  {3,12},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_9.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_9.png"
};

gAchievementType[10] = {
	 -- 键
	id =  10,
	 -- 名称
	name =  "enhanceEquipCount",
	 -- 描述
	describe =  "强化大师",
	 -- 内容
	content =  "",
	 -- 排序
	order =  10,
	 -- 显示条件
	showCondition =  {3,18},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_10.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_10.png"
};

gAchievementType[11] = {
	 -- 键
	id =  11,
	 -- 名称
	name =  "epicEquip",
	 -- 描述
	describe =  "传家宝",
	 -- 内容
	content =  "",
	 -- 排序
	order =  5,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_11.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_11.png"
};

gAchievementType[12] = {
	 -- 键
	id =  12,
	 -- 名称
	name =  "legendEquip",
	 -- 描述
	describe =  "顶级收藏",
	 -- 内容
	content =  "",
	 -- 排序
	order =  6,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_12.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_12.png"
};

gAchievementType[13] = {
	 -- 键
	id =  13,
	 -- 名称
	name =  "mythEquip",
	 -- 描述
	describe =  "稀世珍品",
	 -- 内容
	content =  "",
	 -- 排序
	order =  13,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_13.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_13.png"
};

gAchievementType[14] = {
	 -- 键
	id =  14,
	 -- 名称
	name =  "costGold",
	 -- 描述
	describe =  "一掷千金",
	 -- 内容
	content =  "",
	 -- 排序
	order =  14,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_14.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_14.png"
};

gAchievementType[15] = {
	 -- 键
	id =  15,
	 -- 名称
	name =  "killMonster",
	 -- 描述
	describe =  "怪物猎人",
	 -- 内容
	content =  "",
	 -- 排序
	order =  15,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_15.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_15.png"
};

gAchievementType[16] = {
	 -- 键
	id =  16,
	 -- 名称
	name =  "costDiamond",
	 -- 描述
	describe =  "家财万贯",
	 -- 内容
	content =  "",
	 -- 排序
	order =  16,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_16.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_16.png"
};

gAchievementType[17] = {
	 -- 键
	id =  17,
	 -- 名称
	name =  "unlockWarehouse",
	 -- 描述
	describe =  "大地主",
	 -- 内容
	content =  "",
	 -- 排序
	order =  17,
	 -- 显示条件
	showCondition =  {3,4},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_17.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_17.png"
};

gAchievementType[18] = {
	 -- 键
	id =  18,
	 -- 名称
	name =  "signCount",
	 -- 描述
	describe =  "签到达人",
	 -- 内容
	content =  "",
	 -- 排序
	order =  18,
	 -- 显示条件
	showCondition =  {3,4},
	 -- 图标
	icon =  "uiTexture/uiIcons/achievement/achievement_1_18.png",
	 -- 全部达成图标
	iconCompete =  "uiTexture/uiIcons/achievement/achievement_0_18.png"
};

gAchievementType[100] = {
	 -- 键
	id =  100,
	 -- 名称
	name =  "achievementCount",
	 -- 描述
	describe =  "完成成就",
	 -- 内容
	content =  "",
	 -- 排序
	order =  100,
	 -- 显示条件
	showCondition =  {},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[19] = {
	 -- 键
	id =  19,
	 -- 名称
	name =  "openEpicBox",
	 -- 描述
	describe =  "打开紫色宝箱",
	 -- 内容
	content =  "",
	 -- 排序
	order =  19,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[20] = {
	 -- 键
	id =  20,
	 -- 名称
	name =  "openWeaponBox",
	 -- 描述
	describe =  "打开武器宝箱",
	 -- 内容
	content =  "",
	 -- 排序
	order =  20,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[21] = {
	 -- 键
	id =  21,
	 -- 名称
	name =  "boxLevelUp",
	 -- 描述
	describe =  "宝箱突破",
	 -- 内容
	content =  "",
	 -- 排序
	order =  21,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[22] = {
	 -- 键
	id =  22,
	 -- 名称
	name =  "boxRefresh",
	 -- 描述
	describe =  "刷新宝箱",
	 -- 内容
	content =  "",
	 -- 排序
	order =  22,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[23] = {
	 -- 键
	id =  23,
	 -- 名称
	name =  "wearEquip",
	 -- 描述
	describe =  "穿戴装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  23,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[24] = {
	 -- 键
	id =  24,
	 -- 名称
	name =  "wearLevel2Equip",
	 -- 描述
	describe =  "穿戴5级装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  24,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[25] = {
	 -- 键
	id =  25,
	 -- 名称
	name =  "wearGoodEquip",
	 -- 描述
	describe =  "穿戴优秀装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  25,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[26] = {
	 -- 键
	id =  26,
	 -- 名称
	name =  "wearEpicEquip",
	 -- 描述
	describe =  "穿戴史诗装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  26,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[27] = {
	 -- 键
	id =  27,
	 -- 名称
	name =  "wearLegendEquip",
	 -- 描述
	describe =  "穿戴传说装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  27,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[28] = {
	 -- 键
	id =  28,
	 -- 名称
	name =  "wearMythEquip",
	 -- 描述
	describe =  "穿戴神话装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  28,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[29] = {
	 -- 键
	id =  29,
	 -- 名称
	name =  "goAdventure",
	 -- 描述
	describe =  "进行冒险",
	 -- 内容
	content =  "",
	 -- 排序
	order =  29,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[30] = {
	 -- 键
	id =  30,
	 -- 名称
	name =  "adventureCamp",
	 -- 描述
	describe =  "冒险营地休息",
	 -- 内容
	content =  "",
	 -- 排序
	order =  30,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[31] = {
	 -- 键
	id =  31,
	 -- 名称
	name =  "adventureSpring",
	 -- 描述
	describe =  "冒险饮用魔泉",
	 -- 内容
	content =  "",
	 -- 排序
	order =  31,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[32] = {
	 -- 键
	id =  32,
	 -- 名称
	name =  "goExplore",
	 -- 描述
	describe =  "进行探索",
	 -- 内容
	content =  "",
	 -- 排序
	order =  32,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[33] = {
	 -- 键
	id =  33,
	 -- 名称
	name =  "goAbyss",
	 -- 描述
	describe =  "深渊试炼",
	 -- 内容
	content =  "",
	 -- 排序
	order =  33,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[34] = {
	 -- 键
	id =  34,
	 -- 名称
	name =  "costTalentPoint",
	 -- 描述
	describe =  "天赋加点",
	 -- 内容
	content =  "",
	 -- 排序
	order =  34,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[35] = {
	 -- 键
	id =  35,
	 -- 名称
	name =  "skinLevelUp",
	 -- 描述
	describe =  "升级皮肤",
	 -- 内容
	content =  "",
	 -- 排序
	order =  35,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[36] = {
	 -- 键
	id =  36,
	 -- 名称
	name =  "wearRune",
	 -- 描述
	describe =  "铭刻符石",
	 -- 内容
	content =  "",
	 -- 排序
	order =  36,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[37] = {
	 -- 键
	id =  37,
	 -- 名称
	name =  "runeRefresh",
	 -- 描述
	describe =  "共鸣洗练",
	 -- 内容
	content =  "",
	 -- 排序
	order =  37,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[38] = {
	 -- 键
	id =  38,
	 -- 名称
	name =  "collectAtlas",
	 -- 描述
	describe =  "收集图鉴",
	 -- 内容
	content =  "",
	 -- 排序
	order =  38,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[39] = {
	 -- 键
	id =  39,
	 -- 名称
	name =  "buyMarketEquipment",
	 -- 描述
	describe =  "黑市购买装备",
	 -- 内容
	content =  "",
	 -- 排序
	order =  39,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[40] = {
	 -- 键
	id =  40,
	 -- 名称
	name =  "guildShopBuy",
	 -- 描述
	describe =  "公会商店购买",
	 -- 内容
	content =  "",
	 -- 排序
	order =  40,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[41] = {
	 -- 键
	id =  41,
	 -- 名称
	name =  "guildHuntingJoin",
	 -- 描述
	describe =  "参加公会狩猎",
	 -- 内容
	content =  "",
	 -- 排序
	order =  41,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[42] = {
	 -- 键
	id =  42,
	 -- 名称
	name =  "joinGuild",
	 -- 描述
	describe =  "加入公会",
	 -- 内容
	content =  "",
	 -- 排序
	order =  42,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[43] = {
	 -- 键
	id =  43,
	 -- 名称
	name =  "buyRuneBox",
	 -- 描述
	describe =  "购买符石宝箱",
	 -- 内容
	content =  "",
	 -- 排序
	order =  43,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[44] = {
	 -- 键
	id =  44,
	 -- 名称
	name =  "passPlace",
	 -- 描述
	describe =  "通过地点",
	 -- 内容
	content =  "",
	 -- 排序
	order =  44,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[45] = {
	 -- 键
	id =  45,
	 -- 名称
	name =  "maxHeroLevel",
	 -- 描述
	describe =  "最高英雄等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  45,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[46] = {
	 -- 键
	id =  46,
	 -- 名称
	name =  "totalRuneLevel",
	 -- 描述
	describe =  "符石总等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  46,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[47] = {
	 -- 键
	id =  47,
	 -- 名称
	name =  "normalTrainCount",
	 -- 描述
	describe =  "普通训练次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  47,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[48] = {
	 -- 键
	id =  48,
	 -- 名称
	name =  "highTrainCount",
	 -- 描述
	describe =  "进阶训练次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  48,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[49] = {
	 -- 键
	id =  49,
	 -- 名称
	name =  "arenaChallengeCount",
	 -- 描述
	describe =  "竞技场挑战次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  49,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[50] = {
	 -- 键
	id =  50,
	 -- 名称
	name =  "haloUpgradeCount",
	 -- 描述
	describe =  "光环升级次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  50,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[51] = {
	 -- 键
	id =  51,
	 -- 名称
	name =  "openEggCount",
	 -- 描述
	describe =  "打开宠物蛋数量",
	 -- 内容
	content =  "",
	 -- 排序
	order =  51,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[52] = {
	 -- 键
	id =  52,
	 -- 名称
	name =  "getBPetCount",
	 -- 描述
	describe =  "合成B级宠物数量",
	 -- 内容
	content =  "",
	 -- 排序
	order =  52,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[53] = {
	 -- 键
	id =  53,
	 -- 名称
	name =  "getAPetCount",
	 -- 描述
	describe =  "合成A级宠物数量",
	 -- 内容
	content =  "",
	 -- 排序
	order =  53,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[54] = {
	 -- 键
	id =  54,
	 -- 名称
	name =  "getSPetCount",
	 -- 描述
	describe =  "合成S级宠物数量",
	 -- 内容
	content =  "",
	 -- 排序
	order =  54,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[55] = {
	 -- 键
	id =  55,
	 -- 名称
	name =  "dispatchCount",
	 -- 描述
	describe =  "宠物派遣次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  55,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[56] = {
	 -- 键
	id =  56,
	 -- 名称
	name =  "fishCount",
	 -- 描述
	describe =  "钓鱼次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  56,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[57] = {
	 -- 键
	id =  57,
	 -- 名称
	name =  "adventureLevel",
	 -- 描述
	describe =  "玩家等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  57,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[58] = {
	 -- 键
	id =  58,
	 -- 名称
	name =  "boxLevelUpMin",
	 -- 描述
	describe =  "宝箱升级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  58,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[59] = {
	 -- 键
	id =  59,
	 -- 名称
	name =  "arenaWinCount",
	 -- 描述
	describe =  "竞技场获胜次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  59,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[60] = {
	 -- 键
	id =  60,
	 -- 名称
	name =  "haloGloryCost",
	 -- 描述
	describe =  "升级光环消耗令牌数量",
	 -- 内容
	content =  "",
	 -- 排序
	order =  60,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[61] = {
	 -- 键
	id =  61,
	 -- 名称
	name =  "kfArenaWinCount",
	 -- 描述
	describe =  "王座之巅胜利次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  61,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[62] = {
	 -- 键
	id =  62,
	 -- 名称
	name =  "huntDamageTotal",
	 -- 描述
	describe =  "狩猎累计伤害",
	 -- 内容
	content =  "",
	 -- 排序
	order =  62,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[63] = {
	 -- 键
	id =  63,
	 -- 名称
	name =  "trainLevel",
	 -- 描述
	describe =  "训练等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  63,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[64] = {
	 -- 键
	id =  64,
	 -- 名称
	name =  "highTrainLevel",
	 -- 描述
	describe =  "进阶训练等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  64,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[65] = {
	 -- 键
	id =  65,
	 -- 名称
	name =  "partEnhanceLevel",
	 -- 描述
	describe =  "所有部位强化等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  65,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[66] = {
	 -- 键
	id =  66,
	 -- 名称
	name =  "activeSkin",
	 -- 描述
	describe =  "累计激活非原始皮肤",
	 -- 内容
	content =  "",
	 -- 排序
	order =  66,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[67] = {
	 -- 键
	id =  67,
	 -- 名称
	name =  "getPetCount",
	 -- 描述
	describe =  "合成宠物数量",
	 -- 内容
	content =  "",
	 -- 排序
	order =  67,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[68] = {
	 -- 键
	id =  68,
	 -- 名称
	name =  "professionLevel",
	 -- 描述
	describe =  "英雄等级",
	 -- 内容
	content =  "",
	 -- 排序
	order =  68,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[69] = {
	 -- 键
	id =  69,
	 -- 名称
	name =  "professionTower",
	 -- 描述
	describe =  "通过魔物之地",
	 -- 内容
	content =  "",
	 -- 排序
	order =  69,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[70] = {
	 -- 键
	id =  70,
	 -- 名称
	name =  "guildBless",
	 -- 描述
	describe =  "公会祈福次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  70,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[71] = {
	 -- 键
	id =  71,
	 -- 名称
	name =  "enterGameHub",
	 -- 描述
	describe =  "登入游戏圈次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  71,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[72] = {
	 -- 键
	id =  72,
	 -- 名称
	name =  "professionTowerMopCount",
	 -- 描述
	describe =  "魔物之地扫荡次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  72,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[73] = {
	 -- 键
	id =  73,
	 -- 名称
	name =  "guildExpeditionBattleCount",
	 -- 描述
	describe =  "公会远征挑战次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  73,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[74] = {
	 -- 键
	id =  74,
	 -- 名称
	name =  "adventureMopCount",
	 -- 描述
	describe =  "冒险扫荡次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  74,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[75] = {
	 -- 键
	id =  75,
	 -- 名称
	name =  "dayChallengeBattleCount",
	 -- 描述
	describe =  "神秘首领挑战次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  75,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[76] = {
	 -- 键
	id =  76,
	 -- 名称
	name =  "legendArenaWinCount",
	 -- 描述
	describe =  "传奇竞技场获胜次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  76,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[77] = {
	 -- 键
	id =  77,
	 -- 名称
	name =  "rankContestBattleCount",
	 -- 描述
	describe =  "古神战场挑战次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  77,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[78] = {
	 -- 键
	id =  78,
	 -- 名称
	name =  "wingBoxCount",
	 -- 描述
	describe =  "翅膀寻宝次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  78,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[79] = {
	 -- 键
	id =  79,
	 -- 名称
	name =  "joinGameHub",
	 -- 描述
	describe =  "加入游戏圈次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  79,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[80] = {
	 -- 键
	id =  80,
	 -- 名称
	name =  "likeGameHub",
	 -- 描述
	describe =  "点赞游戏圈帖子次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  80,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[81] = {
	 -- 键
	id =  81,
	 -- 名称
	name =  "commentGameHub",
	 -- 描述
	describe =  "评论游戏圈帖子次数",
	 -- 内容
	content =  "",
	 -- 排序
	order =  81,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[82] = {
	 -- 键
	id =  82,
	 -- 名称
	name =  "dailyRechargeAmount",
	 -- 描述
	describe =  "每日充值X元",
	 -- 内容
	content =  "",
	 -- 排序
	order =  82,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[83] = {
	 -- 键
	id =  83,
	 -- 名称
	name =  "gameSharingCount",
	 -- 描述
	describe =  "分享游戏X次",
	 -- 内容
	content =  "",
	 -- 排序
	order =  83,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

gAchievementType[84] = {
	 -- 键
	id =  84,
	 -- 名称
	name =  "shopDailyBuy",
	 -- 描述
	describe =  "每日商店购买X次",
	 -- 内容
	content =  "",
	 -- 排序
	order =  83,
	 -- 显示条件
	showCondition =  {3,1},
	 -- 图标
	icon =  "",
	 -- 全部达成图标
	iconCompete =  ""
};

return gAchievementType
