
-- gHaloEvolution.xlsx 光环赋能表
local gHaloEvolution = {};

-- 数量
gHaloEvolution.count = 101;

-- key数组
gHaloEvolution.keys = {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100};




gHaloEvolution[0] = {
	 -- 赋能等级
	level =  0,
	 -- 成功率
	rate =  1,
	 -- 成功率提升
	rateAdd =  0,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  1,
	 -- 属性加成
	Attribute =  {0,0,0,0,0,0},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,100},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[1] = {
	 -- 赋能等级
	level =  1,
	 -- 成功率
	rate =  1,
	 -- 成功率提升
	rateAdd =  0,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  1,
	 -- 属性加成
	Attribute =  {0.004,0.004,0.004,0.004,0.004,0.004},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,100},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[2] = {
	 -- 赋能等级
	level =  2,
	 -- 成功率
	rate =  1,
	 -- 成功率提升
	rateAdd =  0,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  1,
	 -- 属性加成
	Attribute =  {0.008,0.008,0.008,0.008,0.008,0.008},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,100},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[3] = {
	 -- 赋能等级
	level =  3,
	 -- 成功率
	rate =  0.95,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  1,
	 -- 属性加成
	Attribute =  {0.012,0.012,0.012,0.012,0.012,0.012},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,100},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[4] = {
	 -- 赋能等级
	level =  4,
	 -- 成功率
	rate =  0.9,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  1,
	 -- 属性加成
	Attribute =  {0.016,0.016,0.016,0.016,0.016,0.016},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,100},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[5] = {
	 -- 赋能等级
	level =  5,
	 -- 成功率
	rate =  0.85,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  2,
	 -- 属性加成
	Attribute =  {0.02,0.02,0.02,0.02,0.02,0.02},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,150},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[6] = {
	 -- 赋能等级
	level =  6,
	 -- 成功率
	rate =  0.8,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  2,
	 -- 属性加成
	Attribute =  {0.024,0.024,0.024,0.024,0.024,0.024},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,150},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[7] = {
	 -- 赋能等级
	level =  7,
	 -- 成功率
	rate =  0.75,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  2,
	 -- 属性加成
	Attribute =  {0.028,0.028,0.028,0.028,0.028,0.028},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,150},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[8] = {
	 -- 赋能等级
	level =  8,
	 -- 成功率
	rate =  0.7,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  3,
	 -- 属性加成
	Attribute =  {0.032,0.032,0.032,0.032,0.032,0.032},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,150},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[9] = {
	 -- 赋能等级
	level =  9,
	 -- 成功率
	rate =  0.65,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  5,
	 -- 属性加成
	Attribute =  {0.036,0.036,0.036,0.036,0.036,0.036},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,150},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,450},{1,2602,1}}
};

gHaloEvolution[10] = {
	 -- 赋能等级
	level =  10,
	 -- 成功率
	rate =  0.6,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  6,
	 -- 属性加成
	Attribute =  {0.04,0.04,0.04,0.04,0.04,0.04},
	 -- 阶段加成
	stageAttribute =  {0.03,0.03},
	 -- 消耗材料
	cost =  {{1,301,200},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[11] = {
	 -- 赋能等级
	level =  11,
	 -- 成功率
	rate =  0.55,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  7,
	 -- 属性加成
	Attribute =  {0.044,0.044,0.044,0.044,0.044,0.044},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,200},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[12] = {
	 -- 赋能等级
	level =  12,
	 -- 成功率
	rate =  0.5,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  8,
	 -- 属性加成
	Attribute =  {0.048,0.048,0.048,0.048,0.048,0.048},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,200},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[13] = {
	 -- 赋能等级
	level =  13,
	 -- 成功率
	rate =  0.45,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  10,
	 -- 属性加成
	Attribute =  {0.052,0.052,0.052,0.052,0.052,0.052},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,200},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[14] = {
	 -- 赋能等级
	level =  14,
	 -- 成功率
	rate =  0.45,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  10,
	 -- 属性加成
	Attribute =  {0.056,0.056,0.056,0.056,0.056,0.056},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,200},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[15] = {
	 -- 赋能等级
	level =  15,
	 -- 成功率
	rate =  0.45,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  10,
	 -- 属性加成
	Attribute =  {0.06,0.06,0.06,0.06,0.06,0.06},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,250},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[16] = {
	 -- 赋能等级
	level =  16,
	 -- 成功率
	rate =  0.4,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  11,
	 -- 属性加成
	Attribute =  {0.064,0.064,0.064,0.064,0.064,0.064},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,250},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[17] = {
	 -- 赋能等级
	level =  17,
	 -- 成功率
	rate =  0.4,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  11,
	 -- 属性加成
	Attribute =  {0.068,0.068,0.068,0.068,0.068,0.068},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,250},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[18] = {
	 -- 赋能等级
	level =  18,
	 -- 成功率
	rate =  0.4,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  11,
	 -- 属性加成
	Attribute =  {0.072,0.072,0.072,0.072,0.072,0.072},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,250},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[19] = {
	 -- 赋能等级
	level =  19,
	 -- 成功率
	rate =  0.4,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  11,
	 -- 属性加成
	Attribute =  {0.076,0.076,0.076,0.076,0.076,0.076},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,250},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,750},{1,2602,3}}
};

