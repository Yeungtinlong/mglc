
-- gBreakMonster.xlsx 突破boss表
local gBreakMonster = {};

-- 数量
gBreakMonster.count = 450;

-- key数组
gBreakMonster.keys = {1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,2011,2012,2013,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2024,2025,2026,2027,2028,2029,2030,3001,3002,3003,3004,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3019,3020,3021,3022,3023,3024,3025,3026,3027,3028,3029,3030,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4013,4014,4015,4016,4017,4018,4019,4020,4021,4022,4023,4024,4025,4026,4027,4028,4029,4030,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5016,5017,5018,5019,5020,5021,5022,5023,5024,5025,5026,5027,5028,5029,5030,6001,6002,6003,6004,6005,6006,6007,6008,6009,6010,6011,6012,6013,6014,6015,6016,6017,6018,6019,6020,6021,6022,6023,6024,6025,6026,6027,6028,6029,6030,7001,7002,7003,7004,7005,7006,7007,7008,7009,7010,7011,7012,7013,7014,7015,7016,7017,7018,7019,7020,7021,7022,7023,7024,7025,7026,7027,7028,7029,7030,8001,8002,8003,8004,8005,8006,8007,8008,8009,8010,8011,8012,8013,8014,8015,8016,8017,8018,8019,8020,8021,8022,8023,8024,8025,8026,8027,8028,8029,8030,9001,9002,9003,9004,9005,9006,9007,9008,9009,9010,9011,9012,9013,9014,9015,9016,9017,9018,9019,9020,9021,9022,9023,9024,9025,9026,9027,9028,9029,9030,10001,10002,10003,10004,10005,10006,10007,10008,10009,10010,10011,10012,10013,10014,10015,10016,10017,10018,10019,10020,10021,10022,10023,10024,10025,10026,10027,10028,10029,10030,11001,11002,11003,11004,11005,11006,11007,11008,11009,11010,11011,11012,11013,11014,11015,11016,11017,11018,11019,11020,11021,11022,11023,11024,11025,11026,11027,11028,11029,11030,12001,12002,12003,12004,12005,12006,12007,12008,12009,12010,12011,12012,12013,12014,12015,12016,12017,12018,12019,12020,12021,12022,12023,12024,12025,12026,12027,12028,12029,12030,13001,13002,13003,13004,13005,13006,13007,13008,13009,13010,13011,13012,13013,13014,13015,13016,13017,13018,13019,13020,13021,13022,13023,13024,13025,13026,13027,13028,13029,13030,14001,14002,14003,14004,14005,14006,14007,14008,14009,14010,14011,14012,14013,14014,14015,14016,14017,14018,14019,14020,14021,14022,14023,14024,14025,14026,14027,14028,14029,14030,15001,15002,15003,15004,15005,15006,15007,15008,15009,15010,15011,15012,15013,15014,15015,15016,15017,15018,15019,15020,15021,15022,15023,15024,15025,15026,15027,15028,15029,15030};




gBreakMonster[1001] = {
	 -- 键
	key =  1001,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {9800,49,653,653,653,653},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  10,
	 -- 普通奖励
	reward =  {},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {10102,10202,10302,10402,10502},
	 -- 特殊奖励描述
	desc =  "可激活所有职业2阶突破外观",
	 -- 解锁条件
	condition =  {1,1},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,30}
};

gBreakMonster[1002] = {
	 -- 键
	key =  1002,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {15400,77,1027,1027,1027,1027},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  0.9,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  10,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,10},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1003] = {
	 -- 键
	key =  1003,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {25100,126,1673,1673,1673,1673},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  0.95,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  10,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,10},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1004] = {
	 -- 键
	key =  1004,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {39000,195,2600,2600,2600,2600},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  0.95,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  10,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,10},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1005] = {
	 -- 键
	key =  1005,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {57000,285,3800,3800,3800,3800},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  14,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,10},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1006] = {
	 -- 键
	key =  1006,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {79100,396,5273,5273,5273,5273},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  14,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1007] = {
	 -- 键
	key =  1007,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {105400,527,7027,7027,7027,7027},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.05,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  14,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1008] = {
	 -- 键
	key =  1008,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {135800,679,9053,9053,9053,9053},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.05,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  14,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1009] = {
	 -- 键
	key =  1009,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {170400,852,11360,11360,11360,11360},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.1,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  18,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1010] = {
	 -- 键
	key =  1010,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {209200,1046,13947,13947,13947,13947},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.1,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  18,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1011] = {
	 -- 键
	key =  1011,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {252100,1261,16807,16807,16807,16807},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.15,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  18,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1012] = {
	 -- 键
	key =  1012,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {299100,1496,19940,19940,19940,19940},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.15,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  18,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1013] = {
	 -- 键
	key =  1013,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {350300,1752,23353,23353,23353,23353},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1014] = {
	 -- 键
	key =  1014,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {405600,2028,27040,27040,27040,27040},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1015] = {
	 -- 键
	key =  1015,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {465100,2326,31007,31007,31007,31007},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1016] = {
	 -- 键
	key =  1016,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {528700,2644,35247,35247,35247,35247},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1017] = {
	 -- 键
	key =  1017,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {596500,2983,39767,39767,39767,39767},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1018] = {
	 -- 键
	key =  1018,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {668400,3342,44560,44560,44560,44560},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1019] = {
	 -- 键
	key =  1019,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {744500,3723,49633,49633,49633,49633},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1020] = {
	 -- 键
	key =  1020,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {824700,4124,54980,54980,54980,54980},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1021] = {
	 -- 键
	key =  1021,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {909100,4546,60607,60607,60607,60607},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1022] = {
	 -- 键
	key =  1022,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {997600,4988,66507,66507,66507,66507},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1023] = {
	 -- 键
	key =  1023,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {1090300,5452,72687,72687,72687,72687},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1024] = {
	 -- 键
	key =  1024,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {1187100,5936,79140,79140,79140,79140},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1025] = {
	 -- 键
	key =  1025,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {1288000,6440,85867,85867,85867,85867},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1026] = {
	 -- 键
	key =  1026,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {1393100,6966,92873,92873,92873,92873},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1027] = {
	 -- 键
	key =  1027,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {1502400,7512,100160,100160,100160,100160},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1028] = {
	 -- 键
	key =  1028,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {1615800,8079,107720,107720,107720,107720},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1029] = {
	 -- 键
	key =  1029,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {1733400,8667,115560,115560,115560,115560},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[1030] = {
	 -- 键
	key =  1030,
	 -- 怪物编号
	id =  1,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {1861600,9308,124107,124107,124107,124107},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2001] = {
	 -- 键
	key =  2001,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {18500,93,1233,1233,1233,1233},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  13,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,5}
};

