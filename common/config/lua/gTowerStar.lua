
-- gTowerStar.xlsx 爬塔星座表
local gTowerStar = {};

-- 数量
gTowerStar.count = 200;

-- key数组
gTowerStar.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200};




gTowerStar[1] = {
	 -- 键
	key =  1,
	 -- 小技能
	smallSkill =  {1010001},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+50",
	 -- 小技能升级材料
	smallSkillCost =  1000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[2] = {
	 -- 键
	key =  2,
	 -- 小技能
	smallSkill =  {1020001,1030001,1040001,1050001},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+3",
	 -- 小技能升级材料
	smallSkillCost =  1000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[3] = {
	 -- 键
	key =  3,
	 -- 小技能
	smallSkill =  {1060001},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+10",
	 -- 小技能升级材料
	smallSkillCost =  1000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  3000,
	 -- 通过爬塔层数
	towerFloor =  10
};

gTowerStar[4] = {
	 -- 键
	key =  4,
	 -- 小技能
	smallSkill =  {1010002},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+75",
	 -- 小技能升级材料
	smallSkillCost =  1200,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[5] = {
	 -- 键
	key =  5,
	 -- 小技能
	smallSkill =  {1020002,1030002,1040002,1050002},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+4",
	 -- 小技能升级材料
	smallSkillCost =  1200,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[6] = {
	 -- 键
	key =  6,
	 -- 小技能
	smallSkill =  {1060002},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+11",
	 -- 小技能升级材料
	smallSkillCost =  1200,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  20
};

gTowerStar[7] = {
	 -- 键
	key =  7,
	 -- 小技能
	smallSkill =  {1070001},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+5",
	 -- 小技能升级材料
	smallSkillCost =  1400,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[8] = {
	 -- 键
	key =  8,
	 -- 小技能
	smallSkill =  {1010003},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+100",
	 -- 小技能升级材料
	smallSkillCost =  1400,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[9] = {
	 -- 键
	key =  9,
	 -- 小技能
	smallSkill =  {1020003,1030003,1040003,1050003},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+5",
	 -- 小技能升级材料
	smallSkillCost =  1400,
	 -- 大技能
	bigSkill =  134027,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "坚韧",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄韧性+3%",
	 -- 大技能升级材料
	bigSkillCost =  4200,
	 -- 通过爬塔层数
	towerFloor =  30
};

gTowerStar[10] = {
	 -- 键
	key =  10,
	 -- 小技能
	smallSkill =  {1060003},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+12",
	 -- 小技能升级材料
	smallSkillCost =  1600,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[11] = {
	 -- 键
	key =  11,
	 -- 小技能
	smallSkill =  {1010004},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+125",
	 -- 小技能升级材料
	smallSkillCost =  1600,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[12] = {
	 -- 键
	key =  12,
	 -- 小技能
	smallSkill =  {1020004,1030004,1040004,1050004},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+6",
	 -- 小技能升级材料
	smallSkillCost =  1600,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  40
};

gTowerStar[13] = {
	 -- 键
	key =  13,
	 -- 小技能
	smallSkill =  {1060004},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+13",
	 -- 小技能升级材料
	smallSkillCost =  1800,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[14] = {
	 -- 键
	key =  14,
	 -- 小技能
	smallSkill =  {1070002},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+10",
	 -- 小技能升级材料
	smallSkillCost =  1800,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[15] = {
	 -- 键
	key =  15,
	 -- 小技能
	smallSkill =  {1080001},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+1",
	 -- 小技能升级材料
	smallSkillCost =  1800,
	 -- 大技能
	bigSkill =  140006,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "虚弱",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]怪物伤害-3%",
	 -- 大技能升级材料
	bigSkillCost =  5400,
	 -- 通过爬塔层数
	towerFloor =  50
};

gTowerStar[16] = {
	 -- 键
	key =  16,
	 -- 小技能
	smallSkill =  {1010005},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+150",
	 -- 小技能升级材料
	smallSkillCost =  2000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[17] = {
	 -- 键
	key =  17,
	 -- 小技能
	smallSkill =  {1020005,1030005,1040005,1050005},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+8",
	 -- 小技能升级材料
	smallSkillCost =  2000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[18] = {
	 -- 键
	key =  18,
	 -- 小技能
	smallSkill =  {1060005},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+14",
	 -- 小技能升级材料
	smallSkillCost =  2000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  60
};

gTowerStar[19] = {
	 -- 键
	key =  19,
	 -- 小技能
	smallSkill =  {1010006},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+175",
	 -- 小技能升级材料
	smallSkillCost =  2200,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[20] = {
	 -- 键
	key =  20,
	 -- 小技能
	smallSkill =  {1020006,1030006,1040006,1050006},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+9",
	 -- 小技能升级材料
	smallSkillCost =  2200,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[21] = {
	 -- 键
	key =  21,
	 -- 小技能
	smallSkill =  {1060006},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+15",
	 -- 小技能升级材料
	smallSkillCost =  2200,
	 -- 大技能
	bigSkill =  132013,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "不侵",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄所有抗性+3%",
	 -- 大技能升级材料
	bigSkillCost =  6600,
	 -- 通过爬塔层数
	towerFloor =  70
};

gTowerStar[22] = {
	 -- 键
	key =  22,
	 -- 小技能
	smallSkill =  {1070003},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+16",
	 -- 小技能升级材料
	smallSkillCost =  2400,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[23] = {
	 -- 键
	key =  23,
	 -- 小技能
	smallSkill =  {1010007},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+200",
	 -- 小技能升级材料
	smallSkillCost =  2400,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[24] = {
	 -- 键
	key =  24,
	 -- 小技能
	smallSkill =  {1020007,1030007,1040007,1050007},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+10",
	 -- 小技能升级材料
	smallSkillCost =  2400,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  80
};

gTowerStar[25] = {
	 -- 键
	key =  25,
	 -- 小技能
	smallSkill =  {1060007},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+16",
	 -- 小技能升级材料
	smallSkillCost =  2600,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[26] = {
	 -- 键
	key =  26,
	 -- 小技能
	smallSkill =  {1010008},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+225",
	 -- 小技能升级材料
	smallSkillCost =  2600,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[27] = {
	 -- 键
	key =  27,
	 -- 小技能
	smallSkill =  {1020008,1030008,1040008,1050008},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+11",
	 -- 小技能升级材料
	smallSkillCost =  2600,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  90
};

gTowerStar[28] = {
	 -- 键
	key =  28,
	 -- 小技能
	smallSkill =  {1060008},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+17",
	 -- 小技能升级材料
	smallSkillCost =  2800,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[29] = {
	 -- 键
	key =  29,
	 -- 小技能
	smallSkill =  {1070004},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+21",
	 -- 小技能升级材料
	smallSkillCost =  2800,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[30] = {
	 -- 键
	key =  30,
	 -- 小技能
	smallSkill =  {1080002},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+2",
	 -- 小技能升级材料
	smallSkillCost =  2800,
	 -- 大技能
	bigSkill =  134027,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "坚韧",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄韧性+3%",
	 -- 大技能升级材料
	bigSkillCost =  8400,
	 -- 通过爬塔层数
	towerFloor =  100
};

gTowerStar[31] = {
	 -- 键
	key =  31,
	 -- 小技能
	smallSkill =  {1010009},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+250",
	 -- 小技能升级材料
	smallSkillCost =  5500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[32] = {
	 -- 键
	key =  32,
	 -- 小技能
	smallSkill =  {1020009,1030009,1040009,1050009},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+13",
	 -- 小技能升级材料
	smallSkillCost =  5500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  110
};

gTowerStar[33] = {
	 -- 键
	key =  33,
	 -- 小技能
	smallSkill =  {1060009},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+18",
	 -- 小技能升级材料
	smallSkillCost =  6000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[34] = {
	 -- 键
	key =  34,
	 -- 小技能
	smallSkill =  {1010010},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+275",
	 -- 小技能升级材料
	smallSkillCost =  6000,
	 -- 大技能
	bigSkill =  123028,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "锋锐",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄所有攻击+3%",
	 -- 大技能升级材料
	bigSkillCost =  18000,
	 -- 通过爬塔层数
	towerFloor =  120
};

gTowerStar[35] = {
	 -- 键
	key =  35,
	 -- 小技能
	smallSkill =  {1020010,1030010,1040010,1050010},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+14",
	 -- 小技能升级材料
	smallSkillCost =  6500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[36] = {
	 -- 键
	key =  36,
	 -- 小技能
	smallSkill =  {1060010},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+19",
	 -- 小技能升级材料
	smallSkillCost =  6500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  130
};

gTowerStar[37] = {
	 -- 键
	key =  37,
	 -- 小技能
	smallSkill =  {1070005},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+26",
	 -- 小技能升级材料
	smallSkillCost =  7000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[38] = {
	 -- 键
	key =  38,
	 -- 小技能
	smallSkill =  {1010011},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+300",
	 -- 小技能升级材料
	smallSkillCost =  7000,
	 -- 大技能
	bigSkill =  1300516,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "护心镜",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_shield_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_shield_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]英雄进入战斗时获得8%护盾",
	 -- 大技能升级材料
	bigSkillCost =  21000,
	 -- 通过爬塔层数
	towerFloor =  140
};

gTowerStar[39] = {
	 -- 键
	key =  39,
	 -- 小技能
	smallSkill =  {1020011,1030011,1040011,1050011},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+15",
	 -- 小技能升级材料
	smallSkillCost =  7500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[40] = {
	 -- 键
	key =  40,
	 -- 小技能
	smallSkill =  {1060011},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+20",
	 -- 小技能升级材料
	smallSkillCost =  7500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  150
};

gTowerStar[41] = {
	 -- 键
	key =  41,
	 -- 小技能
	smallSkill =  {1010012},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+325",
	 -- 小技能升级材料
	smallSkillCost =  8000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[42] = {
	 -- 键
	key =  42,
	 -- 小技能
	smallSkill =  {1020012,1030012,1040012,1050012},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+16",
	 -- 小技能升级材料
	smallSkillCost =  8000,
	 -- 大技能
	bigSkill =  134027,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "坚韧",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄韧性+3%",
	 -- 大技能升级材料
	bigSkillCost =  24000,
	 -- 通过爬塔层数
	towerFloor =  160
};

gTowerStar[43] = {
	 -- 键
	key =  43,
	 -- 小技能
	smallSkill =  {1060012},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+21",
	 -- 小技能升级材料
	smallSkillCost =  8500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[44] = {
	 -- 键
	key =  44,
	 -- 小技能
	smallSkill =  {1070006},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+32",
	 -- 小技能升级材料
	smallSkillCost =  8500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  170
};

gTowerStar[45] = {
	 -- 键
	key =  45,
	 -- 小技能
	smallSkill =  {1080003},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+2",
	 -- 小技能升级材料
	smallSkillCost =  9000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[46] = {
	 -- 键
	key =  46,
	 -- 小技能
	smallSkill =  {1010013},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+350",
	 -- 小技能升级材料
	smallSkillCost =  9000,
	 -- 大技能
	bigSkill =  133034,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "九转",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄防御+3%",
	 -- 大技能升级材料
	bigSkillCost =  27000,
	 -- 通过爬塔层数
	towerFloor =  180
};

gTowerStar[47] = {
	 -- 键
	key =  47,
	 -- 小技能
	smallSkill =  {1020013,1030013,1040013,1050013},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+18",
	 -- 小技能升级材料
	smallSkillCost =  9500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[48] = {
	 -- 键
	key =  48,
	 -- 小技能
	smallSkill =  {1060013},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+22",
	 -- 小技能升级材料
	smallSkillCost =  9500,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  190
};

gTowerStar[49] = {
	 -- 键
	key =  49,
	 -- 小技能
	smallSkill =  {1010014},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+375",
	 -- 小技能升级材料
	smallSkillCost =  10000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[50] = {
	 -- 键
	key =  50,
	 -- 小技能
	smallSkill =  {1020014,1030014,1040014,1050014},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+19",
	 -- 小技能升级材料
	smallSkillCost =  10000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  30000,
	 -- 通过爬塔层数
	towerFloor =  200
};

gTowerStar[51] = {
	 -- 键
	key =  51,
	 -- 小技能
	smallSkill =  {1060014},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+23",
	 -- 小技能升级材料
	smallSkillCost =  22000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[52] = {
	 -- 键
	key =  52,
	 -- 小技能
	smallSkill =  {1070007},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+37",
	 -- 小技能升级材料
	smallSkillCost =  22000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  210
};

gTowerStar[53] = {
	 -- 键
	key =  53,
	 -- 小技能
	smallSkill =  {1010015},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+400",
	 -- 小技能升级材料
	smallSkillCost =  24000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[54] = {
	 -- 键
	key =  54,
	 -- 小技能
	smallSkill =  {1020015,1030015,1040015,1050015},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+20",
	 -- 小技能升级材料
	smallSkillCost =  24000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  220
};

gTowerStar[55] = {
	 -- 键
	key =  55,
	 -- 小技能
	smallSkill =  {1060015},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+24",
	 -- 小技能升级材料
	smallSkillCost =  26000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[56] = {
	 -- 键
	key =  56,
	 -- 小技能
	smallSkill =  {1010016},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+425",
	 -- 小技能升级材料
	smallSkillCost =  26000,
	 -- 大技能
	bigSkill =  139006,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "卸甲",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]怪物受伤+3%",
	 -- 大技能升级材料
	bigSkillCost =  78000,
	 -- 通过爬塔层数
	towerFloor =  230
};

gTowerStar[57] = {
	 -- 键
	key =  57,
	 -- 小技能
	smallSkill =  {1020016,1030016,1040016,1050016},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+21",
	 -- 小技能升级材料
	smallSkillCost =  28000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[58] = {
	 -- 键
	key =  58,
	 -- 小技能
	smallSkill =  {1060016},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+25",
	 -- 小技能升级材料
	smallSkillCost =  28000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  240
};

gTowerStar[59] = {
	 -- 键
	key =  59,
	 -- 小技能
	smallSkill =  {1070008},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+42",
	 -- 小技能升级材料
	smallSkillCost =  30000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[60] = {
	 -- 键
	key =  60,
	 -- 小技能
	smallSkill =  {1080004},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+2",
	 -- 小技能升级材料
	smallSkillCost =  30000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  250
};

gTowerStar[61] = {
	 -- 键
	key =  61,
	 -- 小技能
	smallSkill =  {1010017},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+450",
	 -- 小技能升级材料
	smallSkillCost =  32000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[62] = {
	 -- 键
	key =  62,
	 -- 小技能
	smallSkill =  {1020017,1030017,1040017,1050017},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+23",
	 -- 小技能升级材料
	smallSkillCost =  32000,
	 -- 大技能
	bigSkill =  109051,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "生机",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_hp_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_hp_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄生命值+3%",
	 -- 大技能升级材料
	bigSkillCost =  96000,
	 -- 通过爬塔层数
	towerFloor =  260
};

gTowerStar[63] = {
	 -- 键
	key =  63,
	 -- 小技能
	smallSkill =  {1060017},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+26",
	 -- 小技能升级材料
	smallSkillCost =  34000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[64] = {
	 -- 键
	key =  64,
	 -- 小技能
	smallSkill =  {1010018},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+475",
	 -- 小技能升级材料
	smallSkillCost =  34000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  270
};

gTowerStar[65] = {
	 -- 键
	key =  65,
	 -- 小技能
	smallSkill =  {1020018,1030018,1040018,1050018},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+24",
	 -- 小技能升级材料
	smallSkillCost =  36000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[66] = {
	 -- 键
	key =  66,
	 -- 小技能
	smallSkill =  {1060018},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+27",
	 -- 小技能升级材料
	smallSkillCost =  36000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  280
};

gTowerStar[67] = {
	 -- 键
	key =  67,
	 -- 小技能
	smallSkill =  {1070009},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+47",
	 -- 小技能升级材料
	smallSkillCost =  38000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[68] = {
	 -- 键
	key =  68,
	 -- 小技能
	smallSkill =  {1010019},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+500",
	 -- 小技能升级材料
	smallSkillCost =  38000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  290
};

gTowerStar[69] = {
	 -- 键
	key =  69,
	 -- 小技能
	smallSkill =  {1020019,1030019,1040019,1050019},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+25",
	 -- 小技能升级材料
	smallSkillCost =  40000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[70] = {
	 -- 键
	key =  70,
	 -- 小技能
	smallSkill =  {1060019},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+28",
	 -- 小技能升级材料
	smallSkillCost =  40000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  120000,
	 -- 通过爬塔层数
	towerFloor =  300
};

gTowerStar[71] = {
	 -- 键
	key =  71,
	 -- 小技能
	smallSkill =  {1010020},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+525",
	 -- 小技能升级材料
	smallSkillCost =  60000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[72] = {
	 -- 键
	key =  72,
	 -- 小技能
	smallSkill =  {1020020,1030020,1040020,1050020},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+26",
	 -- 小技能升级材料
	smallSkillCost =  60000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  310
};

gTowerStar[73] = {
	 -- 键
	key =  73,
	 -- 小技能
	smallSkill =  {1060020},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+29",
	 -- 小技能升级材料
	smallSkillCost =  62000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[74] = {
	 -- 键
	key =  74,
	 -- 小技能
	smallSkill =  {1070010},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+53",
	 -- 小技能升级材料
	smallSkillCost =  62000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  320
};

gTowerStar[75] = {
	 -- 键
	key =  75,
	 -- 小技能
	smallSkill =  {1080005},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+3",
	 -- 小技能升级材料
	smallSkillCost =  64000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[76] = {
	 -- 键
	key =  76,
	 -- 小技能
	smallSkill =  {1010021},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+550",
	 -- 小技能升级材料
	smallSkillCost =  64000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  330
};

gTowerStar[77] = {
	 -- 键
	key =  77,
	 -- 小技能
	smallSkill =  {1020021,1030021,1040021,1050021},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+28",
	 -- 小技能升级材料
	smallSkillCost =  66000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[78] = {
	 -- 键
	key =  78,
	 -- 小技能
	smallSkill =  {1060021},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+30",
	 -- 小技能升级材料
	smallSkillCost =  66000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  340
};

gTowerStar[79] = {
	 -- 键
	key =  79,
	 -- 小技能
	smallSkill =  {1010022},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+575",
	 -- 小技能升级材料
	smallSkillCost =  68000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[80] = {
	 -- 键
	key =  80,
	 -- 小技能
	smallSkill =  {1020022,1030022,1040022,1050022},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+29",
	 -- 小技能升级材料
	smallSkillCost =  68000,
	 -- 大技能
	bigSkill =  1300523,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "噬血剑",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_hp_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_hp_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]击杀怪物时恢复5%生命值",
	 -- 大技能升级材料
	bigSkillCost =  204000,
	 -- 通过爬塔层数
	towerFloor =  350
};

gTowerStar[81] = {
	 -- 键
	key =  81,
	 -- 小技能
	smallSkill =  {1060022},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+31",
	 -- 小技能升级材料
	smallSkillCost =  70000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[82] = {
	 -- 键
	key =  82,
	 -- 小技能
	smallSkill =  {1070011},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+58",
	 -- 小技能升级材料
	smallSkillCost =  70000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  360
};

gTowerStar[83] = {
	 -- 键
	key =  83,
	 -- 小技能
	smallSkill =  {1010023},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+600",
	 -- 小技能升级材料
	smallSkillCost =  72000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[84] = {
	 -- 键
	key =  84,
	 -- 小技能
	smallSkill =  {1020023,1030023,1040023,1050023},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+30",
	 -- 小技能升级材料
	smallSkillCost =  72000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  370
};

gTowerStar[85] = {
	 -- 键
	key =  85,
	 -- 小技能
	smallSkill =  {1060023},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+32",
	 -- 小技能升级材料
	smallSkillCost =  74000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[86] = {
	 -- 键
	key =  86,
	 -- 小技能
	smallSkill =  {1010024},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+625",
	 -- 小技能升级材料
	smallSkillCost =  74000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  380
};

gTowerStar[87] = {
	 -- 键
	key =  87,
	 -- 小技能
	smallSkill =  {1020024,1030024,1040024,1050024},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+31",
	 -- 小技能升级材料
	smallSkillCost =  76000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[88] = {
	 -- 键
	key =  88,
	 -- 小技能
	smallSkill =  {1060024},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+33",
	 -- 小技能升级材料
	smallSkillCost =  76000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  390
};

gTowerStar[89] = {
	 -- 键
	key =  89,
	 -- 小技能
	smallSkill =  {1070012},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+63",
	 -- 小技能升级材料
	smallSkillCost =  78000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[90] = {
	 -- 键
	key =  90,
	 -- 小技能
	smallSkill =  {1080006},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+3",
	 -- 小技能升级材料
	smallSkillCost =  78000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  234000,
	 -- 通过爬塔层数
	towerFloor =  400
};

gTowerStar[91] = {
	 -- 键
	key =  91,
	 -- 小技能
	smallSkill =  {1010025},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+650",
	 -- 小技能升级材料
	smallSkillCost =  120000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[92] = {
	 -- 键
	key =  92,
	 -- 小技能
	smallSkill =  {1020025,1030025,1040025,1050025},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+33",
	 -- 小技能升级材料
	smallSkillCost =  120000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  410
};

gTowerStar[93] = {
	 -- 键
	key =  93,
	 -- 小技能
	smallSkill =  {1060025},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+34",
	 -- 小技能升级材料
	smallSkillCost =  131000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[94] = {
	 -- 键
	key =  94,
	 -- 小技能
	smallSkill =  {1010026},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+675",
	 -- 小技能升级材料
	smallSkillCost =  131000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  420
};

gTowerStar[95] = {
	 -- 键
	key =  95,
	 -- 小技能
	smallSkill =  {1020026,1030026,1040026,1050026},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+34",
	 -- 小技能升级材料
	smallSkillCost =  142000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[96] = {
	 -- 键
	key =  96,
	 -- 小技能
	smallSkill =  {1060026},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+35",
	 -- 小技能升级材料
	smallSkillCost =  142000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  430
};

gTowerStar[97] = {
	 -- 键
	key =  97,
	 -- 小技能
	smallSkill =  {1070013},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+69",
	 -- 小技能升级材料
	smallSkillCost =  153000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[98] = {
	 -- 键
	key =  98,
	 -- 小技能
	smallSkill =  {1010027},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+700",
	 -- 小技能升级材料
	smallSkillCost =  153000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  440
};

gTowerStar[99] = {
	 -- 键
	key =  99,
	 -- 小技能
	smallSkill =  {1020027,1030027,1040027,1050027},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+35",
	 -- 小技能升级材料
	smallSkillCost =  164000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[100] = {
	 -- 键
	key =  100,
	 -- 小技能
	smallSkill =  {1060027},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+36",
	 -- 小技能升级材料
	smallSkillCost =  164000,
	 -- 大技能
	bigSkill =  1300522,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "水精珠",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_mp_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_mp_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]击杀怪物时恢复5%法力值",
	 -- 大技能升级材料
	bigSkillCost =  492000,
	 -- 通过爬塔层数
	towerFloor =  450
};

gTowerStar[101] = {
	 -- 键
	key =  101,
	 -- 小技能
	smallSkill =  {1010028},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+725",
	 -- 小技能升级材料
	smallSkillCost =  175000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[102] = {
	 -- 键
	key =  102,
	 -- 小技能
	smallSkill =  {1020028,1030028,1040028,1050028},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+36",
	 -- 小技能升级材料
	smallSkillCost =  175000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  460
};

gTowerStar[103] = {
	 -- 键
	key =  103,
	 -- 小技能
	smallSkill =  {1060028},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+37",
	 -- 小技能升级材料
	smallSkillCost =  186000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[104] = {
	 -- 键
	key =  104,
	 -- 小技能
	smallSkill =  {1070014},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+74",
	 -- 小技能升级材料
	smallSkillCost =  186000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  470
};

gTowerStar[105] = {
	 -- 键
	key =  105,
	 -- 小技能
	smallSkill =  {1080007},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+4",
	 -- 小技能升级材料
	smallSkillCost =  197000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[106] = {
	 -- 键
	key =  106,
	 -- 小技能
	smallSkill =  {1010029},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+750",
	 -- 小技能升级材料
	smallSkillCost =  197000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  480
};

gTowerStar[107] = {
	 -- 键
	key =  107,
	 -- 小技能
	smallSkill =  {1020029,1030029,1040029,1050029},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+38",
	 -- 小技能升级材料
	smallSkillCost =  208000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[108] = {
	 -- 键
	key =  108,
	 -- 小技能
	smallSkill =  {1060029},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+38",
	 -- 小技能升级材料
	smallSkillCost =  208000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  490
};

gTowerStar[109] = {
	 -- 键
	key =  109,
	 -- 小技能
	smallSkill =  {1010030},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+775",
	 -- 小技能升级材料
	smallSkillCost =  219000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[110] = {
	 -- 键
	key =  110,
	 -- 小技能
	smallSkill =  {1020030,1030030,1040030,1050030},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+39",
	 -- 小技能升级材料
	smallSkillCost =  219000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  657000,
	 -- 通过爬塔层数
	towerFloor =  500
};

gTowerStar[111] = {
	 -- 键
	key =  111,
	 -- 小技能
	smallSkill =  {1060030},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+39",
	 -- 小技能升级材料
	smallSkillCost =  300000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[112] = {
	 -- 键
	key =  112,
	 -- 小技能
	smallSkill =  {1070015},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+79",
	 -- 小技能升级材料
	smallSkillCost =  300000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  510
};

gTowerStar[113] = {
	 -- 键
	key =  113,
	 -- 小技能
	smallSkill =  {1010031},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+800",
	 -- 小技能升级材料
	smallSkillCost =  310000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[114] = {
	 -- 键
	key =  114,
	 -- 小技能
	smallSkill =  {1020031,1030031,1040031,1050031},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+40",
	 -- 小技能升级材料
	smallSkillCost =  310000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  520
};

gTowerStar[115] = {
	 -- 键
	key =  115,
	 -- 小技能
	smallSkill =  {1060031},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+40",
	 -- 小技能升级材料
	smallSkillCost =  320000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[116] = {
	 -- 键
	key =  116,
	 -- 小技能
	smallSkill =  {1010032},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+825",
	 -- 小技能升级材料
	smallSkillCost =  320000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  530
};

gTowerStar[117] = {
	 -- 键
	key =  117,
	 -- 小技能
	smallSkill =  {1020032,1030032,1040032,1050032},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+41",
	 -- 小技能升级材料
	smallSkillCost =  330000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[118] = {
	 -- 键
	key =  118,
	 -- 小技能
	smallSkill =  {1060032},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+41",
	 -- 小技能升级材料
	smallSkillCost =  330000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  540
};

gTowerStar[119] = {
	 -- 键
	key =  119,
	 -- 小技能
	smallSkill =  {1070016},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+85",
	 -- 小技能升级材料
	smallSkillCost =  340000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[120] = {
	 -- 键
	key =  120,
	 -- 小技能
	smallSkill =  {1080008},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+4",
	 -- 小技能升级材料
	smallSkillCost =  340000,
	 -- 大技能
	bigSkill =  1300518,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "残影刃",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]英雄攻击时8%几率急速+10%，持续3秒",
	 -- 大技能升级材料
	bigSkillCost =  1020000,
	 -- 通过爬塔层数
	towerFloor =  550
};

gTowerStar[121] = {
	 -- 键
	key =  121,
	 -- 小技能
	smallSkill =  {1010033},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+850",
	 -- 小技能升级材料
	smallSkillCost =  350000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[122] = {
	 -- 键
	key =  122,
	 -- 小技能
	smallSkill =  {1020033,1030033,1040033,1050033},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+43",
	 -- 小技能升级材料
	smallSkillCost =  350000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  560
};

gTowerStar[123] = {
	 -- 键
	key =  123,
	 -- 小技能
	smallSkill =  {1060033},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+42",
	 -- 小技能升级材料
	smallSkillCost =  360000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[124] = {
	 -- 键
	key =  124,
	 -- 小技能
	smallSkill =  {1010034},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+875",
	 -- 小技能升级材料
	smallSkillCost =  360000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  570
};

gTowerStar[125] = {
	 -- 键
	key =  125,
	 -- 小技能
	smallSkill =  {1020034,1030034,1040034,1050034},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+44",
	 -- 小技能升级材料
	smallSkillCost =  370000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[126] = {
	 -- 键
	key =  126,
	 -- 小技能
	smallSkill =  {1060034},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+43",
	 -- 小技能升级材料
	smallSkillCost =  370000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  580
};

gTowerStar[127] = {
	 -- 键
	key =  127,
	 -- 小技能
	smallSkill =  {1070017},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+90",
	 -- 小技能升级材料
	smallSkillCost =  380000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[128] = {
	 -- 键
	key =  128,
	 -- 小技能
	smallSkill =  {1010035},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+900",
	 -- 小技能升级材料
	smallSkillCost =  380000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  590
};

gTowerStar[129] = {
	 -- 键
	key =  129,
	 -- 小技能
	smallSkill =  {1020035,1030035,1040035,1050035},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+45",
	 -- 小技能升级材料
	smallSkillCost =  390000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[130] = {
	 -- 键
	key =  130,
	 -- 小技能
	smallSkill =  {1060035},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+44",
	 -- 小技能升级材料
	smallSkillCost =  390000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  1170000,
	 -- 通过爬塔层数
	towerFloor =  600
};

gTowerStar[131] = {
	 -- 键
	key =  131,
	 -- 小技能
	smallSkill =  {1010036},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+925",
	 -- 小技能升级材料
	smallSkillCost =  650000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[132] = {
	 -- 键
	key =  132,
	 -- 小技能
	smallSkill =  {1020036,1030036,1040036,1050036},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+46",
	 -- 小技能升级材料
	smallSkillCost =  650000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  610
};

gTowerStar[133] = {
	 -- 键
	key =  133,
	 -- 小技能
	smallSkill =  {1060036},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+45",
	 -- 小技能升级材料
	smallSkillCost =  690000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[134] = {
	 -- 键
	key =  134,
	 -- 小技能
	smallSkill =  {1070018},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+95",
	 -- 小技能升级材料
	smallSkillCost =  690000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  620
};

gTowerStar[135] = {
	 -- 键
	key =  135,
	 -- 小技能
	smallSkill =  {1080009},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+5",
	 -- 小技能升级材料
	smallSkillCost =  730000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[136] = {
	 -- 键
	key =  136,
	 -- 小技能
	smallSkill =  {1010037},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+950",
	 -- 小技能升级材料
	smallSkillCost =  730000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  630
};

gTowerStar[137] = {
	 -- 键
	key =  137,
	 -- 小技能
	smallSkill =  {1020037,1030037,1040037,1050037},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+48",
	 -- 小技能升级材料
	smallSkillCost =  770000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[138] = {
	 -- 键
	key =  138,
	 -- 小技能
	smallSkill =  {1060037},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+46",
	 -- 小技能升级材料
	smallSkillCost =  770000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  640
};

gTowerStar[139] = {
	 -- 键
	key =  139,
	 -- 小技能
	smallSkill =  {1010038},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+975",
	 -- 小技能升级材料
	smallSkillCost =  810000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[140] = {
	 -- 键
	key =  140,
	 -- 小技能
	smallSkill =  {1020038,1030038,1040038,1050038},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+49",
	 -- 小技能升级材料
	smallSkillCost =  810000,
	 -- 大技能
	bigSkill =  1300517,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "回溯石",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_star_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_star_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]英雄施放技能时8%几率重置冷却",
	 -- 大技能升级材料
	bigSkillCost =  2430000,
	 -- 通过爬塔层数
	towerFloor =  650
};

gTowerStar[141] = {
	 -- 键
	key =  141,
	 -- 小技能
	smallSkill =  {1060038},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+47",
	 -- 小技能升级材料
	smallSkillCost =  850000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[142] = {
	 -- 键
	key =  142,
	 -- 小技能
	smallSkill =  {1070019},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+100",
	 -- 小技能升级材料
	smallSkillCost =  850000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  660
};

gTowerStar[143] = {
	 -- 键
	key =  143,
	 -- 小技能
	smallSkill =  {1010039},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1000",
	 -- 小技能升级材料
	smallSkillCost =  890000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[144] = {
	 -- 键
	key =  144,
	 -- 小技能
	smallSkill =  {1020039,1030039,1040039,1050039},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+50",
	 -- 小技能升级材料
	smallSkillCost =  890000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  670
};

gTowerStar[145] = {
	 -- 键
	key =  145,
	 -- 小技能
	smallSkill =  {1060039},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+48",
	 -- 小技能升级材料
	smallSkillCost =  930000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[146] = {
	 -- 键
	key =  146,
	 -- 小技能
	smallSkill =  {1010040},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1025",
	 -- 小技能升级材料
	smallSkillCost =  930000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  680
};

gTowerStar[147] = {
	 -- 键
	key =  147,
	 -- 小技能
	smallSkill =  {1020040,1030040,1040040,1050040},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+51",
	 -- 小技能升级材料
	smallSkillCost =  970000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[148] = {
	 -- 键
	key =  148,
	 -- 小技能
	smallSkill =  {1060040},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+49",
	 -- 小技能升级材料
	smallSkillCost =  970000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  690
};

gTowerStar[149] = {
	 -- 键
	key =  149,
	 -- 小技能
	smallSkill =  {1070020},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+106",
	 -- 小技能升级材料
	smallSkillCost =  1010000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[150] = {
	 -- 键
	key =  150,
	 -- 小技能
	smallSkill =  {1080010},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+5",
	 -- 小技能升级材料
	smallSkillCost =  1010000,
	 -- 大技能
	bigSkill =  132013,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "不侵",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄所有抗性+3%",
	 -- 大技能升级材料
	bigSkillCost =  3030000,
	 -- 通过爬塔层数
	towerFloor =  700
};

gTowerStar[151] = {
	 -- 键
	key =  151,
	 -- 小技能
	smallSkill =  {1010041},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1050",
	 -- 小技能升级材料
	smallSkillCost =  1500000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[152] = {
	 -- 键
	key =  152,
	 -- 小技能
	smallSkill =  {1020041,1030041,1040041,1050041},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+53",
	 -- 小技能升级材料
	smallSkillCost =  1500000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  710
};

gTowerStar[153] = {
	 -- 键
	key =  153,
	 -- 小技能
	smallSkill =  {1060041},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+50",
	 -- 小技能升级材料
	smallSkillCost =  1540000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[154] = {
	 -- 键
	key =  154,
	 -- 小技能
	smallSkill =  {1010042},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1075",
	 -- 小技能升级材料
	smallSkillCost =  1540000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  720
};

gTowerStar[155] = {
	 -- 键
	key =  155,
	 -- 小技能
	smallSkill =  {1020042,1030042,1040042,1050042},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+54",
	 -- 小技能升级材料
	smallSkillCost =  1580000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[156] = {
	 -- 键
	key =  156,
	 -- 小技能
	smallSkill =  {1060042},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+51",
	 -- 小技能升级材料
	smallSkillCost =  1580000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  730
};

gTowerStar[157] = {
	 -- 键
	key =  157,
	 -- 小技能
	smallSkill =  {1070021},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+111",
	 -- 小技能升级材料
	smallSkillCost =  1620000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[158] = {
	 -- 键
	key =  158,
	 -- 小技能
	smallSkill =  {1010043},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1100",
	 -- 小技能升级材料
	smallSkillCost =  1620000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  740
};

gTowerStar[159] = {
	 -- 键
	key =  159,
	 -- 小技能
	smallSkill =  {1020043,1030043,1040043,1050043},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+55",
	 -- 小技能升级材料
	smallSkillCost =  1660000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[160] = {
	 -- 键
	key =  160,
	 -- 小技能
	smallSkill =  {1060043},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+52",
	 -- 小技能升级材料
	smallSkillCost =  1660000,
	 -- 大技能
	bigSkill =  134027,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "坚韧",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄韧性+3%",
	 -- 大技能升级材料
	bigSkillCost =  4980000,
	 -- 通过爬塔层数
	towerFloor =  750
};

gTowerStar[161] = {
	 -- 键
	key =  161,
	 -- 小技能
	smallSkill =  {1010044},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1125",
	 -- 小技能升级材料
	smallSkillCost =  1700000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[162] = {
	 -- 键
	key =  162,
	 -- 小技能
	smallSkill =  {1020044,1030044,1040044,1050044},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+56",
	 -- 小技能升级材料
	smallSkillCost =  1700000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  760
};

gTowerStar[163] = {
	 -- 键
	key =  163,
	 -- 小技能
	smallSkill =  {1060044},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+53",
	 -- 小技能升级材料
	smallSkillCost =  1740000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[164] = {
	 -- 键
	key =  164,
	 -- 小技能
	smallSkill =  {1070022},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+116",
	 -- 小技能升级材料
	smallSkillCost =  1740000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  770
};

gTowerStar[165] = {
	 -- 键
	key =  165,
	 -- 小技能
	smallSkill =  {1080011},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+6",
	 -- 小技能升级材料
	smallSkillCost =  1780000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[166] = {
	 -- 键
	key =  166,
	 -- 小技能
	smallSkill =  {1010045},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1150",
	 -- 小技能升级材料
	smallSkillCost =  1780000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  780
};

gTowerStar[167] = {
	 -- 键
	key =  167,
	 -- 小技能
	smallSkill =  {1020045,1030045,1040045,1050045},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+58",
	 -- 小技能升级材料
	smallSkillCost =  1820000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[168] = {
	 -- 键
	key =  168,
	 -- 小技能
	smallSkill =  {1060045},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+54",
	 -- 小技能升级材料
	smallSkillCost =  1820000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  790
};

gTowerStar[169] = {
	 -- 键
	key =  169,
	 -- 小技能
	smallSkill =  {1010046},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1175",
	 -- 小技能升级材料
	smallSkillCost =  1860000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[170] = {
	 -- 键
	key =  170,
	 -- 小技能
	smallSkill =  {1020046,1030046,1040046,1050046},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+59",
	 -- 小技能升级材料
	smallSkillCost =  1860000,
	 -- 大技能
	bigSkill =  140006,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "虚弱",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]怪物伤害-3%",
	 -- 大技能升级材料
	bigSkillCost =  5580000,
	 -- 通过爬塔层数
	towerFloor =  800
};

gTowerStar[171] = {
	 -- 键
	key =  171,
	 -- 小技能
	smallSkill =  {1060046},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+55",
	 -- 小技能升级材料
	smallSkillCost =  3000000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[172] = {
	 -- 键
	key =  172,
	 -- 小技能
	smallSkill =  {1070023},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+122",
	 -- 小技能升级材料
	smallSkillCost =  3000000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  810
};

gTowerStar[173] = {
	 -- 键
	key =  173,
	 -- 小技能
	smallSkill =  {1010047},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1200",
	 -- 小技能升级材料
	smallSkillCost =  3100000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[174] = {
	 -- 键
	key =  174,
	 -- 小技能
	smallSkill =  {1020047,1030047,1040047,1050047},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+60",
	 -- 小技能升级材料
	smallSkillCost =  3100000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  820
};

gTowerStar[175] = {
	 -- 键
	key =  175,
	 -- 小技能
	smallSkill =  {1060047},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+56",
	 -- 小技能升级材料
	smallSkillCost =  3200000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[176] = {
	 -- 键
	key =  176,
	 -- 小技能
	smallSkill =  {1010048},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1225",
	 -- 小技能升级材料
	smallSkillCost =  3200000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  830
};

gTowerStar[177] = {
	 -- 键
	key =  177,
	 -- 小技能
	smallSkill =  {1020048,1030048,1040048,1050048},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+61",
	 -- 小技能升级材料
	smallSkillCost =  3300000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[178] = {
	 -- 键
	key =  178,
	 -- 小技能
	smallSkill =  {1060048},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+57",
	 -- 小技能升级材料
	smallSkillCost =  3300000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  840
};

gTowerStar[179] = {
	 -- 键
	key =  179,
	 -- 小技能
	smallSkill =  {1070024},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+127",
	 -- 小技能升级材料
	smallSkillCost =  3400000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[180] = {
	 -- 键
	key =  180,
	 -- 小技能
	smallSkill =  {1080012},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+6",
	 -- 小技能升级材料
	smallSkillCost =  3400000,
	 -- 大技能
	bigSkill =  1300520,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  1,
	 -- 大技能名
	bigSkillName =  "金丝甲",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "[塔模式]英雄被攻击时8%几率防御+10%，持续3秒",
	 -- 大技能升级材料
	bigSkillCost =  10200000,
	 -- 通过爬塔层数
	towerFloor =  850
};

gTowerStar[181] = {
	 -- 键
	key =  181,
	 -- 小技能
	smallSkill =  {1010049},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1250",
	 -- 小技能升级材料
	smallSkillCost =  3500000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[182] = {
	 -- 键
	key =  182,
	 -- 小技能
	smallSkill =  {1020049,1030049,1040049,1050049},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+63",
	 -- 小技能升级材料
	smallSkillCost =  3500000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  860
};

gTowerStar[183] = {
	 -- 键
	key =  183,
	 -- 小技能
	smallSkill =  {1060049},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+58",
	 -- 小技能升级材料
	smallSkillCost =  3600000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[184] = {
	 -- 键
	key =  184,
	 -- 小技能
	smallSkill =  {1010050},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1275",
	 -- 小技能升级材料
	smallSkillCost =  3600000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  870
};

gTowerStar[185] = {
	 -- 键
	key =  185,
	 -- 小技能
	smallSkill =  {1020050,1030050,1040050,1050050},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+64",
	 -- 小技能升级材料
	smallSkillCost =  3700000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[186] = {
	 -- 键
	key =  186,
	 -- 小技能
	smallSkill =  {1060050},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+59",
	 -- 小技能升级材料
	smallSkillCost =  3700000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  880
};

gTowerStar[187] = {
	 -- 键
	key =  187,
	 -- 小技能
	smallSkill =  {1070025},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+132",
	 -- 小技能升级材料
	smallSkillCost =  3800000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[188] = {
	 -- 键
	key =  188,
	 -- 小技能
	smallSkill =  {1010051},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1300",
	 -- 小技能升级材料
	smallSkillCost =  3800000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  890
};

gTowerStar[189] = {
	 -- 键
	key =  189,
	 -- 小技能
	smallSkill =  {1020051,1030051,1040051,1050051},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+65",
	 -- 小技能升级材料
	smallSkillCost =  3900000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[190] = {
	 -- 键
	key =  190,
	 -- 小技能
	smallSkill =  {1060051},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+60",
	 -- 小技能升级材料
	smallSkillCost =  3900000,
	 -- 大技能
	bigSkill =  134027,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "坚韧",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_def_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_def_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄韧性+3%",
	 -- 大技能升级材料
	bigSkillCost =  11700000,
	 -- 通过爬塔层数
	towerFloor =  900
};

gTowerStar[191] = {
	 -- 键
	key =  191,
	 -- 小技能
	smallSkill =  {1010052},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1325",
	 -- 小技能升级材料
	smallSkillCost =  4000000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[192] = {
	 -- 键
	key =  192,
	 -- 小技能
	smallSkill =  {1020052,1030052,1040052,1050052},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+66",
	 -- 小技能升级材料
	smallSkillCost =  4000000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  910
};

gTowerStar[193] = {
	 -- 键
	key =  193,
	 -- 小技能
	smallSkill =  {1060052},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+61",
	 -- 小技能升级材料
	smallSkillCost =  4100000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[194] = {
	 -- 键
	key =  194,
	 -- 小技能
	smallSkill =  {1070026},
	 -- 小技能名
	smallSkillName =  "治愈",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命恢复+138",
	 -- 小技能升级材料
	smallSkillCost =  4100000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  920
};

gTowerStar[195] = {
	 -- 键
	key =  195,
	 -- 小技能
	smallSkill =  {1080013},
	 -- 小技能名
	smallSkillName =  "冥想",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mpRecover_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mpRecover_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力恢复+6",
	 -- 小技能升级材料
	smallSkillCost =  4200000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[196] = {
	 -- 键
	key =  196,
	 -- 小技能
	smallSkill =  {1010053},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1350",
	 -- 小技能升级材料
	smallSkillCost =  4200000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  930
};

gTowerStar[197] = {
	 -- 键
	key =  197,
	 -- 小技能
	smallSkill =  {1020053,1030053,1040053,1050053},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+68",
	 -- 小技能升级材料
	smallSkillCost =  4300000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[198] = {
	 -- 键
	key =  198,
	 -- 小技能
	smallSkill =  {1060053},
	 -- 小技能名
	smallSkillName =  "智慧",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_mp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_mp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄法力值+62",
	 -- 小技能升级材料
	smallSkillCost =  4300000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  940
};

gTowerStar[199] = {
	 -- 键
	key =  199,
	 -- 小技能
	smallSkill =  {1010054},
	 -- 小技能名
	smallSkillName =  "顽强",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_hp_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_hp_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄生命值+1375",
	 -- 小技能升级材料
	smallSkillCost =  4400000,
	 -- 大技能
	bigSkill =  0,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "",
	 -- 大技能未激活图标
	bigSkillIcon =  "",
	 -- 大技能激活图标
	bigSkillIconActive =  "",
	 -- 大技能描述
	bigSkillDesc =  "",
	 -- 大技能升级材料
	bigSkillCost =  0,
	 -- 通过爬塔层数
	towerFloor =  0
};

gTowerStar[200] = {
	 -- 键
	key =  200,
	 -- 小技能
	smallSkill =  {1020054,1030054,1040054,1050054},
	 -- 小技能名
	smallSkillName =  "力量",
	 -- 小技能未激活图标
	smallSkillIcon =  "uiTexture/towerStar/small_atk_0.png",
	 -- 小技能激活图标
	smallSkillIconActive =  "uiTexture/towerStar/small_atk_1.png",
	 -- 小技能描述
	smallSkillDesc =  "英雄所有攻击+69",
	 -- 小技能升级材料
	smallSkillCost =  4400000,
	 -- 大技能
	bigSkill =  125022,
	 -- 是否只限塔模式生效
	bigSkillTowerEffect =  0,
	 -- 大技能名
	bigSkillName =  "穿杨",
	 -- 大技能未激活图标
	bigSkillIcon =  "uiTexture/towerStar/big_atk_0.png",
	 -- 大技能激活图标
	bigSkillIconActive =  "uiTexture/towerStar/big_atk_1.png",
	 -- 大技能描述
	bigSkillDesc =  "英雄命中+3%",
	 -- 大技能升级材料
	bigSkillCost =  13200000,
	 -- 通过爬塔层数
	towerFloor =  950
};

return gTowerStar
