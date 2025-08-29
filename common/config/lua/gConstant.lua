
-- gConstant.xlsx 常量表
local gConstant = {};

-- 英雄栏位解锁条件（通过地点）
gConstant.heroFieldUnlock = {{0,1},{10308,2},{10604,3},{10810,4}};

-- 初始英雄栏位显示数量
gConstant.fieldNum = 3;

-- 英雄体力上限
gConstant.maxHeroEnergy = 360;

-- 英雄体力恢复速度（秒/点）
gConstant.heroEnergyRecover = 80;

-- 英雄等级上限
gConstant.maxHeroLevel = 80;

-- 英雄巅峰等级上限
gConstant.maxHeroPeakLevel = 100;

-- 初始金币数量
gConstant.initialGoldNum = 4000;

-- 初始宠物蛋数量
gConstant.initialEggNum = 3;

-- 每升一级获得天赋点数
gConstant.levelTalentNum = 1;

-- 天赋层级解锁等级（英雄等级）
gConstant.talentFloorUnlockLevel = {{3,1},{6,3},{10,4},{15,5},{20,6},{30,6},{40,6},{50,7},{60,7}};

-- 天赋层级解锁点数
gConstant.talentFloorUnlockPoint = {{1,1},{2,5},{3,10},{4,18},{5,26},{6,30},{7,34}};

-- 天赋点数上限
gConstant.maxTalentPoint = 79;

-- 新版天赋点数上限
gConstant.maxTalentPointNew = 45;

-- 天赋自定义方案页数
gConstant.talentPageNum = 3;

-- 推荐按钮出现等级（冒险等级）
gConstant.talentRecommendShowLevel = 15;

-- 降级按钮出现等级（冒险等级）
gConstant.talentReduceShowLevel = 15;

-- 训练最大等级
gConstant.maxTrainLevel = 120;

-- 免费皮肤最大等级
gConstant.maxSkinLevel = {8,7};

-- 付费皮肤最大等级
gConstant.maxPaySkinLevel = {12,7};

-- 付费皮肤初始等级
gConstant.initialPaySkinLevel = {2,0};

-- 宠物最大等级
gConstant.maxPetLevel = 50;

-- 初始栏位数量
gConstant.petFieldNum = 8;

-- 栏位解锁价格（钻石）
gConstant.fieldUnlockPrice = {100,200,200,300,300,400,400,500};

-- 免费D级宠物蛋时间（分钟）
gConstant.freeEggTime = 120;

-- 免费D级宠物蛋上限
gConstant.maxFreeEggNum = 5;

-- C级宠物蛋价格（钻石）
gConstant.cEggPrice = 50;

-- 食物价格（数量，钻石）
gConstant.foodPrice = {50,150};

-- 宠物战斗中初始高度
gConstant.petBattleHeight = 120;

-- 宠物精准buff（1000%精准）
gConstant.petAccurateBuff = 125043;

-- 主属性数组
gConstant.mainAttributeArray = {12,13,14,15,1,3,5,6,7,8,9,10};

-- 主属性强度
gConstant.mainAttributeStrength = {1,1,1,1,0.1,5.71,0.57,2.08,1.27,1.27,1.27,1.27};

-- 属性浮动范围
gConstant.attributeRate = {0.8,0.9,1,1.1,1.2};

-- 穿戴神话数量需要塔层数
gConstant.mythNumNeedTowerFloor = {{1,0},{2,100},{3,300},{4,600}};

-- 重铸区间权重
gConstant.recastIntervalWeight = {{1,400},{2,300},{3,300},{4,200},{5,100}};

-- 强化等级上限
gConstant.maxEnhanceLv = 30;

-- 分解重置返还强化石比例
gConstant.stoneEnhanceReturn = 1;

-- 装备等级上限
gConstant.maxEquipmentLevel = 200;

-- 装备重置价格（钻石）
gConstant.equipResetPrice = 100;

-- 套装宝箱心愿套装概率提升至
gConstant.suitBoxWishRateUp = 0.3;

-- 强化粉尘消耗
gConstant.enhancePowderCost = 400;

-- 强化石消耗
gConstant.enhanceStoneCost = 41;

-- 强化消耗系数
gConstant.enhanceCostRate = 1.01;

-- 强化等级上限
gConstant.enhanceLevel = 60;

-- 署名装备id
gConstant.signEquipment = {10105025,10205026,10505022,10605006,10705029,10905011,10705007,11005001,10805039,11105035};

-- 装备洗练锁定消耗
gConstant.equipClearLockCost = {1,2,3,4,5};

-- 符石共鸣品质权重
gConstant.effectQualityWeight = {500,300,150,50};

-- 洗练符消耗
gConstant.paperRefreshCost = {2,4,6,8,10,12,14,16,18,20,22,24};

-- 符石等级上限
gConstant.maxRuneLevel = 12;

-- 许愿符石概率
gConstant.wishRuneRate = {0.2,0.3,0.4,0.5};

-- 符石槽位开启等级（英雄等级）
gConstant.runeSlotUnlockLevel = {8,15,30,50,8,20,40,60};

-- 符石抽奖券价格（钻石）
gConstant.runeTicketPrice = 220;

-- 宝箱等级上限
gConstant.maxBoxLevel = 200;