gHaloEvolution[20] = {
	 -- 赋能等级
	level =  20,
	 -- 成功率
	rate =  0.4,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  11,
	 -- 属性加成
	Attribute =  {0.08,0.08,0.08,0.08,0.08,0.08},
	 -- 阶段加成
	stageAttribute =  {0.06,0.06},
	 -- 消耗材料
	cost =  {{1,301,300},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[21] = {
	 -- 赋能等级
	level =  21,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.084,0.084,0.084,0.084,0.084,0.084},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,300},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[22] = {
	 -- 赋能等级
	level =  22,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.0880000000000001,0.0880000000000001,0.0880000000000001,0.0880000000000001,0.0880000000000001,0.0880000000000001},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,300},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[23] = {
	 -- 赋能等级
	level =  23,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.0920000000000001,0.0920000000000001,0.0920000000000001,0.0920000000000001,0.0920000000000001,0.0920000000000001},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,300},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[24] = {
	 -- 赋能等级
	level =  24,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.0960000000000001,0.0960000000000001,0.0960000000000001,0.0960000000000001,0.0960000000000001,0.0960000000000001},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,300},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[25] = {
	 -- 赋能等级
	level =  25,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.1,0.1,0.1,0.1,0.1,0.1},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,350},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[26] = {
	 -- 赋能等级
	level =  26,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.104,0.104,0.104,0.104,0.104,0.104},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,350},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[27] = {
	 -- 赋能等级
	level =  27,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.108,0.108,0.108,0.108,0.108,0.108},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,350},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[28] = {
	 -- 赋能等级
	level =  28,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.112,0.112,0.112,0.112,0.112,0.112},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,350},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[29] = {
	 -- 赋能等级
	level =  29,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.116,0.116,0.116,0.116,0.116,0.116},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,350},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,1050},{1,2602,6}}
};

gHaloEvolution[30] = {
	 -- 赋能等级
	level =  30,
	 -- 成功率
	rate =  0.35,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  1,
	 -- 必成次数
	successCount =  12,
	 -- 属性加成
	Attribute =  {0.12,0.12,0.12,0.12,0.12,0.12},
	 -- 阶段加成
	stageAttribute =  {0.09,0.09},
	 -- 消耗材料
	cost =  {{1,301,400},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[31] = {
	 -- 赋能等级
	level =  31,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.124,0.124,0.124,0.124,0.124,0.124},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,400},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[32] = {
	 -- 赋能等级
	level =  32,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.128,0.128,0.128,0.128,0.128,0.128},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,400},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[33] = {
	 -- 赋能等级
	level =  33,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.132,0.132,0.132,0.132,0.132,0.132},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,400},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[34] = {
	 -- 赋能等级
	level =  34,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.136,0.136,0.136,0.136,0.136,0.136},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,400},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[35] = {
	 -- 赋能等级
	level =  35,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.14,0.14,0.14,0.14,0.14,0.14},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,450},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[36] = {
	 -- 赋能等级
	level =  36,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.144,0.144,0.144,0.144,0.144,0.144},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,450},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[37] = {
	 -- 赋能等级
	level =  37,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.148,0.148,0.148,0.148,0.148,0.148},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,450},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[38] = {
	 -- 赋能等级
	level =  38,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.152,0.152,0.152,0.152,0.152,0.152},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,450},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[39] = {
	 -- 赋能等级
	level =  39,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.156,0.156,0.156,0.156,0.156,0.156},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,450},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,1350},{1,2602,10}}
};

