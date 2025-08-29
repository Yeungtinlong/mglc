
-- gEquipmentLevel.xlsx 装备等级表
local gEquipmentLevel = {};

-- 数量
gEquipmentLevel.count = 200;

-- key数组
gEquipmentLevel.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200};




gEquipmentLevel[1] = {
	 -- 装备等级
	level =  1,
	 -- 攻击
	atk =  80,
	 -- 生命
	hp =  800,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  40,
	 -- 击杀回蓝
	killMpRecover =  20,
	 -- 连击回血
	comboRecover =  18,
	 -- 暴击回血
	critRecover =  18,
	 -- 格挡回血
	parryRecover =  18,
	 -- 闪避回血
	dodgeRecover =  18,
	 -- 次要属性成长
	minorAttributeRate =  0.6,
	 -- 属性浮动范围
	attributeRate =  {0.99,0.995,1,1.005,1.01},
	 -- 分解获得资源
	splitRes =  {1,301,4},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,8},
	 -- 重铸花费资源
	recastRes =  {{1,301,16}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,8},{1,901,4}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[2] = {
	 -- 装备等级
	level =  2,
	 -- 攻击
	atk =  92,
	 -- 生命
	hp =  926,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  46,
	 -- 击杀回蓝
	killMpRecover =  20,
	 -- 连击回血
	comboRecover =  20,
	 -- 暴击回血
	critRecover =  20,
	 -- 格挡回血
	parryRecover =  20,
	 -- 闪避回血
	dodgeRecover =  20,
	 -- 次要属性成长
	minorAttributeRate =  0.6,
	 -- 属性浮动范围
	attributeRate =  {0.99,0.995,1,1.005,1.01},
	 -- 分解获得资源
	splitRes =  {1,301,4},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,8},
	 -- 重铸花费资源
	recastRes =  {{1,301,16}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,8},{1,901,4}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[3] = {
	 -- 装备等级
	level =  3,
	 -- 攻击
	atk =  104,
	 -- 生命
	hp =  1052,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  52,
	 -- 击杀回蓝
	killMpRecover =  20,
	 -- 连击回血
	comboRecover =  22,
	 -- 暴击回血
	critRecover =  22,
	 -- 格挡回血
	parryRecover =  22,
	 -- 闪避回血
	dodgeRecover =  22,
	 -- 次要属性成长
	minorAttributeRate =  0.6,
	 -- 属性浮动范围
	attributeRate =  {0.98,0.99,1,1.01,1.02},
	 -- 分解获得资源
	splitRes =  {1,301,4},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,8},
	 -- 重铸花费资源
	recastRes =  {{1,301,16}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,8},{1,901,4}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[4] = {
	 -- 装备等级
	level =  4,
	 -- 攻击
	atk =  116,
	 -- 生命
	hp =  1178,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  58,
	 -- 击杀回蓝
	killMpRecover =  20,
	 -- 连击回血
	comboRecover =  24,
	 -- 暴击回血
	critRecover =  24,
	 -- 格挡回血
	parryRecover =  24,
	 -- 闪避回血
	dodgeRecover =  24,
	 -- 次要属性成长
	minorAttributeRate =  0.6,
	 -- 属性浮动范围
	attributeRate =  {0.98,0.99,1,1.01,1.02},
	 -- 分解获得资源
	splitRes =  {1,301,4},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,8},
	 -- 重铸花费资源
	recastRes =  {{1,301,16}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,8},{1,901,4}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[5] = {
	 -- 装备等级
	level =  5,
	 -- 攻击
	atk =  143,
	 -- 生命
	hp =  1430,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  70,
	 -- 击杀回蓝
	killMpRecover =  20,
	 -- 连击回血
	comboRecover =  32,
	 -- 暴击回血
	critRecover =  32,
	 -- 格挡回血
	parryRecover =  32,
	 -- 闪避回血
	dodgeRecover =  32,
	 -- 次要属性成长
	minorAttributeRate =  0.7,
	 -- 属性浮动范围
	attributeRate =  {0.97,0.985,1,1.015,1.03},
	 -- 分解获得资源
	splitRes =  {1,301,5},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,10},
	 -- 重铸花费资源
	recastRes =  {{1,301,20}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,10},{1,901,5}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[6] = {
	 -- 装备等级
	level =  6,
	 -- 攻击
	atk =  156,
	 -- 生命
	hp =  1565,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  77,
	 -- 击杀回蓝
	killMpRecover =  21,
	 -- 连击回血
	comboRecover =  35,
	 -- 暴击回血
	critRecover =  35,
	 -- 格挡回血
	parryRecover =  35,
	 -- 闪避回血
	dodgeRecover =  35,
	 -- 次要属性成长
	minorAttributeRate =  0.7,
	 -- 属性浮动范围
	attributeRate =  {0.97,0.985,1,1.015,1.03},
	 -- 分解获得资源
	splitRes =  {1,301,5},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,10},
	 -- 重铸花费资源
	recastRes =  {{1,301,20}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,10},{1,901,5}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[7] = {
	 -- 装备等级
	level =  7,
	 -- 攻击
	atk =  169,
	 -- 生命
	hp =  1700,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  84,
	 -- 击杀回蓝
	killMpRecover =  22,
	 -- 连击回血
	comboRecover =  38,
	 -- 暴击回血
	critRecover =  38,
	 -- 格挡回血
	parryRecover =  38,
	 -- 闪避回血
	dodgeRecover =  38,
	 -- 次要属性成长
	minorAttributeRate =  0.7,
	 -- 属性浮动范围
	attributeRate =  {0.96,0.98,1,1.02,1.04},
	 -- 分解获得资源
	splitRes =  {1,301,5},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,10},
	 -- 重铸花费资源
	recastRes =  {{1,301,20}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,10},{1,901,5}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[8] = {
	 -- 装备等级
	level =  8,
	 -- 攻击
	atk =  182,
	 -- 生命
	hp =  1835,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  91,
	 -- 击杀回蓝
	killMpRecover =  23,
	 -- 连击回血
	comboRecover =  41,
	 -- 暴击回血
	critRecover =  41,
	 -- 格挡回血
	parryRecover =  41,
	 -- 闪避回血
	dodgeRecover =  41,
	 -- 次要属性成长
	minorAttributeRate =  0.7,
	 -- 属性浮动范围
	attributeRate =  {0.96,0.98,1,1.02,1.04},
	 -- 分解获得资源
	splitRes =  {1,301,5},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,10},
	 -- 重铸花费资源
	recastRes =  {{1,301,20}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,10},{1,901,5}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[9] = {
	 -- 装备等级
	level =  9,
	 -- 攻击
	atk =  195,
	 -- 生命
	hp =  1970,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  98,
	 -- 击杀回蓝
	killMpRecover =  24,
	 -- 连击回血
	comboRecover =  44,
	 -- 暴击回血
	critRecover =  44,
	 -- 格挡回血
	parryRecover =  44,
	 -- 闪避回血
	dodgeRecover =  44,
	 -- 次要属性成长
	minorAttributeRate =  0.7,
	 -- 属性浮动范围
	attributeRate =  {0.95,0.975,1,1.025,1.05},
	 -- 分解获得资源
	splitRes =  {1,301,5},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,1},
	 -- 合成花费资源
	composeRes =  {1,301,10},
	 -- 重铸花费资源
	recastRes =  {{1,301,20}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,10},{1,901,5}},
	 -- 重置花费钻石
	resetRes =  {1,401,30}
};

gEquipmentLevel[10] = {
	 -- 装备等级
	level =  10,
	 -- 攻击
	atk =  233,
	 -- 生命
	hp =  2330,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  120,
	 -- 击杀回蓝
	killMpRecover =  30,
	 -- 连击回血
	comboRecover =  54,
	 -- 暴击回血
	critRecover =  54,
	 -- 格挡回血
	parryRecover =  54,
	 -- 闪避回血
	dodgeRecover =  54,
	 -- 次要属性成长
	minorAttributeRate =  0.7999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.95,0.975,1,1.025,1.05},
	 -- 分解获得资源
	splitRes =  {1,301,7},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,14},
	 -- 重铸花费资源
	recastRes =  {{1,301,28}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,14},{1,901,6}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[11] = {
	 -- 装备等级
	level =  11,
	 -- 攻击
	atk =  248,
	 -- 生命
	hp =  2484,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  127,
	 -- 击杀回蓝
	killMpRecover =  31,
	 -- 连击回血
	comboRecover =  57,
	 -- 暴击回血
	critRecover =  57,
	 -- 格挡回血
	parryRecover =  57,
	 -- 闪避回血
	dodgeRecover =  57,
	 -- 次要属性成长
	minorAttributeRate =  0.7999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.94,0.97,1,1.03,1.06},
	 -- 分解获得资源
	splitRes =  {1,301,7},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,14},
	 -- 重铸花费资源
	recastRes =  {{1,301,28}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,14},{1,901,6}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[12] = {
	 -- 装备等级
	level =  12,
	 -- 攻击
	atk =  263,
	 -- 生命
	hp =  2638,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  134,
	 -- 击杀回蓝
	killMpRecover =  32,
	 -- 连击回血
	comboRecover =  60,
	 -- 暴击回血
	critRecover =  60,
	 -- 格挡回血
	parryRecover =  60,
	 -- 闪避回血
	dodgeRecover =  60,
	 -- 次要属性成长
	minorAttributeRate =  0.7999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.94,0.97,1,1.03,1.06},
	 -- 分解获得资源
	splitRes =  {1,301,7},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,14},
	 -- 重铸花费资源
	recastRes =  {{1,301,28}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,14},{1,901,6}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[13] = {
	 -- 装备等级
	level =  13,
	 -- 攻击
	atk =  278,
	 -- 生命
	hp =  2792,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  141,
	 -- 击杀回蓝
	killMpRecover =  33,
	 -- 连击回血
	comboRecover =  63,
	 -- 暴击回血
	critRecover =  63,
	 -- 格挡回血
	parryRecover =  63,
	 -- 闪避回血
	dodgeRecover =  63,
	 -- 次要属性成长
	minorAttributeRate =  0.7999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.93,0.965,1,1.035,1.07},
	 -- 分解获得资源
	splitRes =  {1,301,7},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,14},
	 -- 重铸花费资源
	recastRes =  {{1,301,28}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,14},{1,901,6}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[14] = {
	 -- 装备等级
	level =  14,
	 -- 攻击
	atk =  293,
	 -- 生命
	hp =  2946,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  148,
	 -- 击杀回蓝
	killMpRecover =  34,
	 -- 连击回血
	comboRecover =  66,
	 -- 暴击回血
	critRecover =  66,
	 -- 格挡回血
	parryRecover =  66,
	 -- 闪避回血
	dodgeRecover =  66,
	 -- 次要属性成长
	minorAttributeRate =  0.7999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.93,0.965,1,1.035,1.07},
	 -- 分解获得资源
	splitRes =  {1,301,7},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,14},
	 -- 重铸花费资源
	recastRes =  {{1,301,28}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,14},{1,901,6}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[15] = {
	 -- 装备等级
	level =  15,
	 -- 攻击
	atk =  336,
	 -- 生命
	hp =  3360,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  170,
	 -- 击杀回蓝
	killMpRecover =  40,
	 -- 连击回血
	comboRecover =  77,
	 -- 暴击回血
	critRecover =  77,
	 -- 格挡回血
	parryRecover =  77,
	 -- 闪避回血
	dodgeRecover =  77,
	 -- 次要属性成长
	minorAttributeRate =  0.8999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.92,0.96,1,1.04,1.08},
	 -- 分解获得资源
	splitRes =  {1,301,10},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,20},
	 -- 重铸花费资源
	recastRes =  {{1,301,40}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,20},{1,901,7}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[16] = {
	 -- 装备等级
	level =  16,
	 -- 攻击
	atk =  353,
	 -- 生命
	hp =  3532,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  179,
	 -- 击杀回蓝
	killMpRecover =  41,
	 -- 连击回血
	comboRecover =  81,
	 -- 暴击回血
	critRecover =  81,
	 -- 格挡回血
	parryRecover =  81,
	 -- 闪避回血
	dodgeRecover =  81,
	 -- 次要属性成长
	minorAttributeRate =  0.8999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.92,0.96,1,1.04,1.08},
	 -- 分解获得资源
	splitRes =  {1,301,10},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,20},
	 -- 重铸花费资源
	recastRes =  {{1,301,40}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,20},{1,901,7}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[17] = {
	 -- 装备等级
	level =  17,
	 -- 攻击
	atk =  370,
	 -- 生命
	hp =  3704,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  188,
	 -- 击杀回蓝
	killMpRecover =  42,
	 -- 连击回血
	comboRecover =  85,
	 -- 暴击回血
	critRecover =  85,
	 -- 格挡回血
	parryRecover =  85,
	 -- 闪避回血
	dodgeRecover =  85,
	 -- 次要属性成长
	minorAttributeRate =  0.8999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.91,0.955,1,1.045,1.09},
	 -- 分解获得资源
	splitRes =  {1,301,10},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,20},
	 -- 重铸花费资源
	recastRes =  {{1,301,40}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,20},{1,901,7}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[18] = {
	 -- 装备等级
	level =  18,
	 -- 攻击
	atk =  387,
	 -- 生命
	hp =  3876,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  197,
	 -- 击杀回蓝
	killMpRecover =  43,
	 -- 连击回血
	comboRecover =  89,
	 -- 暴击回血
	critRecover =  89,
	 -- 格挡回血
	parryRecover =  89,
	 -- 闪避回血
	dodgeRecover =  89,
	 -- 次要属性成长
	minorAttributeRate =  0.8999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.91,0.955,1,1.045,1.09},
	 -- 分解获得资源
	splitRes =  {1,301,10},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,20},
	 -- 重铸花费资源
	recastRes =  {{1,301,40}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,20},{1,901,7}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[19] = {
	 -- 装备等级
	level =  19,
	 -- 攻击
	atk =  404,
	 -- 生命
	hp =  4048,
	 -- 生命恢复
	hpRecover =  17,
	 -- 击杀回血
	killHpRecover =  206,
	 -- 击杀回蓝
	killMpRecover =  44,
	 -- 连击回血
	comboRecover =  93,
	 -- 暴击回血
	critRecover =  93,
	 -- 格挡回血
	parryRecover =  93,
	 -- 闪避回血
	dodgeRecover =  93,
	 -- 次要属性成长
	minorAttributeRate =  0.8999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.9,0.95,1,1.05,1.1},
	 -- 分解获得资源
	splitRes =  {1,301,10},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,2},
	 -- 合成花费资源
	composeRes =  {1,301,20},
	 -- 重铸花费资源
	recastRes =  {{1,301,40}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,20},{1,901,7}},
	 -- 重置花费钻石
	resetRes =  {1,401,35}
};