-- 宝箱出现部位权重
gConstant.boxPartRate = {{1,100},{2,100},{3,100},{4,100},{5,100},{6,100},{7,100},{8,100}};

-- 宝箱打开间隔时间（毫秒）
gConstant.boxOpenInterval = 500;

-- 宝箱战斗屏蔽英雄/怪物技能
gConstant.boxBattleHideSkill = {109001,202001,207001,208001,307001,309001,403001,404001,501001,1031,1033,1111,1113,1121,1123,1171,1173,1221,1223,2051,1191 ,1193,1181,1183,1061,1063,1231,1233,2011,2021,2061,2071,3011,3041,3051,3071};

-- 在线收益最大时长（秒）
gConstant.onlineGoldTime = 7200;

-- 多倍开箱倍率和解锁章节（倍率，通过章节）
gConstant.boxOpenNum = {{1,0},{5,20},{10,35},{30,50}};

-- 任务弱引导间隔（秒）
gConstant.guideTaskInterval = 3;

-- 任务弱引导结束（通过地点）
gConstant.guideTaskEnd = 10410;

-- 弱引导背包空间不足结束（通过地点）
gConstant.guideBagFullEnd = 11010;

-- 弱引导金币不足结束（通过地点）
gConstant.guideLackGodEnd = 11010;

-- 弱引导体力不足结束（通过地点）
gConstant.guideLackEnergyEnd = 11010;

-- 弱引导冒险收取结束（通过地点）
gConstant.guideAdvRewardEnd = 10510;

-- 弱引导冒险收取间隔（秒）
gConstant.guideAdvRewardInterval = 4;

-- 符石替换红点引导结束（冒险等级）
gConstant.redPointRuneReplace = 20;

-- 自动分解红点出现等级（冒险等级）
gConstant.redPointSplitShowLevel = 15;

-- 等级差英雄经验/金币奖励增加
gConstant.levelRewardUpRate = {1,1,1,1,1};

-- 等级差英雄经验/金币奖励减少
gConstant.levelRewardDownRate = {0,0,0,0,0};

-- 等级差怪物伤害增加
gConstant.levelDamageUpRate = {0,0,0,0,0};

-- 冒险体力消耗
gConstant.advVitalityCost = 1;

-- 护盾衰减buffId
gConstant.shieldReduceBuffId = 731000;

-- 冒险宝箱奖励金币倍率
gConstant.boxGoldRate = {1,2,3,4,5};

-- 玩家冒险等级上限
gConstant.maxAdvLevel = 120;

-- 玩家每日冒险经验获取上限
gConstant.maxDayAdvExp = 99999;

-- 战斗结算界面弹出延迟时间（毫秒）
gConstant.battleResultPopDelayTime = 150;

-- 探索点击最小时间间隔(毫秒)
gConstant.exploreClickTime = 200;

-- 冒险奖励预览（资源类型,资源id）
gConstant.adventureRewardShow = {{1,1301},{1,101},{1,201},{2,4001}};

-- 战斗加速基础倍率
gConstant.battleSpeedUp = 0.5;

-- 扫荡消耗体力
gConstant.adventureSweepCost = 30;

-- 爬塔最大层数
gConstant.maxTowerFloor = 1501;

-- 爬塔限制时间（秒）
gConstant.towerTime = 180;

-- 单层塔刷新次数
gConstant.towerRefreshCount = 5;

-- 爬塔体力消耗
gConstant.towerVitalityCost = 0;

-- 爬塔怪物展示缩放
gConstant.towerMonsterScale = {0.5,0.8,0.5};

-- 爬塔上阵英雄数量
gConstant.towerHeroNum = {{1,199},{2,399},{3,9999}};

-- 爬塔收益最大挂机时间（分钟）
gConstant.towerMaxWaitTime = 720;

-- 爬塔快速挂机时间（分钟）
gConstant.towerQuickWaitTime = 120;

-- 深渊试练每日次数
gConstant.abyssChallengeCount = 2;

-- 深渊试练每日刷新时间
gConstant.abyssRefresh = 5;

-- 深渊试练奖励预览（资源类型,资源id）
gConstant.abyssRewardShow = {{1,201},{1,401},{1,701},{1,702},{1,703},{1,704},{1,705}};

-- 深渊效果
gConstant.abyssDefBuff = {128042,129033,130042,131050};

-- 怪物增伤
gConstant.abyssAtkBuff = 801541;

-- 深渊试炼最高层数
gConstant.abyssMaxLevel = 120;

-- 深渊怪物展示缩放
gConstant.abyssMonsterScale = {0.7,0.7,0.7};

-- 公会等级上限
gConstant.maxGuildLevel = 20;

-- 玩家每日活跃值上限
gConstant.memberMaxActive = 720;

-- 公会每日活跃值上限
gConstant.gulidMaxActive = 14400;

-- 创建公会花费（钻石）
gConstant.createGuildDiamond = 300;

-- 公会加入条件（冒险等级）
gConstant.addGuildLevel = {1,10,20,30,40,50,60,70,80,90,100,110,120};

-- 退出公会冷却时间（小时）
gConstant.quitGuildCD = 1;

-- 公会怪物刷新时间
gConstant.guildMonsterRefresh = 0;

