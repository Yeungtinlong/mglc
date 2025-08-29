
-- gPetQuality.xlsx 宠物品质表
local gPetQuality = {};

-- 数量
gPetQuality.count = 7;

-- key数组
gPetQuality.keys = {1,2,3,4,5,6,7};

gPetQuality.D=1
gPetQuality.C=2
gPetQuality.B=3
gPetQuality.A=4
gPetQuality.S=5
gPetQuality.SS=6
gPetQuality.SSS=7



gPetQuality[1] = {
	 -- 品质
	id =  1,
	 -- 品质名字
	name =  "D",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  50,
	 -- 初始攻击加成
	atkAdd =  25,
	 -- 初始生命加成
	hpAdd =  250,
	 -- 稀有宠初始攻击加成
	atkAddRare =  25,
	 -- 稀有宠初始生命加成
	hpAddRare =  250,
	 -- 继承英雄属性比例
	inheritRate =  0.1,
	 -- 技能数量
	skillNum =  1,
	 -- 属性条数
	attributeNum =  2,
	 -- 稀有宠属性条数
	attributeNumRare =  2,
	 -- 属性加成比例
	attributeAddRate =  1,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  1,
	 -- 同品质吞噬进化概率
	evolutionRate =  0.7,
	 -- 进化经验基础值
	evolutionExpBase =  0,
	 -- 进化概率提升
	evolutionRateAdd =  {},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {},
	 -- 吞噬获得经验
	eatExp =  1,
	 -- 进化需要经验
	evolutionExp =  9,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0,
	 -- 图鉴收集奖励（钻石）
	collectReward =  10,
	 -- 协战宠属性加成比例
	assistAttributeRate =  0.4,
	 -- 协战宠技能数量
	assistSkillNum =  0,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_D_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_D_0.png"
};

gPetQuality[2] = {
	 -- 品质
	id =  2,
	 -- 品质名字
	name =  "C",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  50,
	 -- 初始攻击加成
	atkAdd =  73,
	 -- 初始生命加成
	hpAdd =  730,
	 -- 稀有宠初始攻击加成
	atkAddRare =  73,
	 -- 稀有宠初始生命加成
	hpAddRare =  730,
	 -- 继承英雄属性比例
	inheritRate =  0.15,
	 -- 技能数量
	skillNum =  1,
	 -- 属性条数
	attributeNum =  3,
	 -- 稀有宠属性条数
	attributeNumRare =  3,
	 -- 属性加成比例
	attributeAddRate =  1.1,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  1.1,
	 -- 同品质吞噬进化概率
	evolutionRate =  0.5,
	 -- 进化经验基础值
	evolutionExpBase =  0,
	 -- 进化概率提升
	evolutionRateAdd =  {},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {},
	 -- 吞噬获得经验
	eatExp =  10,
	 -- 进化需要经验
	evolutionExp =  90,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0.05,
	 -- 图鉴收集奖励（钻石）
	collectReward =  10,
	 -- 协战宠属性加成比例
	assistAttributeRate =  0.4,
	 -- 协战宠技能数量
	assistSkillNum =  0,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_C_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_C_0.png"
};

gPetQuality[3] = {
	 -- 品质
	id =  3,
	 -- 品质名字
	name =  "B",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  50,
	 -- 初始攻击加成
	atkAdd =  168,
	 -- 初始生命加成
	hpAdd =  1680,
	 -- 稀有宠初始攻击加成
	atkAddRare =  168,
	 -- 稀有宠初始生命加成
	hpAddRare =  1680,
	 -- 继承英雄属性比例
	inheritRate =  0.2,
	 -- 技能数量
	skillNum =  2,
	 -- 属性条数
	attributeNum =  3,
	 -- 稀有宠属性条数
	attributeNumRare =  3,
	 -- 属性加成比例
	attributeAddRate =  1.3,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  1.3,
	 -- 同品质吞噬进化概率
	evolutionRate =  0.3,
	 -- 进化经验基础值
	evolutionExpBase =  0,
	 -- 进化概率提升
	evolutionRateAdd =  {},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {},
	 -- 吞噬获得经验
	eatExp =  100,
	 -- 进化需要经验
	evolutionExp =  900,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0.1,
	 -- 图鉴收集奖励（钻石）
	collectReward =  15,
	 -- 协战宠属性加成比例
	assistAttributeRate =  0.4,
	 -- 协战宠技能数量
	assistSkillNum =  1,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_B_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_B_0.png"
};

gPetQuality[4] = {
	 -- 品质
	id =  4,
	 -- 品质名字
	name =  "A",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  50,
	 -- 初始攻击加成
	atkAdd =  360,
	 -- 初始生命加成
	hpAdd =  3600,
	 -- 稀有宠初始攻击加成
	atkAddRare =  360,
	 -- 稀有宠初始生命加成
	hpAddRare =  3600,
	 -- 继承英雄属性比例
	inheritRate =  0.3,
	 -- 技能数量
	skillNum =  2,
	 -- 属性条数
	attributeNum =  4,
	 -- 稀有宠属性条数
	attributeNumRare =  4,
	 -- 属性加成比例
	attributeAddRate =  1.6,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  1.6,
	 -- 同品质吞噬进化概率
	evolutionRate =  0.1,
	 -- 进化经验基础值
	evolutionExpBase =  0,
	 -- 进化概率提升
	evolutionRateAdd =  {{5000,0.15},{8000,0.2},{12000,1}},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {},
	 -- 吞噬获得经验
	eatExp =  1000,
	 -- 进化需要经验
	evolutionExp =  19000,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0.2,
	 -- 图鉴收集奖励（钻石）
	collectReward =  20,
	 -- 协战宠属性加成比例
	assistAttributeRate =  0.4,
	 -- 协战宠技能数量
	assistSkillNum =  1,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_A_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_A_0.png"
};