gEquipmentLevel[20] = {
	 -- 装备等级
	level =  20,
	 -- 攻击
	atk =  451,
	 -- 生命
	hp =  4510,
	 -- 生命恢复
	hpRecover =  23,
	 -- 击杀回血
	killHpRecover =  230,
	 -- 击杀回蓝
	killMpRecover =  50,
	 -- 连击回血
	comboRecover =  104,
	 -- 暴击回血
	critRecover =  104,
	 -- 格挡回血
	parryRecover =  104,
	 -- 闪避回血
	dodgeRecover =  104,
	 -- 次要属性成长
	minorAttributeRate =  0.9999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.9,0.95,1,1.05,1.1},
	 -- 分解获得资源
	splitRes =  {1,301,14},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,28},
	 -- 重铸花费资源
	recastRes =  {{1,301,56}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,28},{1,901,8}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[21] = {
	 -- 装备等级
	level =  21,
	 -- 攻击
	atk =  470,
	 -- 生命
	hp =  4700,
	 -- 生命恢复
	hpRecover =  23,
	 -- 击杀回血
	killHpRecover =  239,
	 -- 击杀回蓝
	killMpRecover =  51,
	 -- 连击回血
	comboRecover =  108,
	 -- 暴击回血
	critRecover =  108,
	 -- 格挡回血
	parryRecover =  108,
	 -- 闪避回血
	dodgeRecover =  108,
	 -- 次要属性成长
	minorAttributeRate =  0.9999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.905,0.955,1.005,1.055,1.105},
	 -- 分解获得资源
	splitRes =  {1,301,14},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,28},
	 -- 重铸花费资源
	recastRes =  {{1,301,56}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,28},{1,901,8}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[22] = {
	 -- 装备等级
	level =  22,
	 -- 攻击
	atk =  489,
	 -- 生命
	hp =  4890,
	 -- 生命恢复
	hpRecover =  23,
	 -- 击杀回血
	killHpRecover =  248,
	 -- 击杀回蓝
	killMpRecover =  52,
	 -- 连击回血
	comboRecover =  112,
	 -- 暴击回血
	critRecover =  112,
	 -- 格挡回血
	parryRecover =  112,
	 -- 闪避回血
	dodgeRecover =  112,
	 -- 次要属性成长
	minorAttributeRate =  0.9999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.91,0.96,1.01,1.06,1.11},
	 -- 分解获得资源
	splitRes =  {1,301,14},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,28},
	 -- 重铸花费资源
	recastRes =  {{1,301,56}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,28},{1,901,8}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[23] = {
	 -- 装备等级
	level =  23,
	 -- 攻击
	atk =  508,
	 -- 生命
	hp =  5080,
	 -- 生命恢复
	hpRecover =  23,
	 -- 击杀回血
	killHpRecover =  257,
	 -- 击杀回蓝
	killMpRecover =  53,
	 -- 连击回血
	comboRecover =  116,
	 -- 暴击回血
	critRecover =  116,
	 -- 格挡回血
	parryRecover =  116,
	 -- 闪避回血
	dodgeRecover =  116,
	 -- 次要属性成长
	minorAttributeRate =  0.9999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.915,0.965,1.015,1.065,1.115},
	 -- 分解获得资源
	splitRes =  {1,301,14},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,28},
	 -- 重铸花费资源
	recastRes =  {{1,301,56}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,28},{1,901,8}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[24] = {
	 -- 装备等级
	level =  24,
	 -- 攻击
	atk =  527,
	 -- 生命
	hp =  5270,
	 -- 生命恢复
	hpRecover =  23,
	 -- 击杀回血
	killHpRecover =  266,
	 -- 击杀回蓝
	killMpRecover =  54,
	 -- 连击回血
	comboRecover =  120,
	 -- 暴击回血
	critRecover =  120,
	 -- 格挡回血
	parryRecover =  120,
	 -- 闪避回血
	dodgeRecover =  120,
	 -- 次要属性成长
	minorAttributeRate =  0.9999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.92,0.97,1.02,1.07,1.12},
	 -- 分解获得资源
	splitRes =  {1,301,14},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,28},
	 -- 重铸花费资源
	recastRes =  {{1,301,56}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,28},{1,901,8}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[25] = {
	 -- 装备等级
	level =  25,
	 -- 攻击
	atk =  578,
	 -- 生命
	hp =  5780,
	 -- 生命恢复
	hpRecover =  29,
	 -- 击杀回血
	killHpRecover =  290,
	 -- 击杀回蓝
	killMpRecover =  60,
	 -- 连击回血
	comboRecover =  131,
	 -- 暴击回血
	critRecover =  131,
	 -- 格挡回血
	parryRecover =  131,
	 -- 闪避回血
	dodgeRecover =  131,
	 -- 次要属性成长
	minorAttributeRate =  1.0999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.925,0.975,1.025,1.075,1.125},
	 -- 分解获得资源
	splitRes =  {1,301,19},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,38},
	 -- 重铸花费资源
	recastRes =  {{1,301,76}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,38},{1,901,9}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[26] = {
	 -- 装备等级
	level =  26,
	 -- 攻击
	atk =  599,
	 -- 生命
	hp =  5990,
	 -- 生命恢复
	hpRecover =  30,
	 -- 击杀回血
	killHpRecover =  300,
	 -- 击杀回蓝
	killMpRecover =  61,
	 -- 连击回血
	comboRecover =  135,
	 -- 暴击回血
	critRecover =  135,
	 -- 格挡回血
	parryRecover =  135,
	 -- 闪避回血
	dodgeRecover =  135,
	 -- 次要属性成长
	minorAttributeRate =  1.0999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.93,0.98,1.03,1.08,1.13},
	 -- 分解获得资源
	splitRes =  {1,301,19},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,38},
	 -- 重铸花费资源
	recastRes =  {{1,301,76}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,38},{1,901,9}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[27] = {
	 -- 装备等级
	level =  27,
	 -- 攻击
	atk =  620,
	 -- 生命
	hp =  6200,
	 -- 生命恢复
	hpRecover =  31,
	 -- 击杀回血
	killHpRecover =  310,
	 -- 击杀回蓝
	killMpRecover =  62,
	 -- 连击回血
	comboRecover =  139,
	 -- 暴击回血
	critRecover =  139,
	 -- 格挡回血
	parryRecover =  139,
	 -- 闪避回血
	dodgeRecover =  139,
	 -- 次要属性成长
	minorAttributeRate =  1.0999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.935,0.985,1.035,1.085,1.135},
	 -- 分解获得资源
	splitRes =  {1,301,19},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,38},
	 -- 重铸花费资源
	recastRes =  {{1,301,76}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,38},{1,901,9}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[28] = {
	 -- 装备等级
	level =  28,
	 -- 攻击
	atk =  641,
	 -- 生命
	hp =  6410,
	 -- 生命恢复
	hpRecover =  32,
	 -- 击杀回血
	killHpRecover =  320,
	 -- 击杀回蓝
	killMpRecover =  63,
	 -- 连击回血
	comboRecover =  143,
	 -- 暴击回血
	critRecover =  143,
	 -- 格挡回血
	parryRecover =  143,
	 -- 闪避回血
	dodgeRecover =  143,
	 -- 次要属性成长
	minorAttributeRate =  1.0999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.94,0.99,1.04,1.09,1.14},
	 -- 分解获得资源
	splitRes =  {1,301,19},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,38},
	 -- 重铸花费资源
	recastRes =  {{1,301,76}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,38},{1,901,9}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[29] = {
	 -- 装备等级
	level =  29,
	 -- 攻击
	atk =  662,
	 -- 生命
	hp =  6620,
	 -- 生命恢复
	hpRecover =  33,
	 -- 击杀回血
	killHpRecover =  330,
	 -- 击杀回蓝
	killMpRecover =  64,
	 -- 连击回血
	comboRecover =  147,
	 -- 暴击回血
	critRecover =  147,
	 -- 格挡回血
	parryRecover =  147,
	 -- 闪避回血
	dodgeRecover =  147,
	 -- 次要属性成长
	minorAttributeRate =  1.0999999999999999,
	 -- 属性浮动范围
	attributeRate =  {0.945,0.995,1.045,1.095,1.145},
	 -- 分解获得资源
	splitRes =  {1,301,19},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,3},
	 -- 合成花费资源
	composeRes =  {1,301,38},
	 -- 重铸花费资源
	recastRes =  {{1,301,76}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,38},{1,901,9}},
	 -- 重置花费钻石
	resetRes =  {1,401,40}
};

gEquipmentLevel[30] = {
	 -- 装备等级
	level =  30,
	 -- 攻击
	atk =  718,
	 -- 生命
	hp =  7180,
	 -- 生命恢复
	hpRecover =  36,
	 -- 击杀回血
	killHpRecover =  360,
	 -- 击杀回蓝
	killMpRecover =  70,
	 -- 连击回血
	comboRecover =  162,
	 -- 暴击回血
	critRecover =  162,
	 -- 格挡回血
	parryRecover =  162,
	 -- 闪避回血
	dodgeRecover =  162,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.95,1,1.05,1.1,1.15},
	 -- 分解获得资源
	splitRes =  {1,301,25},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,50},
	 -- 重铸花费资源
	recastRes =  {{1,301,100}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,50},{1,901,10}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[31] = {
	 -- 装备等级
	level =  31,
	 -- 攻击
	atk =  740,
	 -- 生命
	hp =  7409,
	 -- 生命恢复
	hpRecover =  37,
	 -- 击杀回血
	killHpRecover =  372,
	 -- 击杀回蓝
	killMpRecover =  71,
	 -- 连击回血
	comboRecover =  167,
	 -- 暴击回血
	critRecover =  167,
	 -- 格挡回血
	parryRecover =  167,
	 -- 闪避回血
	dodgeRecover =  167,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.955,1.005,1.055,1.105,1.155},
	 -- 分解获得资源
	splitRes =  {1,301,25},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,50},
	 -- 重铸花费资源
	recastRes =  {{1,301,100}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,50},{1,901,10}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[32] = {
	 -- 装备等级
	level =  32,
	 -- 攻击
	atk =  762,
	 -- 生命
	hp =  7638,
	 -- 生命恢复
	hpRecover =  38,
	 -- 击杀回血
	killHpRecover =  384,
	 -- 击杀回蓝
	killMpRecover =  72,
	 -- 连击回血
	comboRecover =  172,
	 -- 暴击回血
	critRecover =  172,
	 -- 格挡回血
	parryRecover =  172,
	 -- 闪避回血
	dodgeRecover =  172,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.96,1.01,1.06,1.11,1.16},
	 -- 分解获得资源
	splitRes =  {1,301,25},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,50},
	 -- 重铸花费资源
	recastRes =  {{1,301,100}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,50},{1,901,10}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[33] = {
	 -- 装备等级
	level =  33,
	 -- 攻击
	atk =  784,
	 -- 生命
	hp =  7867,
	 -- 生命恢复
	hpRecover =  39,
	 -- 击杀回血
	killHpRecover =  396,
	 -- 击杀回蓝
	killMpRecover =  73,
	 -- 连击回血
	comboRecover =  177,
	 -- 暴击回血
	critRecover =  177,
	 -- 格挡回血
	parryRecover =  177,
	 -- 闪避回血
	dodgeRecover =  177,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.965,1.015,1.065,1.115,1.165},
	 -- 分解获得资源
	splitRes =  {1,301,25},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,50},
	 -- 重铸花费资源
	recastRes =  {{1,301,100}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,50},{1,901,10}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[34] = {
	 -- 装备等级
	level =  34,
	 -- 攻击
	atk =  806,
	 -- 生命
	hp =  8096,
	 -- 生命恢复
	hpRecover =  40,
	 -- 击杀回血
	killHpRecover =  408,
	 -- 击杀回蓝
	killMpRecover =  74,
	 -- 连击回血
	comboRecover =  182,
	 -- 暴击回血
	critRecover =  182,
	 -- 格挡回血
	parryRecover =  182,
	 -- 闪避回血
	dodgeRecover =  182,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.97,1.02,1.07,1.12,1.17},
	 -- 分解获得资源
	splitRes =  {1,301,25},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,50},
	 -- 重铸花费资源
	recastRes =  {{1,301,100}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,50},{1,901,10}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[35] = {
	 -- 装备等级
	level =  35,
	 -- 攻击
	atk =  871,
	 -- 生命
	hp =  8710,
	 -- 生命恢复
	hpRecover =  44,
	 -- 击杀回血
	killHpRecover =  440,
	 -- 击杀回蓝
	killMpRecover =  80,
	 -- 连击回血
	comboRecover =  198,
	 -- 暴击回血
	critRecover =  198,
	 -- 格挡回血
	parryRecover =  198,
	 -- 闪避回血
	dodgeRecover =  198,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.975,1.025,1.075,1.125,1.175},
	 -- 分解获得资源
	splitRes =  {1,301,32},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,64},
	 -- 重铸花费资源
	recastRes =  {{1,301,128}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,64},{1,901,11}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[36] = {
	 -- 装备等级
	level =  36,
	 -- 攻击
	atk =  895,
	 -- 生命
	hp =  8957,
	 -- 生命恢复
	hpRecover =  45,
	 -- 击杀回血
	killHpRecover =  452,
	 -- 击杀回蓝
	killMpRecover =  81,
	 -- 连击回血
	comboRecover =  203,
	 -- 暴击回血
	critRecover =  203,
	 -- 格挡回血
	parryRecover =  203,
	 -- 闪避回血
	dodgeRecover =  203,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.98,1.03,1.08,1.13,1.18},
	 -- 分解获得资源
	splitRes =  {1,301,32},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,64},
	 -- 重铸花费资源
	recastRes =  {{1,301,128}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,64},{1,901,11}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[37] = {
	 -- 装备等级
	level =  37,
	 -- 攻击
	atk =  919,
	 -- 生命
	hp =  9204,
	 -- 生命恢复
	hpRecover =  46,
	 -- 击杀回血
	killHpRecover =  464,
	 -- 击杀回蓝
	killMpRecover =  82,
	 -- 连击回血
	comboRecover =  208,
	 -- 暴击回血
	critRecover =  208,
	 -- 格挡回血
	parryRecover =  208,
	 -- 闪避回血
	dodgeRecover =  208,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.985,1.035,1.085,1.135,1.185},
	 -- 分解获得资源
	splitRes =  {1,301,32},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,64},
	 -- 重铸花费资源
	recastRes =  {{1,301,128}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,64},{1,901,11}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[38] = {
	 -- 装备等级
	level =  38,
	 -- 攻击
	atk =  943,
	 -- 生命
	hp =  9451,
	 -- 生命恢复
	hpRecover =  47,
	 -- 击杀回血
	killHpRecover =  476,
	 -- 击杀回蓝
	killMpRecover =  83,
	 -- 连击回血
	comboRecover =  213,
	 -- 暴击回血
	critRecover =  213,
	 -- 格挡回血
	parryRecover =  213,
	 -- 闪避回血
	dodgeRecover =  213,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.99,1.04,1.09,1.14,1.19},
	 -- 分解获得资源
	splitRes =  {1,301,32},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,64},
	 -- 重铸花费资源
	recastRes =  {{1,301,128}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,64},{1,901,11}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[39] = {
	 -- 装备等级
	level =  39,
	 -- 攻击
	atk =  967,
	 -- 生命
	hp =  9698,
	 -- 生命恢复
	hpRecover =  48,
	 -- 击杀回血
	killHpRecover =  488,
	 -- 击杀回蓝
	killMpRecover =  84,
	 -- 连击回血
	comboRecover =  218,
	 -- 暴击回血
	critRecover =  218,
	 -- 格挡回血
	parryRecover =  218,
	 -- 闪避回血
	dodgeRecover =  218,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {0.995,1.045,1.095,1.145,1.195},
	 -- 分解获得资源
	splitRes =  {1,301,32},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,4},
	 -- 合成花费资源
	composeRes =  {1,301,64},
	 -- 重铸花费资源
	recastRes =  {{1,301,128}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,64},{1,901,11}},
	 -- 重置花费钻石
	resetRes =  {1,401,45}
};

gEquipmentLevel[40] = {
	 -- 装备等级
	level =  40,
	 -- 攻击
	atk =  1036,
	 -- 生命
	hp =  10360,
	 -- 生命恢复
	hpRecover =  52,
	 -- 击杀回血
	killHpRecover =  520,
	 -- 击杀回蓝
	killMpRecover =  90,
	 -- 连击回血
	comboRecover =  234,
	 -- 暴击回血
	critRecover =  234,
	 -- 格挡回血
	parryRecover =  234,
	 -- 闪避回血
	dodgeRecover =  234,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,40},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,80},
	 -- 重铸花费资源
	recastRes =  {{1,301,160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,80},{1,901,12}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[41] = {
	 -- 装备等级
	level =  41,
	 -- 攻击
	atk =  1062,
	 -- 生命
	hp =  10625,
	 -- 生命恢复
	hpRecover =  53,
	 -- 击杀回血
	killHpRecover =  533,
	 -- 击杀回蓝
	killMpRecover =  91,
	 -- 连击回血
	comboRecover =  240,
	 -- 暴击回血
	critRecover =  240,
	 -- 格挡回血
	parryRecover =  240,
	 -- 闪避回血
	dodgeRecover =  240,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,40},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,80},
	 -- 重铸花费资源
	recastRes =  {{1,301,160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,80},{1,901,12}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[42] = {
	 -- 装备等级
	level =  42,
	 -- 攻击
	atk =  1088,
	 -- 生命
	hp =  10890,
	 -- 生命恢复
	hpRecover =  54,
	 -- 击杀回血
	killHpRecover =  546,
	 -- 击杀回蓝
	killMpRecover =  92,
	 -- 连击回血
	comboRecover =  246,
	 -- 暴击回血
	critRecover =  246,
	 -- 格挡回血
	parryRecover =  246,
	 -- 闪避回血
	dodgeRecover =  246,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,40},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,80},
	 -- 重铸花费资源
	recastRes =  {{1,301,160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,80},{1,901,12}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[43] = {
	 -- 装备等级
	level =  43,
	 -- 攻击
	atk =  1114,
	 -- 生命
	hp =  11155,
	 -- 生命恢复
	hpRecover =  55,
	 -- 击杀回血
	killHpRecover =  559,
	 -- 击杀回蓝
	killMpRecover =  93,
	 -- 连击回血
	comboRecover =  252,
	 -- 暴击回血
	critRecover =  252,
	 -- 格挡回血
	parryRecover =  252,
	 -- 闪避回血
	dodgeRecover =  252,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,40},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,80},
	 -- 重铸花费资源
	recastRes =  {{1,301,160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,80},{1,901,12}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[44] = {
	 -- 装备等级
	level =  44,
	 -- 攻击
	atk =  1140,
	 -- 生命
	hp =  11420,
	 -- 生命恢复
	hpRecover =  56,
	 -- 击杀回血
	killHpRecover =  572,
	 -- 击杀回蓝
	killMpRecover =  94,
	 -- 连击回血
	comboRecover =  258,
	 -- 暴击回血
	critRecover =  258,
	 -- 格挡回血
	parryRecover =  258,
	 -- 闪避回血
	dodgeRecover =  258,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,40},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,80},
	 -- 重铸花费资源
	recastRes =  {{1,301,160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,80},{1,901,12}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[45] = {
	 -- 装备等级
	level =  45,
	 -- 攻击
	atk =  1213,
	 -- 生命
	hp =  12130,
	 -- 生命恢复
	hpRecover =  61,
	 -- 击杀回血
	killHpRecover =  610,
	 -- 击杀回蓝
	killMpRecover =  100,
	 -- 连击回血
	comboRecover =  275,
	 -- 暴击回血
	critRecover =  275,
	 -- 格挡回血
	parryRecover =  275,
	 -- 闪避回血
	dodgeRecover =  275,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,49},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,98},
	 -- 重铸花费资源
	recastRes =  {{1,301,196}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,98},{1,901,13}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[46] = {
	 -- 装备等级
	level =  46,
	 -- 攻击
	atk =  1241,
	 -- 生命
	hp =  12415,
	 -- 生命恢复
	hpRecover =  62,
	 -- 击杀回血
	killHpRecover =  623,
	 -- 击杀回蓝
	killMpRecover =  101,
	 -- 连击回血
	comboRecover =  281,
	 -- 暴击回血
	critRecover =  281,
	 -- 格挡回血
	parryRecover =  281,
	 -- 闪避回血
	dodgeRecover =  281,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,49},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,98},
	 -- 重铸花费资源
	recastRes =  {{1,301,196}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,98},{1,901,13}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[47] = {
	 -- 装备等级
	level =  47,
	 -- 攻击
	atk =  1269,
	 -- 生命
	hp =  12700,
	 -- 生命恢复
	hpRecover =  63,
	 -- 击杀回血
	killHpRecover =  636,
	 -- 击杀回蓝
	killMpRecover =  102,
	 -- 连击回血
	comboRecover =  287,
	 -- 暴击回血
	critRecover =  287,
	 -- 格挡回血
	parryRecover =  287,
	 -- 闪避回血
	dodgeRecover =  287,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,49},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,98},
	 -- 重铸花费资源
	recastRes =  {{1,301,196}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,98},{1,901,13}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[48] = {
	 -- 装备等级
	level =  48,
	 -- 攻击
	atk =  1297,
	 -- 生命
	hp =  12985,
	 -- 生命恢复
	hpRecover =  64,
	 -- 击杀回血
	killHpRecover =  649,
	 -- 击杀回蓝
	killMpRecover =  103,
	 -- 连击回血
	comboRecover =  293,
	 -- 暴击回血
	critRecover =  293,
	 -- 格挡回血
	parryRecover =  293,
	 -- 闪避回血
	dodgeRecover =  293,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,49},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,98},
	 -- 重铸花费资源
	recastRes =  {{1,301,196}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,98},{1,901,13}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[49] = {
	 -- 装备等级
	level =  49,
	 -- 攻击
	atk =  1325,
	 -- 生命
	hp =  13270,
	 -- 生命恢复
	hpRecover =  65,
	 -- 击杀回血
	killHpRecover =  662,
	 -- 击杀回蓝
	killMpRecover =  104,
	 -- 连击回血
	comboRecover =  299,
	 -- 暴击回血
	critRecover =  299,
	 -- 格挡回血
	parryRecover =  299,
	 -- 闪避回血
	dodgeRecover =  299,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,49},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,5},
	 -- 合成花费资源
	composeRes =  {1,301,98},
	 -- 重铸花费资源
	recastRes =  {{1,301,196}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,98},{1,901,13}},
	 -- 重置花费钻石
	resetRes =  {1,401,50}
};