gHaloEvolution[40] = {
	 -- 赋能等级
	level =  40,
	 -- 成功率
	rate =  0.3,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  13,
	 -- 属性加成
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 阶段加成
	stageAttribute =  {0.12,0.12},
	 -- 消耗材料
	cost =  {{1,301,500},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[41] = {
	 -- 赋能等级
	level =  41,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.164,0.164,0.164,0.164,0.164,0.164},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,500},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[42] = {
	 -- 赋能等级
	level =  42,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.168,0.168,0.168,0.168,0.168,0.168},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,500},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[43] = {
	 -- 赋能等级
	level =  43,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.172,0.172,0.172,0.172,0.172,0.172},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,500},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[44] = {
	 -- 赋能等级
	level =  44,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.176,0.176,0.176,0.176,0.176,0.176},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,500},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[45] = {
	 -- 赋能等级
	level =  45,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.18,0.18,0.18,0.18,0.18,0.18},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,550},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[46] = {
	 -- 赋能等级
	level =  46,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.184,0.184,0.184,0.184,0.184,0.184},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,550},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[47] = {
	 -- 赋能等级
	level =  47,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.188,0.188,0.188,0.188,0.188,0.188},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,550},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[48] = {
	 -- 赋能等级
	level =  48,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.192,0.192,0.192,0.192,0.192,0.192},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,550},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[49] = {
	 -- 赋能等级
	level =  49,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.196,0.196,0.196,0.196,0.196,0.196},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,550},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,1650},{1,2602,15}}
};

gHaloEvolution[50] = {
	 -- 赋能等级
	level =  50,
	 -- 成功率
	rate =  0.25,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  15,
	 -- 属性加成
	Attribute =  {0.2,0.2,0.2,0.2,0.2,0.2},
	 -- 阶段加成
	stageAttribute =  {0.15,0.15},
	 -- 消耗材料
	cost =  {{1,301,600},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[51] = {
	 -- 赋能等级
	level =  51,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.204,0.204,0.204,0.204,0.204,0.204},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,600},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[52] = {
	 -- 赋能等级
	level =  52,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.208,0.208,0.208,0.208,0.208,0.208},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,600},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[53] = {
	 -- 赋能等级
	level =  53,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.212,0.212,0.212,0.212,0.212,0.212},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,600},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[54] = {
	 -- 赋能等级
	level =  54,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.216,0.216,0.216,0.216,0.216,0.216},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,600},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[55] = {
	 -- 赋能等级
	level =  55,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,650},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[56] = {
	 -- 赋能等级
	level =  56,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.224,0.224,0.224,0.224,0.224,0.224},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,650},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[57] = {
	 -- 赋能等级
	level =  57,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.228,0.228,0.228,0.228,0.228,0.228},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,650},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[58] = {
	 -- 赋能等级
	level =  58,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.232,0.232,0.232,0.232,0.232,0.232},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,650},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[59] = {
	 -- 赋能等级
	level =  59,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.236,0.236,0.236,0.236,0.236,0.236},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,650},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,1950},{1,2602,25}}
};

gHaloEvolution[60] = {
	 -- 赋能等级
	level =  60,
	 -- 成功率
	rate =  0.2,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  16,
	 -- 属性加成
	Attribute =  {0.24,0.24,0.24,0.24,0.24,0.24},
	 -- 阶段加成
	stageAttribute =  {0.2,0.2},
	 -- 消耗材料
	cost =  {{1,301,700},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[61] = {
	 -- 赋能等级
	level =  61,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.244,0.244,0.244,0.244,0.244,0.244},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,700},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[62] = {
	 -- 赋能等级
	level =  62,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.248,0.248,0.248,0.248,0.248,0.248},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,700},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[63] = {
	 -- 赋能等级
	level =  63,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.252,0.252,0.252,0.252,0.252,0.252},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,700},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[64] = {
	 -- 赋能等级
	level =  64,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.256,0.256,0.256,0.256,0.256,0.256},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,700},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[65] = {
	 -- 赋能等级
	level =  65,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.26,0.26,0.26,0.26,0.26,0.26},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,750},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[66] = {
	 -- 赋能等级
	level =  66,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.264,0.264,0.264,0.264,0.264,0.264},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,750},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[67] = {
	 -- 赋能等级
	level =  67,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.268,0.268,0.268,0.268,0.268,0.268},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,750},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[68] = {
	 -- 赋能等级
	level =  68,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.272,0.272,0.272,0.272,0.272,0.272},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,750},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[69] = {
	 -- 赋能等级
	level =  69,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.276,0.276,0.276,0.276,0.276,0.276},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,750},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,2250},{1,2602,40}}
};

gHaloEvolution[70] = {
	 -- 赋能等级
	level =  70,
	 -- 成功率
	rate =  0.15,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  17,
	 -- 属性加成
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 阶段加成
	stageAttribute =  {0.25,0.25},
	 -- 消耗材料
	cost =  {{1,301,800},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[71] = {
	 -- 赋能等级
	level =  71,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  3,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.284,0.284,0.284,0.284,0.284,0.284},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,800},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[72] = {
	 -- 赋能等级
	level =  72,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.288,0.288,0.288,0.288,0.288,0.288},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,800},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[73] = {
	 -- 赋能等级
	level =  73,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.292,0.292,0.292,0.292,0.292,0.292},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,800},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[74] = {
	 -- 赋能等级
	level =  74,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.296,0.296,0.296,0.296,0.296,0.296},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,800},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[75] = {
	 -- 赋能等级
	level =  75,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.3,0.3,0.3,0.3,0.3,0.3},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,850},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[76] = {
	 -- 赋能等级
	level =  76,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  5,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.304,0.304,0.304,0.304,0.304,0.304},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,850},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[77] = {
	 -- 赋能等级
	level =  77,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.308,0.308,0.308,0.308,0.308,0.308},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,850},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[78] = {
	 -- 赋能等级
	level =  78,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.312,0.312,0.312,0.312,0.312,0.312},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,850},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[79] = {
	 -- 赋能等级
	level =  79,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.316,0.316,0.316,0.316,0.316,0.316},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,850},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,2550},{1,2602,70}}
};