gBreakMonster[2002] = {
	 -- 键
	key =  2002,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {29200,146,1947,1947,1947,1947},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  13,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2003] = {
	 -- 键
	key =  2003,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {47900,240,3193,3193,3193,3193},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.05,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  13,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2004] = {
	 -- 键
	key =  2004,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {74600,373,4973,4973,4973,4973},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.05,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  13,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2005] = {
	 -- 键
	key =  2005,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {109200,546,7280,7280,7280,7280},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.1,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  17,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,20},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2006] = {
	 -- 键
	key =  2006,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {151800,759,10120,10120,10120,10120},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.1,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  17,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2007] = {
	 -- 键
	key =  2007,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {202400,1012,13493,13493,13493,13493},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.15,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  17,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2008] = {
	 -- 键
	key =  2008,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {261000,1305,17400,17400,17400,17400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.15,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  17,
	 -- 普通奖励
	reward =  {{1,401,30},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2009] = {
	 -- 键
	key =  2009,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {327500,1638,21833,21833,21833,21833},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  21,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2010] = {
	 -- 键
	key =  2010,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {402100,2011,26807,26807,26807,26807},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  21,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2011] = {
	 -- 键
	key =  2011,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {484600,2423,32307,32307,32307,32307},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  21,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2012] = {
	 -- 键
	key =  2012,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {575100,2876,38340,38340,38340,38340},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  21,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2013] = {
	 -- 键
	key =  2013,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {673600,3368,44907,44907,44907,44907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2014] = {
	 -- 键
	key =  2014,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {780100,3901,52007,52007,52007,52007},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2015] = {
	 -- 键
	key =  2015,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {894500,4473,59633,59633,59633,59633},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2016] = {
	 -- 键
	key =  2016,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {1016900,5085,67793,67793,67793,67793},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,40},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2017] = {
	 -- 键
	key =  2017,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {1147300,5737,76487,76487,76487,76487},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2018] = {
	 -- 键
	key =  2018,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {1285700,6429,85713,85713,85713,85713},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2019] = {
	 -- 键
	key =  2019,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {1432100,7161,95473,95473,95473,95473},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2020] = {
	 -- 键
	key =  2020,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {1586500,7933,105767,105767,105767,105767},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2021] = {
	 -- 键
	key =  2021,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {1748800,8744,116587,116587,116587,116587},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2022] = {
	 -- 键
	key =  2022,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {1919100,9596,127940,127940,127940,127940},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2023] = {
	 -- 键
	key =  2023,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {2097400,10487,139827,139827,139827,139827},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2024] = {
	 -- 键
	key =  2024,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {2283700,11419,152247,152247,152247,152247},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,50},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2025] = {
	 -- 键
	key =  2025,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {2477900,12390,165193,165193,165193,165193},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,60},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2026] = {
	 -- 键
	key =  2026,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {2680200,13401,178680,178680,178680,178680},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,60},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2027] = {
	 -- 键
	key =  2027,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {2890400,14452,192693,192693,192693,192693},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,60},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2028] = {
	 -- 键
	key =  2028,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {3108600,15543,207240,207240,207240,207240},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,60},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2029] = {
	 -- 键
	key =  2029,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {3334800,16674,222320,222320,222320,222320},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[2030] = {
	 -- 键
	key =  2030,
	 -- 怪物编号
	id =  2,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {3581600,17908,238773,238773,238773,238773},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3001] = {
	 -- 键
	key =  3001,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {36000,180,2400,2400,2400,2400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  100,
	 -- 普通奖励
	reward =  {},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {10103,10203,10303,10403,10503},
	 -- 特殊奖励描述
	desc =  "可激活所有职业3阶突破外观",
	 -- 解锁条件
	condition =  {1,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {10,20}
};

gBreakMonster[3002] = {
	 -- 键
	key =  3002,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {57800,289,3853,3853,3853,3853},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  100,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3003] = {
	 -- 键
	key =  3003,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {95900,480,6393,6393,6393,6393},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  100,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3004] = {
	 -- 键
	key =  3004,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {150300,752,10020,10020,10020,10020},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  100,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3005] = {
	 -- 键
	key =  3005,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {220900,1105,14727,14727,14727,14727},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  140,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,30},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3006] = {
	 -- 键
	key =  3006,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {307800,1539,20520,20520,20520,20520},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  140,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3007] = {
	 -- 键
	key =  3007,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {411000,2055,27400,27400,27400,27400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  140,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3008] = {
	 -- 键
	key =  3008,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {530400,2652,35360,35360,35360,35360},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  140,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3009] = {
	 -- 键
	key =  3009,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {666100,3331,44407,44407,44407,44407},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  180,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3010] = {
	 -- 键
	key =  3010,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {818100,4091,54540,54540,54540,54540},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  180,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3011] = {
	 -- 键
	key =  3011,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {986400,4932,65760,65760,65760,65760},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  180,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3012] = {
	 -- 键
	key =  3012,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {1170900,5855,78060,78060,78060,78060},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  180,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3013] = {
	 -- 键
	key =  3013,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {1371800,6859,91453,91453,91453,91453},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3014] = {
	 -- 键
	key =  3014,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {1588900,7945,105927,105927,105927,105927},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3015] = {
	 -- 键
	key =  3015,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {1822200,9111,121480,121480,121480,121480},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3016] = {
	 -- 键
	key =  3016,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {2071900,10360,138127,138127,138127,138127},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3017] = {
	 -- 键
	key =  3017,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {2337800,11689,155853,155853,155853,155853},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3018] = {
	 -- 键
	key =  3018,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {2620000,13100,174667,174667,174667,174667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3019] = {
	 -- 键
	key =  3019,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {2918500,14593,194567,194567,194567,194567},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3020] = {
	 -- 键
	key =  3020,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {3233200,16166,215547,215547,215547,215547},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3021] = {
	 -- 键
	key =  3021,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {3564200,17821,237613,237613,237613,237613},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3022] = {
	 -- 键
	key =  3022,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {3911500,19558,260767,260767,260767,260767},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3023] = {
	 -- 键
	key =  3023,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {4275100,21376,285007,285007,285007,285007},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3024] = {
	 -- 键
	key =  3024,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {4654900,23275,310327,310327,310327,310327},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3025] = {
	 -- 键
	key =  3025,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {5051100,25256,336740,336740,336740,336740},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3026] = {
	 -- 键
	key =  3026,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {5463500,27318,364233,364233,364233,364233},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3027] = {
	 -- 键
	key =  3027,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {5892100,29461,392807,392807,392807,392807},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3028] = {
	 -- 键
	key =  3028,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {6337100,31686,422473,422473,422473,422473},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3029] = {
	 -- 键
	key =  3029,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {6798300,33992,453220,453220,453220,453220},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[3030] = {
	 -- 键
	key =  3030,
	 -- 怪物编号
	id =  3,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {7301600,36508,486773,486773,486773,486773},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4001] = {
	 -- 键
	key =  4001,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {66000,330,4400,4400,4400,4400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  16,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4002] = {
	 -- 键
	key =  4002,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {110900,555,7393,7393,7393,7393},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  16,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4003] = {
	 -- 键
	key =  4003,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {189100,946,12607,12607,12607,12607},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  16,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4004] = {
	 -- 键
	key =  4004,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {300800,1504,20053,20053,20053,20053},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  16,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4005] = {
	 -- 键
	key =  4005,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {446000,2230,29733,29733,29733,29733},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,40},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4006] = {
	 -- 键
	key =  4006,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {624600,3123,41640,41640,41640,41640},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4007] = {
	 -- 键
	key =  4007,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {836700,4184,55780,55780,55780,55780},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4008] = {
	 -- 键
	key =  4008,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {1082300,5412,72153,72153,72153,72153},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4009] = {
	 -- 键
	key =  4009,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {1361300,6807,90753,90753,90753,90753},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  24,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4010] = {
	 -- 键
	key =  4010,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {1673700,8369,111580,111580,111580,111580},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  24,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4011] = {
	 -- 键
	key =  4011,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {2019600,10098,134640,134640,134640,134640},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  24,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4012] = {
	 -- 键
	key =  4012,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {2399000,11995,159933,159933,159933,159933},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  24,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4013] = {
	 -- 键
	key =  4013,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {2811800,14059,187453,187453,187453,187453},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4014] = {
	 -- 键
	key =  4014,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {3258100,16291,217207,217207,217207,217207},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4015] = {
	 -- 键
	key =  4015,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {3737800,18689,249187,249187,249187,249187},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4016] = {
	 -- 键
	key =  4016,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {4251000,21255,283400,283400,283400,283400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4017] = {
	 -- 键
	key =  4017,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {4797600,23988,319840,319840,319840,319840},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4018] = {
	 -- 键
	key =  4018,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {5377700,26889,358513,358513,358513,358513},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4019] = {
	 -- 键
	key =  4019,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {5991300,29957,399420,399420,399420,399420},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4020] = {
	 -- 键
	key =  4020,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {6638300,33192,442553,442553,442553,442553},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4021] = {
	 -- 键
	key =  4021,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {7318800,36594,487920,487920,487920,487920},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4022] = {
	 -- 键
	key =  4022,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {8032700,40164,535513,535513,535513,535513},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4023] = {
	 -- 键
	key =  4023,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {8780100,43901,585340,585340,585340,585340},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4024] = {
	 -- 键
	key =  4024,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {9560900,47805,637393,637393,637393,637393},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4025] = {
	 -- 键
	key =  4025,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {10375200,51876,691680,691680,691680,691680},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4026] = {
	 -- 键
	key =  4026,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {11222900,56115,748193,748193,748193,748193},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4027] = {
	 -- 键
	key =  4027,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {12104100,60521,806940,806940,806940,806940},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4028] = {
	 -- 键
	key =  4028,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {13018800,65094,867920,867920,867920,867920},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4029] = {
	 -- 键
	key =  4029,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {13966900,69835,931127,931127,931127,931127},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  400,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[4030] = {
	 -- 键
	key =  4030,
	 -- 怪物编号
	id =  4,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {15001600,75008,1000107,1000107,1000107,1000107},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  400,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5001] = {
	 -- 键
	key =  5001,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {108000,540,7200,7200,7200,7200},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  19,
	 -- 普通奖励
	reward =  {},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {10104,10204,10304,10404,10504},
	 -- 特殊奖励描述
	desc =  "可激活所有职业4阶突破外观",
	 -- 解锁条件
	condition =  {1,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5002] = {
	 -- 键
	key =  5002,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {197700,989,13180,13180,13180,13180},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  19,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,45},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5003] = {
	 -- 键
	key =  5003,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {354400,1772,23627,23627,23627,23627},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  19,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,45},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5004] = {
	 -- 键
	key =  5004,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {578000,2890,38533,38533,38533,38533},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  19,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,45},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5005] = {
	 -- 键
	key =  5005,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {868500,4343,57900,57900,57900,57900},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  23,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,45},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5006] = {
	 -- 键
	key =  5006,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {1226000,6130,81733,81733,81733,81733},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  23,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5007] = {
	 -- 键
	key =  5007,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {1650500,8253,110033,110033,110033,110033},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  23,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5008] = {
	 -- 键
	key =  5008,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {2141900,10710,142793,142793,142793,142793},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  23,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5009] = {
	 -- 键
	key =  5009,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {2700300,13502,180020,180020,180020,180020},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  27,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5010] = {
	 -- 键
	key =  5010,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {3325600,16628,221707,221707,221707,221707},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  27,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5011] = {
	 -- 键
	key =  5011,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {4017900,20090,267860,267860,267860,267860},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  27,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5012] = {
	 -- 键
	key =  5012,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {4777200,23886,318480,318480,318480,318480},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  27,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5013] = {
	 -- 键
	key =  5013,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {5603400,28017,373560,373560,373560,373560},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5014] = {
	 -- 键
	key =  5014,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {6496600,32483,433107,433107,433107,433107},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5015] = {
	 -- 键
	key =  5015,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {7456700,37284,497113,497113,497113,497113},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5016] = {
	 -- 键
	key =  5016,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {8483800,42419,565587,565587,565587,565587},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5017] = {
	 -- 键
	key =  5017,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {9577800,47889,638520,638520,638520,638520},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5018] = {
	 -- 键
	key =  5018,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {10738800,53694,715920,715920,715920,715920},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5019] = {
	 -- 键
	key =  5019,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {11966800,59834,797787,797787,797787,797787},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5020] = {
	 -- 键
	key =  5020,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {13261700,66309,884113,884113,884113,884113},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5021] = {
	 -- 键
	key =  5021,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {14623600,73118,974907,974907,974907,974907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5022] = {
	 -- 键
	key =  5022,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {16052400,80262,1070160,1070160,1070160,1070160},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5023] = {
	 -- 键
	key =  5023,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {17548200,87741,1169880,1169880,1169880,1169880},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5024] = {
	 -- 键
	key =  5024,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {19111000,95555,1274067,1274067,1274067,1274067},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5025] = {
	 -- 键
	key =  5025,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {20740700,103704,1382713,1382713,1382713,1382713},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5026] = {
	 -- 键
	key =  5026,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {22437400,112187,1495827,1495827,1495827,1495827},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5027] = {
	 -- 键
	key =  5027,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {24201000,121005,1613400,1613400,1613400,1613400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5028] = {
	 -- 键
	key =  5028,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {26031600,130158,1735440,1735440,1735440,1735440},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5029] = {
	 -- 键
	key =  5029,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {27929100,139646,1861940,1861940,1861940,1861940},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  400,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[5030] = {
	 -- 键
	key =  5030,
	 -- 怪物编号
	id =  5,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {30000000,150000,2000000,2000000,2000000,2000000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  400,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1801,5}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6001] = {
	 -- 键
	key =  6001,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {168000,840,11200,11200,11200,11200},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {15,0}
};

gBreakMonster[6002] = {
	 -- 键
	key =  6002,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {347500,1738,23167,23167,23167,23167},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6003] = {
	 -- 键
	key =  6003,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {661100,3306,44073,44073,44073,44073},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6004] = {
	 -- 键
	key =  6004,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {1108600,5543,73907,73907,73907,73907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  20,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6005] = {
	 -- 键
	key =  6005,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {1690200,8451,112680,112680,112680,112680},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,50},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6006] = {
	 -- 键
	key =  6006,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {2405800,12029,160387,160387,160387,160387},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6007] = {
	 -- 键
	key =  6007,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {3255400,16277,217027,217027,217027,217027},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6008] = {
	 -- 键
	key =  6008,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {4239000,21195,282600,282600,282600,282600},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6009] = {
	 -- 键
	key =  6009,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {5356700,26784,357113,357113,357113,357113},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6010] = {
	 -- 键
	key =  6010,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {6608400,33042,440560,440560,440560,440560},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6011] = {
	 -- 键
	key =  6011,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {7994100,39971,532940,532940,532940,532940},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6012] = {
	 -- 键
	key =  6012,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {9513800,47569,634253,634253,634253,634253},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6013] = {
	 -- 键
	key =  6013,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {11167600,55838,744507,744507,744507,744507},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6014] = {
	 -- 键
	key =  6014,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {12955300,64777,863687,863687,863687,863687},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6015] = {
	 -- 键
	key =  6015,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {14877100,74386,991807,991807,991807,991807},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6016] = {
	 -- 键
	key =  6016,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {16933000,84665,1128867,1128867,1128867,1128867},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6017] = {
	 -- 键
	key =  6017,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {19122800,95614,1274853,1274853,1274853,1274853},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6018] = {
	 -- 键
	key =  6018,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {21446700,107234,1429780,1429780,1429780,1429780},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6019] = {
	 -- 键
	key =  6019,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {23904600,119523,1593640,1593640,1593640,1593640},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6020] = {
	 -- 键
	key =  6020,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {26496500,132483,1766433,1766433,1766433,1766433},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6021] = {
	 -- 键
	key =  6021,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {29222500,146113,1948167,1948167,1948167,1948167},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6022] = {
	 -- 键
	key =  6022,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {32082400,160412,2138827,2138827,2138827,2138827},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6023] = {
	 -- 键
	key =  6023,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {35076400,175382,2338427,2338427,2338427,2338427},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6024] = {
	 -- 键
	key =  6024,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {38204400,191022,2546960,2546960,2546960,2546960},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6025] = {
	 -- 键
	key =  6025,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {41466500,207333,2764433,2764433,2764433,2764433},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6026] = {
	 -- 键
	key =  6026,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {44862600,224313,2990840,2990840,2990840,2990840},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6027] = {
	 -- 键
	key =  6027,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {48392600,241963,3226173,3226173,3226173,3226173},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6028] = {
	 -- 键
	key =  6028,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {52056800,260284,3470453,3470453,3470453,3470453},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6029] = {
	 -- 键
	key =  6029,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {55854900,279275,3723660,3723660,3723660,3723660},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[6030] = {
	 -- 键
	key =  6030,
	 -- 怪物编号
	id =  6,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {60000000,300000,4000000,4000000,4000000,4000000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7001] = {
	 -- 键
	key =  7001,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {250000,1250,16667,16667,16667,16667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {10105,10205,10305,10405,10505},
	 -- 特殊奖励描述
	desc =  "可激活所有职业5阶突破外观",
	 -- 解锁条件
	condition =  {1,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,10}
};

gBreakMonster[7002] = {
	 -- 键
	key =  7002,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {549300,2747,36620,36620,36620,36620},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7003] = {
	 -- 键
	key =  7003,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {1072000,5360,71467,71467,71467,71467},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7004] = {
	 -- 键
	key =  7004,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {1818100,9091,121207,121207,121207,121207},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  22,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7005] = {
	 -- 键
	key =  7005,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {2787700,13939,185847,185847,185847,185847},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,55},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7006] = {
	 -- 键
	key =  7006,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {3980700,19904,265380,265380,265380,265380},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7007] = {
	 -- 键
	key =  7007,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {5397100,26986,359807,359807,359807,359807},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7008] = {
	 -- 键
	key =  7008,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {7037000,35185,469133,469133,469133,469133},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  26,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7009] = {
	 -- 键
	key =  7009,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {8900400,44502,593360,593360,593360,593360},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7010] = {
	 -- 键
	key =  7010,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {10987100,54936,732473,732473,732473,732473},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7011] = {
	 -- 键
	key =  7011,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {13297300,66487,886487,886487,886487,886487},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7012] = {
	 -- 键
	key =  7012,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {15831000,79155,1055400,1055400,1055400,1055400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7013] = {
	 -- 键
	key =  7013,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {18588100,92941,1239207,1239207,1239207,1239207},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7014] = {
	 -- 键
	key =  7014,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {21568600,107843,1437907,1437907,1437907,1437907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7015] = {
	 -- 键
	key =  7015,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {24772600,123863,1651507,1651507,1651507,1651507},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7016] = {
	 -- 键
	key =  7016,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {28200000,141000,1880000,1880000,1880000,1880000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7017] = {
	 -- 键
	key =  7017,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {31850800,159254,2123387,2123387,2123387,2123387},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7018] = {
	 -- 键
	key =  7018,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {35725100,178626,2381673,2381673,2381673,2381673},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7019] = {
	 -- 键
	key =  7019,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {39822900,199115,2654860,2654860,2654860,2654860},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7020] = {
	 -- 键
	key =  7020,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {44144000,220720,2942933,2942933,2942933,2942933},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7021] = {
	 -- 键
	key =  7021,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {48688600,243443,3245907,3245907,3245907,3245907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7022] = {
	 -- 键
	key =  7022,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {53456700,267284,3563780,3563780,3563780,3563780},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7023] = {
	 -- 键
	key =  7023,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {58448200,292241,3896547,3896547,3896547,3896547},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7024] = {
	 -- 键
	key =  7024,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {63663100,318316,4244207,4244207,4244207,4244207},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7025] = {
	 -- 键
	key =  7025,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {69101500,345508,4606767,4606767,4606767,4606767},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7026] = {
	 -- 键
	key =  7026,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {74763300,373817,4984220,4984220,4984220,4984220},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7027] = {
	 -- 键
	key =  7027,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {80648500,403243,5376567,5376567,5376567,5376567},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7028] = {
	 -- 键
	key =  7028,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {86757200,433786,5783813,5783813,5783813,5783813},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7029] = {
	 -- 键
	key =  7029,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {93089400,465447,6205960,6205960,6205960,6205960},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[7030] = {
	 -- 键
	key =  7030,
	 -- 怪物编号
	id =  7,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {100000000,500000,6666667,6666667,6666667,6666667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3201,10}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8001] = {
	 -- 键
	key =  8001,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {350000,1750,23333,23333,23333,23333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8002] = {
	 -- 键
	key =  8002,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {949000,4745,63267,63267,63267,63267},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8003] = {
	 -- 键
	key =  8003,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {1995200,9976,133013,133013,133013,133013},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8004] = {
	 -- 键
	key =  8004,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {3488500,17443,232567,232567,232567,232567},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8005] = {
	 -- 键
	key =  8005,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {5429100,27146,361940,361940,361940,361940},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,60},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8006] = {
	 -- 键
	key =  8006,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {7817000,39085,521133,521133,521133,521133},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8007] = {
	 -- 键
	key =  8007,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {10652000,53260,710133,710133,710133,710133},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8008] = {
	 -- 键
	key =  8008,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {13934200,69671,928947,928947,928947,928947},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  29,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8009] = {
	 -- 键
	key =  8009,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {17663700,88319,1177580,1177580,1177580,1177580},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8010] = {
	 -- 键
	key =  8010,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {21840400,109202,1456027,1456027,1456027,1456027},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8011] = {
	 -- 键
	key =  8011,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {26464300,132322,1764287,1764287,1764287,1764287},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8012] = {
	 -- 键
	key =  8012,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {31535400,157677,2102360,2102360,2102360,2102360},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  33,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8013] = {
	 -- 键
	key =  8013,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {37053700,185269,2470247,2470247,2470247,2470247},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8014] = {
	 -- 键
	key =  8014,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {43019200,215096,2867947,2867947,2867947,2867947},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8015] = {
	 -- 键
	key =  8015,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {49432000,247160,3295467,3295467,3295467,3295467},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8016] = {
	 -- 键
	key =  8016,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {56292000,281460,3752800,3752800,3752800,3752800},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8017] = {
	 -- 键
	key =  8017,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {63599200,317996,4239947,4239947,4239947,4239947},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8018] = {
	 -- 键
	key =  8018,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {71353600,356768,4756907,4756907,4756907,4756907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8019] = {
	 -- 键
	key =  8019,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {79555200,397776,5303680,5303680,5303680,5303680},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8020] = {
	 -- 键
	key =  8020,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {88204000,441020,5880267,5880267,5880267,5880267},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8021] = {
	 -- 键
	key =  8021,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {97300100,486501,6486673,6486673,6486673,6486673},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8022] = {
	 -- 键
	key =  8022,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {106843400,534217,7122893,7122893,7122893,7122893},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8023] = {
	 -- 键
	key =  8023,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {116833800,584169,7788920,7788920,7788920,7788920},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8024] = {
	 -- 键
	key =  8024,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {127271500,636358,8484767,8484767,8484767,8484767},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8025] = {
	 -- 键
	key =  8025,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {138156500,690783,9210433,9210433,9210433,9210433},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8026] = {
	 -- 键
	key =  8026,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {149488600,747443,9965907,9965907,9965907,9965907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8027] = {
	 -- 键
	key =  8027,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {161267900,806340,10751193,10751193,10751193,10751193},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8028] = {
	 -- 键
	key =  8028,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {173494500,867473,11566300,11566300,11566300,11566300},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8029] = {
	 -- 键
	key =  8029,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {186168300,930842,12411220,12411220,12411220,12411220},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[8030] = {
	 -- 键
	key =  8030,
	 -- 怪物编号
	id =  8,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {200000000,1000000,13333333,13333333,13333333,13333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9001] = {
	 -- 键
	key =  9001,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {460000,2300,30667,30667,30667,30667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,110},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9002] = {
	 -- 键
	key =  9002,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {1283700,6419,85580,85580,85580,85580},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9003] = {
	 -- 键
	key =  9003,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {2722300,13612,181487,181487,181487,181487},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9004] = {
	 -- 键
	key =  9004,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {4775800,23879,318387,318387,318387,318387},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  220,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9005] = {
	 -- 键
	key =  9005,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {7444300,37222,496287,496287,496287,496287},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,65},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9006] = {
	 -- 键
	key =  9006,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {10727800,53639,715187,715187,715187,715187},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9007] = {
	 -- 键
	key =  9007,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {14626300,73132,975087,975087,975087,975087},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9008] = {
	 -- 键
	key =  9008,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {19139800,95699,1275987,1275987,1275987,1275987},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  260,
	 -- 普通奖励
	reward =  {{1,401,30},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9009] = {
	 -- 键
	key =  9009,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {24268200,121341,1617880,1617880,1617880,1617880},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9010] = {
	 -- 键
	key =  9010,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {30011500,150058,2000767,2000767,2000767,2000767},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9011] = {
	 -- 键
	key =  9011,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {36369900,181850,2424660,2424660,2424660,2424660},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9012] = {
	 -- 键
	key =  9012,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {43343200,216716,2889547,2889547,2889547,2889547},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  300,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9013] = {
	 -- 键
	key =  9013,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {50931500,254658,3395433,3395433,3395433,3395433},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9014] = {
	 -- 键
	key =  9014,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {59134700,295674,3942313,3942313,3942313,3942313},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9015] = {
	 -- 键
	key =  9015,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {67953000,339765,4530200,4530200,4530200,4530200},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9016] = {
	 -- 键
	key =  9016,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {77386200,386931,5159080,5159080,5159080,5159080},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,40},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9017] = {
	 -- 键
	key =  9017,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {87434300,437172,5828953,5828953,5828953,5828953},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9018] = {
	 -- 键
	key =  9018,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {98097500,490488,6539833,6539833,6539833,6539833},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9019] = {
	 -- 键
	key =  9019,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {109375600,546878,7291707,7291707,7291707,7291707},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9020] = {
	 -- 键
	key =  9020,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {121268600,606343,8084573,8084573,8084573,8084573},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9021] = {
	 -- 键
	key =  9021,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {133776700,668884,8918447,8918447,8918447,8918447},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13110},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9022] = {
	 -- 键
	key =  9022,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {146899700,734499,9793313,9793313,9793313,9793313},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13110},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9023] = {
	 -- 键
	key =  9023,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {160637700,803189,10709180,10709180,10709180,10709180},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13110},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9024] = {
	 -- 键
	key =  9024,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {174990600,874953,11666040,11666040,11666040,11666040},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,50},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13110},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9025] = {
	 -- 键
	key =  9025,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {189958500,949793,12663900,12663900,12663900,12663900},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13110},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9026] = {
	 -- 键
	key =  9026,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {205541400,1027707,13702760,13702760,13702760,13702760},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9027] = {
	 -- 键
	key =  9027,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {221739300,1108697,14782620,14782620,14782620,14782620},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9028] = {
	 -- 键
	key =  9028,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {238552100,1192761,15903473,15903473,15903473,15903473},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9029] = {
	 -- 键
	key =  9029,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {255979900,1279900,17065327,17065327,17065327,17065327},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[9030] = {
	 -- 键
	key =  9030,
	 -- 怪物编号
	id =  9,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {275000000,1375000,18333333,18333333,18333333,18333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,60},{2,5002,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10001] = {
	 -- 键
	key =  10001,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {620000,3100,41333,41333,41333,41333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,120},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10002] = {
	 -- 键
	key =  10002,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {1668200,8341,111213,111213,111213,111213},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10003] = {
	 -- 键
	key =  10003,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {3498900,17495,233260,233260,233260,233260},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10004] = {
	 -- 键
	key =  10004,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {6112300,30562,407487,407487,407487,407487},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  28,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10005] = {
	 -- 键
	key =  10005,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {9508300,47542,633887,633887,633887,633887},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,70},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10006] = {
	 -- 键
	key =  10006,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {13686900,68435,912460,912460,912460,912460},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10007] = {
	 -- 键
	key =  10007,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {18648100,93241,1243207,1243207,1243207,1243207},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10008] = {
	 -- 键
	key =  10008,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {24391900,121960,1626127,1626127,1626127,1626127},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  32,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10009] = {
	 -- 键
	key =  10009,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {30918300,154592,2061220,2061220,2061220,2061220},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10010] = {
	 -- 键
	key =  10010,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {38227300,191137,2548487,2548487,2548487,2548487},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10011] = {
	 -- 键
	key =  10011,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {46319000,231595,3087933,3087933,3087933,3087933},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10012] = {
	 -- 键
	key =  10012,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {55193200,275966,3679547,3679547,3679547,3679547},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  36,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10013] = {
	 -- 键
	key =  10013,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {64850100,324251,4323340,4323340,4323340,4323340},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10014] = {
	 -- 键
	key =  10014,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {75289500,376448,5019300,5019300,5019300,5019300},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10015] = {
	 -- 键
	key =  10015,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {86511600,432558,5767440,5767440,5767440,5767440},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10016] = {
	 -- 键
	key =  10016,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {98516300,492582,6567753,6567753,6567753,6567753},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10017] = {
	 -- 键
	key =  10017,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {111303600,556518,7420240,7420240,7420240,7420240},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  44,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10018] = {
	 -- 键
	key =  10018,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {124873600,624368,8324907,8324907,8324907,8324907},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  44,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10019] = {
	 -- 键
	key =  10019,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {139226100,696131,9281740,9281740,9281740,9281740},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  44,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10020] = {
	 -- 键
	key =  10020,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {154361200,771806,10290747,10290747,10290747,10290747},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  44,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10021] = {
	 -- 键
	key =  10021,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {170279000,851395,11351933,11351933,11351933,11351933},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  48,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10022] = {
	 -- 键
	key =  10022,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {186979300,934897,12465287,12465287,12465287,12465287},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  48,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10023] = {
	 -- 键
	key =  10023,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {204462300,1022312,13630820,13630820,13630820,13630820},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  48,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10024] = {
	 -- 键
	key =  10024,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {222727900,1113640,14848527,14848527,14848527,14848527},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  48,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10025] = {
	 -- 键
	key =  10025,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {241776100,1208881,16118407,16118407,16118407,16118407},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  52,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10026] = {
	 -- 键
	key =  10026,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {261606900,1308035,17440460,17440460,17440460,17440460},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  52,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10027] = {
	 -- 键
	key =  10027,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {282220300,1411102,18814687,18814687,18814687,18814687},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  52,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10028] = {
	 -- 键
	key =  10028,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {303616400,1518082,20241093,20241093,20241093,20241093},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  52,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10029] = {
	 -- 键
	key =  10029,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {325795000,1628975,21719667,21719667,21719667,21719667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  520,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[10030] = {
	 -- 键
	key =  10030,
	 -- 怪物编号
	id =  10,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {350000000,1750000,23333333,23333333,23333333,23333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  520,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3602,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11001] = {
	 -- 键
	key =  11001,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {840000,4200,56000,56000,56000,56000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,130},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,10}
};

gBreakMonster[11002] = {
	 -- 键
	key =  11002,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {2112500,10563,140833,140833,140833,140833},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11003] = {
	 -- 键
	key =  11003,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {4335100,21676,289007,289007,289007,289007},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11004] = {
	 -- 键
	key =  11004,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {7507800,37539,500520,500520,500520,500520},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  31,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11005] = {
	 -- 键
	key =  11005,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {11630700,58154,775380,775380,775380,775380},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,75},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11006] = {
	 -- 键
	key =  11006,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {16703600,83518,1113573,1113573,1113573,1113573},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11007] = {
	 -- 键
	key =  11007,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {22726700,113634,1515113,1515113,1515113,1515113},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11008] = {
	 -- 键
	key =  11008,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {29699900,148500,1979993,1979993,1979993,1979993},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,30},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11009] = {
	 -- 键
	key =  11009,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {37623200,188116,2508213,2508213,2508213,2508213},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11010] = {
	 -- 键
	key =  11010,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {46496600,232483,3099773,3099773,3099773,3099773},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11011] = {
	 -- 键
	key =  11011,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {56320200,281601,3754680,3754680,3754680,3754680},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11012] = {
	 -- 键
	key =  11012,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {67093800,335469,4472920,4472920,4472920,4472920},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  39,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11013] = {
	 -- 键
	key =  11013,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {78817600,394088,5254507,5254507,5254507,5254507},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11014] = {
	 -- 键
	key =  11014,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {91491500,457458,6099433,6099433,6099433,6099433},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11015] = {
	 -- 键
	key =  11015,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {105115500,525578,7007700,7007700,7007700,7007700},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11016] = {
	 -- 键
	key =  11016,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {119689700,598449,7979313,7979313,7979313,7979313},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  43,
	 -- 普通奖励
	reward =  {{1,401,40},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11017] = {
	 -- 键
	key =  11017,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {135213900,676070,9014260,9014260,9014260,9014260},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  47,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11018] = {
	 -- 键
	key =  11018,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {151688300,758442,10112553,10112553,10112553,10112553},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  47,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11019] = {
	 -- 键
	key =  11019,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {169112800,845564,11274187,11274187,11274187,11274187},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  47,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11020] = {
	 -- 键
	key =  11020,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {187487400,937437,12499160,12499160,12499160,12499160},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  47,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11021] = {
	 -- 键
	key =  11021,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {206812100,1034061,13787473,13787473,13787473,13787473},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  51,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11022] = {
	 -- 键
	key =  11022,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {227087000,1135435,15139133,15139133,15139133,15139133},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  51,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11023] = {
	 -- 键
	key =  11023,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {248312000,1241560,16554133,16554133,16554133,16554133},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  51,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11024] = {
	 -- 键
	key =  11024,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {270487000,1352435,18032467,18032467,18032467,18032467},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  51,
	 -- 普通奖励
	reward =  {{1,401,50},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11025] = {
	 -- 键
	key =  11025,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {293612200,1468061,19574147,19574147,19574147,19574147},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11026] = {
	 -- 键
	key =  11026,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {317687600,1588438,21179173,21179173,21179173,21179173},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11027] = {
	 -- 键
	key =  11027,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {342713000,1713565,22847533,22847533,22847533,22847533},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11028] = {
	 -- 键
	key =  11028,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {368688600,1843443,24579240,24579240,24579240,24579240},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11029] = {
	 -- 键
	key =  11029,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {395614200,1978071,26374280,26374280,26374280,26374280},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  520,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[11030] = {
	 -- 键
	key =  11030,
	 -- 怪物编号
	id =  11,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {425000000,2125000,28333333,28333333,28333333,28333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  520,
	 -- 普通奖励
	reward =  {{1,401,60},{2,4003,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12001] = {
	 -- 键
	key =  12001,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {1500000,7500,100000,100000,100000,100000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,140},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12002] = {
	 -- 键
	key =  12002,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {2995500,14978,199700,199700,199700,199700},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12003] = {
	 -- 键
	key =  12003,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {5607700,28039,373847,373847,373847,373847},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12004] = {
	 -- 键
	key =  12004,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {9336500,46683,622433,622433,622433,622433},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  25,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12005] = {
	 -- 键
	key =  12005,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {14181900,70910,945460,945460,945460,945460},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,80},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12006] = {
	 -- 键
	key =  12006,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {20143900,100720,1342927,1342927,1342927,1342927},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12007] = {
	 -- 键
	key =  12007,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {27222600,136113,1814840,1814840,1814840,1814840},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12008] = {
	 -- 键
	key =  12008,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {35418000,177090,2361200,2361200,2361200,2361200},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  30,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12009] = {
	 -- 键
	key =  12009,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {44730000,223650,2982000,2982000,2982000,2982000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12010] = {
	 -- 键
	key =  12010,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {55158600,275793,3677240,3677240,3677240,3677240},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12011] = {
	 -- 键
	key =  12011,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {66703800,333519,4446920,4446920,4446920,4446920},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12012] = {
	 -- 键
	key =  12012,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {79365700,396829,5291047,5291047,5291047,5291047},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  35,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12013] = {
	 -- 键
	key =  12013,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {93144300,465722,6209620,6209620,6209620,6209620},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12014] = {
	 -- 键
	key =  12014,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {108039500,540198,7202633,7202633,7202633,7202633},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12015] = {
	 -- 键
	key =  12015,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {124051300,620257,8270087,8270087,8270087,8270087},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12016] = {
	 -- 键
	key =  12016,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {141179700,705899,9411980,9411980,9411980,9411980},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  40,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12017] = {
	 -- 键
	key =  12017,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {159424800,797124,10628320,10628320,10628320,10628320},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12018] = {
	 -- 键
	key =  12018,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {178786600,893933,11919107,11919107,11919107,11919107},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12019] = {
	 -- 键
	key =  12019,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {199265000,996325,13284333,13284333,13284333,13284333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12020] = {
	 -- 键
	key =  12020,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {220860000,1104300,14724000,14724000,14724000,14724000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12021] = {
	 -- 键
	key =  12021,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {243571600,1217858,16238107,16238107,16238107,16238107},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12022] = {
	 -- 键
	key =  12022,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {267399900,1337000,17826660,17826660,17826660,17826660},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12023] = {
	 -- 键
	key =  12023,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {292344900,1461725,19489660,19489660,19489660,19489660},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12024] = {
	 -- 键
	key =  12024,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {318406500,1592033,21227100,21227100,21227100,21227100},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12025] = {
	 -- 键
	key =  12025,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {345584700,1727924,23038980,23038980,23038980,23038980},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12026] = {
	 -- 键
	key =  12026,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {373879500,1869398,24925300,24925300,24925300,24925300},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12027] = {
	 -- 键
	key =  12027,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {403291000,2016455,26886067,26886067,26886067,26886067},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12028] = {
	 -- 键
	key =  12028,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {433819200,2169096,28921280,28921280,28921280,28921280},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  55,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12029] = {
	 -- 键
	key =  12029,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {465464000,2327320,31030933,31030933,31030933,31030933},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  60,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[12030] = {
	 -- 键
	key =  12030,
	 -- 怪物编号
	id =  12,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {500000000,2500000,33333333,33333333,33333333,33333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  2,
	 -- 属性加成值
	value =  60,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3701,20}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13001] = {
	 -- 键
	key =  13001,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {3300000,16500,220000,220000,220000,220000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,150},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,100}
};

gBreakMonster[13002] = {
	 -- 键
	key =  13002,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {7040100,35201,469340,469340,469340,469340},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13003] = {
	 -- 键
	key =  13003,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {13572900,67865,904860,904860,904860,904860},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13004] = {
	 -- 键
	key =  13004,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {22898200,114491,1526547,1526547,1526547,1526547},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  34,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13005] = {
	 -- 键
	key =  13005,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {35016100,175081,2334407,2334407,2334407,2334407},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,85},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13006] = {
	 -- 键
	key =  13006,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {49926600,249633,3328440,3328440,3328440,3328440},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13007] = {
	 -- 键
	key =  13007,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {67629800,338149,4508653,4508653,4508653,4508653},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13008] = {
	 -- 键
	key =  13008,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {88125500,440628,5875033,5875033,5875033,5875033},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  38,
	 -- 普通奖励
	reward =  {{1,401,30},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13009] = {
	 -- 键
	key =  13009,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {111413900,557070,7427593,7427593,7427593,7427593},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13010] = {
	 -- 键
	key =  13010,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {137494800,687474,9166320,9166320,9166320,9166320},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,95},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13011] = {
	 -- 键
	key =  13011,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {166368400,831842,11091227,11091227,11091227,11091227},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13310},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13012] = {
	 -- 键
	key =  13012,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {198034600,990173,13202307,13202307,13202307,13202307},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  42,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13310},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13013] = {
	 -- 键
	key =  13013,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {232493400,1162467,15499560,15499560,15499560,15499560},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13310},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13014] = {
	 -- 键
	key =  13014,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {269744800,1348724,17982987,17982987,17982987,17982987},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13310},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13015] = {
	 -- 键
	key =  13015,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {309788800,1548944,20652587,20652587,20652587,20652587},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13310},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13016] = {
	 -- 键
	key =  13016,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {352625400,1763127,23508360,23508360,23508360,23508360},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  46,
	 -- 普通奖励
	reward =  {{1,401,40},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13017] = {
	 -- 键
	key =  13017,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {398254600,1991273,26550307,26550307,26550307,26550307},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13018] = {
	 -- 键
	key =  13018,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {446676400,2233382,29778427,29778427,29778427,29778427},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13019] = {
	 -- 键
	key =  13019,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {497890900,2489455,33192727,33192727,33192727,33192727},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13020] = {
	 -- 键
	key =  13020,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {551897900,2759490,36793193,36793193,36793193,36793193},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  50,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13021] = {
	 -- 键
	key =  13021,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {608697600,3043488,40579840,40579840,40579840,40579840},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  54,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13022] = {
	 -- 键
	key =  13022,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {668289800,3341449,44552653,44552653,44552653,44552653},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  54,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13023] = {
	 -- 键
	key =  13023,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {730674700,3653374,48711647,48711647,48711647,48711647},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  54,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13024] = {
	 -- 键
	key =  13024,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {795852200,3979261,53056813,53056813,53056813,53056813},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  54,
	 -- 普通奖励
	reward =  {{1,401,50},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13025] = {
	 -- 键
	key =  13025,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {863822300,4319112,57588153,57588153,57588153,57588153},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  58,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13026] = {
	 -- 键
	key =  13026,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {934584900,4672925,62305660,62305660,62305660,62305660},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  58,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13027] = {
	 -- 键
	key =  13027,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {1008140200,5040701,67209347,67209347,67209347,67209347},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  58,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13028] = {
	 -- 键
	key =  13028,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {1084488200,5422441,72299213,72299213,72299213,72299213},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  58,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13029] = {
	 -- 键
	key =  13029,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {1163628700,5818144,77575247,77575247,77575247,77575247},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[13030] = {
	 -- 键
	key =  13030,
	 -- 怪物编号
	id =  13,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {1250000000,6250000,83333333,83333333,83333333,83333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,3801,1}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14001] = {
	 -- 键
	key =  14001,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {6300000,31500,420000,420000,420000,420000},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,160},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,20}
};

gBreakMonster[14002] = {
	 -- 键
	key =  14002,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {12281100,61406,818740,818740,818740,818740},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14003] = {
	 -- 键
	key =  14003,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {22728100,113641,1515207,1515207,1515207,1515207},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14004] = {
	 -- 键
	key =  14004,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {37641000,188205,2509400,2509400,2509400,2509400},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  37,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14005] = {
	 -- 键
	key =  14005,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {57019800,285099,3801320,3801320,3801320,3801320},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,90},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14006] = {
	 -- 键
	key =  14006,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {80864400,404322,5390960,5390960,5390960,5390960},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14007] = {
	 -- 键
	key =  14007,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {109175000,545875,7278333,7278333,7278333,7278333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14008] = {
	 -- 键
	key =  14008,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {141951400,709757,9463427,9463427,9463427,9463427},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  41,
	 -- 普通奖励
	reward =  {{1,401,30},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14009] = {
	 -- 键
	key =  14009,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {179193700,895969,11946247,11946247,11946247,11946247},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14010] = {
	 -- 键
	key =  14010,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {220901900,1104510,14726793,14726793,14726793,14726793},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14011] = {
	 -- 键
	key =  14011,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {267076000,1335380,17805067,17805067,17805067,17805067},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14012] = {
	 -- 键
	key =  14012,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {317716000,1588580,21181067,21181067,21181067,21181067},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  45,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14013] = {
	 -- 键
	key =  14013,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {372821900,1864110,24854793,24854793,24854793,24854793},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14014] = {
	 -- 键
	key =  14014,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {432393600,2161968,28826240,28826240,28826240,28826240},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14015] = {
	 -- 键
	key =  14015,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {496431300,2482157,33095420,33095420,33095420,33095420},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14016] = {
	 -- 键
	key =  14016,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {564934800,2824674,37662320,37662320,37662320,37662320},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  49,
	 -- 普通奖励
	reward =  {{1,401,40},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14017] = {
	 -- 键
	key =  14017,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {637904200,3189521,42526947,42526947,42526947,42526947},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  53,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14018] = {
	 -- 键
	key =  14018,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {715339500,3576698,47689300,47689300,47689300,47689300},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  53,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14019] = {
	 -- 键
	key =  14019,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {797240700,3986204,53149380,53149380,53149380,53149380},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  53,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14020] = {
	 -- 键
	key =  14020,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {883607800,4418039,58907187,58907187,58907187,58907187},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  53,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14021] = {
	 -- 键
	key =  14021,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {974440800,4872204,64962720,64962720,64962720,64962720},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  57,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14022] = {
	 -- 键
	key =  14022,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {1069739600,5348698,71315973,71315973,71315973,71315973},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  57,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14023] = {
	 -- 键
	key =  14023,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {1169504400,5847522,77966960,77966960,77966960,77966960},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  57,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14024] = {
	 -- 键
	key =  14024,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {1273735000,6368675,84915667,84915667,84915667,84915667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  57,
	 -- 普通奖励
	reward =  {{1,401,50},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14025] = {
	 -- 键
	key =  14025,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {1382431500,6912158,92162100,92162100,92162100,92162100},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  12,
	 -- 属性加成值
	value =  61,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14026] = {
	 -- 键
	key =  14026,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {1495593900,7477970,99706260,99706260,99706260,99706260},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  13,
	 -- 属性加成值
	value =  61,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14027] = {
	 -- 键
	key =  14027,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {1613222200,8066111,107548147,107548147,107548147,107548147},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  14,
	 -- 属性加成值
	value =  61,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14028] = {
	 -- 键
	key =  14028,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {1735316400,8676582,115687760,115687760,115687760,115687760},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  15,
	 -- 属性加成值
	value =  61,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14029] = {
	 -- 键
	key =  14029,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {1861876500,9309383,124125100,124125100,124125100,124125100},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[14030] = {
	 -- 键
	key =  14030,
	 -- 怪物编号
	id =  14,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {2000000000,10000000,133333333,133333333,133333333,133333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,1901,40}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15001] = {
	 -- 键
	key =  15001,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  1,
	 -- 怪物主要属性
	mainAttribute =  {14000000,70000,933333,933333,933333,933333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {1,170},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,20}
};

gBreakMonster[15002] = {
	 -- 键
	key =  15002,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  2,
	 -- 怪物主要属性
	mainAttribute =  {19958000,99790,1330533,1330533,1330533,1330533},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15003] = {
	 -- 键
	key =  15003,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  3,
	 -- 怪物主要属性
	mainAttribute =  {30364700,151824,2024313,2024313,2024313,2024313},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1,
	 -- 怪物防御比例
	defRate =  1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15004] = {
	 -- 键
	key =  15004,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  4,
	 -- 怪物主要属性
	mainAttribute =  {45220000,226100,3014667,3014667,3014667,3014667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  340,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15005] = {
	 -- 键
	key =  15005,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  5,
	 -- 怪物主要属性
	mainAttribute =  {64523900,322620,4301593,4301593,4301593,4301593},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {2,100},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15006] = {
	 -- 键
	key =  15006,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  6,
	 -- 怪物主要属性
	mainAttribute =  {88276400,441382,5885093,5885093,5885093,5885093},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.1,
	 -- 怪物防御比例
	defRate =  1.1,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15007] = {
	 -- 键
	key =  15007,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  7,
	 -- 怪物主要属性
	mainAttribute =  {116477600,582388,7765173,7765173,7765173,7765173},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15008] = {
	 -- 键
	key =  15008,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  8,
	 -- 怪物主要属性
	mainAttribute =  {149127500,745638,9941833,9941833,9941833,9941833},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  380,
	 -- 普通奖励
	reward =  {{1,401,30},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15009] = {
	 -- 键
	key =  15009,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  9,
	 -- 怪物主要属性
	mainAttribute =  {186226000,931130,12415067,12415067,12415067,12415067},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.2,
	 -- 怪物防御比例
	defRate =  1.2,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15010] = {
	 -- 键
	key =  15010,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  10,
	 -- 怪物主要属性
	mainAttribute =  {227773100,1138866,15184873,15184873,15184873,15184873},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13610},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15011] = {
	 -- 键
	key =  15011,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  11,
	 -- 怪物主要属性
	mainAttribute =  {273768800,1368844,18251253,18251253,18251253,18251253},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15012] = {
	 -- 键
	key =  15012,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  12,
	 -- 怪物主要属性
	mainAttribute =  {324213200,1621066,21614213,21614213,21614213,21614213},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.3,
	 -- 怪物防御比例
	defRate =  1.3,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  420,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15013] = {
	 -- 键
	key =  15013,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  13,
	 -- 怪物主要属性
	mainAttribute =  {379106300,1895532,25273753,25273753,25273753,25273753},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15014] = {
	 -- 键
	key =  15014,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  14,
	 -- 怪物主要属性
	mainAttribute =  {438448000,2192240,29229867,29229867,29229867,29229867},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15015] = {
	 -- 键
	key =  15015,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  15,
	 -- 怪物主要属性
	mainAttribute =  {502238300,2511192,33482553,33482553,33482553,33482553},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.4,
	 -- 怪物防御比例
	defRate =  1.4,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,13810},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15016] = {
	 -- 键
	key =  15016,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  16,
	 -- 怪物主要属性
	mainAttribute =  {570477200,2852386,38031813,38031813,38031813,38031813},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  460,
	 -- 普通奖励
	reward =  {{1,401,40},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15017] = {
	 -- 键
	key =  15017,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  17,
	 -- 怪物主要属性
	mainAttribute =  {643164800,3215824,42877653,42877653,42877653,42877653},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  500,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15018] = {
	 -- 键
	key =  15018,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  18,
	 -- 怪物主要属性
	mainAttribute =  {720301100,3601506,48020073,48020073,48020073,48020073},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  500,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15019] = {
	 -- 键
	key =  15019,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  19,
	 -- 怪物主要属性
	mainAttribute =  {801886000,4009430,53459067,53459067,53459067,53459067},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  500,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15020] = {
	 -- 键
	key =  15020,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  20,
	 -- 怪物主要属性
	mainAttribute =  {887919500,4439598,59194633,59194633,59194633,59194633},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  500,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14010},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15021] = {
	 -- 键
	key =  15021,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  21,
	 -- 怪物主要属性
	mainAttribute =  {978401600,4892008,65226773,65226773,65226773,65226773},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  540,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15022] = {
	 -- 键
	key =  15022,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  22,
	 -- 怪物主要属性
	mainAttribute =  {1073332400,5366662,71555493,71555493,71555493,71555493},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  540,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15023] = {
	 -- 键
	key =  15023,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  23,
	 -- 怪物主要属性
	mainAttribute =  {1172711900,5863560,78180793,78180793,78180793,78180793},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  540,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15024] = {
	 -- 键
	key =  15024,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  24,
	 -- 怪物主要属性
	mainAttribute =  {1276540000,6382700,85102667,85102667,85102667,85102667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  540,
	 -- 普通奖励
	reward =  {{1,401,50},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15025] = {
	 -- 键
	key =  15025,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  25,
	 -- 怪物主要属性
	mainAttribute =  {1384816700,6924084,92321113,92321113,92321113,92321113},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14210},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15026] = {
	 -- 键
	key =  15026,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  26,
	 -- 怪物主要属性
	mainAttribute =  {1497542000,7487710,99836133,99836133,99836133,99836133},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15027] = {
	 -- 键
	key =  15027,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  27,
	 -- 怪物主要属性
	mainAttribute =  {1614716000,8073580,107647733,107647733,107647733,107647733},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15028] = {
	 -- 键
	key =  15028,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  28,
	 -- 怪物主要属性
	mainAttribute =  {1736338700,8681694,115755913,115755913,115755913,115755913},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15029] = {
	 -- 键
	key =  15029,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  29,
	 -- 怪物主要属性
	mainAttribute =  {1862410000,9312050,124160667,124160667,124160667,124160667},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

gBreakMonster[15030] = {
	 -- 键
	key =  15030,
	 -- 怪物编号
	id =  15,
	 -- 难度等级
	level =  30,
	 -- 怪物主要属性
	mainAttribute =  {2000000000,10000000,133333333,133333333,133333333,133333333},
	 -- 怪物攻击间隔
	attackInterval =  1.5,
	 -- 怪物次要属性比例
	minorAttributeRate =  1.2,
	 -- 怪物抗性比例
	allDefRate =  1.5,
	 -- 怪物防御比例
	defRate =  1.5,
	 -- 通关属性加成类型
	type =  1,
	 -- 属性加成值
	value =  580,
	 -- 普通奖励
	reward =  {{1,401,60},{1,901,30}},
	 -- 特殊奖励（幻化皮肤id）
	reward2 =  {},
	 -- 特殊奖励描述
	desc =  "",
	 -- 解锁条件
	condition =  {3,14410},
	 -- 模型大小
	scale =  0.5,
	 -- 模型位置
	pos =  {0,0}
};

return gBreakMonster