gEquipmentLevel[50] = {
	 -- 装备等级
	level =  50,
	 -- 攻击
	atk =  1403,
	 -- 生命
	hp =  14030,
	 -- 生命恢复
	hpRecover =  70,
	 -- 击杀回血
	killHpRecover =  700,
	 -- 击杀回蓝
	killMpRecover =  110,
	 -- 连击回血
	comboRecover =  315,
	 -- 暴击回血
	critRecover =  315,
	 -- 格挡回血
	parryRecover =  315,
	 -- 闪避回血
	dodgeRecover =  315,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,59},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,118},
	 -- 重铸花费资源
	recastRes =  {{1,301,236}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,118},{1,901,14}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[51] = {
	 -- 装备等级
	level =  51,
	 -- 攻击
	atk =  1433,
	 -- 生命
	hp =  14334,
	 -- 生命恢复
	hpRecover =  71,
	 -- 击杀回血
	killHpRecover =  715,
	 -- 击杀回蓝
	killMpRecover =  111,
	 -- 连击回血
	comboRecover =  321,
	 -- 暴击回血
	critRecover =  321,
	 -- 格挡回血
	parryRecover =  321,
	 -- 闪避回血
	dodgeRecover =  321,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,59},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,118},
	 -- 重铸花费资源
	recastRes =  {{1,301,236}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,118},{1,901,14}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[52] = {
	 -- 装备等级
	level =  52,
	 -- 攻击
	atk =  1463,
	 -- 生命
	hp =  14638,
	 -- 生命恢复
	hpRecover =  72,
	 -- 击杀回血
	killHpRecover =  730,
	 -- 击杀回蓝
	killMpRecover =  112,
	 -- 连击回血
	comboRecover =  327,
	 -- 暴击回血
	critRecover =  327,
	 -- 格挡回血
	parryRecover =  327,
	 -- 闪避回血
	dodgeRecover =  327,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,59},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,118},
	 -- 重铸花费资源
	recastRes =  {{1,301,236}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,118},{1,901,14}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[53] = {
	 -- 装备等级
	level =  53,
	 -- 攻击
	atk =  1493,
	 -- 生命
	hp =  14942,
	 -- 生命恢复
	hpRecover =  73,
	 -- 击杀回血
	killHpRecover =  745,
	 -- 击杀回蓝
	killMpRecover =  113,
	 -- 连击回血
	comboRecover =  333,
	 -- 暴击回血
	critRecover =  333,
	 -- 格挡回血
	parryRecover =  333,
	 -- 闪避回血
	dodgeRecover =  333,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,59},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,118},
	 -- 重铸花费资源
	recastRes =  {{1,301,236}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,118},{1,901,14}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[54] = {
	 -- 装备等级
	level =  54,
	 -- 攻击
	atk =  1523,
	 -- 生命
	hp =  15246,
	 -- 生命恢复
	hpRecover =  74,
	 -- 击杀回血
	killHpRecover =  760,
	 -- 击杀回蓝
	killMpRecover =  114,
	 -- 连击回血
	comboRecover =  339,
	 -- 暴击回血
	critRecover =  339,
	 -- 格挡回血
	parryRecover =  339,
	 -- 闪避回血
	dodgeRecover =  339,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,59},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,118},
	 -- 重铸花费资源
	recastRes =  {{1,301,236}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,118},{1,901,14}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[55] = {
	 -- 装备等级
	level =  55,
	 -- 攻击
	atk =  1606,
	 -- 生命
	hp =  16060,
	 -- 生命恢复
	hpRecover =  80,
	 -- 击杀回血
	killHpRecover =  800,
	 -- 击杀回蓝
	killMpRecover =  120,
	 -- 连击回血
	comboRecover =  360,
	 -- 暴击回血
	critRecover =  360,
	 -- 格挡回血
	parryRecover =  360,
	 -- 闪避回血
	dodgeRecover =  360,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,70},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,140},
	 -- 重铸花费资源
	recastRes =  {{1,301,280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,140},{1,901,15}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[56] = {
	 -- 装备等级
	level =  56,
	 -- 攻击
	atk =  1638,
	 -- 生命
	hp =  16382,
	 -- 生命恢复
	hpRecover =  81,
	 -- 击杀回血
	killHpRecover =  816,
	 -- 击杀回蓝
	killMpRecover =  121,
	 -- 连击回血
	comboRecover =  367,
	 -- 暴击回血
	critRecover =  367,
	 -- 格挡回血
	parryRecover =  367,
	 -- 闪避回血
	dodgeRecover =  367,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,70},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,140},
	 -- 重铸花费资源
	recastRes =  {{1,301,280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,140},{1,901,15}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[57] = {
	 -- 装备等级
	level =  57,
	 -- 攻击
	atk =  1670,
	 -- 生命
	hp =  16704,
	 -- 生命恢复
	hpRecover =  82,
	 -- 击杀回血
	killHpRecover =  832,
	 -- 击杀回蓝
	killMpRecover =  122,
	 -- 连击回血
	comboRecover =  374,
	 -- 暴击回血
	critRecover =  374,
	 -- 格挡回血
	parryRecover =  374,
	 -- 闪避回血
	dodgeRecover =  374,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,70},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,140},
	 -- 重铸花费资源
	recastRes =  {{1,301,280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,140},{1,901,15}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[58] = {
	 -- 装备等级
	level =  58,
	 -- 攻击
	atk =  1702,
	 -- 生命
	hp =  17026,
	 -- 生命恢复
	hpRecover =  83,
	 -- 击杀回血
	killHpRecover =  848,
	 -- 击杀回蓝
	killMpRecover =  123,
	 -- 连击回血
	comboRecover =  381,
	 -- 暴击回血
	critRecover =  381,
	 -- 格挡回血
	parryRecover =  381,
	 -- 闪避回血
	dodgeRecover =  381,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,70},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,140},
	 -- 重铸花费资源
	recastRes =  {{1,301,280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,140},{1,901,15}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[59] = {
	 -- 装备等级
	level =  59,
	 -- 攻击
	atk =  1734,
	 -- 生命
	hp =  17348,
	 -- 生命恢复
	hpRecover =  84,
	 -- 击杀回血
	killHpRecover =  864,
	 -- 击杀回蓝
	killMpRecover =  124,
	 -- 连击回血
	comboRecover =  388,
	 -- 暴击回血
	critRecover =  388,
	 -- 格挡回血
	parryRecover =  388,
	 -- 闪避回血
	dodgeRecover =  388,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,70},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,6},
	 -- 合成花费资源
	composeRes =  {1,301,140},
	 -- 重铸花费资源
	recastRes =  {{1,301,280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,140},{1,901,15}},
	 -- 重置花费钻石
	resetRes =  {1,401,55}
};

gEquipmentLevel[60] = {
	 -- 装备等级
	level =  60,
	 -- 攻击
	atk =  1821,
	 -- 生命
	hp =  18210,
	 -- 生命恢复
	hpRecover =  91,
	 -- 击杀回血
	killHpRecover =  910,
	 -- 击杀回蓝
	killMpRecover =  130,
	 -- 连击回血
	comboRecover =  410,
	 -- 暴击回血
	critRecover =  410,
	 -- 格挡回血
	parryRecover =  410,
	 -- 闪避回血
	dodgeRecover =  410,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,82},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,164},
	 -- 重铸花费资源
	recastRes =  {{1,301,328}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,164},{1,901,16}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[61] = {
	 -- 装备等级
	level =  61,
	 -- 攻击
	atk =  1855,
	 -- 生命
	hp =  18550,
	 -- 生命恢复
	hpRecover =  92,
	 -- 击杀回血
	killHpRecover =  926,
	 -- 击杀回蓝
	killMpRecover =  131,
	 -- 连击回血
	comboRecover =  417,
	 -- 暴击回血
	critRecover =  417,
	 -- 格挡回血
	parryRecover =  417,
	 -- 闪避回血
	dodgeRecover =  417,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,82},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,164},
	 -- 重铸花费资源
	recastRes =  {{1,301,328}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,164},{1,901,16}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[62] = {
	 -- 装备等级
	level =  62,
	 -- 攻击
	atk =  1889,
	 -- 生命
	hp =  18890,
	 -- 生命恢复
	hpRecover =  93,
	 -- 击杀回血
	killHpRecover =  942,
	 -- 击杀回蓝
	killMpRecover =  132,
	 -- 连击回血
	comboRecover =  424,
	 -- 暴击回血
	critRecover =  424,
	 -- 格挡回血
	parryRecover =  424,
	 -- 闪避回血
	dodgeRecover =  424,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,82},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,164},
	 -- 重铸花费资源
	recastRes =  {{1,301,328}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,164},{1,901,16}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[63] = {
	 -- 装备等级
	level =  63,
	 -- 攻击
	atk =  1923,
	 -- 生命
	hp =  19230,
	 -- 生命恢复
	hpRecover =  94,
	 -- 击杀回血
	killHpRecover =  958,
	 -- 击杀回蓝
	killMpRecover =  133,
	 -- 连击回血
	comboRecover =  431,
	 -- 暴击回血
	critRecover =  431,
	 -- 格挡回血
	parryRecover =  431,
	 -- 闪避回血
	dodgeRecover =  431,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,82},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,164},
	 -- 重铸花费资源
	recastRes =  {{1,301,328}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,164},{1,901,16}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[64] = {
	 -- 装备等级
	level =  64,
	 -- 攻击
	atk =  1957,
	 -- 生命
	hp =  19570,
	 -- 生命恢复
	hpRecover =  95,
	 -- 击杀回血
	killHpRecover =  974,
	 -- 击杀回蓝
	killMpRecover =  134,
	 -- 连击回血
	comboRecover =  438,
	 -- 暴击回血
	critRecover =  438,
	 -- 格挡回血
	parryRecover =  438,
	 -- 闪避回血
	dodgeRecover =  438,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,82},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,164},
	 -- 重铸花费资源
	recastRes =  {{1,301,328}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,164},{1,901,16}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[65] = {
	 -- 装备等级
	level =  65,
	 -- 攻击
	atk =  2048,
	 -- 生命
	hp =  20480,
	 -- 生命恢复
	hpRecover =  102,
	 -- 击杀回血
	killHpRecover =  1020,
	 -- 击杀回蓝
	killMpRecover =  140,
	 -- 连击回血
	comboRecover =  459,
	 -- 暴击回血
	critRecover =  459,
	 -- 格挡回血
	parryRecover =  459,
	 -- 闪避回血
	dodgeRecover =  459,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,95},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,190},
	 -- 重铸花费资源
	recastRes =  {{1,301,380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,190},{1,901,17}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[66] = {
	 -- 装备等级
	level =  66,
	 -- 攻击
	atk =  2084,
	 -- 生命
	hp =  20840,
	 -- 生命恢复
	hpRecover =  103,
	 -- 击杀回血
	killHpRecover =  1038,
	 -- 击杀回蓝
	killMpRecover =  141,
	 -- 连击回血
	comboRecover =  467,
	 -- 暴击回血
	critRecover =  467,
	 -- 格挡回血
	parryRecover =  467,
	 -- 闪避回血
	dodgeRecover =  467,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,95},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,190},
	 -- 重铸花费资源
	recastRes =  {{1,301,380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,190},{1,901,17}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[67] = {
	 -- 装备等级
	level =  67,
	 -- 攻击
	atk =  2120,
	 -- 生命
	hp =  21200,
	 -- 生命恢复
	hpRecover =  104,
	 -- 击杀回血
	killHpRecover =  1056,
	 -- 击杀回蓝
	killMpRecover =  142,
	 -- 连击回血
	comboRecover =  475,
	 -- 暴击回血
	critRecover =  475,
	 -- 格挡回血
	parryRecover =  475,
	 -- 闪避回血
	dodgeRecover =  475,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,95},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,190},
	 -- 重铸花费资源
	recastRes =  {{1,301,380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,190},{1,901,17}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[68] = {
	 -- 装备等级
	level =  68,
	 -- 攻击
	atk =  2156,
	 -- 生命
	hp =  21560,
	 -- 生命恢复
	hpRecover =  105,
	 -- 击杀回血
	killHpRecover =  1074,
	 -- 击杀回蓝
	killMpRecover =  143,
	 -- 连击回血
	comboRecover =  483,
	 -- 暴击回血
	critRecover =  483,
	 -- 格挡回血
	parryRecover =  483,
	 -- 闪避回血
	dodgeRecover =  483,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,95},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,190},
	 -- 重铸花费资源
	recastRes =  {{1,301,380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,190},{1,901,17}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[69] = {
	 -- 装备等级
	level =  69,
	 -- 攻击
	atk =  2192,
	 -- 生命
	hp =  21920,
	 -- 生命恢复
	hpRecover =  106,
	 -- 击杀回血
	killHpRecover =  1092,
	 -- 击杀回蓝
	killMpRecover =  144,
	 -- 连击回血
	comboRecover =  491,
	 -- 暴击回血
	critRecover =  491,
	 -- 格挡回血
	parryRecover =  491,
	 -- 闪避回血
	dodgeRecover =  491,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,95},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,7},
	 -- 合成花费资源
	composeRes =  {1,301,190},
	 -- 重铸花费资源
	recastRes =  {{1,301,380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,190},{1,901,17}},
	 -- 重置花费钻石
	resetRes =  {1,401,60}
};

