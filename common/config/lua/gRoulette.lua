
-- gRoulette.xlsx 转盘表
local gRoulette = {};

-- 数量
gRoulette.count = 64;

-- key数组
gRoulette.keys = {101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,316,401,402,403,404,405,406,407,408,409,410,411,412,413,414,415,416};




gRoulette[101] = {
	 -- 编号
	key =  101,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,401,30},
	 -- 次数
	count =  8,
	 -- 位置
	position =  1,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[102] = {
	 -- 编号
	key =  102,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,501,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  4,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[103] = {
	 -- 编号
	key =  103,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,601,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  10,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[104] = {
	 -- 编号
	key =  104,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,901,6},
	 -- 次数
	count =  8,
	 -- 位置
	position =  8,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[105] = {
	 -- 编号
	key =  105,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,1101,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  16,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[106] = {
	 -- 编号
	key =  106,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,1801,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  13,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[107] = {
	 -- 编号
	key =  107,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,1901,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  3,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[108] = {
	 -- 编号
	key =  108,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {1,2001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  14,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[109] = {
	 -- 编号
	key =  109,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {2,1001,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  11,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[110] = {
	 -- 编号
	key =  110,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {2,3005,1},
	 -- 次数
	count =  5,
	 -- 位置
	position =  9,
	 -- 品质底板
	quality =  5,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[111] = {
	 -- 编号
	key =  111,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {2,4001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  6,
	 -- 品质底板
	quality =  1,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[112] = {
	 -- 编号
	key =  112,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {2,3006,1},
	 -- 次数
	count =  3,
	 -- 位置
	position =  5,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  40,
	 -- 暴击
	crit =  0
};

gRoulette[113] = {
	 -- 编号
	key =  113,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {2,4005,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  12,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  50,
	 -- 权重
	weight =  30,
	 -- 暴击
	crit =  0
};

gRoulette[114] = {
	 -- 编号
	key =  114,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {5,20405,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  2,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  1,
	 -- 前置次数
	preCount =  70,
	 -- 权重
	weight =  20,
	 -- 暴击
	crit =  0
};

gRoulette[115] = {
	 -- 编号
	key =  115,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  5,
	 -- 位置
	position =  7,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  70,
	 -- 暴击
	crit =  2
};

gRoulette[116] = {
	 -- 编号
	key =  116,
	 -- 期数
	phase =  1,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  2,
	 -- 位置
	position =  15,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  50,
	 -- 暴击
	crit =  5
};

gRoulette[201] = {
	 -- 编号
	key =  201,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,401,30},
	 -- 次数
	count =  8,
	 -- 位置
	position =  1,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[202] = {
	 -- 编号
	key =  202,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,501,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  4,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[203] = {
	 -- 编号
	key =  203,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,601,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  10,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[204] = {
	 -- 编号
	key =  204,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,901,6},
	 -- 次数
	count =  8,
	 -- 位置
	position =  8,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[205] = {
	 -- 编号
	key =  205,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,1101,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  16,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[206] = {
	 -- 编号
	key =  206,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,1801,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  13,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[207] = {
	 -- 编号
	key =  207,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,1901,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  3,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[208] = {
	 -- 编号
	key =  208,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {1,2001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  14,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[209] = {
	 -- 编号
	key =  209,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {2,1001,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  11,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[210] = {
	 -- 编号
	key =  210,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {2,3005,1},
	 -- 次数
	count =  5,
	 -- 位置
	position =  9,
	 -- 品质底板
	quality =  5,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[211] = {
	 -- 编号
	key =  211,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {2,4001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  6,
	 -- 品质底板
	quality =  1,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[212] = {
	 -- 编号
	key =  212,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {2,3006,1},
	 -- 次数
	count =  3,
	 -- 位置
	position =  5,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  40,
	 -- 暴击
	crit =  0
};

gRoulette[213] = {
	 -- 编号
	key =  213,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {2,4005,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  12,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  50,
	 -- 权重
	weight =  30,
	 -- 暴击
	crit =  0
};

gRoulette[214] = {
	 -- 编号
	key =  214,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {5,10205,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  2,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  1,
	 -- 前置次数
	preCount =  70,
	 -- 权重
	weight =  20,
	 -- 暴击
	crit =  0
};

gRoulette[215] = {
	 -- 编号
	key =  215,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  5,
	 -- 位置
	position =  7,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  70,
	 -- 暴击
	crit =  2
};

gRoulette[216] = {
	 -- 编号
	key =  216,
	 -- 期数
	phase =  2,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  2,
	 -- 位置
	position =  15,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  50,
	 -- 暴击
	crit =  5
};

gRoulette[301] = {
	 -- 编号
	key =  301,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,401,30},
	 -- 次数
	count =  8,
	 -- 位置
	position =  1,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[302] = {
	 -- 编号
	key =  302,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,501,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  4,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[303] = {
	 -- 编号
	key =  303,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,601,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  10,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[304] = {
	 -- 编号
	key =  304,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,901,6},
	 -- 次数
	count =  8,
	 -- 位置
	position =  8,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[305] = {
	 -- 编号
	key =  305,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,1101,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  16,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[306] = {
	 -- 编号
	key =  306,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,1801,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  13,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[307] = {
	 -- 编号
	key =  307,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,1901,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  3,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[308] = {
	 -- 编号
	key =  308,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {1,2001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  14,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[309] = {
	 -- 编号
	key =  309,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {2,1001,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  11,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[310] = {
	 -- 编号
	key =  310,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {2,3005,1},
	 -- 次数
	count =  5,
	 -- 位置
	position =  9,
	 -- 品质底板
	quality =  5,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[311] = {
	 -- 编号
	key =  311,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {2,4001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  6,
	 -- 品质底板
	quality =  1,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[312] = {
	 -- 编号
	key =  312,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {2,3006,1},
	 -- 次数
	count =  3,
	 -- 位置
	position =  5,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  40,
	 -- 暴击
	crit =  0
};

gRoulette[313] = {
	 -- 编号
	key =  313,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {2,4005,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  12,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  50,
	 -- 权重
	weight =  30,
	 -- 暴击
	crit =  0
};

gRoulette[314] = {
	 -- 编号
	key =  314,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {5,30305,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  2,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  1,
	 -- 前置次数
	preCount =  70,
	 -- 权重
	weight =  20,
	 -- 暴击
	crit =  0
};

gRoulette[315] = {
	 -- 编号
	key =  315,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  5,
	 -- 位置
	position =  7,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  70,
	 -- 暴击
	crit =  2
};

gRoulette[316] = {
	 -- 编号
	key =  316,
	 -- 期数
	phase =  3,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  2,
	 -- 位置
	position =  15,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  50,
	 -- 暴击
	crit =  5
};

gRoulette[401] = {
	 -- 编号
	key =  401,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,401,30},
	 -- 次数
	count =  8,
	 -- 位置
	position =  1,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[402] = {
	 -- 编号
	key =  402,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,501,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  4,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[403] = {
	 -- 编号
	key =  403,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,601,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  10,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[404] = {
	 -- 编号
	key =  404,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,901,6},
	 -- 次数
	count =  8,
	 -- 位置
	position =  8,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[405] = {
	 -- 编号
	key =  405,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,1101,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  16,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[406] = {
	 -- 编号
	key =  406,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,1801,2},
	 -- 次数
	count =  8,
	 -- 位置
	position =  13,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[407] = {
	 -- 编号
	key =  407,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,1901,15},
	 -- 次数
	count =  8,
	 -- 位置
	position =  3,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[408] = {
	 -- 编号
	key =  408,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {1,2001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  14,
	 -- 品质底板
	quality =  3,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[409] = {
	 -- 编号
	key =  409,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {2,1001,3},
	 -- 次数
	count =  8,
	 -- 位置
	position =  11,
	 -- 品质底板
	quality =  2,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[410] = {
	 -- 编号
	key =  410,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {2,3005,1},
	 -- 次数
	count =  5,
	 -- 位置
	position =  9,
	 -- 品质底板
	quality =  5,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[411] = {
	 -- 编号
	key =  411,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {2,4001,1},
	 -- 次数
	count =  8,
	 -- 位置
	position =  6,
	 -- 品质底板
	quality =  1,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  100,
	 -- 暴击
	crit =  0
};

gRoulette[412] = {
	 -- 编号
	key =  412,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {2,3006,1},
	 -- 次数
	count =  3,
	 -- 位置
	position =  5,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  40,
	 -- 暴击
	crit =  0
};

gRoulette[413] = {
	 -- 编号
	key =  413,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {2,4005,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  12,
	 -- 品质底板
	quality =  6,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  50,
	 -- 权重
	weight =  30,
	 -- 暴击
	crit =  0
};

gRoulette[414] = {
	 -- 编号
	key =  414,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {5,40305,1},
	 -- 次数
	count =  1,
	 -- 位置
	position =  2,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  1,
	 -- 前置次数
	preCount =  70,
	 -- 权重
	weight =  20,
	 -- 暴击
	crit =  0
};

gRoulette[415] = {
	 -- 编号
	key =  415,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  5,
	 -- 位置
	position =  7,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  0,
	 -- 权重
	weight =  70,
	 -- 暴击
	crit =  2
};

gRoulette[416] = {
	 -- 编号
	key =  416,
	 -- 期数
	phase =  4,
	 -- 奖励
	reward =  {},
	 -- 次数
	count =  2,
	 -- 位置
	position =  15,
	 -- 品质底板
	quality =  7,
	 -- 本期大奖
	bigReward =  0,
	 -- 前置次数
	preCount =  10,
	 -- 权重
	weight =  50,
	 -- 暴击
	crit =  5
};

return gRoulette