-- 公会怪物id最大值
gConstant.guildMonsterMaxId = 100;

-- 公会狩猎每日次数
gConstant.guildHuntingCount = 2;

-- 公会狩猎战斗限时（秒）
gConstant.guildHuntingTime = 180;

-- 狩猎怪物强化效果
gConstant.guildMonsterBuff = 801245;

-- 公会狩猎额外奖励系数
gConstant.extraRewardRate = 0.2;

-- 重置科技花费（钻石）
gConstant.resetScienceDiamond = 200;

-- 会长自动转让离线时间（天）
gConstant.removePresidentTime = 4;

-- 新成员公会活动冷却时间（小时）
gConstant.newMemberActivityCD = 12;

-- 狩猎boss奖励预览（资源类型,资源id）
gConstant.huntingRewardShow = {{1,201},{1,1401},{1,401},{2,4001},{2,4002},{1,1101}};

-- 公会赠送体力数量
gConstant.guildEnergyNum = 2;

-- 每日公会祈福次数
gConstant.guildBlessCount = 3;

-- 每日免费挑战次数（单榜）
gConstant.dayFreeChallengeCount = 5;

-- 每日最大挑战次数（单榜）
gConstant.dayMaxChallengeCount = 50;

-- 每次挑战消耗挑战券数量
gConstant.challengeCost = 1;

-- 免费刷新次数（单榜）
gConstant.freeRefreshCount = 3;

-- 最大刷新次数（单榜）
gConstant.refreshCount = 50;

-- 刷新冷却时间（秒）
gConstant.refreshCD = 60;

-- 刷新价格（钻石）
gConstant.refreshCost = {5,5,10,10,15,15,20};

-- 每日结算时间
gConstant.daySettleTime = 22;

-- 赛季结算时间
gConstant.seasonSettleTime = 0;

-- 结算前禁止挑战时间（分钟）
gConstant.settleCD = 30;

-- 挑战列表生成规则
gConstant.challengeList = {{0,0.1,4},{-0.05,0.1,1}};

-- 挑战列表刷新规则
gConstant.challengeListRefresh = {{0,0.1,4},{-0.05,0.1,1}};

-- 挑战生成区间（积分取不到时在排名上下区间取）
gConstant.challengeRange = 20;

-- 取玩家排名之前的10名，从中随机5个
gConstant.challengeRank = {10,5};

-- 主动挑战3连胜，则下次匹配取排名之前的20名（优先高排名）
gConstant.challengeWin = {3,20};

-- 主动挑战2连败，则下次匹配取排名低于自己的后10名
gConstant.challengeFail1 = {2,10};

-- 主动挑战5连败，则必有5名人机（type_2）
gConstant.challengeFail2 = {5,5};

-- 新号前3场，必有3名人机（type_2）
gConstant.challengeNewPlayer = {3,3};

-- 打机器人胜利加分
gConstant.challengeRobotWin = 8;

-- 人机全属性比例（type_1）
gConstant.challengeRobot1 = 0.1;

-- 人机全属性比例（type_2）
gConstant.challengeRobot2 = 0.1;

-- 赛季重置初始分数
gConstant.resetScore = 1000;

-- 最大记录日志条数（单榜）
gConstant.dayMaxRecordNum = 100;

-- 挑战券价格（钻石）
gConstant.challengeTicketPrice = 80;

-- 榜单显示最大人数（单榜）
gConstant.maxListNum = 100;

-- 竞技场触发保护需要连败场数
gConstant.continueFailCount = 2;

-- 竞技场保护持续时间（分钟）
gConstant.protectTime = 10;

-- 根据在线时间获得挑战券（秒，最大数量）
gConstant.onlineArenaTicket = {600,5};

-- 跳过战斗前置时间（秒）
gConstant.skipBattleTime = 30;

-- 物品基础移动速度
gConstant.baseSpeed = 3;

-- 鱼钩自动上升速度
gConstant.fishhookSpeed = 2;

-- 起竿速度
gConstant.liftSpeed = 20;

-- 自动收杆倒计时（秒）
gConstant.waitTime = 10;

-- 钓鱼体力上限
gConstant.fishEnergy = 80;

-- 钓鱼体力恢复速度（X秒回1点）
gConstant.fishEnergyRecover = 720;

-- 钓鱼权重（鱼/杂物/装备）
gConstant.fishWeight = {75,20,5};

-- 获得鱼背景光需要品质
gConstant.fishLight = 4;

-- 签到循环天数
gConstant.signDayCount = 7;

-- 连续签到循环天数
gConstant.continueSignDayCount = 7;

-- 国庆活动开启时间
gConstant.nationalDayOpen = "2024-02-06 00:00:00";

-- 国庆活动持续时间（天）
gConstant.nationalDayTime = 12;

-- 转盘每期持续时间（天）
gConstant.rouletteTime = 7;

-- 转盘每日最大次数
gConstant.rouletteDayMaxCount = 99;

-- 转盘每日免费次数
gConstant.rouletteDayFreeCount = 1;

-- 转盘钻石价格
gConstant.roulettePrice = {50,100,150,200,250,300};

-- 转盘每日任务数量
gConstant.rouletteDayTaskNum = 5;