gEquipmentLevel[70] = {
	 -- 装备等级
	level =  70,
	 -- 攻击
	atk =  2288,
	 -- 生命
	hp =  22880,
	 -- 生命恢复
	hpRecover =  114,
	 -- 击杀回血
	killHpRecover =  1140,
	 -- 击杀回蓝
	killMpRecover =  150,
	 -- 连击回血
	comboRecover =  513,
	 -- 暴击回血
	critRecover =  513,
	 -- 格挡回血
	parryRecover =  513,
	 -- 闪避回血
	dodgeRecover =  513,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,109},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,218},
	 -- 重铸花费资源
	recastRes =  {{1,301,436}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,218},{1,901,18}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[71] = {
	 -- 装备等级
	level =  71,
	 -- 攻击
	atk =  2325,
	 -- 生命
	hp =  23259,
	 -- 生命恢复
	hpRecover =  115,
	 -- 击杀回血
	killHpRecover =  1159,
	 -- 击杀回蓝
	killMpRecover =  151,
	 -- 连击回血
	comboRecover =  521,
	 -- 暴击回血
	critRecover =  521,
	 -- 格挡回血
	parryRecover =  521,
	 -- 闪避回血
	dodgeRecover =  521,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,109},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,218},
	 -- 重铸花费资源
	recastRes =  {{1,301,436}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,218},{1,901,18}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[72] = {
	 -- 装备等级
	level =  72,
	 -- 攻击
	atk =  2362,
	 -- 生命
	hp =  23638,
	 -- 生命恢复
	hpRecover =  116,
	 -- 击杀回血
	killHpRecover =  1178,
	 -- 击杀回蓝
	killMpRecover =  152,
	 -- 连击回血
	comboRecover =  529,
	 -- 暴击回血
	critRecover =  529,
	 -- 格挡回血
	parryRecover =  529,
	 -- 闪避回血
	dodgeRecover =  529,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,109},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,218},
	 -- 重铸花费资源
	recastRes =  {{1,301,436}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,218},{1,901,18}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[73] = {
	 -- 装备等级
	level =  73,
	 -- 攻击
	atk =  2399,
	 -- 生命
	hp =  24017,
	 -- 生命恢复
	hpRecover =  117,
	 -- 击杀回血
	killHpRecover =  1197,
	 -- 击杀回蓝
	killMpRecover =  153,
	 -- 连击回血
	comboRecover =  537,
	 -- 暴击回血
	critRecover =  537,
	 -- 格挡回血
	parryRecover =  537,
	 -- 闪避回血
	dodgeRecover =  537,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,109},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,218},
	 -- 重铸花费资源
	recastRes =  {{1,301,436}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,218},{1,901,18}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[74] = {
	 -- 装备等级
	level =  74,
	 -- 攻击
	atk =  2436,
	 -- 生命
	hp =  24396,
	 -- 生命恢复
	hpRecover =  118,
	 -- 击杀回血
	killHpRecover =  1216,
	 -- 击杀回蓝
	killMpRecover =  154,
	 -- 连击回血
	comboRecover =  545,
	 -- 暴击回血
	critRecover =  545,
	 -- 格挡回血
	parryRecover =  545,
	 -- 闪避回血
	dodgeRecover =  545,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,109},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,218},
	 -- 重铸花费资源
	recastRes =  {{1,301,436}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,218},{1,901,18}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[75] = {
	 -- 装备等级
	level =  75,
	 -- 攻击
	atk =  2541,
	 -- 生命
	hp =  25410,
	 -- 生命恢复
	hpRecover =  127,
	 -- 击杀回血
	killHpRecover =  1270,
	 -- 击杀回蓝
	killMpRecover =  160,
	 -- 连击回血
	comboRecover =  572,
	 -- 暴击回血
	critRecover =  572,
	 -- 格挡回血
	parryRecover =  572,
	 -- 闪避回血
	dodgeRecover =  572,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,124},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,248},
	 -- 重铸花费资源
	recastRes =  {{1,301,496}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,248},{1,901,19}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[76] = {
	 -- 装备等级
	level =  76,
	 -- 攻击
	atk =  2580,
	 -- 生命
	hp =  25807,
	 -- 生命恢复
	hpRecover =  128,
	 -- 击杀回血
	killHpRecover =  1289,
	 -- 击杀回蓝
	killMpRecover =  161,
	 -- 连击回血
	comboRecover =  580,
	 -- 暴击回血
	critRecover =  580,
	 -- 格挡回血
	parryRecover =  580,
	 -- 闪避回血
	dodgeRecover =  580,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,124},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,248},
	 -- 重铸花费资源
	recastRes =  {{1,301,496}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,248},{1,901,19}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[77] = {
	 -- 装备等级
	level =  77,
	 -- 攻击
	atk =  2619,
	 -- 生命
	hp =  26204,
	 -- 生命恢复
	hpRecover =  129,
	 -- 击杀回血
	killHpRecover =  1308,
	 -- 击杀回蓝
	killMpRecover =  162,
	 -- 连击回血
	comboRecover =  588,
	 -- 暴击回血
	critRecover =  588,
	 -- 格挡回血
	parryRecover =  588,
	 -- 闪避回血
	dodgeRecover =  588,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,124},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,248},
	 -- 重铸花费资源
	recastRes =  {{1,301,496}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,248},{1,901,19}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[78] = {
	 -- 装备等级
	level =  78,
	 -- 攻击
	atk =  2658,
	 -- 生命
	hp =  26601,
	 -- 生命恢复
	hpRecover =  130,
	 -- 击杀回血
	killHpRecover =  1327,
	 -- 击杀回蓝
	killMpRecover =  163,
	 -- 连击回血
	comboRecover =  596,
	 -- 暴击回血
	critRecover =  596,
	 -- 格挡回血
	parryRecover =  596,
	 -- 闪避回血
	dodgeRecover =  596,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,124},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,248},
	 -- 重铸花费资源
	recastRes =  {{1,301,496}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,248},{1,901,19}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[79] = {
	 -- 装备等级
	level =  79,
	 -- 攻击
	atk =  2697,
	 -- 生命
	hp =  26998,
	 -- 生命恢复
	hpRecover =  131,
	 -- 击杀回血
	killHpRecover =  1346,
	 -- 击杀回蓝
	killMpRecover =  164,
	 -- 连击回血
	comboRecover =  604,
	 -- 暴击回血
	critRecover =  604,
	 -- 格挡回血
	parryRecover =  604,
	 -- 闪避回血
	dodgeRecover =  604,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,124},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,8},
	 -- 合成花费资源
	composeRes =  {1,301,248},
	 -- 重铸花费资源
	recastRes =  {{1,301,496}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,248},{1,901,19}},
	 -- 重置花费钻石
	resetRes =  {1,401,65}
};

gEquipmentLevel[80] = {
	 -- 装备等级
	level =  80,
	 -- 攻击
	atk =  2806,
	 -- 生命
	hp =  28060,
	 -- 生命恢复
	hpRecover =  140,
	 -- 击杀回血
	killHpRecover =  1400,
	 -- 击杀回蓝
	killMpRecover =  170,
	 -- 连击回血
	comboRecover =  630,
	 -- 暴击回血
	critRecover =  630,
	 -- 格挡回血
	parryRecover =  630,
	 -- 闪避回血
	dodgeRecover =  630,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,140},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,280},
	 -- 重铸花费资源
	recastRes =  {{1,301,560}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,280},{1,901,20}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[81] = {
	 -- 装备等级
	level =  81,
	 -- 攻击
	atk =  2847,
	 -- 生命
	hp =  28475,
	 -- 生命恢复
	hpRecover =  142,
	 -- 击杀回血
	killHpRecover =  1421,
	 -- 击杀回蓝
	killMpRecover =  171,
	 -- 连击回血
	comboRecover =  639,
	 -- 暴击回血
	critRecover =  639,
	 -- 格挡回血
	parryRecover =  639,
	 -- 闪避回血
	dodgeRecover =  639,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,140},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,280},
	 -- 重铸花费资源
	recastRes =  {{1,301,560}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,280},{1,901,20}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[82] = {
	 -- 装备等级
	level =  82,
	 -- 攻击
	atk =  2888,
	 -- 生命
	hp =  28890,
	 -- 生命恢复
	hpRecover =  144,
	 -- 击杀回血
	killHpRecover =  1442,
	 -- 击杀回蓝
	killMpRecover =  172,
	 -- 连击回血
	comboRecover =  648,
	 -- 暴击回血
	critRecover =  648,
	 -- 格挡回血
	parryRecover =  648,
	 -- 闪避回血
	dodgeRecover =  648,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,140},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,280},
	 -- 重铸花费资源
	recastRes =  {{1,301,560}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,280},{1,901,20}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[83] = {
	 -- 装备等级
	level =  83,
	 -- 攻击
	atk =  2929,
	 -- 生命
	hp =  29305,
	 -- 生命恢复
	hpRecover =  146,
	 -- 击杀回血
	killHpRecover =  1463,
	 -- 击杀回蓝
	killMpRecover =  173,
	 -- 连击回血
	comboRecover =  657,
	 -- 暴击回血
	critRecover =  657,
	 -- 格挡回血
	parryRecover =  657,
	 -- 闪避回血
	dodgeRecover =  657,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,140},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,280},
	 -- 重铸花费资源
	recastRes =  {{1,301,560}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,280},{1,901,20}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[84] = {
	 -- 装备等级
	level =  84,
	 -- 攻击
	atk =  2970,
	 -- 生命
	hp =  29720,
	 -- 生命恢复
	hpRecover =  148,
	 -- 击杀回血
	killHpRecover =  1484,
	 -- 击杀回蓝
	killMpRecover =  174,
	 -- 连击回血
	comboRecover =  666,
	 -- 暴击回血
	critRecover =  666,
	 -- 格挡回血
	parryRecover =  666,
	 -- 闪避回血
	dodgeRecover =  666,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,140},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,280},
	 -- 重铸花费资源
	recastRes =  {{1,301,560}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,280},{1,901,20}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[85] = {
	 -- 装备等级
	level =  85,
	 -- 攻击
	atk =  3083,
	 -- 生命
	hp =  30830,
	 -- 生命恢复
	hpRecover =  154,
	 -- 击杀回血
	killHpRecover =  1540,
	 -- 击杀回蓝
	killMpRecover =  180,
	 -- 连击回血
	comboRecover =  693,
	 -- 暴击回血
	critRecover =  693,
	 -- 格挡回血
	parryRecover =  693,
	 -- 闪避回血
	dodgeRecover =  693,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,157},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,314},
	 -- 重铸花费资源
	recastRes =  {{1,301,628}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,314},{1,901,21}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[86] = {
	 -- 装备等级
	level =  86,
	 -- 攻击
	atk =  3126,
	 -- 生命
	hp =  31263,
	 -- 生命恢复
	hpRecover =  156,
	 -- 击杀回血
	killHpRecover =  1562,
	 -- 击杀回蓝
	killMpRecover =  181,
	 -- 连击回血
	comboRecover =  703,
	 -- 暴击回血
	critRecover =  703,
	 -- 格挡回血
	parryRecover =  703,
	 -- 闪避回血
	dodgeRecover =  703,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,157},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,314},
	 -- 重铸花费资源
	recastRes =  {{1,301,628}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,314},{1,901,21}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[87] = {
	 -- 装备等级
	level =  87,
	 -- 攻击
	atk =  3169,
	 -- 生命
	hp =  31696,
	 -- 生命恢复
	hpRecover =  158,
	 -- 击杀回血
	killHpRecover =  1584,
	 -- 击杀回蓝
	killMpRecover =  182,
	 -- 连击回血
	comboRecover =  713,
	 -- 暴击回血
	critRecover =  713,
	 -- 格挡回血
	parryRecover =  713,
	 -- 闪避回血
	dodgeRecover =  713,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,157},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,314},
	 -- 重铸花费资源
	recastRes =  {{1,301,628}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,314},{1,901,21}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[88] = {
	 -- 装备等级
	level =  88,
	 -- 攻击
	atk =  3212,
	 -- 生命
	hp =  32129,
	 -- 生命恢复
	hpRecover =  160,
	 -- 击杀回血
	killHpRecover =  1606,
	 -- 击杀回蓝
	killMpRecover =  183,
	 -- 连击回血
	comboRecover =  723,
	 -- 暴击回血
	critRecover =  723,
	 -- 格挡回血
	parryRecover =  723,
	 -- 闪避回血
	dodgeRecover =  723,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,157},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,314},
	 -- 重铸花费资源
	recastRes =  {{1,301,628}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,314},{1,901,21}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[89] = {
	 -- 装备等级
	level =  89,
	 -- 攻击
	atk =  3255,
	 -- 生命
	hp =  32562,
	 -- 生命恢复
	hpRecover =  162,
	 -- 击杀回血
	killHpRecover =  1628,
	 -- 击杀回蓝
	killMpRecover =  184,
	 -- 连击回血
	comboRecover =  733,
	 -- 暴击回血
	critRecover =  733,
	 -- 格挡回血
	parryRecover =  733,
	 -- 闪避回血
	dodgeRecover =  733,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,157},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,9},
	 -- 合成花费资源
	composeRes =  {1,301,314},
	 -- 重铸花费资源
	recastRes =  {{1,301,628}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,314},{1,901,21}},
	 -- 重置花费钻石
	resetRes =  {1,401,70}
};

gEquipmentLevel[90] = {
	 -- 装备等级
	level =  90,
	 -- 攻击
	atk =  3372,
	 -- 生命
	hp =  33720,
	 -- 生命恢复
	hpRecover =  169,
	 -- 击杀回血
	killHpRecover =  1690,
	 -- 击杀回蓝
	killMpRecover =  190,
	 -- 连击回血
	comboRecover =  761,
	 -- 暴击回血
	critRecover =  761,
	 -- 格挡回血
	parryRecover =  761,
	 -- 闪避回血
	dodgeRecover =  761,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,175},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,350},
	 -- 重铸花费资源
	recastRes =  {{1,301,700}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,350},{1,901,22}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[91] = {
	 -- 装备等级
	level =  91,
	 -- 攻击
	atk =  3417,
	 -- 生命
	hp =  34171,
	 -- 生命恢复
	hpRecover =  171,
	 -- 击杀回血
	killHpRecover =  1712,
	 -- 击杀回蓝
	killMpRecover =  191,
	 -- 连击回血
	comboRecover =  771,
	 -- 暴击回血
	critRecover =  771,
	 -- 格挡回血
	parryRecover =  771,
	 -- 闪避回血
	dodgeRecover =  771,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,175},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,350},
	 -- 重铸花费资源
	recastRes =  {{1,301,700}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,350},{1,901,22}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[92] = {
	 -- 装备等级
	level =  92,
	 -- 攻击
	atk =  3462,
	 -- 生命
	hp =  34622,
	 -- 生命恢复
	hpRecover =  173,
	 -- 击杀回血
	killHpRecover =  1734,
	 -- 击杀回蓝
	killMpRecover =  192,
	 -- 连击回血
	comboRecover =  781,
	 -- 暴击回血
	critRecover =  781,
	 -- 格挡回血
	parryRecover =  781,
	 -- 闪避回血
	dodgeRecover =  781,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,175},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,350},
	 -- 重铸花费资源
	recastRes =  {{1,301,700}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,350},{1,901,22}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[93] = {
	 -- 装备等级
	level =  93,
	 -- 攻击
	atk =  3507,
	 -- 生命
	hp =  35073,
	 -- 生命恢复
	hpRecover =  175,
	 -- 击杀回血
	killHpRecover =  1756,
	 -- 击杀回蓝
	killMpRecover =  193,
	 -- 连击回血
	comboRecover =  791,
	 -- 暴击回血
	critRecover =  791,
	 -- 格挡回血
	parryRecover =  791,
	 -- 闪避回血
	dodgeRecover =  791,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,175},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,350},
	 -- 重铸花费资源
	recastRes =  {{1,301,700}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,350},{1,901,22}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[94] = {
	 -- 装备等级
	level =  94,
	 -- 攻击
	atk =  3552,
	 -- 生命
	hp =  35524,
	 -- 生命恢复
	hpRecover =  177,
	 -- 击杀回血
	killHpRecover =  1778,
	 -- 击杀回蓝
	killMpRecover =  194,
	 -- 连击回血
	comboRecover =  801,
	 -- 暴击回血
	critRecover =  801,
	 -- 格挡回血
	parryRecover =  801,
	 -- 闪避回血
	dodgeRecover =  801,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,175},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,350},
	 -- 重铸花费资源
	recastRes =  {{1,301,700}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,350},{1,901,22}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[95] = {
	 -- 装备等级
	level =  95,
	 -- 攻击
	atk =  3673,
	 -- 生命
	hp =  36730,
	 -- 生命恢复
	hpRecover =  184,
	 -- 击杀回血
	killHpRecover =  1840,
	 -- 击杀回蓝
	killMpRecover =  200,
	 -- 连击回血
	comboRecover =  828,
	 -- 暴击回血
	critRecover =  828,
	 -- 格挡回血
	parryRecover =  828,
	 -- 闪避回血
	dodgeRecover =  828,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,194},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,388},
	 -- 重铸花费资源
	recastRes =  {{1,301,776}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,388},{1,901,23}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[96] = {
	 -- 装备等级
	level =  96,
	 -- 攻击
	atk =  3719,
	 -- 生命
	hp =  37199,
	 -- 生命恢复
	hpRecover =  186,
	 -- 击杀回血
	killHpRecover =  1862,
	 -- 击杀回蓝
	killMpRecover =  201,
	 -- 连击回血
	comboRecover =  838,
	 -- 暴击回血
	critRecover =  838,
	 -- 格挡回血
	parryRecover =  838,
	 -- 闪避回血
	dodgeRecover =  838,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,194},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,388},
	 -- 重铸花费资源
	recastRes =  {{1,301,776}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,388},{1,901,23}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[97] = {
	 -- 装备等级
	level =  97,
	 -- 攻击
	atk =  3765,
	 -- 生命
	hp =  37668,
	 -- 生命恢复
	hpRecover =  188,
	 -- 击杀回血
	killHpRecover =  1884,
	 -- 击杀回蓝
	killMpRecover =  202,
	 -- 连击回血
	comboRecover =  848,
	 -- 暴击回血
	critRecover =  848,
	 -- 格挡回血
	parryRecover =  848,
	 -- 闪避回血
	dodgeRecover =  848,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,194},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,388},
	 -- 重铸花费资源
	recastRes =  {{1,301,776}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,388},{1,901,23}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[98] = {
	 -- 装备等级
	level =  98,
	 -- 攻击
	atk =  3811,
	 -- 生命
	hp =  38137,
	 -- 生命恢复
	hpRecover =  190,
	 -- 击杀回血
	killHpRecover =  1906,
	 -- 击杀回蓝
	killMpRecover =  203,
	 -- 连击回血
	comboRecover =  858,
	 -- 暴击回血
	critRecover =  858,
	 -- 格挡回血
	parryRecover =  858,
	 -- 闪避回血
	dodgeRecover =  858,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,194},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,388},
	 -- 重铸花费资源
	recastRes =  {{1,301,776}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,388},{1,901,23}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[99] = {
	 -- 装备等级
	level =  99,
	 -- 攻击
	atk =  3857,
	 -- 生命
	hp =  38606,
	 -- 生命恢复
	hpRecover =  192,
	 -- 击杀回血
	killHpRecover =  1928,
	 -- 击杀回蓝
	killMpRecover =  204,
	 -- 连击回血
	comboRecover =  868,
	 -- 暴击回血
	critRecover =  868,
	 -- 格挡回血
	parryRecover =  868,
	 -- 闪避回血
	dodgeRecover =  868,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,194},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,10},
	 -- 合成花费资源
	composeRes =  {1,301,388},
	 -- 重铸花费资源
	recastRes =  {{1,301,776}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,388},{1,901,23}},
	 -- 重置花费钻石
	resetRes =  {1,401,75}
};