gHaloEvolution[80] = {
	 -- 赋能等级
	level =  80,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.32,0.32,0.32,0.32,0.32,0.32},
	 -- 阶段加成
	stageAttribute =  {0.3,0.3},
	 -- 消耗材料
	cost =  {{1,301,900},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[81] = {
	 -- 赋能等级
	level =  81,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.324,0.324,0.324,0.324,0.324,0.324},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,900},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[82] = {
	 -- 赋能等级
	level =  82,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  10,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.328,0.328,0.328,0.328,0.328,0.328},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,900},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[83] = {
	 -- 赋能等级
	level =  83,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  10,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.332,0.332,0.332,0.332,0.332,0.332},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,900},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[84] = {
	 -- 赋能等级
	level =  84,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  10,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.336,0.336,0.336,0.336,0.336,0.336},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,900},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[85] = {
	 -- 赋能等级
	level =  85,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,950},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[86] = {
	 -- 赋能等级
	level =  86,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  10,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.344,0.344,0.344,0.344,0.344,0.344},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,950},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[87] = {
	 -- 赋能等级
	level =  87,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  12,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.348,0.348,0.348,0.348,0.348,0.348},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,950},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[88] = {
	 -- 赋能等级
	level =  88,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  12,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.352,0.352,0.352,0.352,0.352,0.352},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,950},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[89] = {
	 -- 赋能等级
	level =  89,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  5,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.356,0.356,0.356,0.356,0.356,0.356},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,950},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,2850},{1,2602,100}}
};

gHaloEvolution[90] = {
	 -- 赋能等级
	level =  90,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  15,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.36,0.36,0.36,0.36,0.36,0.36},
	 -- 阶段加成
	stageAttribute =  {0.4,0.4},
	 -- 消耗材料
	cost =  {{1,301,1000},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[91] = {
	 -- 赋能等级
	level =  91,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.364,0.364,0.364,0.364,0.364,0.364},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1000},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[92] = {
	 -- 赋能等级
	level =  92,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.368,0.368,0.368,0.368,0.368,0.368},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1000},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[93] = {
	 -- 赋能等级
	level =  93,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  12,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.372,0.372,0.372,0.372,0.372,0.372},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1000},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[94] = {
	 -- 赋能等级
	level =  94,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.376,0.376,0.376,0.376,0.376,0.376},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1000},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[95] = {
	 -- 赋能等级
	level =  95,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  16,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.38,0.38,0.38,0.38,0.38,0.38},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1050},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[96] = {
	 -- 赋能等级
	level =  96,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  10,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.384,0.384,0.384,0.384,0.384,0.384},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1050},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[97] = {
	 -- 赋能等级
	level =  97,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  8,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.388,0.388,0.388,0.388,0.388,0.388},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1050},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[98] = {
	 -- 赋能等级
	level =  98,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  15,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.392,0.392,0.392,0.392,0.392,0.392},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1050},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

gHaloEvolution[99] = {
	 -- 赋能等级
	level =  99,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  2,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.396,0.396,0.396,0.396,0.396,0.396},
	 -- 阶段加成
	stageAttribute =  {},
	 -- 消耗材料
	cost =  {{1,301,1050},{1,2601,80}},
	 -- 是否进阶
	upgrade =  1,
	 -- 进阶消耗材料
	upgradeCost =  {{1,301,3150},{1,2602,150}}
};

gHaloEvolution[100] = {
	 -- 赋能等级
	level =  100,
	 -- 成功率
	rate =  0.1,
	 -- 成功率提升
	rateAdd =  0.04,
	 -- 前置次数
	frontCount =  0,
	 -- 必成次数
	successCount =  18,
	 -- 属性加成
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 阶段加成
	stageAttribute =  {0.5,0.5},
	 -- 消耗材料
	cost =  {{1,301,1100},{1,2601,80}},
	 -- 是否进阶
	upgrade =  0,
	 -- 进阶消耗材料
	upgradeCost =  {}
};

return gHaloEvolution