-- 大富翁活动开启时间
gConstant.monopolyOpen = "2024-02-06 00:00:00";

-- 大富翁活动持续时间（天）
gConstant.monopolyTime = 10;

-- 新春累充活动开启时间
gConstant.totalNewYearOpen = "2024-02-06 00:00:00";

-- 新春累充活动持续时间（天）
gConstant.totalNewYearTime = 12;

-- 新服祈福活动持续时间（天）
gConstant.blessTime = 7;

-- 邀请好友活动持续时间（天）
gConstant.inviteTime = 30;

-- 邀请好友再次开启间隔天数（天）
gConstant.inviteInterval = 15;

-- 开宝箱特效
gConstant.effectOpenBox = "effects/Prefabs/ui_unpack.prefab";

-- 战斗开始
gConstant.battleStart = "effects/Prefabs/ui_battle_begins";

-- 战斗栏位未解锁
gConstant.battleUnlock = "effects/Prefabs/ui_adventure.prefab";

-- 战斗胜利
gConstant.battleVictory = "effects/Prefabs/ui_victory.prefab";

-- 装备强化
gConstant.equipEnhance = "effects/Prefabs/ui_casting.prefab";

-- 新手引导
gConstant.guideTip = "effects/Prefabs/ui_novice_guidance.prefab";

-- 免费宝箱可以打开时提示特效
gConstant.freeBoxTip = "effects/Prefabs/ui_free_box.prefab";

-- 第三个免费宝箱翅膀特效
gConstant.thridFreeBoxEffect = "effects/Prefabs/ui_wing_box.prefab";

-- 宝箱升级特效
gConstant.goldBoxUpgradeEffect = "effects/Prefabs/ui_levelup_box.prefab";

-- 宝箱升级顶部特效
gConstant.goldBoxUpgradeTopEffect = "effects/Prefabs/ui_crown_treasure_chest.prefab";

-- 宝箱升级数值特效
gConstant.goldBoxUpgradeValEffect = "effects/Prefabs/ui_treasure_chest_upgrade.prefab";

-- 装备合成特效
gConstant.equipComposeEffect = "effects/Prefabs/ui_synthesis_arms.prefab";

-- 宝石共鸣特效
gConstant.stoneResonanceEffect = "effects/Prefabs/ui_runeNewCombo.prefab";

-- 宝石镶嵌特效
gConstant.stoneInlayEffect = "effects/Prefabs/ui_runeNewEquip.prefab";

-- 宝石镶嵌特效
gConstant.stoneInlayCircleEffect = "effects/Prefabs/ui_inlay_circle.prefab";

-- 属性洗练特效
gConstant.stoneReplaceEffect = "effects/Prefabs/ui_runeNewRefresh.prefab";

-- 天赋升级特效
gConstant.talentUpgradeEffect = "effects/Prefabs/ui_talent_upgrade.prefab";

-- 训练升级特效
gConstant.trainUpgradeEffect = "effects/Prefabs/ui_train_upgrade.prefab";

-- 皮肤升级特效
gConstant.skinUpgradeEffect1 = "effects/Prefabs/skin_upgrade.prefab";

-- 皮肤升级特效
gConstant.skinUpgradeEffect2 = "effects/Prefabs/skin_upgrade_after.prefab";

-- 任务领取特效
gConstant.taskReward = "effects/Prefabs/ui_reward_line_01.prefab";

-- 成就领取特效
gConstant.achievementReward = "effects/Prefabs/ui_reward_line_02.prefab";

-- 左边属性条特效
gConstant.talentGlowEffect = "effects/Prefabs/ui_talent_glow.prefab";

-- 右边天赋层级特效
gConstant.talentLineEffect = "effects/Prefabs/ui_talent_line.prefab";

-- 底部属性提升特效
gConstant.talentArrowEffect = "effects/Prefabs/ui_talent_arrow.prefab";

-- 皮肤升级星星特效
gConstant.skinStarEffect = "effects/Prefabs/skin_upgrade_stars.prefab";

-- 城镇水波特效
gConstant.townWaterEffect = "effects/Prefabs/ui_town_water.prefab";

-- 城镇海鸥特效
gConstant.townSeaBirdEffect = "effects/Prefabs/ui_town_seabird.prefab";

-- 城镇烟囱特效
gConstant.townChimneyEffect = "effects/Prefabs/ui_town_chimney.prefab";

-- 城镇池塘鱼特效
gConstant.townFishEffect = "effects/Prefabs/ui_town_fish.prefab";

-- 城镇喷泉特效1
gConstant.townfountainEffect = "effects/Prefabs/ui_town_fountain_water_1.prefab";

-- 城镇喷泉特效2
gConstant.townfountain2Effect = "effects/Prefabs/ui_town_fountain_water_2.prefab";

-- 城镇海浪特效
gConstant.townSeaEffect = "effects/Prefabs/ui_town_sea.prefab";

-- 装备流光特效
gConstant.equipLineEffect = "effects/Prefabs/ui_equip_line.prefab";

-- 符石升级特效
gConstant.runeUpgradeEffect = "effects/Prefabs/ui_rune_levelUp.prefab";

-- 翅膀抽奖空闲特效
gConstant.wingBoxIdleEffect = "effects/Prefabs/ui_wingBox_idle.prefab";