gEquipmentLevel[100] = {
	 -- 装备等级
	level =  100,
	 -- 攻击
	atk =  3986,
	 -- 生命
	hp =  39860,
	 -- 生命恢复
	hpRecover =  199,
	 -- 击杀回血
	killHpRecover =  1990,
	 -- 击杀回蓝
	killMpRecover =  210,
	 -- 连击回血
	comboRecover =  896,
	 -- 暴击回血
	critRecover =  896,
	 -- 格挡回血
	parryRecover =  896,
	 -- 闪避回血
	dodgeRecover =  896,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,214},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,428},
	 -- 重铸花费资源
	recastRes =  {{1,301,856}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,428},{1,901,24}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[101] = {
	 -- 装备等级
	level =  101,
	 -- 攻击
	atk =  4034,
	 -- 生命
	hp =  40347,
	 -- 生命恢复
	hpRecover =  201,
	 -- 击杀回血
	killHpRecover =  2015,
	 -- 击杀回蓝
	killMpRecover =  211,
	 -- 连击回血
	comboRecover =  907,
	 -- 暴击回血
	critRecover =  907,
	 -- 格挡回血
	parryRecover =  907,
	 -- 闪避回血
	dodgeRecover =  907,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,214},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,428},
	 -- 重铸花费资源
	recastRes =  {{1,301,856}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,428},{1,901,24}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[102] = {
	 -- 装备等级
	level =  102,
	 -- 攻击
	atk =  4082,
	 -- 生命
	hp =  40834,
	 -- 生命恢复
	hpRecover =  203,
	 -- 击杀回血
	killHpRecover =  2040,
	 -- 击杀回蓝
	killMpRecover =  212,
	 -- 连击回血
	comboRecover =  918,
	 -- 暴击回血
	critRecover =  918,
	 -- 格挡回血
	parryRecover =  918,
	 -- 闪避回血
	dodgeRecover =  918,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,214},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,428},
	 -- 重铸花费资源
	recastRes =  {{1,301,856}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,428},{1,901,24}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[103] = {
	 -- 装备等级
	level =  103,
	 -- 攻击
	atk =  4130,
	 -- 生命
	hp =  41321,
	 -- 生命恢复
	hpRecover =  205,
	 -- 击杀回血
	killHpRecover =  2065,
	 -- 击杀回蓝
	killMpRecover =  213,
	 -- 连击回血
	comboRecover =  929,
	 -- 暴击回血
	critRecover =  929,
	 -- 格挡回血
	parryRecover =  929,
	 -- 闪避回血
	dodgeRecover =  929,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,214},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,428},
	 -- 重铸花费资源
	recastRes =  {{1,301,856}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,428},{1,901,24}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[104] = {
	 -- 装备等级
	level =  104,
	 -- 攻击
	atk =  4178,
	 -- 生命
	hp =  41808,
	 -- 生命恢复
	hpRecover =  207,
	 -- 击杀回血
	killHpRecover =  2090,
	 -- 击杀回蓝
	killMpRecover =  214,
	 -- 连击回血
	comboRecover =  940,
	 -- 暴击回血
	critRecover =  940,
	 -- 格挡回血
	parryRecover =  940,
	 -- 闪避回血
	dodgeRecover =  940,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,214},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,428},
	 -- 重铸花费资源
	recastRes =  {{1,301,856}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,428},{1,901,24}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[105] = {
	 -- 装备等级
	level =  105,
	 -- 攻击
	atk =  4311,
	 -- 生命
	hp =  43110,
	 -- 生命恢复
	hpRecover =  216,
	 -- 击杀回血
	killHpRecover =  2160,
	 -- 击杀回蓝
	killMpRecover =  220,
	 -- 连击回血
	comboRecover =  972,
	 -- 暴击回血
	critRecover =  972,
	 -- 格挡回血
	parryRecover =  972,
	 -- 闪避回血
	dodgeRecover =  972,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,235},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,470},
	 -- 重铸花费资源
	recastRes =  {{1,301,940}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,470},{1,901,25}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[106] = {
	 -- 装备等级
	level =  106,
	 -- 攻击
	atk =  4361,
	 -- 生命
	hp =  43615,
	 -- 生命恢复
	hpRecover =  218,
	 -- 击杀回血
	killHpRecover =  2184,
	 -- 击杀回蓝
	killMpRecover =  221,
	 -- 连击回血
	comboRecover =  982,
	 -- 暴击回血
	critRecover =  982,
	 -- 格挡回血
	parryRecover =  982,
	 -- 闪避回血
	dodgeRecover =  982,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,235},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,470},
	 -- 重铸花费资源
	recastRes =  {{1,301,940}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,470},{1,901,25}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[107] = {
	 -- 装备等级
	level =  107,
	 -- 攻击
	atk =  4411,
	 -- 生命
	hp =  44120,
	 -- 生命恢复
	hpRecover =  220,
	 -- 击杀回血
	killHpRecover =  2208,
	 -- 击杀回蓝
	killMpRecover =  222,
	 -- 连击回血
	comboRecover =  992,
	 -- 暴击回血
	critRecover =  992,
	 -- 格挡回血
	parryRecover =  992,
	 -- 闪避回血
	dodgeRecover =  992,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,235},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,470},
	 -- 重铸花费资源
	recastRes =  {{1,301,940}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,470},{1,901,25}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[108] = {
	 -- 装备等级
	level =  108,
	 -- 攻击
	atk =  4461,
	 -- 生命
	hp =  44625,
	 -- 生命恢复
	hpRecover =  222,
	 -- 击杀回血
	killHpRecover =  2232,
	 -- 击杀回蓝
	killMpRecover =  223,
	 -- 连击回血
	comboRecover =  1002,
	 -- 暴击回血
	critRecover =  1002,
	 -- 格挡回血
	parryRecover =  1002,
	 -- 闪避回血
	dodgeRecover =  1002,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,235},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,470},
	 -- 重铸花费资源
	recastRes =  {{1,301,940}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,470},{1,901,25}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[109] = {
	 -- 装备等级
	level =  109,
	 -- 攻击
	atk =  4511,
	 -- 生命
	hp =  45130,
	 -- 生命恢复
	hpRecover =  224,
	 -- 击杀回血
	killHpRecover =  2256,
	 -- 击杀回蓝
	killMpRecover =  224,
	 -- 连击回血
	comboRecover =  1012,
	 -- 暴击回血
	critRecover =  1012,
	 -- 格挡回血
	parryRecover =  1012,
	 -- 闪避回血
	dodgeRecover =  1012,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,235},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,11},
	 -- 合成花费资源
	composeRes =  {1,301,470},
	 -- 重铸花费资源
	recastRes =  {{1,301,940}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,470},{1,901,25}},
	 -- 重置花费钻石
	resetRes =  {1,401,80}
};