gPetQuality[5] = {
	 -- 品质
	id =  5,
	 -- 品质名字
	name =  "S",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  70,
	 -- 初始攻击加成
	atkAdd =  750,
	 -- 初始生命加成
	hpAdd =  7500,
	 -- 稀有宠初始攻击加成
	atkAddRare =  938,
	 -- 稀有宠初始生命加成
	hpAddRare =  9380,
	 -- 继承英雄属性比例
	inheritRate =  0.5,
	 -- 技能数量
	skillNum =  3,
	 -- 属性条数
	attributeNum =  4,
	 -- 稀有宠属性条数
	attributeNumRare =  5,
	 -- 属性加成比例
	attributeAddRate =  2,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  2.5,
	 -- 同品质吞噬进化概率
	evolutionRate =  0.08,
	 -- 进化经验基础值
	evolutionExpBase =  80000,
	 -- 进化概率提升
	evolutionRateAdd =  {{220000,1}},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {{60000,1}},
	 -- 吞噬获得经验
	eatExp =  20000,
	 -- 进化需要经验
	evolutionExp =  380000,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0.35,
	 -- 图鉴收集奖励（钻石）
	collectReward =  50,
	 -- 协战宠属性加成比例
	assistAttributeRate =  0.6,
	 -- 协战宠技能数量
	assistSkillNum =  2,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_S_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_S_0.png"
};

gPetQuality[6] = {
	 -- 品质
	id =  6,
	 -- 品质名字
	name =  "SS",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  90,
	 -- 初始攻击加成
	atkAdd =  1325,
	 -- 初始生命加成
	hpAdd =  13250,
	 -- 稀有宠初始攻击加成
	atkAddRare =  1613,
	 -- 稀有宠初始生命加成
	hpAddRare =  16130,
	 -- 继承英雄属性比例
	inheritRate =  0.75,
	 -- 技能数量
	skillNum =  3,
	 -- 属性条数
	attributeNum =  5,
	 -- 稀有宠属性条数
	attributeNumRare =  6,
	 -- 属性加成比例
	attributeAddRate =  3,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  3.5,
	 -- 同品质吞噬进化概率
	evolutionRate =  0.03,
	 -- 进化经验基础值
	evolutionExpBase =  2400000,
	 -- 进化概率提升
	evolutionRateAdd =  {{2800000,0.05},{3200000,0.1},{3600000,0.15},{4000000,0.2},{4400000,0.3},{4800000,1}},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {},
	 -- 吞噬获得经验
	eatExp =  400000,
	 -- 进化需要经验
	evolutionExp =  7600000,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0.55,
	 -- 图鉴收集奖励（钻石）
	collectReward =  200,
	 -- 协战宠属性加成比例
	assistAttributeRate =  0.8,
	 -- 协战宠技能数量
	assistSkillNum =  2,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_SS_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_SS_0.png"
};

gPetQuality[7] = {
	 -- 品质
	id =  7,
	 -- 品质名字
	name =  "SSS",
	 -- 描述
	describe =  "",
	 -- 内容
	content =  "",
	 -- 等级上限
	maxLevel =  120,
	 -- 初始攻击加成
	atkAdd =  1900,
	 -- 初始生命加成
	hpAdd =  19000,
	 -- 稀有宠初始攻击加成
	atkAddRare =  2288,
	 -- 稀有宠初始生命加成
	hpAddRare =  22880,
	 -- 继承英雄属性比例
	inheritRate =  1,
	 -- 技能数量
	skillNum =  4,
	 -- 属性条数
	attributeNum =  5,
	 -- 稀有宠属性条数
	attributeNumRare =  6,
	 -- 属性加成比例
	attributeAddRate =  4,
	 -- 稀有宠属性加成比例
	attributeAddRateRare =  4.5,
	 -- 同品质吞噬进化概率
	evolutionRate =  0,
	 -- 进化经验基础值
	evolutionExpBase =  0,
	 -- 进化概率提升
	evolutionRateAdd =  {},
	 -- 合成首只概率提升
	evolutionRateAddFirst =  {},
	 -- 吞噬获得经验
	eatExp =  0,
	 -- 进化需要经验
	evolutionExp =  9999999,
	 -- 派遣双倍奖励几率
	dispatchDoubleRate =  0.8,
	 -- 图鉴收集奖励（钻石）
	collectReward =  1000,
	 -- 协战宠属性加成比例
	assistAttributeRate =  1,
	 -- 协战宠技能数量
	assistSkillNum =  3,
	 -- 品质字母亮
	qualityWordActive =  "uiTexture/pet/quality_SSS_1.png",
	 -- 品质字母灰
	qualityWordNotActive =  "uiTexture/pet/quality_SSS_0.png"
};

return gPetQuality