-- 翅膀抽奖打开特效
gConstant.wingBoxOpenEffect = "effects/Prefabs/ui_wingBox_open.prefab";

-- 超值礼包刷新时间（小时）
gConstant.superBagRefreshTime = 24;

-- 每日商店免费刷新次数
gConstant.shopDailyFreeRefreshCount = 3;

-- 每日商店最大刷新次数
gConstant.shopDailyMaxRefreshCount = 20;

-- 每日商店刷新价格（钻石）
gConstant.shopDailyRefreshCost = {5,5,10,10,20,20,30,30,40,40,50};

-- 每日商店重置时间
gConstant.shopDailyResetTime = 0;

-- 每日商店折扣权重
gConstant.shopDailyDiscount = {{1,1200},{0.8,800},{0.5,250},{0.3,80},{0.1,25}};

-- 每日商店折扣图标资源路径
gConstant.shopDailyDiscountIcon = {{"0.8","uiTexture/shop/discount_1.png"},{"0.5","uiTexture/shop/discount_2.png"},{"0.3","uiTexture/shop/discount_2.png"},{"0.1","uiTexture/shop/discount_3.png"}};

-- 每日商店首个体力
gConstant.shopDailyFirstEnergy = {1,501,10};

-- 每日商店免费体力数量
gConstant.shopDailyFreeEnergy = {1,501,30};

-- 每日商店体力数量价格（钻石）
gConstant.shopDailyEnergySell = {60,150};

-- 每日商店体力限购次数
gConstant.shopDailyEnergySellCount = 2;

-- 限时交易免费刷新次数
gConstant.marketTradeFreeRefreshCount = 3;

-- 限时交易最大刷新次数
gConstant.marketTradeMaxRefreshCount = 20;

-- 限时交易刷新价格（钻石）
gConstant.marketTradeRefreshCost = {10,10,20,20,30,30,40,40,50};

-- 限时交易重置时间
gConstant.marketTradeResetTime = 0;

-- 公会商店刷新时间（小时）
gConstant.guildShopRefreshTime = 168;

-- 公会商店刷新费用（钻石）
gConstant.guildShopRefreshCost = 10;

-- 公会商店折扣图标资源路径
gConstant.guildShopDiscountIcon = {{"0.99","0.9","uiTexture/shop/guildDiscount_1.png"},{"0.89","0.8","uiTexture/shop/guildDiscount_2.png"},{"0.79","0.7","uiTexture/shop/guildDiscount_3.png"},{"0.69","0.6","uiTexture/shop/guildDiscount_4.png"},{"0.59","0.1","uiTexture/shop/guildDiscount_5.png"}};

-- 商店符石宝箱栏位出现等级（最高英雄等级）
gConstant.runeBoxShowLevel = 8;

-- 商店皮肤栏位出现等级（最高英雄等级）
gConstant.skinShowLevel = 60;

-- 仓库栏位数
gConstant.warehouseFieldNum = 20;

-- 背景音乐
gConstant.mainMusic = "sound/music_main.mp3";

-- 世界地图点击空格子音效
gConstant.worldPlaceExploreClickClip = "sound/ui_exploreClick.mp3";

-- 掉金币/冒险经验音效
gConstant.exploreRewardClip = "sound/ui_exploreGold.mp3";

-- 最小离线时间（分钟）
gConstant.minOfflineTime = 1;

-- 最大离线时间（分钟）
gConstant.maxOfflineTime = 480;

-- 离线广告收益倍率
gConstant.offlineAdRate = 2;

-- 每日特惠礼包刷新时间
gConstant.dayGiftRefreshTime = 24;

-- 每周特惠礼包刷新时间
gConstant.weekGiftRefreshTime = 168;

-- 限时礼包每日最大触发次数（单个礼包id）
gConstant.limitGiftDayMaxCount = 2;

-- 同类型限时礼包每日最大触发次数
gConstant.sameLimitGiftDayMaxCount = 5;

-- 限时礼包同时存在最大数量
gConstant.limitGiftMaxNum = 5;

-- 同类型限时礼包同时存在最大数量（必为不同档位）
gConstant.sameLimitGiftMaxNum = 3;

-- 强化成功触发几率（type=2）
gConstant.enhanceSuccessRate = 0;

-- 强化材料不足触发几率（type=2）
gConstant.enhanceLackRate = 1;

-- 普通训练成功触发几率（type=3）
gConstant.trainSuccessRate = 0;

-- 普通训练材料不足触发几率（type=3）
gConstant.trainLackRate = 1;

-- 进阶训练成功触发几率（type=4）
gConstant.advanceTrainSuccessRate = 0;

-- 进阶训练材料不足触发几率（type=4）
gConstant.advanceTrainLackRate = 1;

-- 皮肤升级成功触发几率（type=5）
gConstant.skinUpSuccessRate = 0;

-- 皮肤升级材料不足触发几率（type=5）
gConstant.skinUpLackRate = 1;

-- 皮肤进阶成功触发几率（type=6）
gConstant.skinAdvanceSuccessRate = 0;

-- 皮肤进阶材料不足触发几率（type=6）
gConstant.skinAdvanceLackRate = 1;

-- 洗练成功触发几率（type=7）
gConstant.refreshSuccessRate = 0;