gEquipmentLevel[110] = {
	 -- 装备等级
	level =  110,
	 -- 攻击
	atk =  4648,
	 -- 生命
	hp =  46480,
	 -- 生命恢复
	hpRecover =  232,
	 -- 击杀回血
	killHpRecover =  2320,
	 -- 击杀回蓝
	killMpRecover =  230,
	 -- 连击回血
	comboRecover =  1044,
	 -- 暴击回血
	critRecover =  1044,
	 -- 格挡回血
	parryRecover =  1044,
	 -- 闪避回血
	dodgeRecover =  1044,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,257},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,514},
	 -- 重铸花费资源
	recastRes =  {{1,301,1028}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,514},{1,901,26}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[111] = {
	 -- 装备等级
	level =  111,
	 -- 攻击
	atk =  4700,
	 -- 生命
	hp =  47003,
	 -- 生命恢复
	hpRecover =  234,
	 -- 击杀回血
	killHpRecover =  2347,
	 -- 击杀回蓝
	killMpRecover =  231,
	 -- 连击回血
	comboRecover =  1056,
	 -- 暴击回血
	critRecover =  1056,
	 -- 格挡回血
	parryRecover =  1056,
	 -- 闪避回血
	dodgeRecover =  1056,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,257},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,514},
	 -- 重铸花费资源
	recastRes =  {{1,301,1028}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,514},{1,901,26}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[112] = {
	 -- 装备等级
	level =  112,
	 -- 攻击
	atk =  4752,
	 -- 生命
	hp =  47526,
	 -- 生命恢复
	hpRecover =  236,
	 -- 击杀回血
	killHpRecover =  2374,
	 -- 击杀回蓝
	killMpRecover =  232,
	 -- 连击回血
	comboRecover =  1068,
	 -- 暴击回血
	critRecover =  1068,
	 -- 格挡回血
	parryRecover =  1068,
	 -- 闪避回血
	dodgeRecover =  1068,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,257},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,514},
	 -- 重铸花费资源
	recastRes =  {{1,301,1028}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,514},{1,901,26}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[113] = {
	 -- 装备等级
	level =  113,
	 -- 攻击
	atk =  4804,
	 -- 生命
	hp =  48049,
	 -- 生命恢复
	hpRecover =  238,
	 -- 击杀回血
	killHpRecover =  2401,
	 -- 击杀回蓝
	killMpRecover =  233,
	 -- 连击回血
	comboRecover =  1080,
	 -- 暴击回血
	critRecover =  1080,
	 -- 格挡回血
	parryRecover =  1080,
	 -- 闪避回血
	dodgeRecover =  1080,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,257},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,514},
	 -- 重铸花费资源
	recastRes =  {{1,301,1028}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,514},{1,901,26}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[114] = {
	 -- 装备等级
	level =  114,
	 -- 攻击
	atk =  4856,
	 -- 生命
	hp =  48572,
	 -- 生命恢复
	hpRecover =  240,
	 -- 击杀回血
	killHpRecover =  2428,
	 -- 击杀回蓝
	killMpRecover =  234,
	 -- 连击回血
	comboRecover =  1092,
	 -- 暴击回血
	critRecover =  1092,
	 -- 格挡回血
	parryRecover =  1092,
	 -- 闪避回血
	dodgeRecover =  1092,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,257},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,514},
	 -- 重铸花费资源
	recastRes =  {{1,301,1028}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,514},{1,901,26}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[115] = {
	 -- 装备等级
	level =  115,
	 -- 攻击
	atk =  4997,
	 -- 生命
	hp =  49970,
	 -- 生命恢复
	hpRecover =  250,
	 -- 击杀回血
	killHpRecover =  2500,
	 -- 击杀回蓝
	killMpRecover =  240,
	 -- 连击回血
	comboRecover =  1125,
	 -- 暴击回血
	critRecover =  1125,
	 -- 格挡回血
	parryRecover =  1125,
	 -- 闪避回血
	dodgeRecover =  1125,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,280},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,560},
	 -- 重铸花费资源
	recastRes =  {{1,301,1120}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,560},{1,901,27}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[116] = {
	 -- 装备等级
	level =  116,
	 -- 攻击
	atk =  5049,
	 -- 生命
	hp =  50493,
	 -- 生命恢复
	hpRecover =  252,
	 -- 击杀回血
	killHpRecover =  2525,
	 -- 击杀回蓝
	killMpRecover =  240,
	 -- 连击回血
	comboRecover =  1136,
	 -- 暴击回血
	critRecover =  1136,
	 -- 格挡回血
	parryRecover =  1136,
	 -- 闪避回血
	dodgeRecover =  1136,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,280},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,560},
	 -- 重铸花费资源
	recastRes =  {{1,301,1120}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,560},{1,901,27}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[117] = {
	 -- 装备等级
	level =  117,
	 -- 攻击
	atk =  5101,
	 -- 生命
	hp =  51016,
	 -- 生命恢复
	hpRecover =  254,
	 -- 击杀回血
	killHpRecover =  2550,
	 -- 击杀回蓝
	killMpRecover =  240,
	 -- 连击回血
	comboRecover =  1147,
	 -- 暴击回血
	critRecover =  1147,
	 -- 格挡回血
	parryRecover =  1147,
	 -- 闪避回血
	dodgeRecover =  1147,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,280},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,560},
	 -- 重铸花费资源
	recastRes =  {{1,301,1120}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,560},{1,901,27}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[118] = {
	 -- 装备等级
	level =  118,
	 -- 攻击
	atk =  5153,
	 -- 生命
	hp =  51539,
	 -- 生命恢复
	hpRecover =  256,
	 -- 击杀回血
	killHpRecover =  2575,
	 -- 击杀回蓝
	killMpRecover =  240,
	 -- 连击回血
	comboRecover =  1158,
	 -- 暴击回血
	critRecover =  1158,
	 -- 格挡回血
	parryRecover =  1158,
	 -- 闪避回血
	dodgeRecover =  1158,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,280},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,560},
	 -- 重铸花费资源
	recastRes =  {{1,301,1120}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,560},{1,901,27}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[119] = {
	 -- 装备等级
	level =  119,
	 -- 攻击
	atk =  5205,
	 -- 生命
	hp =  52062,
	 -- 生命恢复
	hpRecover =  258,
	 -- 击杀回血
	killHpRecover =  2600,
	 -- 击杀回蓝
	killMpRecover =  240,
	 -- 连击回血
	comboRecover =  1169,
	 -- 暴击回血
	critRecover =  1169,
	 -- 格挡回血
	parryRecover =  1169,
	 -- 闪避回血
	dodgeRecover =  1169,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,280},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,12},
	 -- 合成花费资源
	composeRes =  {1,301,560},
	 -- 重铸花费资源
	recastRes =  {{1,301,1120}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,560},{1,901,27}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[120] = {
	 -- 装备等级
	level =  120,
	 -- 攻击
	atk =  5346,
	 -- 生命
	hp =  53460,
	 -- 生命恢复
	hpRecover =  267,
	 -- 击杀回血
	killHpRecover =  2670,
	 -- 击杀回蓝
	killMpRecover =  242,
	 -- 连击回血
	comboRecover =  1202,
	 -- 暴击回血
	critRecover =  1202,
	 -- 格挡回血
	parryRecover =  1202,
	 -- 闪避回血
	dodgeRecover =  1202,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,285},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,570},
	 -- 重铸花费资源
	recastRes =  {{1,301,1140}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,570},{1,901,28}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[121] = {
	 -- 装备等级
	level =  121,
	 -- 攻击
	atk =  5398,
	 -- 生命
	hp =  53983,
	 -- 生命恢复
	hpRecover =  269,
	 -- 击杀回血
	killHpRecover =  2697,
	 -- 击杀回蓝
	killMpRecover =  242,
	 -- 连击回血
	comboRecover =  1214,
	 -- 暴击回血
	critRecover =  1214,
	 -- 格挡回血
	parryRecover =  1214,
	 -- 闪避回血
	dodgeRecover =  1214,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,285},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,570},
	 -- 重铸花费资源
	recastRes =  {{1,301,1140}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,570},{1,901,28}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[122] = {
	 -- 装备等级
	level =  122,
	 -- 攻击
	atk =  5450,
	 -- 生命
	hp =  54506,
	 -- 生命恢复
	hpRecover =  271,
	 -- 击杀回血
	killHpRecover =  2724,
	 -- 击杀回蓝
	killMpRecover =  242,
	 -- 连击回血
	comboRecover =  1226,
	 -- 暴击回血
	critRecover =  1226,
	 -- 格挡回血
	parryRecover =  1226,
	 -- 闪避回血
	dodgeRecover =  1226,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,285},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,570},
	 -- 重铸花费资源
	recastRes =  {{1,301,1140}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,570},{1,901,28}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[123] = {
	 -- 装备等级
	level =  123,
	 -- 攻击
	atk =  5502,
	 -- 生命
	hp =  55029,
	 -- 生命恢复
	hpRecover =  273,
	 -- 击杀回血
	killHpRecover =  2751,
	 -- 击杀回蓝
	killMpRecover =  242,
	 -- 连击回血
	comboRecover =  1238,
	 -- 暴击回血
	critRecover =  1238,
	 -- 格挡回血
	parryRecover =  1238,
	 -- 闪避回血
	dodgeRecover =  1238,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,285},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,570},
	 -- 重铸花费资源
	recastRes =  {{1,301,1140}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,570},{1,901,28}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[124] = {
	 -- 装备等级
	level =  124,
	 -- 攻击
	atk =  5554,
	 -- 生命
	hp =  55552,
	 -- 生命恢复
	hpRecover =  275,
	 -- 击杀回血
	killHpRecover =  2778,
	 -- 击杀回蓝
	killMpRecover =  242,
	 -- 连击回血
	comboRecover =  1250,
	 -- 暴击回血
	critRecover =  1250,
	 -- 格挡回血
	parryRecover =  1250,
	 -- 闪避回血
	dodgeRecover =  1250,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,285},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,570},
	 -- 重铸花费资源
	recastRes =  {{1,301,1140}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,570},{1,901,28}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[125] = {
	 -- 装备等级
	level =  125,
	 -- 攻击
	atk =  5695,
	 -- 生命
	hp =  56950,
	 -- 生命恢复
	hpRecover =  285,
	 -- 击杀回血
	killHpRecover =  2850,
	 -- 击杀回蓝
	killMpRecover =  244,
	 -- 连击回血
	comboRecover =  1283,
	 -- 暴击回血
	critRecover =  1283,
	 -- 格挡回血
	parryRecover =  1283,
	 -- 闪避回血
	dodgeRecover =  1283,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,290},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,580},
	 -- 重铸花费资源
	recastRes =  {{1,301,1160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,580},{1,901,29}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[126] = {
	 -- 装备等级
	level =  126,
	 -- 攻击
	atk =  5747,
	 -- 生命
	hp =  57473,
	 -- 生命恢复
	hpRecover =  287,
	 -- 击杀回血
	killHpRecover =  2875,
	 -- 击杀回蓝
	killMpRecover =  244,
	 -- 连击回血
	comboRecover =  1294,
	 -- 暴击回血
	critRecover =  1294,
	 -- 格挡回血
	parryRecover =  1294,
	 -- 闪避回血
	dodgeRecover =  1294,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,290},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,580},
	 -- 重铸花费资源
	recastRes =  {{1,301,1160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,580},{1,901,29}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[127] = {
	 -- 装备等级
	level =  127,
	 -- 攻击
	atk =  5799,
	 -- 生命
	hp =  57996,
	 -- 生命恢复
	hpRecover =  289,
	 -- 击杀回血
	killHpRecover =  2900,
	 -- 击杀回蓝
	killMpRecover =  244,
	 -- 连击回血
	comboRecover =  1305,
	 -- 暴击回血
	critRecover =  1305,
	 -- 格挡回血
	parryRecover =  1305,
	 -- 闪避回血
	dodgeRecover =  1305,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,290},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,580},
	 -- 重铸花费资源
	recastRes =  {{1,301,1160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,580},{1,901,29}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[128] = {
	 -- 装备等级
	level =  128,
	 -- 攻击
	atk =  5851,
	 -- 生命
	hp =  58519,
	 -- 生命恢复
	hpRecover =  291,
	 -- 击杀回血
	killHpRecover =  2925,
	 -- 击杀回蓝
	killMpRecover =  244,
	 -- 连击回血
	comboRecover =  1316,
	 -- 暴击回血
	critRecover =  1316,
	 -- 格挡回血
	parryRecover =  1316,
	 -- 闪避回血
	dodgeRecover =  1316,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,290},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,580},
	 -- 重铸花费资源
	recastRes =  {{1,301,1160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,580},{1,901,29}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[129] = {
	 -- 装备等级
	level =  129,
	 -- 攻击
	atk =  5903,
	 -- 生命
	hp =  59042,
	 -- 生命恢复
	hpRecover =  293,
	 -- 击杀回血
	killHpRecover =  2950,
	 -- 击杀回蓝
	killMpRecover =  244,
	 -- 连击回血
	comboRecover =  1327,
	 -- 暴击回血
	critRecover =  1327,
	 -- 格挡回血
	parryRecover =  1327,
	 -- 闪避回血
	dodgeRecover =  1327,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,290},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,13},
	 -- 合成花费资源
	composeRes =  {1,301,580},
	 -- 重铸花费资源
	recastRes =  {{1,301,1160}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,580},{1,901,29}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[130] = {
	 -- 装备等级
	level =  130,
	 -- 攻击
	atk =  6044,
	 -- 生命
	hp =  60440,
	 -- 生命恢复
	hpRecover =  302,
	 -- 击杀回血
	killHpRecover =  3020,
	 -- 击杀回蓝
	killMpRecover =  246,
	 -- 连击回血
	comboRecover =  1359,
	 -- 暴击回血
	critRecover =  1359,
	 -- 格挡回血
	parryRecover =  1359,
	 -- 闪避回血
	dodgeRecover =  1359,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,295},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,590},
	 -- 重铸花费资源
	recastRes =  {{1,301,1180}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,590},{1,901,30}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[131] = {
	 -- 装备等级
	level =  131,
	 -- 攻击
	atk =  6096,
	 -- 生命
	hp =  60963,
	 -- 生命恢复
	hpRecover =  304,
	 -- 击杀回血
	killHpRecover =  3047,
	 -- 击杀回蓝
	killMpRecover =  246,
	 -- 连击回血
	comboRecover =  1371,
	 -- 暴击回血
	critRecover =  1371,
	 -- 格挡回血
	parryRecover =  1371,
	 -- 闪避回血
	dodgeRecover =  1371,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,295},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,590},
	 -- 重铸花费资源
	recastRes =  {{1,301,1180}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,590},{1,901,30}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[132] = {
	 -- 装备等级
	level =  132,
	 -- 攻击
	atk =  6148,
	 -- 生命
	hp =  61486,
	 -- 生命恢复
	hpRecover =  306,
	 -- 击杀回血
	killHpRecover =  3074,
	 -- 击杀回蓝
	killMpRecover =  246,
	 -- 连击回血
	comboRecover =  1383,
	 -- 暴击回血
	critRecover =  1383,
	 -- 格挡回血
	parryRecover =  1383,
	 -- 闪避回血
	dodgeRecover =  1383,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,295},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,590},
	 -- 重铸花费资源
	recastRes =  {{1,301,1180}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,590},{1,901,30}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[133] = {
	 -- 装备等级
	level =  133,
	 -- 攻击
	atk =  6200,
	 -- 生命
	hp =  62009,
	 -- 生命恢复
	hpRecover =  308,
	 -- 击杀回血
	killHpRecover =  3101,
	 -- 击杀回蓝
	killMpRecover =  246,
	 -- 连击回血
	comboRecover =  1395,
	 -- 暴击回血
	critRecover =  1395,
	 -- 格挡回血
	parryRecover =  1395,
	 -- 闪避回血
	dodgeRecover =  1395,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,295},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,590},
	 -- 重铸花费资源
	recastRes =  {{1,301,1180}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,590},{1,901,30}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[134] = {
	 -- 装备等级
	level =  134,
	 -- 攻击
	atk =  6252,
	 -- 生命
	hp =  62532,
	 -- 生命恢复
	hpRecover =  310,
	 -- 击杀回血
	killHpRecover =  3128,
	 -- 击杀回蓝
	killMpRecover =  246,
	 -- 连击回血
	comboRecover =  1407,
	 -- 暴击回血
	critRecover =  1407,
	 -- 格挡回血
	parryRecover =  1407,
	 -- 闪避回血
	dodgeRecover =  1407,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,295},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,590},
	 -- 重铸花费资源
	recastRes =  {{1,301,1180}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,590},{1,901,30}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[135] = {
	 -- 装备等级
	level =  135,
	 -- 攻击
	atk =  6393,
	 -- 生命
	hp =  63930,
	 -- 生命恢复
	hpRecover =  320,
	 -- 击杀回血
	killHpRecover =  3200,
	 -- 击杀回蓝
	killMpRecover =  248,
	 -- 连击回血
	comboRecover =  1440,
	 -- 暴击回血
	critRecover =  1440,
	 -- 格挡回血
	parryRecover =  1440,
	 -- 闪避回血
	dodgeRecover =  1440,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,300},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,600},
	 -- 重铸花费资源
	recastRes =  {{1,301,1200}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,600},{1,901,31}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[136] = {
	 -- 装备等级
	level =  136,
	 -- 攻击
	atk =  6445,
	 -- 生命
	hp =  64453,
	 -- 生命恢复
	hpRecover =  322,
	 -- 击杀回血
	killHpRecover =  3225,
	 -- 击杀回蓝
	killMpRecover =  248,
	 -- 连击回血
	comboRecover =  1451,
	 -- 暴击回血
	critRecover =  1451,
	 -- 格挡回血
	parryRecover =  1451,
	 -- 闪避回血
	dodgeRecover =  1451,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,300},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,600},
	 -- 重铸花费资源
	recastRes =  {{1,301,1200}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,600},{1,901,31}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[137] = {
	 -- 装备等级
	level =  137,
	 -- 攻击
	atk =  6497,
	 -- 生命
	hp =  64976,
	 -- 生命恢复
	hpRecover =  324,
	 -- 击杀回血
	killHpRecover =  3250,
	 -- 击杀回蓝
	killMpRecover =  248,
	 -- 连击回血
	comboRecover =  1462,
	 -- 暴击回血
	critRecover =  1462,
	 -- 格挡回血
	parryRecover =  1462,
	 -- 闪避回血
	dodgeRecover =  1462,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,300},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,600},
	 -- 重铸花费资源
	recastRes =  {{1,301,1200}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,600},{1,901,31}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[138] = {
	 -- 装备等级
	level =  138,
	 -- 攻击
	atk =  6549,
	 -- 生命
	hp =  65499,
	 -- 生命恢复
	hpRecover =  326,
	 -- 击杀回血
	killHpRecover =  3275,
	 -- 击杀回蓝
	killMpRecover =  248,
	 -- 连击回血
	comboRecover =  1473,
	 -- 暴击回血
	critRecover =  1473,
	 -- 格挡回血
	parryRecover =  1473,
	 -- 闪避回血
	dodgeRecover =  1473,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,300},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,600},
	 -- 重铸花费资源
	recastRes =  {{1,301,1200}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,600},{1,901,31}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[139] = {
	 -- 装备等级
	level =  139,
	 -- 攻击
	atk =  6601,
	 -- 生命
	hp =  66022,
	 -- 生命恢复
	hpRecover =  328,
	 -- 击杀回血
	killHpRecover =  3300,
	 -- 击杀回蓝
	killMpRecover =  248,
	 -- 连击回血
	comboRecover =  1484,
	 -- 暴击回血
	critRecover =  1484,
	 -- 格挡回血
	parryRecover =  1484,
	 -- 闪避回血
	dodgeRecover =  1484,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,300},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,14},
	 -- 合成花费资源
	composeRes =  {1,301,600},
	 -- 重铸花费资源
	recastRes =  {{1,301,1200}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,600},{1,901,31}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[140] = {
	 -- 装备等级
	level =  140,
	 -- 攻击
	atk =  6742,
	 -- 生命
	hp =  67420,
	 -- 生命恢复
	hpRecover =  337,
	 -- 击杀回血
	killHpRecover =  3370,
	 -- 击杀回蓝
	killMpRecover =  250,
	 -- 连击回血
	comboRecover =  1517,
	 -- 暴击回血
	critRecover =  1517,
	 -- 格挡回血
	parryRecover =  1517,
	 -- 闪避回血
	dodgeRecover =  1517,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,305},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,610},
	 -- 重铸花费资源
	recastRes =  {{1,301,1220}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,610},{1,901,32}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[141] = {
	 -- 装备等级
	level =  141,
	 -- 攻击
	atk =  6794,
	 -- 生命
	hp =  67943,
	 -- 生命恢复
	hpRecover =  339,
	 -- 击杀回血
	killHpRecover =  3397,
	 -- 击杀回蓝
	killMpRecover =  250,
	 -- 连击回血
	comboRecover =  1529,
	 -- 暴击回血
	critRecover =  1529,
	 -- 格挡回血
	parryRecover =  1529,
	 -- 闪避回血
	dodgeRecover =  1529,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,305},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,610},
	 -- 重铸花费资源
	recastRes =  {{1,301,1220}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,610},{1,901,32}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[142] = {
	 -- 装备等级
	level =  142,
	 -- 攻击
	atk =  6846,
	 -- 生命
	hp =  68466,
	 -- 生命恢复
	hpRecover =  341,
	 -- 击杀回血
	killHpRecover =  3424,
	 -- 击杀回蓝
	killMpRecover =  250,
	 -- 连击回血
	comboRecover =  1541,
	 -- 暴击回血
	critRecover =  1541,
	 -- 格挡回血
	parryRecover =  1541,
	 -- 闪避回血
	dodgeRecover =  1541,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,305},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,610},
	 -- 重铸花费资源
	recastRes =  {{1,301,1220}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,610},{1,901,32}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[143] = {
	 -- 装备等级
	level =  143,
	 -- 攻击
	atk =  6898,
	 -- 生命
	hp =  68989,
	 -- 生命恢复
	hpRecover =  343,
	 -- 击杀回血
	killHpRecover =  3451,
	 -- 击杀回蓝
	killMpRecover =  250,
	 -- 连击回血
	comboRecover =  1553,
	 -- 暴击回血
	critRecover =  1553,
	 -- 格挡回血
	parryRecover =  1553,
	 -- 闪避回血
	dodgeRecover =  1553,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,305},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,610},
	 -- 重铸花费资源
	recastRes =  {{1,301,1220}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,610},{1,901,32}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[144] = {
	 -- 装备等级
	level =  144,
	 -- 攻击
	atk =  6950,
	 -- 生命
	hp =  69512,
	 -- 生命恢复
	hpRecover =  345,
	 -- 击杀回血
	killHpRecover =  3478,
	 -- 击杀回蓝
	killMpRecover =  250,
	 -- 连击回血
	comboRecover =  1565,
	 -- 暴击回血
	critRecover =  1565,
	 -- 格挡回血
	parryRecover =  1565,
	 -- 闪避回血
	dodgeRecover =  1565,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,305},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,610},
	 -- 重铸花费资源
	recastRes =  {{1,301,1220}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,610},{1,901,32}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[145] = {
	 -- 装备等级
	level =  145,
	 -- 攻击
	atk =  7091,
	 -- 生命
	hp =  70910,
	 -- 生命恢复
	hpRecover =  355,
	 -- 击杀回血
	killHpRecover =  3550,
	 -- 击杀回蓝
	killMpRecover =  252,
	 -- 连击回血
	comboRecover =  1598,
	 -- 暴击回血
	critRecover =  1598,
	 -- 格挡回血
	parryRecover =  1598,
	 -- 闪避回血
	dodgeRecover =  1598,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,310},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,620},
	 -- 重铸花费资源
	recastRes =  {{1,301,1240}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,620},{1,901,33}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[146] = {
	 -- 装备等级
	level =  146,
	 -- 攻击
	atk =  7143,
	 -- 生命
	hp =  71433,
	 -- 生命恢复
	hpRecover =  357,
	 -- 击杀回血
	killHpRecover =  3575,
	 -- 击杀回蓝
	killMpRecover =  252,
	 -- 连击回血
	comboRecover =  1609,
	 -- 暴击回血
	critRecover =  1609,
	 -- 格挡回血
	parryRecover =  1609,
	 -- 闪避回血
	dodgeRecover =  1609,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,310},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,620},
	 -- 重铸花费资源
	recastRes =  {{1,301,1240}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,620},{1,901,33}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[147] = {
	 -- 装备等级
	level =  147,
	 -- 攻击
	atk =  7195,
	 -- 生命
	hp =  71956,
	 -- 生命恢复
	hpRecover =  359,
	 -- 击杀回血
	killHpRecover =  3600,
	 -- 击杀回蓝
	killMpRecover =  252,
	 -- 连击回血
	comboRecover =  1620,
	 -- 暴击回血
	critRecover =  1620,
	 -- 格挡回血
	parryRecover =  1620,
	 -- 闪避回血
	dodgeRecover =  1620,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,310},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,620},
	 -- 重铸花费资源
	recastRes =  {{1,301,1240}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,620},{1,901,33}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[148] = {
	 -- 装备等级
	level =  148,
	 -- 攻击
	atk =  7247,
	 -- 生命
	hp =  72479,
	 -- 生命恢复
	hpRecover =  361,
	 -- 击杀回血
	killHpRecover =  3625,
	 -- 击杀回蓝
	killMpRecover =  252,
	 -- 连击回血
	comboRecover =  1631,
	 -- 暴击回血
	critRecover =  1631,
	 -- 格挡回血
	parryRecover =  1631,
	 -- 闪避回血
	dodgeRecover =  1631,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,310},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,620},
	 -- 重铸花费资源
	recastRes =  {{1,301,1240}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,620},{1,901,33}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[149] = {
	 -- 装备等级
	level =  149,
	 -- 攻击
	atk =  7299,
	 -- 生命
	hp =  73002,
	 -- 生命恢复
	hpRecover =  363,
	 -- 击杀回血
	killHpRecover =  3650,
	 -- 击杀回蓝
	killMpRecover =  252,
	 -- 连击回血
	comboRecover =  1642,
	 -- 暴击回血
	critRecover =  1642,
	 -- 格挡回血
	parryRecover =  1642,
	 -- 闪避回血
	dodgeRecover =  1642,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,310},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,15},
	 -- 合成花费资源
	composeRes =  {1,301,620},
	 -- 重铸花费资源
	recastRes =  {{1,301,1240}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,620},{1,901,33}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[150] = {
	 -- 装备等级
	level =  150,
	 -- 攻击
	atk =  7440,
	 -- 生命
	hp =  74400,
	 -- 生命恢复
	hpRecover =  372,
	 -- 击杀回血
	killHpRecover =  3720,
	 -- 击杀回蓝
	killMpRecover =  254,
	 -- 连击回血
	comboRecover =  1674,
	 -- 暴击回血
	critRecover =  1674,
	 -- 格挡回血
	parryRecover =  1674,
	 -- 闪避回血
	dodgeRecover =  1674,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,315},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,630},
	 -- 重铸花费资源
	recastRes =  {{1,301,1260}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,630},{1,901,34}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[151] = {
	 -- 装备等级
	level =  151,
	 -- 攻击
	atk =  7492,
	 -- 生命
	hp =  74923,
	 -- 生命恢复
	hpRecover =  374,
	 -- 击杀回血
	killHpRecover =  3745,
	 -- 击杀回蓝
	killMpRecover =  254,
	 -- 连击回血
	comboRecover =  1685,
	 -- 暴击回血
	critRecover =  1685,
	 -- 格挡回血
	parryRecover =  1685,
	 -- 闪避回血
	dodgeRecover =  1685,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,315},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,630},
	 -- 重铸花费资源
	recastRes =  {{1,301,1260}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,630},{1,901,34}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[152] = {
	 -- 装备等级
	level =  152,
	 -- 攻击
	atk =  7544,
	 -- 生命
	hp =  75446,
	 -- 生命恢复
	hpRecover =  376,
	 -- 击杀回血
	killHpRecover =  3770,
	 -- 击杀回蓝
	killMpRecover =  254,
	 -- 连击回血
	comboRecover =  1696,
	 -- 暴击回血
	critRecover =  1696,
	 -- 格挡回血
	parryRecover =  1696,
	 -- 闪避回血
	dodgeRecover =  1696,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,315},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,630},
	 -- 重铸花费资源
	recastRes =  {{1,301,1260}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,630},{1,901,34}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[153] = {
	 -- 装备等级
	level =  153,
	 -- 攻击
	atk =  7596,
	 -- 生命
	hp =  75969,
	 -- 生命恢复
	hpRecover =  378,
	 -- 击杀回血
	killHpRecover =  3795,
	 -- 击杀回蓝
	killMpRecover =  254,
	 -- 连击回血
	comboRecover =  1707,
	 -- 暴击回血
	critRecover =  1707,
	 -- 格挡回血
	parryRecover =  1707,
	 -- 闪避回血
	dodgeRecover =  1707,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,315},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,630},
	 -- 重铸花费资源
	recastRes =  {{1,301,1260}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,630},{1,901,34}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[154] = {
	 -- 装备等级
	level =  154,
	 -- 攻击
	atk =  7648,
	 -- 生命
	hp =  76492,
	 -- 生命恢复
	hpRecover =  380,
	 -- 击杀回血
	killHpRecover =  3820,
	 -- 击杀回蓝
	killMpRecover =  254,
	 -- 连击回血
	comboRecover =  1718,
	 -- 暴击回血
	critRecover =  1718,
	 -- 格挡回血
	parryRecover =  1718,
	 -- 闪避回血
	dodgeRecover =  1718,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,315},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,630},
	 -- 重铸花费资源
	recastRes =  {{1,301,1260}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,630},{1,901,34}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[155] = {
	 -- 装备等级
	level =  155,
	 -- 攻击
	atk =  7789,
	 -- 生命
	hp =  77890,
	 -- 生命恢复
	hpRecover =  389,
	 -- 击杀回血
	killHpRecover =  3890,
	 -- 击杀回蓝
	killMpRecover =  256,
	 -- 连击回血
	comboRecover =  1751,
	 -- 暴击回血
	critRecover =  1751,
	 -- 格挡回血
	parryRecover =  1751,
	 -- 闪避回血
	dodgeRecover =  1751,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,320},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,640},
	 -- 重铸花费资源
	recastRes =  {{1,301,1280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,640},{1,901,35}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[156] = {
	 -- 装备等级
	level =  156,
	 -- 攻击
	atk =  7841,
	 -- 生命
	hp =  78413,
	 -- 生命恢复
	hpRecover =  391,
	 -- 击杀回血
	killHpRecover =  3917,
	 -- 击杀回蓝
	killMpRecover =  256,
	 -- 连击回血
	comboRecover =  1763,
	 -- 暴击回血
	critRecover =  1763,
	 -- 格挡回血
	parryRecover =  1763,
	 -- 闪避回血
	dodgeRecover =  1763,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,320},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,640},
	 -- 重铸花费资源
	recastRes =  {{1,301,1280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,640},{1,901,35}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[157] = {
	 -- 装备等级
	level =  157,
	 -- 攻击
	atk =  7893,
	 -- 生命
	hp =  78936,
	 -- 生命恢复
	hpRecover =  393,
	 -- 击杀回血
	killHpRecover =  3944,
	 -- 击杀回蓝
	killMpRecover =  256,
	 -- 连击回血
	comboRecover =  1775,
	 -- 暴击回血
	critRecover =  1775,
	 -- 格挡回血
	parryRecover =  1775,
	 -- 闪避回血
	dodgeRecover =  1775,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,320},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,640},
	 -- 重铸花费资源
	recastRes =  {{1,301,1280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,640},{1,901,35}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[158] = {
	 -- 装备等级
	level =  158,
	 -- 攻击
	atk =  7945,
	 -- 生命
	hp =  79459,
	 -- 生命恢复
	hpRecover =  395,
	 -- 击杀回血
	killHpRecover =  3971,
	 -- 击杀回蓝
	killMpRecover =  256,
	 -- 连击回血
	comboRecover =  1787,
	 -- 暴击回血
	critRecover =  1787,
	 -- 格挡回血
	parryRecover =  1787,
	 -- 闪避回血
	dodgeRecover =  1787,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,320},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,640},
	 -- 重铸花费资源
	recastRes =  {{1,301,1280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,640},{1,901,35}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[159] = {
	 -- 装备等级
	level =  159,
	 -- 攻击
	atk =  7997,
	 -- 生命
	hp =  79982,
	 -- 生命恢复
	hpRecover =  397,
	 -- 击杀回血
	killHpRecover =  3998,
	 -- 击杀回蓝
	killMpRecover =  256,
	 -- 连击回血
	comboRecover =  1799,
	 -- 暴击回血
	critRecover =  1799,
	 -- 格挡回血
	parryRecover =  1799,
	 -- 闪避回血
	dodgeRecover =  1799,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,320},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,16},
	 -- 合成花费资源
	composeRes =  {1,301,640},
	 -- 重铸花费资源
	recastRes =  {{1,301,1280}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,640},{1,901,35}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[160] = {
	 -- 装备等级
	level =  160,
	 -- 攻击
	atk =  8138,
	 -- 生命
	hp =  81380,
	 -- 生命恢复
	hpRecover =  407,
	 -- 击杀回血
	killHpRecover =  4070,
	 -- 击杀回蓝
	killMpRecover =  258,
	 -- 连击回血
	comboRecover =  1832,
	 -- 暴击回血
	critRecover =  1832,
	 -- 格挡回血
	parryRecover =  1832,
	 -- 闪避回血
	dodgeRecover =  1832,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,325},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,650},
	 -- 重铸花费资源
	recastRes =  {{1,301,1300}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,650},{1,901,36}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[161] = {
	 -- 装备等级
	level =  161,
	 -- 攻击
	atk =  8190,
	 -- 生命
	hp =  81903,
	 -- 生命恢复
	hpRecover =  409,
	 -- 击杀回血
	killHpRecover =  4095,
	 -- 击杀回蓝
	killMpRecover =  258,
	 -- 连击回血
	comboRecover =  1843,
	 -- 暴击回血
	critRecover =  1843,
	 -- 格挡回血
	parryRecover =  1843,
	 -- 闪避回血
	dodgeRecover =  1843,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,325},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,650},
	 -- 重铸花费资源
	recastRes =  {{1,301,1300}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,650},{1,901,36}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[162] = {
	 -- 装备等级
	level =  162,
	 -- 攻击
	atk =  8242,
	 -- 生命
	hp =  82426,
	 -- 生命恢复
	hpRecover =  411,
	 -- 击杀回血
	killHpRecover =  4120,
	 -- 击杀回蓝
	killMpRecover =  258,
	 -- 连击回血
	comboRecover =  1854,
	 -- 暴击回血
	critRecover =  1854,
	 -- 格挡回血
	parryRecover =  1854,
	 -- 闪避回血
	dodgeRecover =  1854,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,325},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,650},
	 -- 重铸花费资源
	recastRes =  {{1,301,1300}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,650},{1,901,36}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[163] = {
	 -- 装备等级
	level =  163,
	 -- 攻击
	atk =  8294,
	 -- 生命
	hp =  82949,
	 -- 生命恢复
	hpRecover =  413,
	 -- 击杀回血
	killHpRecover =  4145,
	 -- 击杀回蓝
	killMpRecover =  258,
	 -- 连击回血
	comboRecover =  1865,
	 -- 暴击回血
	critRecover =  1865,
	 -- 格挡回血
	parryRecover =  1865,
	 -- 闪避回血
	dodgeRecover =  1865,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,325},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,650},
	 -- 重铸花费资源
	recastRes =  {{1,301,1300}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,650},{1,901,36}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[164] = {
	 -- 装备等级
	level =  164,
	 -- 攻击
	atk =  8346,
	 -- 生命
	hp =  83472,
	 -- 生命恢复
	hpRecover =  415,
	 -- 击杀回血
	killHpRecover =  4170,
	 -- 击杀回蓝
	killMpRecover =  258,
	 -- 连击回血
	comboRecover =  1876,
	 -- 暴击回血
	critRecover =  1876,
	 -- 格挡回血
	parryRecover =  1876,
	 -- 闪避回血
	dodgeRecover =  1876,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,325},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,650},
	 -- 重铸花费资源
	recastRes =  {{1,301,1300}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,650},{1,901,36}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[165] = {
	 -- 装备等级
	level =  165,
	 -- 攻击
	atk =  8487,
	 -- 生命
	hp =  84870,
	 -- 生命恢复
	hpRecover =  424,
	 -- 击杀回血
	killHpRecover =  4240,
	 -- 击杀回蓝
	killMpRecover =  260,
	 -- 连击回血
	comboRecover =  1908,
	 -- 暴击回血
	critRecover =  1908,
	 -- 格挡回血
	parryRecover =  1908,
	 -- 闪避回血
	dodgeRecover =  1908,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,330},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,660},
	 -- 重铸花费资源
	recastRes =  {{1,301,1320}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,660},{1,901,37}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[166] = {
	 -- 装备等级
	level =  166,
	 -- 攻击
	atk =  8539,
	 -- 生命
	hp =  85393,
	 -- 生命恢复
	hpRecover =  426,
	 -- 击杀回血
	killHpRecover =  4267,
	 -- 击杀回蓝
	killMpRecover =  260,
	 -- 连击回血
	comboRecover =  1920,
	 -- 暴击回血
	critRecover =  1920,
	 -- 格挡回血
	parryRecover =  1920,
	 -- 闪避回血
	dodgeRecover =  1920,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,330},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,660},
	 -- 重铸花费资源
	recastRes =  {{1,301,1320}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,660},{1,901,37}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[167] = {
	 -- 装备等级
	level =  167,
	 -- 攻击
	atk =  8591,
	 -- 生命
	hp =  85916,
	 -- 生命恢复
	hpRecover =  428,
	 -- 击杀回血
	killHpRecover =  4294,
	 -- 击杀回蓝
	killMpRecover =  260,
	 -- 连击回血
	comboRecover =  1932,
	 -- 暴击回血
	critRecover =  1932,
	 -- 格挡回血
	parryRecover =  1932,
	 -- 闪避回血
	dodgeRecover =  1932,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,330},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,660},
	 -- 重铸花费资源
	recastRes =  {{1,301,1320}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,660},{1,901,37}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[168] = {
	 -- 装备等级
	level =  168,
	 -- 攻击
	atk =  8643,
	 -- 生命
	hp =  86439,
	 -- 生命恢复
	hpRecover =  430,
	 -- 击杀回血
	killHpRecover =  4321,
	 -- 击杀回蓝
	killMpRecover =  260,
	 -- 连击回血
	comboRecover =  1944,
	 -- 暴击回血
	critRecover =  1944,
	 -- 格挡回血
	parryRecover =  1944,
	 -- 闪避回血
	dodgeRecover =  1944,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,330},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,660},
	 -- 重铸花费资源
	recastRes =  {{1,301,1320}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,660},{1,901,37}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[169] = {
	 -- 装备等级
	level =  169,
	 -- 攻击
	atk =  8695,
	 -- 生命
	hp =  86962,
	 -- 生命恢复
	hpRecover =  432,
	 -- 击杀回血
	killHpRecover =  4348,
	 -- 击杀回蓝
	killMpRecover =  260,
	 -- 连击回血
	comboRecover =  1956,
	 -- 暴击回血
	critRecover =  1956,
	 -- 格挡回血
	parryRecover =  1956,
	 -- 闪避回血
	dodgeRecover =  1956,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,330},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,17},
	 -- 合成花费资源
	composeRes =  {1,301,660},
	 -- 重铸花费资源
	recastRes =  {{1,301,1320}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,660},{1,901,37}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[170] = {
	 -- 装备等级
	level =  170,
	 -- 攻击
	atk =  8836,
	 -- 生命
	hp =  88360,
	 -- 生命恢复
	hpRecover =  442,
	 -- 击杀回血
	killHpRecover =  4420,
	 -- 击杀回蓝
	killMpRecover =  262,
	 -- 连击回血
	comboRecover =  1989,
	 -- 暴击回血
	critRecover =  1989,
	 -- 格挡回血
	parryRecover =  1989,
	 -- 闪避回血
	dodgeRecover =  1989,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,335},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,670},
	 -- 重铸花费资源
	recastRes =  {{1,301,1340}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,670},{1,901,38}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[171] = {
	 -- 装备等级
	level =  171,
	 -- 攻击
	atk =  8888,
	 -- 生命
	hp =  88883,
	 -- 生命恢复
	hpRecover =  444,
	 -- 击杀回血
	killHpRecover =  4445,
	 -- 击杀回蓝
	killMpRecover =  262,
	 -- 连击回血
	comboRecover =  2000,
	 -- 暴击回血
	critRecover =  2000,
	 -- 格挡回血
	parryRecover =  2000,
	 -- 闪避回血
	dodgeRecover =  2000,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,335},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,670},
	 -- 重铸花费资源
	recastRes =  {{1,301,1340}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,670},{1,901,38}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[172] = {
	 -- 装备等级
	level =  172,
	 -- 攻击
	atk =  8940,
	 -- 生命
	hp =  89406,
	 -- 生命恢复
	hpRecover =  446,
	 -- 击杀回血
	killHpRecover =  4470,
	 -- 击杀回蓝
	killMpRecover =  262,
	 -- 连击回血
	comboRecover =  2011,
	 -- 暴击回血
	critRecover =  2011,
	 -- 格挡回血
	parryRecover =  2011,
	 -- 闪避回血
	dodgeRecover =  2011,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,335},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,670},
	 -- 重铸花费资源
	recastRes =  {{1,301,1340}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,670},{1,901,38}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[173] = {
	 -- 装备等级
	level =  173,
	 -- 攻击
	atk =  8992,
	 -- 生命
	hp =  89929,
	 -- 生命恢复
	hpRecover =  448,
	 -- 击杀回血
	killHpRecover =  4495,
	 -- 击杀回蓝
	killMpRecover =  262,
	 -- 连击回血
	comboRecover =  2022,
	 -- 暴击回血
	critRecover =  2022,
	 -- 格挡回血
	parryRecover =  2022,
	 -- 闪避回血
	dodgeRecover =  2022,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,335},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,670},
	 -- 重铸花费资源
	recastRes =  {{1,301,1340}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,670},{1,901,38}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[174] = {
	 -- 装备等级
	level =  174,
	 -- 攻击
	atk =  9044,
	 -- 生命
	hp =  90452,
	 -- 生命恢复
	hpRecover =  450,
	 -- 击杀回血
	killHpRecover =  4520,
	 -- 击杀回蓝
	killMpRecover =  262,
	 -- 连击回血
	comboRecover =  2033,
	 -- 暴击回血
	critRecover =  2033,
	 -- 格挡回血
	parryRecover =  2033,
	 -- 闪避回血
	dodgeRecover =  2033,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,335},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,670},
	 -- 重铸花费资源
	recastRes =  {{1,301,1340}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,670},{1,901,38}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[175] = {
	 -- 装备等级
	level =  175,
	 -- 攻击
	atk =  9185,
	 -- 生命
	hp =  91850,
	 -- 生命恢复
	hpRecover =  459,
	 -- 击杀回血
	killHpRecover =  4590,
	 -- 击杀回蓝
	killMpRecover =  264,
	 -- 连击回血
	comboRecover =  2066,
	 -- 暴击回血
	critRecover =  2066,
	 -- 格挡回血
	parryRecover =  2066,
	 -- 闪避回血
	dodgeRecover =  2066,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,340},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,680},
	 -- 重铸花费资源
	recastRes =  {{1,301,1360}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,680},{1,901,45}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[176] = {
	 -- 装备等级
	level =  176,
	 -- 攻击
	atk =  9237,
	 -- 生命
	hp =  92373,
	 -- 生命恢复
	hpRecover =  461,
	 -- 击杀回血
	killHpRecover =  4617,
	 -- 击杀回蓝
	killMpRecover =  264,
	 -- 连击回血
	comboRecover =  2078,
	 -- 暴击回血
	critRecover =  2078,
	 -- 格挡回血
	parryRecover =  2078,
	 -- 闪避回血
	dodgeRecover =  2078,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,340},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,680},
	 -- 重铸花费资源
	recastRes =  {{1,301,1360}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,680},{1,901,45}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[177] = {
	 -- 装备等级
	level =  177,
	 -- 攻击
	atk =  9289,
	 -- 生命
	hp =  92896,
	 -- 生命恢复
	hpRecover =  463,
	 -- 击杀回血
	killHpRecover =  4644,
	 -- 击杀回蓝
	killMpRecover =  264,
	 -- 连击回血
	comboRecover =  2090,
	 -- 暴击回血
	critRecover =  2090,
	 -- 格挡回血
	parryRecover =  2090,
	 -- 闪避回血
	dodgeRecover =  2090,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,340},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,680},
	 -- 重铸花费资源
	recastRes =  {{1,301,1360}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,680},{1,901,45}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[178] = {
	 -- 装备等级
	level =  178,
	 -- 攻击
	atk =  9341,
	 -- 生命
	hp =  93419,
	 -- 生命恢复
	hpRecover =  465,
	 -- 击杀回血
	killHpRecover =  4671,
	 -- 击杀回蓝
	killMpRecover =  264,
	 -- 连击回血
	comboRecover =  2102,
	 -- 暴击回血
	critRecover =  2102,
	 -- 格挡回血
	parryRecover =  2102,
	 -- 闪避回血
	dodgeRecover =  2102,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,340},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,680},
	 -- 重铸花费资源
	recastRes =  {{1,301,1360}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,680},{1,901,45}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[179] = {
	 -- 装备等级
	level =  179,
	 -- 攻击
	atk =  9393,
	 -- 生命
	hp =  93942,
	 -- 生命恢复
	hpRecover =  467,
	 -- 击杀回血
	killHpRecover =  4698,
	 -- 击杀回蓝
	killMpRecover =  264,
	 -- 连击回血
	comboRecover =  2114,
	 -- 暴击回血
	critRecover =  2114,
	 -- 格挡回血
	parryRecover =  2114,
	 -- 闪避回血
	dodgeRecover =  2114,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,340},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,18},
	 -- 合成花费资源
	composeRes =  {1,301,680},
	 -- 重铸花费资源
	recastRes =  {{1,301,1360}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,680},{1,901,45}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[180] = {
	 -- 装备等级
	level =  180,
	 -- 攻击
	atk =  9534,
	 -- 生命
	hp =  95340,
	 -- 生命恢复
	hpRecover =  477,
	 -- 击杀回血
	killHpRecover =  4770,
	 -- 击杀回蓝
	killMpRecover =  266,
	 -- 连击回血
	comboRecover =  2147,
	 -- 暴击回血
	critRecover =  2147,
	 -- 格挡回血
	parryRecover =  2147,
	 -- 闪避回血
	dodgeRecover =  2147,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,345},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,690},
	 -- 重铸花费资源
	recastRes =  {{1,301,1380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,690},{1,901,50}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[181] = {
	 -- 装备等级
	level =  181,
	 -- 攻击
	atk =  9586,
	 -- 生命
	hp =  95863,
	 -- 生命恢复
	hpRecover =  479,
	 -- 击杀回血
	killHpRecover =  4795,
	 -- 击杀回蓝
	killMpRecover =  266,
	 -- 连击回血
	comboRecover =  2158,
	 -- 暴击回血
	critRecover =  2158,
	 -- 格挡回血
	parryRecover =  2158,
	 -- 闪避回血
	dodgeRecover =  2158,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,345},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,690},
	 -- 重铸花费资源
	recastRes =  {{1,301,1380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,690},{1,901,50}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[182] = {
	 -- 装备等级
	level =  182,
	 -- 攻击
	atk =  9638,
	 -- 生命
	hp =  96386,
	 -- 生命恢复
	hpRecover =  481,
	 -- 击杀回血
	killHpRecover =  4820,
	 -- 击杀回蓝
	killMpRecover =  266,
	 -- 连击回血
	comboRecover =  2169,
	 -- 暴击回血
	critRecover =  2169,
	 -- 格挡回血
	parryRecover =  2169,
	 -- 闪避回血
	dodgeRecover =  2169,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,345},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,690},
	 -- 重铸花费资源
	recastRes =  {{1,301,1380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,690},{1,901,50}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[183] = {
	 -- 装备等级
	level =  183,
	 -- 攻击
	atk =  9690,
	 -- 生命
	hp =  96909,
	 -- 生命恢复
	hpRecover =  483,
	 -- 击杀回血
	killHpRecover =  4845,
	 -- 击杀回蓝
	killMpRecover =  266,
	 -- 连击回血
	comboRecover =  2180,
	 -- 暴击回血
	critRecover =  2180,
	 -- 格挡回血
	parryRecover =  2180,
	 -- 闪避回血
	dodgeRecover =  2180,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,345},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,690},
	 -- 重铸花费资源
	recastRes =  {{1,301,1380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,690},{1,901,50}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[184] = {
	 -- 装备等级
	level =  184,
	 -- 攻击
	atk =  9742,
	 -- 生命
	hp =  97432,
	 -- 生命恢复
	hpRecover =  485,
	 -- 击杀回血
	killHpRecover =  4870,
	 -- 击杀回蓝
	killMpRecover =  266,
	 -- 连击回血
	comboRecover =  2191,
	 -- 暴击回血
	critRecover =  2191,
	 -- 格挡回血
	parryRecover =  2191,
	 -- 闪避回血
	dodgeRecover =  2191,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,345},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,690},
	 -- 重铸花费资源
	recastRes =  {{1,301,1380}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,690},{1,901,50}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[185] = {
	 -- 装备等级
	level =  185,
	 -- 攻击
	atk =  9883,
	 -- 生命
	hp =  98830,
	 -- 生命恢复
	hpRecover =  494,
	 -- 击杀回血
	killHpRecover =  4940,
	 -- 击杀回蓝
	killMpRecover =  268,
	 -- 连击回血
	comboRecover =  2223,
	 -- 暴击回血
	critRecover =  2223,
	 -- 格挡回血
	parryRecover =  2223,
	 -- 闪避回血
	dodgeRecover =  2223,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,350},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,700},
	 -- 重铸花费资源
	recastRes =  {{1,301,1400}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,700},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[186] = {
	 -- 装备等级
	level =  186,
	 -- 攻击
	atk =  9935,
	 -- 生命
	hp =  99353,
	 -- 生命恢复
	hpRecover =  496,
	 -- 击杀回血
	killHpRecover =  4967,
	 -- 击杀回蓝
	killMpRecover =  268,
	 -- 连击回血
	comboRecover =  2235,
	 -- 暴击回血
	critRecover =  2235,
	 -- 格挡回血
	parryRecover =  2235,
	 -- 闪避回血
	dodgeRecover =  2235,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,350},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,700},
	 -- 重铸花费资源
	recastRes =  {{1,301,1400}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,700},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[187] = {
	 -- 装备等级
	level =  187,
	 -- 攻击
	atk =  9987,
	 -- 生命
	hp =  99876,
	 -- 生命恢复
	hpRecover =  498,
	 -- 击杀回血
	killHpRecover =  4994,
	 -- 击杀回蓝
	killMpRecover =  268,
	 -- 连击回血
	comboRecover =  2247,
	 -- 暴击回血
	critRecover =  2247,
	 -- 格挡回血
	parryRecover =  2247,
	 -- 闪避回血
	dodgeRecover =  2247,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,350},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,700},
	 -- 重铸花费资源
	recastRes =  {{1,301,1400}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,700},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[188] = {
	 -- 装备等级
	level =  188,
	 -- 攻击
	atk =  10039,
	 -- 生命
	hp =  100399,
	 -- 生命恢复
	hpRecover =  500,
	 -- 击杀回血
	killHpRecover =  5021,
	 -- 击杀回蓝
	killMpRecover =  268,
	 -- 连击回血
	comboRecover =  2259,
	 -- 暴击回血
	critRecover =  2259,
	 -- 格挡回血
	parryRecover =  2259,
	 -- 闪避回血
	dodgeRecover =  2259,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,350},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,700},
	 -- 重铸花费资源
	recastRes =  {{1,301,1400}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,700},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[189] = {
	 -- 装备等级
	level =  189,
	 -- 攻击
	atk =  10091,
	 -- 生命
	hp =  100922,
	 -- 生命恢复
	hpRecover =  502,
	 -- 击杀回血
	killHpRecover =  5048,
	 -- 击杀回蓝
	killMpRecover =  268,
	 -- 连击回血
	comboRecover =  2271,
	 -- 暴击回血
	critRecover =  2271,
	 -- 格挡回血
	parryRecover =  2271,
	 -- 闪避回血
	dodgeRecover =  2271,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,350},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,19},
	 -- 合成花费资源
	composeRes =  {1,301,700},
	 -- 重铸花费资源
	recastRes =  {{1,301,1400}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,700},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[190] = {
	 -- 装备等级
	level =  190,
	 -- 攻击
	atk =  10232,
	 -- 生命
	hp =  102320,
	 -- 生命恢复
	hpRecover =  512,
	 -- 击杀回血
	killHpRecover =  5120,
	 -- 击杀回蓝
	killMpRecover =  270,
	 -- 连击回血
	comboRecover =  2304,
	 -- 暴击回血
	critRecover =  2304,
	 -- 格挡回血
	parryRecover =  2304,
	 -- 闪避回血
	dodgeRecover =  2304,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,355},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,710},
	 -- 重铸花费资源
	recastRes =  {{1,301,1420}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,710},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[191] = {
	 -- 装备等级
	level =  191,
	 -- 攻击
	atk =  10284,
	 -- 生命
	hp =  102843,
	 -- 生命恢复
	hpRecover =  514,
	 -- 击杀回血
	killHpRecover =  5145,
	 -- 击杀回蓝
	killMpRecover =  270,
	 -- 连击回血
	comboRecover =  2315,
	 -- 暴击回血
	critRecover =  2315,
	 -- 格挡回血
	parryRecover =  2315,
	 -- 闪避回血
	dodgeRecover =  2315,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,355},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,710},
	 -- 重铸花费资源
	recastRes =  {{1,301,1420}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,710},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[192] = {
	 -- 装备等级
	level =  192,
	 -- 攻击
	atk =  10336,
	 -- 生命
	hp =  103366,
	 -- 生命恢复
	hpRecover =  516,
	 -- 击杀回血
	killHpRecover =  5170,
	 -- 击杀回蓝
	killMpRecover =  270,
	 -- 连击回血
	comboRecover =  2326,
	 -- 暴击回血
	critRecover =  2326,
	 -- 格挡回血
	parryRecover =  2326,
	 -- 闪避回血
	dodgeRecover =  2326,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,355},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,710},
	 -- 重铸花费资源
	recastRes =  {{1,301,1420}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,710},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[193] = {
	 -- 装备等级
	level =  193,
	 -- 攻击
	atk =  10388,
	 -- 生命
	hp =  103889,
	 -- 生命恢复
	hpRecover =  518,
	 -- 击杀回血
	killHpRecover =  5195,
	 -- 击杀回蓝
	killMpRecover =  270,
	 -- 连击回血
	comboRecover =  2337,
	 -- 暴击回血
	critRecover =  2337,
	 -- 格挡回血
	parryRecover =  2337,
	 -- 闪避回血
	dodgeRecover =  2337,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,355},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,710},
	 -- 重铸花费资源
	recastRes =  {{1,301,1420}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,710},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[194] = {
	 -- 装备等级
	level =  194,
	 -- 攻击
	atk =  10440,
	 -- 生命
	hp =  104412,
	 -- 生命恢复
	hpRecover =  520,
	 -- 击杀回血
	killHpRecover =  5220,
	 -- 击杀回蓝
	killMpRecover =  270,
	 -- 连击回血
	comboRecover =  2348,
	 -- 暴击回血
	critRecover =  2348,
	 -- 格挡回血
	parryRecover =  2348,
	 -- 闪避回血
	dodgeRecover =  2348,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,355},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,710},
	 -- 重铸花费资源
	recastRes =  {{1,301,1420}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,710},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[195] = {
	 -- 装备等级
	level =  195,
	 -- 攻击
	atk =  10581,
	 -- 生命
	hp =  105810,
	 -- 生命恢复
	hpRecover =  529,
	 -- 击杀回血
	killHpRecover =  5290,
	 -- 击杀回蓝
	killMpRecover =  272,
	 -- 连击回血
	comboRecover =  2381,
	 -- 暴击回血
	critRecover =  2381,
	 -- 格挡回血
	parryRecover =  2381,
	 -- 闪避回血
	dodgeRecover =  2381,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,360},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,720},
	 -- 重铸花费资源
	recastRes =  {{1,301,1440}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,720},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[196] = {
	 -- 装备等级
	level =  196,
	 -- 攻击
	atk =  10633,
	 -- 生命
	hp =  106333,
	 -- 生命恢复
	hpRecover =  531,
	 -- 击杀回血
	killHpRecover =  5317,
	 -- 击杀回蓝
	killMpRecover =  272,
	 -- 连击回血
	comboRecover =  2393,
	 -- 暴击回血
	critRecover =  2393,
	 -- 格挡回血
	parryRecover =  2393,
	 -- 闪避回血
	dodgeRecover =  2393,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,360},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,720},
	 -- 重铸花费资源
	recastRes =  {{1,301,1440}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,720},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[197] = {
	 -- 装备等级
	level =  197,
	 -- 攻击
	atk =  10685,
	 -- 生命
	hp =  106856,
	 -- 生命恢复
	hpRecover =  533,
	 -- 击杀回血
	killHpRecover =  5344,
	 -- 击杀回蓝
	killMpRecover =  272,
	 -- 连击回血
	comboRecover =  2405,
	 -- 暴击回血
	critRecover =  2405,
	 -- 格挡回血
	parryRecover =  2405,
	 -- 闪避回血
	dodgeRecover =  2405,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,360},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,720},
	 -- 重铸花费资源
	recastRes =  {{1,301,1440}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,720},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[198] = {
	 -- 装备等级
	level =  198,
	 -- 攻击
	atk =  10737,
	 -- 生命
	hp =  107379,
	 -- 生命恢复
	hpRecover =  535,
	 -- 击杀回血
	killHpRecover =  5371,
	 -- 击杀回蓝
	killMpRecover =  272,
	 -- 连击回血
	comboRecover =  2417,
	 -- 暴击回血
	critRecover =  2417,
	 -- 格挡回血
	parryRecover =  2417,
	 -- 闪避回血
	dodgeRecover =  2417,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,360},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,720},
	 -- 重铸花费资源
	recastRes =  {{1,301,1440}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,720},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[199] = {
	 -- 装备等级
	level =  199,
	 -- 攻击
	atk =  10789,
	 -- 生命
	hp =  107902,
	 -- 生命恢复
	hpRecover =  537,
	 -- 击杀回血
	killHpRecover =  5398,
	 -- 击杀回蓝
	killMpRecover =  272,
	 -- 连击回血
	comboRecover =  2429,
	 -- 暴击回血
	critRecover =  2429,
	 -- 格挡回血
	parryRecover =  2429,
	 -- 闪避回血
	dodgeRecover =  2429,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,360},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,20},
	 -- 合成花费资源
	composeRes =  {1,301,720},
	 -- 重铸花费资源
	recastRes =  {{1,301,1440}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,720},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

gEquipmentLevel[200] = {
	 -- 装备等级
	level =  200,
	 -- 攻击
	atk =  10930,
	 -- 生命
	hp =  109300,
	 -- 生命恢复
	hpRecover =  547,
	 -- 击杀回血
	killHpRecover =  5470,
	 -- 击杀回蓝
	killMpRecover =  274,
	 -- 连击回血
	comboRecover =  2462,
	 -- 暴击回血
	critRecover =  2462,
	 -- 格挡回血
	parryRecover =  2462,
	 -- 闪避回血
	dodgeRecover =  2462,
	 -- 次要属性成长
	minorAttributeRate =  1.2,
	 -- 属性浮动范围
	attributeRate =  {1,1.05,1.1,1.15,1.2},
	 -- 分解获得资源
	splitRes =  {1,301,365},
	 -- 分解获得高级资源
	splitHighRes =  {1,302,21},
	 -- 合成花费资源
	composeRes =  {1,301,730},
	 -- 重铸花费资源
	recastRes =  {{1,301,1460}},
	 -- 强化花费资源
	enhanceRes =  {{1,301,730},{1,901,55}},
	 -- 重置花费钻石
	resetRes =  {1,401,85}
};

return gEquipmentLevel