-- 洗练材料不足触发几率（type=7）
gConstant.refreshLackRate = 1;

-- 每日礼包刷新时间
gConstant.giftDayRefreshTime = 24;

-- 新手福利弹出概率
gConstant.giftNewPlayerShowRate = 0.4;

-- 新手福利最大弹出次数
gConstant.giftNewPlayerShowMaxCount = 5;

-- 新手福利弹出间隔（冒险次数）
gConstant.giftNewPlayerShowInterval = 1;

-- 新手福利弹出等级范围（冒险等级）
gConstant.giftNewPlayerShowLevelRange = {6,80};

-- 新手福利每天最大弹出次数（每个礼包）
gConstant.giftNewPlayerShowMaxCountDay = {4,3,3,3,2,2,2};

-- 新手福利胜利弹出概率
gConstant.giftNewPlayerShowRateSuccess = 0.2;

-- 新手福利失败弹出概率（撤退不算）
gConstant.giftNewPlayerShowRateFail = 1;

-- 新手福利每关最大弹出次数
gConstant.giftNewPlayerShowMaxCountPlace = 1;

-- 限时特卖活动开启时间
gConstant.giftFlashSaleOpen = "2024-01-01 00:00:00";

-- 限时特卖活动开启区服
gConstant.giftFlashSaleOpenServer = {{1,70}};

-- 累计充值活动开启时间
gConstant.giftTotalRechargeOpen = "2023-12-11 00:00:00";

-- 累计充值活动关闭时间
gConstant.giftTotalRechargeClose = "2023-12-24 24:00:00";

-- 累计充值持续时间（天）
gConstant.giftTotalRechargeLast = 14;

-- 累天充值活动开启时间
gConstant.giftDayRechargeOpen = "2023-12-11 00:00:00";

-- 累天充值活动关闭时间
gConstant.giftDayRechargeClose = "2023-12-31 24:00:00";

-- 累天充值持续时间（天）
gConstant.giftDayRechargeLast = 21;

-- 新手补给价格（训练助力）
gConstant.fundNewPlayer1 = 12;

-- 新手补给价格（符石补给）
gConstant.fundNewPlayer2 = 30;

-- 修改玩家昵称价格
gConstant.renamePrice = {100,300,500,800};

-- 世界聊天频道显示历史发言数量限制
gConstant.worldChatTextLimit = 100;

-- 世界聊天频道显示历史发言时间限制（单位:秒）
gConstant.worldChatTimeLimit = 43200;

-- 公会聊天频道显示历史发言数量限制
gConstant.guildChatTextLimit = 100;

-- 公会聊天频道显示历史发言时间限制（单位:秒）
gConstant.guildChatTimeLimit = 259200;

-- 聊天每次发送字数限制（单位:字符）
gConstant.chatTextLimit = 30;

-- 聊天中连续对话判定时间（单位:秒）
gConstant.coherentDialogueTime = 300;

-- 跨服竞技场最低段位
gConstant.serverLowestRank = 300;

-- 跨服竞技场免费刷新次数
gConstant.serverNumberFreeAcquisitions = 1;

-- 跨服竞技场刷新消耗
gConstant.serverRefreshConsumption = {50,100,150,200,300};

-- 点赞一次增加的人气值数量
gConstant.serverPopularity = 1;

-- 第一名每小时增加的人气数量
gConstant.serverPopularityTop1 = 10;

-- 第二名每小时增加的人气数量
gConstant.serverPopularityTop2 = 5;

-- 第三名每小时增加的人气数量
gConstant.serverPopularityTop3 = 3;

-- 争霸券价格（钻石）
gConstant.serverTicketPrice = 100;

-- 争霸券每日自动恢复数量上限
gConstant.serverTicketRecoverLimit = 15;

-- 争霸券每日购买次数限制
gConstant.serverTicketBuyLimit = 20;

-- 胜利/速战奖励争霸勋章数量
gConstant.serverMedalWinNum = 25;

-- 活动重置时间（分钟）
gConstant.professionTowerResetTime = 1440;

-- 开箱子消耗钥匙数
gConstant.professionTowerBoxKeyNum = 1;

-- 最大层数
gConstant.professionTowerMaxFloor = 400;

-- 礼包奖励
gConstant.jumpGiftReward = {{1,401,300},{1,601,30}};

-- 礼包价格（RMB）
gConstant.jumpGiftPrice = 30;

-- 每日挑战次数
gConstant.guildExpeditionDayCount = 2;

-- 每日可购买挑战次数
gConstant.guildExpeditionBuyCount = 2;

-- 挑战次数购买价格
gConstant.guildExpeditionBuyPrice = 200;

-- 每人每日支援次数
gConstant.guildExpeditionSupportCount = 1;

-- 每日最大支援次数
gConstant.guildExpeditionSupportMax = 20;

-- 每次支援提升最终伤害buff（1%增伤）
gConstant.guildExpeditionSupportBuff = 801738;

-- 支援buff倍数显示
gConstant.guildExpeditionSupportBuffShow = 0.01;

-- 激励buff（100%增伤）
gConstant.guildExpeditionPowerBuff = 801739;

-- 激励buff倍数显示
gConstant.guildExpeditionPowerBuffShow = 1.8;

-- 远征怪物强化buff（换英雄时重置）（每秒1%增伤）
gConstant.guildExpeditionMonsterBuff = 801737;

-- 远征怪物免疫重伤buff
gConstant.guildExpeditionMonsterBuffWound = 801740;

-- 赛季结算时间
gConstant.guildExpeditionSeasonTime = 0;

-- 单个英雄战斗时间（秒）
gConstant.guildExpeditionBattleTime = 180;

-- 战区击杀指定怪物后进入下一期
gConstant.guildExpeditionNextSession = 19;

-- 每日挑战次数
gConstant.professionChallengeCount = 30;

-- 每次挑战钻石奖励
gConstant.professionChallengeReward = 5;

-- 每日免费挑战次数
gConstant.professionArenaFreeCount = 5;

-- 每日最大挑战次数
gConstant.professionArenaMaxCount = 50;

-- 跨职业挑战券价格（钻石）
gConstant.professionArenaTicketPrice = 100;

-- 跨职业竞技场每日免费刷新次数
gConstant.professionArenaFreeRefreshCount = 3;

-- 跨职业竞技场刷新价格（钻石）
gConstant.professionArenaRefreshPrice = {10,20,30,40,50};

-- 胜利奖励
gConstant.professionArenaVictoryReward = {{1,401,15},{1,3701,5}};

-- 单局战斗时间（秒）
gConstant.professionArenaBattleTime = 180;

-- 每日免费挑战次数
gConstant.legendArenaFreeCount = 5;

-- 每日最大挑战次数
gConstant.legendArenaMaxCount = 50;

-- 传奇挑战券价格（钻石）
gConstant.legendArenaTicketPrice = 100;

-- 传奇竞技场每日免费刷新次数
gConstant.legendArenaFreeRefreshCount = 3;

-- 传奇竞技场刷新价格（钻石）
gConstant.legendArenaRefreshPrice = {10,20,30,40,50};

-- 胜利奖励
gConstant.legendArenaVictoryReward = {{1,401,20},{1,3601,10}};

-- 单局战斗时间（秒）
gConstant.legendArenaBattleTime = 180;

-- 连胜额外加分(场次，额外加的分数）
gConstant.gGuildBattleWinScore = {{3,5},{4,6},{5,7},{6,8}};

-- 开启需要公会等级
gConstant.gGuildBattleOpenLevel = 1;

-- 每天获得的挑战次数
gConstant.gGuildBattleChallengeCount = 6;

-- 挑战对应的三个难度配置（全属性乘以对应比例）
gConstant.gGuildBattleDifficulty = {0.8,1,1.5};

-- 扰乱添加的debuffID（随机一个）
gConstant.gGuildBattleDebuff = {801804,801805,801806,801807,801808,801809,801810,801811};

-- B/A/S公会对应胜点数量
gConstant.gGuildBattlePoint = {{0,19},{20,69},{70,999}};

-- 轮次胜利奖励
gConstant.gGuildBattleWinReward = {{1,401,100},{1,3301,400},{2,4002,2},{1,1801,10},{1,1901,60},{1,901,40}};

-- 轮次失败奖励
gConstant.gGuildBattleFailReward = {{1,401,50},{1,3301,200},{2,4002,1},{1,1801,5},{1,1901,30},{1,901,20}};

-- 人机倒计时前多少秒获得多少个星星
gConstant.gGuildBattleAi = {21600,15};

-- 赛季时间轴key
gConstant.guildBattleTimeKey = "guildBattleTime00115";

-- 单局战斗时间（秒）
gConstant.guildBattleTime = 180;

-- 人机属性比例
gConstant.guildBattleRobot = 0.5;

-- 公会战参战人数
gConstant.gGuildBattleMaxPlayer = 20;

-- 古神战场人机数值比例
gConstant.gRankContestRobot1 = 0.1;

-- 排位赛购买价格（钻石）
gConstant.gRankContestBuy = 50;

-- 排位赛购买挑战券的次数（每天）
gConstant.gRankContestBuyNum = 999;

-- 排位赛每天免费次数
gConstant.gRankContestFreeNum = 10;

-- 巅峰竞猜奖励（猜中1个）
gConstant.gRankContestGuess1 = {{1,401,20},{1,3801,1}};

-- 巅峰竞猜奖励（猜中2个）
gConstant.gRankContestGuess2 = {{1,401,50},{1,3801,2}};

-- 巅峰竞猜奖励（猜中3个）
gConstant.gRankContestGuess3 = {{1,401,80},{1,3801,3}};

-- 竞猜选择倒计时（小时）
gConstant.gRankContestGuessTime = 24;

-- 邮件发送全职业巅峰第一特效称号id
gConstant.gRankContestTopTitle = 1606;

-- 每个英雄战斗限时（秒）
gConstant.dayChallengeBattleTime = 90;

-- Boss自带免疫重伤buff
gConstant.dayChallengeBuff = 801740;

-- 寻宝N次内必定获得史诗或传说品质碎片50个（出现即重置次数）
gConstant.wingBoxProtect = {2,100,3,20,50,40};

-- 寻宝每N次必得传说品质碎片50个（出现即重置次数）
gConstant.wingBoxProtect1 = {3,50,120};

-- 翅膀抽奖券价格（钻石）
gConstant.wingTicketPrice = 200;

-- 翅膀首个第十次抽奖必给30蓝色翅膀碎片（次数，品质，碎片数量）
gConstant.wingBoxFirstTen = {10,1,30};

-- 根据最高等级英雄决定30蓝色翅膀碎片id
gConstant.wingBoxFirstTenId = {{1,101},{2,102},{3,103},{4,104},{5,101}};

-- 每个英雄战斗限时（秒）
gConstant.breakMonsterBattleTime = 90;

-- 每次抽奖需要钥匙数量
gConstant.tarotKeyNum = {10,20,30,40,50,60,65,70,75,80};

-- 普通/稀有/神秘奖励选择数量
gConstant.tarotChooseNum = {5,4,1};

-- 神秘奖励（翻牌n轮后可领取）
gConstant.tarotSecretReward = {1,10403,50};

-- 神秘奖励需要翻牌轮数
gConstant.tarotSecretRound = 5;

-- 翻牌概率（权重，前置次数）
gConstant.tarotRate = {{1000,0},{1000,0},{1000,0},{1000,0},{1000,0},{200,2},{200,2},{200,2},{200,2},{50,9}};

-- 礼包解锁等级（最高英雄等级）
gConstant.labourDaySkinUnlock = 60;

-- 礼包购买次数
gConstant.labourDaySkinCount = 3;

-- 礼包价格（元）
gConstant.labourDaySkinPrice = 45;

-- 超值比例
gConstant.labourDaySkinRate = 6;

-- 价格（元）
gConstant.skinHalfPrice = 45;

-- 限购次数
gConstant.skinHalfCount = 1;

-- RMB购买项1元=100代金券
gConstant.voucherRate = 100;

-- 每日礼包限购开服7天后解除
gConstant.giftDayCountUnlockTime = 7;

-- 每日免费挑战次数
gConstant.dayScuffleCount = 5;

-- 每日最大挑战次数
gConstant.dayMaxScuffleCount = 50;

-- 每次挑战消耗挑战券数量
gConstant.scuffleCost = 1;

-- 每日结算时间
gConstant.dayScuffleSettleTime = 22;

-- 赛季结算时间
gConstant.seasonScuffleSettleTime = 0;

-- 结算前禁止挑战时间（分钟）
gConstant.scuffleSettleCD = 30;

-- 玩家数据记录，积分更新幅度
gConstant.scufflePlayerScoreRecord = 50;

-- 玩家数据记录最大条数
gConstant.scufflePlayerScoreRecordMax = 10;

-- 新手保护轮次
gConstant.scuffleRookieTimes = 1;

-- 新手保护轮次，匹配战力低40%-60%的对手，找不到匹配人机
gConstant.scuffleRookieScoreRange = {0.4,0.6};

-- 常规匹配，5场对手，积分匹配区间（找不到时扩大区间）
gConstant.scuffleScoreRange = {{-0.3,0},{-0.1,0.1},{0,0.2},{0.1,0.2},{0.2,0.4}};

-- 常规匹配，5场对手，积分匹配区间（扩大区间，扩3次找不到匹配人机）
gConstant.scuffleScoreRangeEnlarge = 0.2;

-- 轮次内挑战2连败，则下次匹配在积分范围内取匹配战力低30%的对手
gConstant.scuffleChallengeFail1 = {2,0.3};

-- 轮次内挑战3连败，则匹配1把0.1倍的人机（type_1）
gConstant.scuffleChallengeFail2 = {3,1};

-- 胜利加分
gConstant.scuffleChallengeWin = 15;

-- 完胜加分
gConstant.scuffleChallengePerfectWin = 20;

-- 失败减分（配负值）
gConstant.scuffleChallengeLose = -8;

-- 人机全属性比例（type_1）
gConstant.scuffleChallengeRobot1 = 0.1;

-- 赛季重置初始分数
gConstant.resetScuffleScore = 1000;

-- 挑战券价格（钻石）
gConstant.scuffleTicketPrice = 50;

-- 挑战券可购买次数
gConstant.scuffleTicketBuy = 20;

-- 胜利奖励
gConstant.scuffleWinReward = {{1,401,10},{1,4301,60}};

-- 完胜奖励
gConstant.scufflePerfectWinReward = {{1,401,20},{1,4301,60}};

-- 失败奖励
gConstant.scuffleFailReward = {{1,401,5},{1,4301,30}};

-- 单轮战斗效果卡刷新张数
gConstant.scuffleBattleCardNum = 3;

-- 单次战斗效果卡刷新价格（钻石）
gConstant.scuffleBattleCardRefreshPrice = {50,100,150};

-- 单轮战斗效果卡广告刷新次数
gConstant.scuffleBattleCardRefreshAd = 1;

-- 单次战斗效果卡钻石刷新次数
gConstant.scuffleBattleCardRefreshTimes = 3;

-- 对手前缀，按照顺序取
gConstant.scuffleBattlePlayerName = {{"迷茫的","精明的","聪慧的","威风的","无敌的"}};

-- 单局战斗时间（秒）
gConstant.scuffleBattleTime = 180;

-- 直接结算至少需要打几盘
gConstant.scuffleBattleSettle = 1;


return gConstant
