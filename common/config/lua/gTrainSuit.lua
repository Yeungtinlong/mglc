
-- gTrainSuit.xlsx 套装训练表
local gTrainSuit = {};

-- 数量
gTrainSuit.count = 180;

-- key数组
gTrainSuit.keys = {1000,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,2000,2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,2011,2012,2013,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2024,2025,2026,2027,2028,2029,2030,2031,2032,2033,2034,2035,3000,3001,3002,3003,3004,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3019,3020,3021,3022,3023,3024,3025,3026,3027,3028,3029,3030,3031,3032,3033,3034,3035,4000,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4013,4014,4015,4016,4017,4018,4019,4020,4021,4022,4023,4024,4025,4026,4027,4028,4029,4030,4031,4032,4033,4034,4035,5000,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5016,5017,5018,5019,5020,5021,5022,5023,5024,5025,5026,5027,5028,5029,5030,5031,5032,5033,5034,5035};




gTrainSuit[1000] = {
	 -- 键
	id =  1000,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  0,
	 -- 解锁等级
	unlockLevel =  0,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {},
	 -- 最低装备等级
	mineEquipmentLevel =  0,
	 -- 升级消耗
	cost =  {},
	 -- 属性
	attribute =  {0,0,0,0,0,0}
};

gTrainSuit[1001] = {
	 -- 键
	id =  1001,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  1,
	 -- 解锁等级
	unlockLevel =  4,
	 -- 套装ID
	suitId =  11012,
	 -- 品质组
	qualityArr =  {4,3,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  1,
	 -- 升级消耗
	cost =  {{1,301,192},{1,602,3}},
	 -- 属性
	attribute =  {0.05,0.05,0,0,0.05,0.05}
};

gTrainSuit[1002] = {
	 -- 键
	id =  1002,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  2,
	 -- 解锁等级
	unlockLevel =  8,
	 -- 套装ID
	suitId =  11022,
	 -- 品质组
	qualityArr =  {4,4,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  5,
	 -- 升级消耗
	cost =  {{1,301,451},{1,602,5}},
	 -- 属性
	attribute =  {0.1,0.1,0,0,0.1,0.1}
};

gTrainSuit[1003] = {
	 -- 键
	id =  1003,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  3,
	 -- 解锁等级
	unlockLevel =  12,
	 -- 套装ID
	suitId =  11032,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  10,
	 -- 升级消耗
	cost =  {{1,301,841},{1,602,6}},
	 -- 属性
	attribute =  {0.15,0.15,0,0,0.15,0.15}
};

gTrainSuit[1004] = {
	 -- 键
	id =  1004,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  4,
	 -- 解锁等级
	unlockLevel =  16,
	 -- 套装ID
	suitId =  11043,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  15,
	 -- 升级消耗
	cost =  {{1,301,1361},{1,602,8}},
	 -- 属性
	attribute =  {0.2,0.2,0,0,0.2,0.2}
};

gTrainSuit[1005] = {
	 -- 键
	id =  1005,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  5,
	 -- 解锁等级
	unlockLevel =  20,
	 -- 套装ID
	suitId =  11053,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  20,
	 -- 升级消耗
	cost =  {{1,301,2012},{1,602,9}},
	 -- 属性
	attribute =  {0.25,0.25,0,0,0.25,0.25}
};

gTrainSuit[1006] = {
	 -- 键
	id =  1006,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  6,
	 -- 解锁等级
	unlockLevel =  24,
	 -- 套装ID
	suitId =  11063,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  25,
	 -- 升级消耗
	cost =  {{1,301,2794},{1,602,11}},
	 -- 属性
	attribute =  {0.3,0.3,0,0,0.3,0.3}
};

gTrainSuit[1007] = {
	 -- 键
	id =  1007,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  7,
	 -- 解锁等级
	unlockLevel =  28,
	 -- 套装ID
	suitId =  11074,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  30,
	 -- 升级消耗
	cost =  {{1,301,3706},{1,602,12}},
	 -- 属性
	attribute =  {0.35,0.35,0,0,0.35,0.35}
};

gTrainSuit[1008] = {
	 -- 键
	id =  1008,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  8,
	 -- 解锁等级
	unlockLevel =  32,
	 -- 套装ID
	suitId =  11084,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  35,
	 -- 升级消耗
	cost =  {{1,301,4749},{1,602,14}},
	 -- 属性
	attribute =  {0.4,0.4,0,0,0.4,0.4}
};

gTrainSuit[1009] = {
	 -- 键
	id =  1009,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  9,
	 -- 解锁等级
	unlockLevel =  36,
	 -- 套装ID
	suitId =  11015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  40,
	 -- 升级消耗
	cost =  {{1,301,5923},{1,602,15}},
	 -- 属性
	attribute =  {0.45,0.45,0,0,0.45,0.45}
};

gTrainSuit[1010] = {
	 -- 键
	id =  1010,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  10,
	 -- 解锁等级
	unlockLevel =  40,
	 -- 套装ID
	suitId =  11025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  45,
	 -- 升级消耗
	cost =  {{1,301,7227},{1,602,17}},
	 -- 属性
	attribute =  {0.5,0.5,0,0,0.5,0.5}
};

gTrainSuit[1011] = {
	 -- 键
	id =  1011,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  11,
	 -- 解锁等级
	unlockLevel =  44,
	 -- 套装ID
	suitId =  11035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  50,
	 -- 升级消耗
	cost =  {{1,301,8662},{1,602,18}},
	 -- 属性
	attribute =  {0.55,0.55,0,0,0.55,0.55}
};

gTrainSuit[1012] = {
	 -- 键
	id =  1012,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  12,
	 -- 解锁等级
	unlockLevel =  48,
	 -- 套装ID
	suitId =  11045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  55,
	 -- 升级消耗
	cost =  {{1,301,10228},{1,602,20}},
	 -- 属性
	attribute =  {0.6,0.6,0,0,0.6,0.6}
};

gTrainSuit[1013] = {
	 -- 键
	id =  1013,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  13,
	 -- 解锁等级
	unlockLevel =  52,
	 -- 套装ID
	suitId =  11055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  60,
	 -- 升级消耗
	cost =  {{1,301,11924},{1,602,21}},
	 -- 属性
	attribute =  {0.65,0.65,0,0,0.65,0.65}
};

gTrainSuit[1014] = {
	 -- 键
	id =  1014,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  14,
	 -- 解锁等级
	unlockLevel =  56,
	 -- 套装ID
	suitId =  11065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  65,
	 -- 升级消耗
	cost =  {{1,301,13751},{1,602,23}},
	 -- 属性
	attribute =  {0.7,0.7,0,0,0.7,0.7}
};

gTrainSuit[1015] = {
	 -- 键
	id =  1015,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  15,
	 -- 解锁等级
	unlockLevel =  60,
	 -- 套装ID
	suitId =  11075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  70,
	 -- 升级消耗
	cost =  {{1,301,15709},{1,602,24}},
	 -- 属性
	attribute =  {0.75,0.75,0,0,0.75,0.75}
};

gTrainSuit[1016] = {
	 -- 键
	id =  1016,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  16,
	 -- 解锁等级
	unlockLevel =  64,
	 -- 套装ID
	suitId =  11085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  75,
	 -- 升级消耗
	cost =  {{1,301,17946},{1,602,26}},
	 -- 属性
	attribute =  {0.8,0.8,0,0,0.8,0.8}
};

gTrainSuit[1017] = {
	 -- 键
	id =  1017,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  17,
	 -- 解锁等级
	unlockLevel =  68,
	 -- 套装ID
	suitId =  11095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  80,
	 -- 升级消耗
	cost =  {{1,301,20501},{1,602,28}},
	 -- 属性
	attribute =  {0.85,0.85,0,0,0.85,0.85}
};

gTrainSuit[1018] = {
	 -- 键
	id =  1018,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  18,
	 -- 解锁等级
	unlockLevel =  72,
	 -- 套装ID
	suitId =  11015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  85,
	 -- 升级消耗
	cost =  {{1,301,23420},{1,602,30}},
	 -- 属性
	attribute =  {0.9,0.9,0,0,0.9,0.9}
};

gTrainSuit[1019] = {
	 -- 键
	id =  1019,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  19,
	 -- 解锁等级
	unlockLevel =  76,
	 -- 套装ID
	suitId =  11025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  90,
	 -- 升级消耗
	cost =  {{1,301,26755},{1,602,32}},
	 -- 属性
	attribute =  {0.95,0.95,0,0,0.95,0.95}
};

gTrainSuit[1020] = {
	 -- 键
	id =  1020,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  20,
	 -- 解锁等级
	unlockLevel =  80,
	 -- 套装ID
	suitId =  11035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  95,
	 -- 升级消耗
	cost =  {{1,301,30565},{1,602,34}},
	 -- 属性
	attribute =  {1,1,0,0,1,1}
};

gTrainSuit[1021] = {
	 -- 键
	id =  1021,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  21,
	 -- 解锁等级
	unlockLevel =  84,
	 -- 套装ID
	suitId =  11045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  100,
	 -- 升级消耗
	cost =  {{1,301,34917},{1,602,36}},
	 -- 属性
	attribute =  {1.05,1.05,0,0,1.05,1.05}
};

gTrainSuit[1022] = {
	 -- 键
	id =  1022,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  22,
	 -- 解锁等级
	unlockLevel =  88,
	 -- 套装ID
	suitId =  11055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  105,
	 -- 升级消耗
	cost =  {{1,301,39889},{1,602,38}},
	 -- 属性
	attribute =  {1.1,1.1,0,0,1.1,1.1}
};

gTrainSuit[1023] = {
	 -- 键
	id =  1023,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  23,
	 -- 解锁等级
	unlockLevel =  92,
	 -- 套装ID
	suitId =  11065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  110,
	 -- 升级消耗
	cost =  {{1,301,45568},{1,602,40}},
	 -- 属性
	attribute =  {1.15,1.15,0,0,1.15,1.15}
};

gTrainSuit[1024] = {
	 -- 键
	id =  1024,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  24,
	 -- 解锁等级
	unlockLevel =  96,
	 -- 套装ID
	suitId =  11075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  115,
	 -- 升级消耗
	cost =  {{1,301,52057},{1,602,42}},
	 -- 属性
	attribute =  {1.2,1.2,0,0,1.2,1.2}
};

gTrainSuit[1025] = {
	 -- 键
	id =  1025,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  25,
	 -- 解锁等级
	unlockLevel =  100,
	 -- 套装ID
	suitId =  11085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  120,
	 -- 升级消耗
	cost =  {{1,301,59469},{1,602,44}},
	 -- 属性
	attribute =  {1.25,1.25,0,0,1.25,1.25}
};

gTrainSuit[1026] = {
	 -- 键
	id =  1026,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  26,
	 -- 解锁等级
	unlockLevel =  104,
	 -- 套装ID
	suitId =  11095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  125,
	 -- 升级消耗
	cost =  {{1,301,67937},{1,602,46}},
	 -- 属性
	attribute =  {1.3,1.3,0,0,1.3,1.3}
};

gTrainSuit[1027] = {
	 -- 键
	id =  1027,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  27,
	 -- 解锁等级
	unlockLevel =  108,
	 -- 套装ID
	suitId =  11015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  130,
	 -- 升级消耗
	cost =  {{1,301,77610},{1,602,48}},
	 -- 属性
	attribute =  {1.35,1.35,0,0,1.35,1.35}
};

gTrainSuit[1028] = {
	 -- 键
	id =  1028,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  28,
	 -- 解锁等级
	unlockLevel =  112,
	 -- 套装ID
	suitId =  11025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  135,
	 -- 升级消耗
	cost =  {{1,301,88661},{1,602,50}},
	 -- 属性
	attribute =  {1.4,1.4,0,0,1.4,1.4}
};

gTrainSuit[1029] = {
	 -- 键
	id =  1029,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  29,
	 -- 解锁等级
	unlockLevel =  116,
	 -- 套装ID
	suitId =  11035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  140,
	 -- 升级消耗
	cost =  {{1,301,101286},{1,602,52}},
	 -- 属性
	attribute =  {1.45,1.45,0,0,1.45,1.45}
};

gTrainSuit[1030] = {
	 -- 键
	id =  1030,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  30,
	 -- 解锁等级
	unlockLevel =  120,
	 -- 套装ID
	suitId =  11045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  145,
	 -- 升级消耗
	cost =  {{1,301,115708},{1,602,54}},
	 -- 属性
	attribute =  {1.5,1.5,0,0,1.5,1.5}
};

gTrainSuit[1031] = {
	 -- 键
	id =  1031,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  31,
	 -- 解锁等级
	unlockLevel =  124,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  150,
	 -- 升级消耗
	cost =  {{1,301,116865},{1,602,58}},
	 -- 属性
	attribute =  {1.55,1.55,0,0,1.55,1.55}
};

gTrainSuit[1032] = {
	 -- 键
	id =  1032,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  32,
	 -- 解锁等级
	unlockLevel =  128,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  155,
	 -- 升级消耗
	cost =  {{1,301,118034},{1,602,62}},
	 -- 属性
	attribute =  {1.6,1.6,0,0,1.6,1.6}
};

gTrainSuit[1033] = {
	 -- 键
	id =  1033,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  33,
	 -- 解锁等级
	unlockLevel =  132,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  160,
	 -- 升级消耗
	cost =  {{1,301,119214},{1,602,66}},
	 -- 属性
	attribute =  {1.65,1.65,0,0,1.65,1.65}
};

gTrainSuit[1034] = {
	 -- 键
	id =  1034,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  34,
	 -- 解锁等级
	unlockLevel =  136,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  165,
	 -- 升级消耗
	cost =  {{1,301,120406},{1,602,70}},
	 -- 属性
	attribute =  {1.7,1.7,0,0,1.7,1.7}
};

gTrainSuit[1035] = {
	 -- 键
	id =  1035,
	 -- 职业
	profession =  1,
	 -- 训练等级
	level =  35,
	 -- 解锁等级
	unlockLevel =  140,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  170,
	 -- 升级消耗
	cost =  {{1,301,121610},{1,602,74}},
	 -- 属性
	attribute =  {1.75,1.75,0,0,1.75,1.75}
};

gTrainSuit[2000] = {
	 -- 键
	id =  2000,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  0,
	 -- 解锁等级
	unlockLevel =  0,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {},
	 -- 最低装备等级
	mineEquipmentLevel =  0,
	 -- 升级消耗
	cost =  {},
	 -- 属性
	attribute =  {0,0,0,0,0,0}
};

gTrainSuit[2001] = {
	 -- 键
	id =  2001,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  1,
	 -- 解锁等级
	unlockLevel =  4,
	 -- 套装ID
	suitId =  12012,
	 -- 品质组
	qualityArr =  {4,3,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  1,
	 -- 升级消耗
	cost =  {{1,301,192},{1,602,3}},
	 -- 属性
	attribute =  {0,0.05,0.05,0,0.05,0.05}
};

gTrainSuit[2002] = {
	 -- 键
	id =  2002,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  2,
	 -- 解锁等级
	unlockLevel =  8,
	 -- 套装ID
	suitId =  12022,
	 -- 品质组
	qualityArr =  {4,4,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  5,
	 -- 升级消耗
	cost =  {{1,301,451},{1,602,5}},
	 -- 属性
	attribute =  {0,0.1,0.1,0,0.1,0.1}
};

gTrainSuit[2003] = {
	 -- 键
	id =  2003,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  3,
	 -- 解锁等级
	unlockLevel =  12,
	 -- 套装ID
	suitId =  12032,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  10,
	 -- 升级消耗
	cost =  {{1,301,841},{1,602,6}},
	 -- 属性
	attribute =  {0,0.15,0.15,0,0.15,0.15}
};

gTrainSuit[2004] = {
	 -- 键
	id =  2004,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  4,
	 -- 解锁等级
	unlockLevel =  16,
	 -- 套装ID
	suitId =  12043,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  15,
	 -- 升级消耗
	cost =  {{1,301,1361},{1,602,8}},
	 -- 属性
	attribute =  {0,0.2,0.2,0,0.2,0.2}
};

gTrainSuit[2005] = {
	 -- 键
	id =  2005,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  5,
	 -- 解锁等级
	unlockLevel =  20,
	 -- 套装ID
	suitId =  12053,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  20,
	 -- 升级消耗
	cost =  {{1,301,2012},{1,602,9}},
	 -- 属性
	attribute =  {0,0.25,0.25,0,0.25,0.25}
};

gTrainSuit[2006] = {
	 -- 键
	id =  2006,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  6,
	 -- 解锁等级
	unlockLevel =  24,
	 -- 套装ID
	suitId =  12063,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  25,
	 -- 升级消耗
	cost =  {{1,301,2794},{1,602,11}},
	 -- 属性
	attribute =  {0,0.3,0.3,0,0.3,0.3}
};

gTrainSuit[2007] = {
	 -- 键
	id =  2007,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  7,
	 -- 解锁等级
	unlockLevel =  28,
	 -- 套装ID
	suitId =  12074,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  30,
	 -- 升级消耗
	cost =  {{1,301,3706},{1,602,12}},
	 -- 属性
	attribute =  {0,0.35,0.35,0,0.35,0.35}
};

gTrainSuit[2008] = {
	 -- 键
	id =  2008,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  8,
	 -- 解锁等级
	unlockLevel =  32,
	 -- 套装ID
	suitId =  12084,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  35,
	 -- 升级消耗
	cost =  {{1,301,4749},{1,602,14}},
	 -- 属性
	attribute =  {0,0.4,0.4,0,0.4,0.4}
};

gTrainSuit[2009] = {
	 -- 键
	id =  2009,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  9,
	 -- 解锁等级
	unlockLevel =  36,
	 -- 套装ID
	suitId =  12015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  40,
	 -- 升级消耗
	cost =  {{1,301,5923},{1,602,15}},
	 -- 属性
	attribute =  {0,0.45,0.45,0,0.45,0.45}
};

gTrainSuit[2010] = {
	 -- 键
	id =  2010,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  10,
	 -- 解锁等级
	unlockLevel =  40,
	 -- 套装ID
	suitId =  12025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  45,
	 -- 升级消耗
	cost =  {{1,301,7227},{1,602,17}},
	 -- 属性
	attribute =  {0,0.5,0.5,0,0.5,0.5}
};

gTrainSuit[2011] = {
	 -- 键
	id =  2011,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  11,
	 -- 解锁等级
	unlockLevel =  44,
	 -- 套装ID
	suitId =  12035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  50,
	 -- 升级消耗
	cost =  {{1,301,8662},{1,602,18}},
	 -- 属性
	attribute =  {0,0.55,0.55,0,0.55,0.55}
};

gTrainSuit[2012] = {
	 -- 键
	id =  2012,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  12,
	 -- 解锁等级
	unlockLevel =  48,
	 -- 套装ID
	suitId =  12045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  55,
	 -- 升级消耗
	cost =  {{1,301,10228},{1,602,20}},
	 -- 属性
	attribute =  {0,0.6,0.6,0,0.6,0.6}
};

gTrainSuit[2013] = {
	 -- 键
	id =  2013,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  13,
	 -- 解锁等级
	unlockLevel =  52,
	 -- 套装ID
	suitId =  12055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  60,
	 -- 升级消耗
	cost =  {{1,301,11924},{1,602,21}},
	 -- 属性
	attribute =  {0,0.65,0.65,0,0.65,0.65}
};

gTrainSuit[2014] = {
	 -- 键
	id =  2014,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  14,
	 -- 解锁等级
	unlockLevel =  56,
	 -- 套装ID
	suitId =  12065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  65,
	 -- 升级消耗
	cost =  {{1,301,13751},{1,602,23}},
	 -- 属性
	attribute =  {0,0.7,0.7,0,0.7,0.7}
};

gTrainSuit[2015] = {
	 -- 键
	id =  2015,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  15,
	 -- 解锁等级
	unlockLevel =  60,
	 -- 套装ID
	suitId =  12075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  70,
	 -- 升级消耗
	cost =  {{1,301,15709},{1,602,24}},
	 -- 属性
	attribute =  {0,0.75,0.75,0,0.75,0.75}
};

gTrainSuit[2016] = {
	 -- 键
	id =  2016,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  16,
	 -- 解锁等级
	unlockLevel =  64,
	 -- 套装ID
	suitId =  12085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  75,
	 -- 升级消耗
	cost =  {{1,301,17946},{1,602,26}},
	 -- 属性
	attribute =  {0,0.8,0.8,0,0.8,0.8}
};

gTrainSuit[2017] = {
	 -- 键
	id =  2017,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  17,
	 -- 解锁等级
	unlockLevel =  68,
	 -- 套装ID
	suitId =  12095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  80,
	 -- 升级消耗
	cost =  {{1,301,20501},{1,602,28}},
	 -- 属性
	attribute =  {0,0.85,0.85,0,0.85,0.85}
};

gTrainSuit[2018] = {
	 -- 键
	id =  2018,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  18,
	 -- 解锁等级
	unlockLevel =  72,
	 -- 套装ID
	suitId =  12015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  85,
	 -- 升级消耗
	cost =  {{1,301,23420},{1,602,30}},
	 -- 属性
	attribute =  {0,0.9,0.9,0,0.9,0.9}
};

gTrainSuit[2019] = {
	 -- 键
	id =  2019,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  19,
	 -- 解锁等级
	unlockLevel =  76,
	 -- 套装ID
	suitId =  12025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  90,
	 -- 升级消耗
	cost =  {{1,301,26755},{1,602,32}},
	 -- 属性
	attribute =  {0,0.95,0.95,0,0.95,0.95}
};

gTrainSuit[2020] = {
	 -- 键
	id =  2020,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  20,
	 -- 解锁等级
	unlockLevel =  80,
	 -- 套装ID
	suitId =  12035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  95,
	 -- 升级消耗
	cost =  {{1,301,30565},{1,602,34}},
	 -- 属性
	attribute =  {0,1,1,0,1,1}
};

gTrainSuit[2021] = {
	 -- 键
	id =  2021,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  21,
	 -- 解锁等级
	unlockLevel =  84,
	 -- 套装ID
	suitId =  12045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  100,
	 -- 升级消耗
	cost =  {{1,301,34917},{1,602,36}},
	 -- 属性
	attribute =  {0,1.05,1.05,0,1.05,1.05}
};

gTrainSuit[2022] = {
	 -- 键
	id =  2022,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  22,
	 -- 解锁等级
	unlockLevel =  88,
	 -- 套装ID
	suitId =  12055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  105,
	 -- 升级消耗
	cost =  {{1,301,39889},{1,602,38}},
	 -- 属性
	attribute =  {0,1.1,1.1,0,1.1,1.1}
};

gTrainSuit[2023] = {
	 -- 键
	id =  2023,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  23,
	 -- 解锁等级
	unlockLevel =  92,
	 -- 套装ID
	suitId =  12065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  110,
	 -- 升级消耗
	cost =  {{1,301,45568},{1,602,40}},
	 -- 属性
	attribute =  {0,1.15,1.15,0,1.15,1.15}
};

gTrainSuit[2024] = {
	 -- 键
	id =  2024,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  24,
	 -- 解锁等级
	unlockLevel =  96,
	 -- 套装ID
	suitId =  12075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  115,
	 -- 升级消耗
	cost =  {{1,301,52057},{1,602,42}},
	 -- 属性
	attribute =  {0,1.2,1.2,0,1.2,1.2}
};

gTrainSuit[2025] = {
	 -- 键
	id =  2025,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  25,
	 -- 解锁等级
	unlockLevel =  100,
	 -- 套装ID
	suitId =  12085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  120,
	 -- 升级消耗
	cost =  {{1,301,59469},{1,602,44}},
	 -- 属性
	attribute =  {0,1.25,1.25,0,1.25,1.25}
};

gTrainSuit[2026] = {
	 -- 键
	id =  2026,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  26,
	 -- 解锁等级
	unlockLevel =  104,
	 -- 套装ID
	suitId =  12095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  125,
	 -- 升级消耗
	cost =  {{1,301,67937},{1,602,46}},
	 -- 属性
	attribute =  {0,1.3,1.3,0,1.3,1.3}
};

gTrainSuit[2027] = {
	 -- 键
	id =  2027,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  27,
	 -- 解锁等级
	unlockLevel =  108,
	 -- 套装ID
	suitId =  12015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  130,
	 -- 升级消耗
	cost =  {{1,301,77610},{1,602,48}},
	 -- 属性
	attribute =  {0,1.35,1.35,0,1.35,1.35}
};

gTrainSuit[2028] = {
	 -- 键
	id =  2028,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  28,
	 -- 解锁等级
	unlockLevel =  112,
	 -- 套装ID
	suitId =  12025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  135,
	 -- 升级消耗
	cost =  {{1,301,88661},{1,602,50}},
	 -- 属性
	attribute =  {0,1.4,1.4,0,1.4,1.4}
};

gTrainSuit[2029] = {
	 -- 键
	id =  2029,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  29,
	 -- 解锁等级
	unlockLevel =  116,
	 -- 套装ID
	suitId =  12035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  140,
	 -- 升级消耗
	cost =  {{1,301,101286},{1,602,52}},
	 -- 属性
	attribute =  {0,1.45,1.45,0,1.45,1.45}
};

gTrainSuit[2030] = {
	 -- 键
	id =  2030,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  30,
	 -- 解锁等级
	unlockLevel =  120,
	 -- 套装ID
	suitId =  12045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  145,
	 -- 升级消耗
	cost =  {{1,301,115708},{1,602,54}},
	 -- 属性
	attribute =  {0,1.5,1.5,0,1.5,1.5}
};

gTrainSuit[2031] = {
	 -- 键
	id =  2031,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  31,
	 -- 解锁等级
	unlockLevel =  124,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  150,
	 -- 升级消耗
	cost =  {{1,301,116865},{1,602,58}},
	 -- 属性
	attribute =  {0,1.55,1.55,0,1.55,1.55}
};

gTrainSuit[2032] = {
	 -- 键
	id =  2032,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  32,
	 -- 解锁等级
	unlockLevel =  128,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  155,
	 -- 升级消耗
	cost =  {{1,301,118034},{1,602,62}},
	 -- 属性
	attribute =  {0,1.6,1.6,0,1.6,1.6}
};

gTrainSuit[2033] = {
	 -- 键
	id =  2033,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  33,
	 -- 解锁等级
	unlockLevel =  132,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  160,
	 -- 升级消耗
	cost =  {{1,301,119214},{1,602,66}},
	 -- 属性
	attribute =  {0,1.65,1.65,0,1.65,1.65}
};

gTrainSuit[2034] = {
	 -- 键
	id =  2034,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  34,
	 -- 解锁等级
	unlockLevel =  136,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  165,
	 -- 升级消耗
	cost =  {{1,301,120406},{1,602,70}},
	 -- 属性
	attribute =  {0,1.7,1.7,0,1.7,1.7}
};

gTrainSuit[2035] = {
	 -- 键
	id =  2035,
	 -- 职业
	profession =  2,
	 -- 训练等级
	level =  35,
	 -- 解锁等级
	unlockLevel =  140,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  170,
	 -- 升级消耗
	cost =  {{1,301,121610},{1,602,74}},
	 -- 属性
	attribute =  {0,1.75,1.75,0,1.75,1.75}
};

gTrainSuit[3000] = {
	 -- 键
	id =  3000,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  0,
	 -- 解锁等级
	unlockLevel =  0,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {},
	 -- 最低装备等级
	mineEquipmentLevel =  0,
	 -- 升级消耗
	cost =  {},
	 -- 属性
	attribute =  {0,0,0,0,0,0}
};

gTrainSuit[3001] = {
	 -- 键
	id =  3001,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  1,
	 -- 解锁等级
	unlockLevel =  4,
	 -- 套装ID
	suitId =  13012,
	 -- 品质组
	qualityArr =  {4,3,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  1,
	 -- 升级消耗
	cost =  {{1,301,192},{1,602,3}},
	 -- 属性
	attribute =  {0,0,0.05,0.05,0.05,0.05}
};

gTrainSuit[3002] = {
	 -- 键
	id =  3002,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  2,
	 -- 解锁等级
	unlockLevel =  8,
	 -- 套装ID
	suitId =  13022,
	 -- 品质组
	qualityArr =  {4,4,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  5,
	 -- 升级消耗
	cost =  {{1,301,451},{1,602,5}},
	 -- 属性
	attribute =  {0,0,0.1,0.1,0.1,0.1}
};

gTrainSuit[3003] = {
	 -- 键
	id =  3003,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  3,
	 -- 解锁等级
	unlockLevel =  12,
	 -- 套装ID
	suitId =  13032,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  10,
	 -- 升级消耗
	cost =  {{1,301,841},{1,602,6}},
	 -- 属性
	attribute =  {0,0,0.15,0.15,0.15,0.15}
};

gTrainSuit[3004] = {
	 -- 键
	id =  3004,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  4,
	 -- 解锁等级
	unlockLevel =  16,
	 -- 套装ID
	suitId =  13043,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  15,
	 -- 升级消耗
	cost =  {{1,301,1361},{1,602,8}},
	 -- 属性
	attribute =  {0,0,0.2,0.2,0.2,0.2}
};

gTrainSuit[3005] = {
	 -- 键
	id =  3005,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  5,
	 -- 解锁等级
	unlockLevel =  20,
	 -- 套装ID
	suitId =  13053,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  20,
	 -- 升级消耗
	cost =  {{1,301,2012},{1,602,9}},
	 -- 属性
	attribute =  {0,0,0.25,0.25,0.25,0.25}
};

gTrainSuit[3006] = {
	 -- 键
	id =  3006,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  6,
	 -- 解锁等级
	unlockLevel =  24,
	 -- 套装ID
	suitId =  13063,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  25,
	 -- 升级消耗
	cost =  {{1,301,2794},{1,602,11}},
	 -- 属性
	attribute =  {0,0,0.3,0.3,0.3,0.3}
};

gTrainSuit[3007] = {
	 -- 键
	id =  3007,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  7,
	 -- 解锁等级
	unlockLevel =  28,
	 -- 套装ID
	suitId =  13074,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  30,
	 -- 升级消耗
	cost =  {{1,301,3706},{1,602,12}},
	 -- 属性
	attribute =  {0,0,0.35,0.35,0.35,0.35}
};

gTrainSuit[3008] = {
	 -- 键
	id =  3008,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  8,
	 -- 解锁等级
	unlockLevel =  32,
	 -- 套装ID
	suitId =  13084,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  35,
	 -- 升级消耗
	cost =  {{1,301,4749},{1,602,14}},
	 -- 属性
	attribute =  {0,0,0.4,0.4,0.4,0.4}
};

gTrainSuit[3009] = {
	 -- 键
	id =  3009,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  9,
	 -- 解锁等级
	unlockLevel =  36,
	 -- 套装ID
	suitId =  13015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  40,
	 -- 升级消耗
	cost =  {{1,301,5923},{1,602,15}},
	 -- 属性
	attribute =  {0,0,0.45,0.45,0.45,0.45}
};

gTrainSuit[3010] = {
	 -- 键
	id =  3010,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  10,
	 -- 解锁等级
	unlockLevel =  40,
	 -- 套装ID
	suitId =  13025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  45,
	 -- 升级消耗
	cost =  {{1,301,7227},{1,602,17}},
	 -- 属性
	attribute =  {0,0,0.5,0.5,0.5,0.5}
};

gTrainSuit[3011] = {
	 -- 键
	id =  3011,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  11,
	 -- 解锁等级
	unlockLevel =  44,
	 -- 套装ID
	suitId =  13035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  50,
	 -- 升级消耗
	cost =  {{1,301,8662},{1,602,18}},
	 -- 属性
	attribute =  {0,0,0.55,0.55,0.55,0.55}
};

gTrainSuit[3012] = {
	 -- 键
	id =  3012,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  12,
	 -- 解锁等级
	unlockLevel =  48,
	 -- 套装ID
	suitId =  13045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  55,
	 -- 升级消耗
	cost =  {{1,301,10228},{1,602,20}},
	 -- 属性
	attribute =  {0,0,0.6,0.6,0.6,0.6}
};

gTrainSuit[3013] = {
	 -- 键
	id =  3013,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  13,
	 -- 解锁等级
	unlockLevel =  52,
	 -- 套装ID
	suitId =  13055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  60,
	 -- 升级消耗
	cost =  {{1,301,11924},{1,602,21}},
	 -- 属性
	attribute =  {0,0,0.65,0.65,0.65,0.65}
};

gTrainSuit[3014] = {
	 -- 键
	id =  3014,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  14,
	 -- 解锁等级
	unlockLevel =  56,
	 -- 套装ID
	suitId =  13065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  65,
	 -- 升级消耗
	cost =  {{1,301,13751},{1,602,23}},
	 -- 属性
	attribute =  {0,0,0.7,0.7,0.7,0.7}
};

gTrainSuit[3015] = {
	 -- 键
	id =  3015,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  15,
	 -- 解锁等级
	unlockLevel =  60,
	 -- 套装ID
	suitId =  13075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  70,
	 -- 升级消耗
	cost =  {{1,301,15709},{1,602,24}},
	 -- 属性
	attribute =  {0,0,0.75,0.75,0.75,0.75}
};

gTrainSuit[3016] = {
	 -- 键
	id =  3016,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  16,
	 -- 解锁等级
	unlockLevel =  64,
	 -- 套装ID
	suitId =  13085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  75,
	 -- 升级消耗
	cost =  {{1,301,17946},{1,602,26}},
	 -- 属性
	attribute =  {0,0,0.8,0.8,0.8,0.8}
};

gTrainSuit[3017] = {
	 -- 键
	id =  3017,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  17,
	 -- 解锁等级
	unlockLevel =  68,
	 -- 套装ID
	suitId =  13095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  80,
	 -- 升级消耗
	cost =  {{1,301,20501},{1,602,28}},
	 -- 属性
	attribute =  {0,0,0.85,0.85,0.85,0.85}
};

gTrainSuit[3018] = {
	 -- 键
	id =  3018,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  18,
	 -- 解锁等级
	unlockLevel =  72,
	 -- 套装ID
	suitId =  13015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  85,
	 -- 升级消耗
	cost =  {{1,301,23420},{1,602,30}},
	 -- 属性
	attribute =  {0,0,0.9,0.9,0.9,0.9}
};

gTrainSuit[3019] = {
	 -- 键
	id =  3019,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  19,
	 -- 解锁等级
	unlockLevel =  76,
	 -- 套装ID
	suitId =  13025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  90,
	 -- 升级消耗
	cost =  {{1,301,26755},{1,602,32}},
	 -- 属性
	attribute =  {0,0,0.95,0.95,0.95,0.95}
};

gTrainSuit[3020] = {
	 -- 键
	id =  3020,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  20,
	 -- 解锁等级
	unlockLevel =  80,
	 -- 套装ID
	suitId =  13035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  95,
	 -- 升级消耗
	cost =  {{1,301,30565},{1,602,34}},
	 -- 属性
	attribute =  {0,0,1,1,1,1}
};

gTrainSuit[3021] = {
	 -- 键
	id =  3021,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  21,
	 -- 解锁等级
	unlockLevel =  84,
	 -- 套装ID
	suitId =  13045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  100,
	 -- 升级消耗
	cost =  {{1,301,34917},{1,602,36}},
	 -- 属性
	attribute =  {0,0,1.05,1.05,1.05,1.05}
};

gTrainSuit[3022] = {
	 -- 键
	id =  3022,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  22,
	 -- 解锁等级
	unlockLevel =  88,
	 -- 套装ID
	suitId =  13055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  105,
	 -- 升级消耗
	cost =  {{1,301,39889},{1,602,38}},
	 -- 属性
	attribute =  {0,0,1.1,1.1,1.1,1.1}
};

gTrainSuit[3023] = {
	 -- 键
	id =  3023,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  23,
	 -- 解锁等级
	unlockLevel =  92,
	 -- 套装ID
	suitId =  13065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  110,
	 -- 升级消耗
	cost =  {{1,301,45568},{1,602,40}},
	 -- 属性
	attribute =  {0,0,1.15,1.15,1.15,1.15}
};

gTrainSuit[3024] = {
	 -- 键
	id =  3024,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  24,
	 -- 解锁等级
	unlockLevel =  96,
	 -- 套装ID
	suitId =  13075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  115,
	 -- 升级消耗
	cost =  {{1,301,52057},{1,602,42}},
	 -- 属性
	attribute =  {0,0,1.2,1.2,1.2,1.2}
};

gTrainSuit[3025] = {
	 -- 键
	id =  3025,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  25,
	 -- 解锁等级
	unlockLevel =  100,
	 -- 套装ID
	suitId =  13085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  120,
	 -- 升级消耗
	cost =  {{1,301,59469},{1,602,44}},
	 -- 属性
	attribute =  {0,0,1.25,1.25,1.25,1.25}
};

gTrainSuit[3026] = {
	 -- 键
	id =  3026,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  26,
	 -- 解锁等级
	unlockLevel =  104,
	 -- 套装ID
	suitId =  13095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  125,
	 -- 升级消耗
	cost =  {{1,301,67937},{1,602,46}},
	 -- 属性
	attribute =  {0,0,1.3,1.3,1.3,1.3}
};

gTrainSuit[3027] = {
	 -- 键
	id =  3027,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  27,
	 -- 解锁等级
	unlockLevel =  108,
	 -- 套装ID
	suitId =  13015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  130,
	 -- 升级消耗
	cost =  {{1,301,77610},{1,602,48}},
	 -- 属性
	attribute =  {0,0,1.35,1.35,1.35,1.35}
};

gTrainSuit[3028] = {
	 -- 键
	id =  3028,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  28,
	 -- 解锁等级
	unlockLevel =  112,
	 -- 套装ID
	suitId =  13025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  135,
	 -- 升级消耗
	cost =  {{1,301,88661},{1,602,50}},
	 -- 属性
	attribute =  {0,0,1.4,1.4,1.4,1.4}
};

gTrainSuit[3029] = {
	 -- 键
	id =  3029,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  29,
	 -- 解锁等级
	unlockLevel =  116,
	 -- 套装ID
	suitId =  13035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  140,
	 -- 升级消耗
	cost =  {{1,301,101286},{1,602,52}},
	 -- 属性
	attribute =  {0,0,1.45,1.45,1.45,1.45}
};

gTrainSuit[3030] = {
	 -- 键
	id =  3030,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  30,
	 -- 解锁等级
	unlockLevel =  120,
	 -- 套装ID
	suitId =  13045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  145,
	 -- 升级消耗
	cost =  {{1,301,115708},{1,602,54}},
	 -- 属性
	attribute =  {0,0,1.5,1.5,1.5,1.5}
};

gTrainSuit[3031] = {
	 -- 键
	id =  3031,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  31,
	 -- 解锁等级
	unlockLevel =  124,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  150,
	 -- 升级消耗
	cost =  {{1,301,116865},{1,602,58}},
	 -- 属性
	attribute =  {0,0,1.55,1.55,1.55,1.55}
};

gTrainSuit[3032] = {
	 -- 键
	id =  3032,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  32,
	 -- 解锁等级
	unlockLevel =  128,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  155,
	 -- 升级消耗
	cost =  {{1,301,118034},{1,602,62}},
	 -- 属性
	attribute =  {0,0,1.6,1.6,1.6,1.6}
};

gTrainSuit[3033] = {
	 -- 键
	id =  3033,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  33,
	 -- 解锁等级
	unlockLevel =  132,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  160,
	 -- 升级消耗
	cost =  {{1,301,119214},{1,602,66}},
	 -- 属性
	attribute =  {0,0,1.65,1.65,1.65,1.65}
};

gTrainSuit[3034] = {
	 -- 键
	id =  3034,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  34,
	 -- 解锁等级
	unlockLevel =  136,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  165,
	 -- 升级消耗
	cost =  {{1,301,120406},{1,602,70}},
	 -- 属性
	attribute =  {0,0,1.7,1.7,1.7,1.7}
};

gTrainSuit[3035] = {
	 -- 键
	id =  3035,
	 -- 职业
	profession =  3,
	 -- 训练等级
	level =  35,
	 -- 解锁等级
	unlockLevel =  140,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  170,
	 -- 升级消耗
	cost =  {{1,301,121610},{1,602,74}},
	 -- 属性
	attribute =  {0,0,1.75,1.75,1.75,1.75}
};

gTrainSuit[4000] = {
	 -- 键
	id =  4000,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  0,
	 -- 解锁等级
	unlockLevel =  0,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {},
	 -- 最低装备等级
	mineEquipmentLevel =  0,
	 -- 升级消耗
	cost =  {},
	 -- 属性
	attribute =  {0,0,0,0,0,0}
};

gTrainSuit[4001] = {
	 -- 键
	id =  4001,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  1,
	 -- 解锁等级
	unlockLevel =  4,
	 -- 套装ID
	suitId =  14012,
	 -- 品质组
	qualityArr =  {4,3,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  1,
	 -- 升级消耗
	cost =  {{1,301,192},{1,602,3}},
	 -- 属性
	attribute =  {0.05,0,0,0.05,0.05,0.05}
};

gTrainSuit[4002] = {
	 -- 键
	id =  4002,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  2,
	 -- 解锁等级
	unlockLevel =  8,
	 -- 套装ID
	suitId =  14022,
	 -- 品质组
	qualityArr =  {4,4,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  5,
	 -- 升级消耗
	cost =  {{1,301,451},{1,602,5}},
	 -- 属性
	attribute =  {0.1,0,0,0.1,0.1,0.1}
};

gTrainSuit[4003] = {
	 -- 键
	id =  4003,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  3,
	 -- 解锁等级
	unlockLevel =  12,
	 -- 套装ID
	suitId =  14032,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  10,
	 -- 升级消耗
	cost =  {{1,301,841},{1,602,6}},
	 -- 属性
	attribute =  {0.15,0,0,0.15,0.15,0.15}
};

gTrainSuit[4004] = {
	 -- 键
	id =  4004,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  4,
	 -- 解锁等级
	unlockLevel =  16,
	 -- 套装ID
	suitId =  14043,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  15,
	 -- 升级消耗
	cost =  {{1,301,1361},{1,602,8}},
	 -- 属性
	attribute =  {0.2,0,0,0.2,0.2,0.2}
};

gTrainSuit[4005] = {
	 -- 键
	id =  4005,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  5,
	 -- 解锁等级
	unlockLevel =  20,
	 -- 套装ID
	suitId =  14053,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  20,
	 -- 升级消耗
	cost =  {{1,301,2012},{1,602,9}},
	 -- 属性
	attribute =  {0.25,0,0,0.25,0.25,0.25}
};

gTrainSuit[4006] = {
	 -- 键
	id =  4006,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  6,
	 -- 解锁等级
	unlockLevel =  24,
	 -- 套装ID
	suitId =  14063,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  25,
	 -- 升级消耗
	cost =  {{1,301,2794},{1,602,11}},
	 -- 属性
	attribute =  {0.3,0,0,0.3,0.3,0.3}
};

gTrainSuit[4007] = {
	 -- 键
	id =  4007,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  7,
	 -- 解锁等级
	unlockLevel =  28,
	 -- 套装ID
	suitId =  14074,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  30,
	 -- 升级消耗
	cost =  {{1,301,3706},{1,602,12}},
	 -- 属性
	attribute =  {0.35,0,0,0.35,0.35,0.35}
};

gTrainSuit[4008] = {
	 -- 键
	id =  4008,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  8,
	 -- 解锁等级
	unlockLevel =  32,
	 -- 套装ID
	suitId =  14084,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  35,
	 -- 升级消耗
	cost =  {{1,301,4749},{1,602,14}},
	 -- 属性
	attribute =  {0.4,0,0,0.4,0.4,0.4}
};

gTrainSuit[4009] = {
	 -- 键
	id =  4009,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  9,
	 -- 解锁等级
	unlockLevel =  36,
	 -- 套装ID
	suitId =  14015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  40,
	 -- 升级消耗
	cost =  {{1,301,5923},{1,602,15}},
	 -- 属性
	attribute =  {0.45,0,0,0.45,0.45,0.45}
};

gTrainSuit[4010] = {
	 -- 键
	id =  4010,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  10,
	 -- 解锁等级
	unlockLevel =  40,
	 -- 套装ID
	suitId =  14025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  45,
	 -- 升级消耗
	cost =  {{1,301,7227},{1,602,17}},
	 -- 属性
	attribute =  {0.5,0,0,0.5,0.5,0.5}
};

gTrainSuit[4011] = {
	 -- 键
	id =  4011,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  11,
	 -- 解锁等级
	unlockLevel =  44,
	 -- 套装ID
	suitId =  14035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  50,
	 -- 升级消耗
	cost =  {{1,301,8662},{1,602,18}},
	 -- 属性
	attribute =  {0.55,0,0,0.55,0.55,0.55}
};

gTrainSuit[4012] = {
	 -- 键
	id =  4012,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  12,
	 -- 解锁等级
	unlockLevel =  48,
	 -- 套装ID
	suitId =  14045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  55,
	 -- 升级消耗
	cost =  {{1,301,10228},{1,602,20}},
	 -- 属性
	attribute =  {0.6,0,0,0.6,0.6,0.6}
};

gTrainSuit[4013] = {
	 -- 键
	id =  4013,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  13,
	 -- 解锁等级
	unlockLevel =  52,
	 -- 套装ID
	suitId =  14055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  60,
	 -- 升级消耗
	cost =  {{1,301,11924},{1,602,21}},
	 -- 属性
	attribute =  {0.65,0,0,0.65,0.65,0.65}
};

gTrainSuit[4014] = {
	 -- 键
	id =  4014,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  14,
	 -- 解锁等级
	unlockLevel =  56,
	 -- 套装ID
	suitId =  14065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  65,
	 -- 升级消耗
	cost =  {{1,301,13751},{1,602,23}},
	 -- 属性
	attribute =  {0.7,0,0,0.7,0.7,0.7}
};

gTrainSuit[4015] = {
	 -- 键
	id =  4015,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  15,
	 -- 解锁等级
	unlockLevel =  60,
	 -- 套装ID
	suitId =  14075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  70,
	 -- 升级消耗
	cost =  {{1,301,15709},{1,602,24}},
	 -- 属性
	attribute =  {0.75,0,0,0.75,0.75,0.75}
};

gTrainSuit[4016] = {
	 -- 键
	id =  4016,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  16,
	 -- 解锁等级
	unlockLevel =  64,
	 -- 套装ID
	suitId =  14085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  75,
	 -- 升级消耗
	cost =  {{1,301,17946},{1,602,26}},
	 -- 属性
	attribute =  {0.8,0,0,0.8,0.8,0.8}
};

gTrainSuit[4017] = {
	 -- 键
	id =  4017,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  17,
	 -- 解锁等级
	unlockLevel =  68,
	 -- 套装ID
	suitId =  14095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  80,
	 -- 升级消耗
	cost =  {{1,301,20501},{1,602,28}},
	 -- 属性
	attribute =  {0.85,0,0,0.85,0.85,0.85}
};

gTrainSuit[4018] = {
	 -- 键
	id =  4018,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  18,
	 -- 解锁等级
	unlockLevel =  72,
	 -- 套装ID
	suitId =  14015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  85,
	 -- 升级消耗
	cost =  {{1,301,23420},{1,602,30}},
	 -- 属性
	attribute =  {0.9,0,0,0.9,0.9,0.9}
};

gTrainSuit[4019] = {
	 -- 键
	id =  4019,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  19,
	 -- 解锁等级
	unlockLevel =  76,
	 -- 套装ID
	suitId =  14025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  90,
	 -- 升级消耗
	cost =  {{1,301,26755},{1,602,32}},
	 -- 属性
	attribute =  {0.95,0,0,0.95,0.95,0.95}
};

gTrainSuit[4020] = {
	 -- 键
	id =  4020,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  20,
	 -- 解锁等级
	unlockLevel =  80,
	 -- 套装ID
	suitId =  14035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  95,
	 -- 升级消耗
	cost =  {{1,301,30565},{1,602,34}},
	 -- 属性
	attribute =  {1,0,0,1,1,1}
};

gTrainSuit[4021] = {
	 -- 键
	id =  4021,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  21,
	 -- 解锁等级
	unlockLevel =  84,
	 -- 套装ID
	suitId =  14045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  100,
	 -- 升级消耗
	cost =  {{1,301,34917},{1,602,36}},
	 -- 属性
	attribute =  {1.05,0,0,1.05,1.05,1.05}
};

gTrainSuit[4022] = {
	 -- 键
	id =  4022,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  22,
	 -- 解锁等级
	unlockLevel =  88,
	 -- 套装ID
	suitId =  14055,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  105,
	 -- 升级消耗
	cost =  {{1,301,39889},{1,602,38}},
	 -- 属性
	attribute =  {1.1,0,0,1.1,1.1,1.1}
};

gTrainSuit[4023] = {
	 -- 键
	id =  4023,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  23,
	 -- 解锁等级
	unlockLevel =  92,
	 -- 套装ID
	suitId =  14065,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  110,
	 -- 升级消耗
	cost =  {{1,301,45568},{1,602,40}},
	 -- 属性
	attribute =  {1.15,0,0,1.15,1.15,1.15}
};

gTrainSuit[4024] = {
	 -- 键
	id =  4024,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  24,
	 -- 解锁等级
	unlockLevel =  96,
	 -- 套装ID
	suitId =  14075,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  115,
	 -- 升级消耗
	cost =  {{1,301,52057},{1,602,42}},
	 -- 属性
	attribute =  {1.2,0,0,1.2,1.2,1.2}
};

gTrainSuit[4025] = {
	 -- 键
	id =  4025,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  25,
	 -- 解锁等级
	unlockLevel =  100,
	 -- 套装ID
	suitId =  14085,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  120,
	 -- 升级消耗
	cost =  {{1,301,59469},{1,602,44}},
	 -- 属性
	attribute =  {1.25,0,0,1.25,1.25,1.25}
};

gTrainSuit[4026] = {
	 -- 键
	id =  4026,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  26,
	 -- 解锁等级
	unlockLevel =  104,
	 -- 套装ID
	suitId =  14095,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  125,
	 -- 升级消耗
	cost =  {{1,301,67937},{1,602,46}},
	 -- 属性
	attribute =  {1.3,0,0,1.3,1.3,1.3}
};

gTrainSuit[4027] = {
	 -- 键
	id =  4027,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  27,
	 -- 解锁等级
	unlockLevel =  108,
	 -- 套装ID
	suitId =  14015,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  130,
	 -- 升级消耗
	cost =  {{1,301,77610},{1,602,48}},
	 -- 属性
	attribute =  {1.35,0,0,1.35,1.35,1.35}
};

gTrainSuit[4028] = {
	 -- 键
	id =  4028,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  28,
	 -- 解锁等级
	unlockLevel =  112,
	 -- 套装ID
	suitId =  14025,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  135,
	 -- 升级消耗
	cost =  {{1,301,88661},{1,602,50}},
	 -- 属性
	attribute =  {1.4,0,0,1.4,1.4,1.4}
};

gTrainSuit[4029] = {
	 -- 键
	id =  4029,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  29,
	 -- 解锁等级
	unlockLevel =  116,
	 -- 套装ID
	suitId =  14035,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  140,
	 -- 升级消耗
	cost =  {{1,301,101286},{1,602,52}},
	 -- 属性
	attribute =  {1.45,0,0,1.45,1.45,1.45}
};

gTrainSuit[4030] = {
	 -- 键
	id =  4030,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  30,
	 -- 解锁等级
	unlockLevel =  120,
	 -- 套装ID
	suitId =  14045,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  145,
	 -- 升级消耗
	cost =  {{1,301,115708},{1,602,54}},
	 -- 属性
	attribute =  {1.5,0,0,1.5,1.5,1.5}
};

gTrainSuit[4031] = {
	 -- 键
	id =  4031,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  31,
	 -- 解锁等级
	unlockLevel =  124,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  150,
	 -- 升级消耗
	cost =  {{1,301,116865},{1,602,58}},
	 -- 属性
	attribute =  {1.55,0,0,1.55,1.55,1.55}
};

gTrainSuit[4032] = {
	 -- 键
	id =  4032,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  32,
	 -- 解锁等级
	unlockLevel =  128,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  155,
	 -- 升级消耗
	cost =  {{1,301,118034},{1,602,62}},
	 -- 属性
	attribute =  {1.6,0,0,1.6,1.6,1.6}
};

gTrainSuit[4033] = {
	 -- 键
	id =  4033,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  33,
	 -- 解锁等级
	unlockLevel =  132,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  160,
	 -- 升级消耗
	cost =  {{1,301,119214},{1,602,66}},
	 -- 属性
	attribute =  {1.65,0,0,1.65,1.65,1.65}
};

gTrainSuit[4034] = {
	 -- 键
	id =  4034,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  34,
	 -- 解锁等级
	unlockLevel =  136,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  165,
	 -- 升级消耗
	cost =  {{1,301,120406},{1,602,70}},
	 -- 属性
	attribute =  {1.7,0,0,1.7,1.7,1.7}
};

gTrainSuit[4035] = {
	 -- 键
	id =  4035,
	 -- 职业
	profession =  4,
	 -- 训练等级
	level =  35,
	 -- 解锁等级
	unlockLevel =  140,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  170,
	 -- 升级消耗
	cost =  {{1,301,121610},{1,602,74}},
	 -- 属性
	attribute =  {1.75,0,0,1.75,1.75,1.75}
};

gTrainSuit[5000] = {
	 -- 键
	id =  5000,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  0,
	 -- 解锁等级
	unlockLevel =  0,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {},
	 -- 最低装备等级
	mineEquipmentLevel =  0,
	 -- 升级消耗
	cost =  {},
	 -- 属性
	attribute =  {0,0,0,0,0,0}
};

gTrainSuit[5001] = {
	 -- 键
	id =  5001,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  1,
	 -- 解锁等级
	unlockLevel =  4,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {4,3,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  1,
	 -- 升级消耗
	cost =  {{1,301,192},{1,602,3}},
	 -- 属性
	attribute =  {0.05,0,0.05,0,0.05,0.05}
};

gTrainSuit[5002] = {
	 -- 键
	id =  5002,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  2,
	 -- 解锁等级
	unlockLevel =  8,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {4,4,3,3,3,2,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  5,
	 -- 升级消耗
	cost =  {{1,301,451},{1,602,5}},
	 -- 属性
	attribute =  {0.1,0,0.1,0,0.1,0.1}
};

gTrainSuit[5003] = {
	 -- 键
	id =  5003,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  3,
	 -- 解锁等级
	unlockLevel =  12,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  10,
	 -- 升级消耗
	cost =  {{1,301,841},{1,602,6}},
	 -- 属性
	attribute =  {0.15,0,0.15,0,0.15,0.15}
};

gTrainSuit[5004] = {
	 -- 键
	id =  5004,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  4,
	 -- 解锁等级
	unlockLevel =  16,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  15,
	 -- 升级消耗
	cost =  {{1,301,1361},{1,602,8}},
	 -- 属性
	attribute =  {0.2,0,0.2,0,0.2,0.2}
};

gTrainSuit[5005] = {
	 -- 键
	id =  5005,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  5,
	 -- 解锁等级
	unlockLevel =  20,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  20,
	 -- 升级消耗
	cost =  {{1,301,2012},{1,602,9}},
	 -- 属性
	attribute =  {0.25,0,0.25,0,0.25,0.25}
};

gTrainSuit[5006] = {
	 -- 键
	id =  5006,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  6,
	 -- 解锁等级
	unlockLevel =  24,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  25,
	 -- 升级消耗
	cost =  {{1,301,2794},{1,602,11}},
	 -- 属性
	attribute =  {0.3,0,0.3,0,0.3,0.3}
};

gTrainSuit[5007] = {
	 -- 键
	id =  5007,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  7,
	 -- 解锁等级
	unlockLevel =  28,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  30,
	 -- 升级消耗
	cost =  {{1,301,3706},{1,602,12}},
	 -- 属性
	attribute =  {0.35,0,0.35,0,0.35,0.35}
};

gTrainSuit[5008] = {
	 -- 键
	id =  5008,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  8,
	 -- 解锁等级
	unlockLevel =  32,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  35,
	 -- 升级消耗
	cost =  {{1,301,4749},{1,602,14}},
	 -- 属性
	attribute =  {0.4,0,0.4,0,0.4,0.4}
};

gTrainSuit[5009] = {
	 -- 键
	id =  5009,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  9,
	 -- 解锁等级
	unlockLevel =  36,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  40,
	 -- 升级消耗
	cost =  {{1,301,5923},{1,602,15}},
	 -- 属性
	attribute =  {0.45,0,0.45,0,0.45,0.45}
};

gTrainSuit[5010] = {
	 -- 键
	id =  5010,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  10,
	 -- 解锁等级
	unlockLevel =  40,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  45,
	 -- 升级消耗
	cost =  {{1,301,7227},{1,602,17}},
	 -- 属性
	attribute =  {0.5,0,0.5,0,0.5,0.5}
};

gTrainSuit[5011] = {
	 -- 键
	id =  5011,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  11,
	 -- 解锁等级
	unlockLevel =  44,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  50,
	 -- 升级消耗
	cost =  {{1,301,8662},{1,602,18}},
	 -- 属性
	attribute =  {0.55,0,0.55,0,0.55,0.55}
};

gTrainSuit[5012] = {
	 -- 键
	id =  5012,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  12,
	 -- 解锁等级
	unlockLevel =  48,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  55,
	 -- 升级消耗
	cost =  {{1,301,10228},{1,602,20}},
	 -- 属性
	attribute =  {0.6,0,0.6,0,0.6,0.6}
};

gTrainSuit[5013] = {
	 -- 键
	id =  5013,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  13,
	 -- 解锁等级
	unlockLevel =  52,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  60,
	 -- 升级消耗
	cost =  {{1,301,11924},{1,602,21}},
	 -- 属性
	attribute =  {0.65,0,0.65,0,0.65,0.65}
};

gTrainSuit[5014] = {
	 -- 键
	id =  5014,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  14,
	 -- 解锁等级
	unlockLevel =  56,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  65,
	 -- 升级消耗
	cost =  {{1,301,13751},{1,602,23}},
	 -- 属性
	attribute =  {0.7,0,0.7,0,0.7,0.7}
};

gTrainSuit[5015] = {
	 -- 键
	id =  5015,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  15,
	 -- 解锁等级
	unlockLevel =  60,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  70,
	 -- 升级消耗
	cost =  {{1,301,15709},{1,602,24}},
	 -- 属性
	attribute =  {0.75,0,0.75,0,0.75,0.75}
};

gTrainSuit[5016] = {
	 -- 键
	id =  5016,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  16,
	 -- 解锁等级
	unlockLevel =  64,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  75,
	 -- 升级消耗
	cost =  {{1,301,17946},{1,602,26}},
	 -- 属性
	attribute =  {0.8,0,0.8,0,0.8,0.8}
};

gTrainSuit[5017] = {
	 -- 键
	id =  5017,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  17,
	 -- 解锁等级
	unlockLevel =  68,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  80,
	 -- 升级消耗
	cost =  {{1,301,20501},{1,602,28}},
	 -- 属性
	attribute =  {0.85,0,0.85,0,0.85,0.85}
};

gTrainSuit[5018] = {
	 -- 键
	id =  5018,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  18,
	 -- 解锁等级
	unlockLevel =  72,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  85,
	 -- 升级消耗
	cost =  {{1,301,23420},{1,602,30}},
	 -- 属性
	attribute =  {0.9,0,0.9,0,0.9,0.9}
};

gTrainSuit[5019] = {
	 -- 键
	id =  5019,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  19,
	 -- 解锁等级
	unlockLevel =  76,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  90,
	 -- 升级消耗
	cost =  {{1,301,26755},{1,602,32}},
	 -- 属性
	attribute =  {0.95,0,0.95,0,0.95,0.95}
};

gTrainSuit[5020] = {
	 -- 键
	id =  5020,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  20,
	 -- 解锁等级
	unlockLevel =  80,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  95,
	 -- 升级消耗
	cost =  {{1,301,30565},{1,602,34}},
	 -- 属性
	attribute =  {1,0,1,0,1,1}
};

gTrainSuit[5021] = {
	 -- 键
	id =  5021,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  21,
	 -- 解锁等级
	unlockLevel =  84,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  100,
	 -- 升级消耗
	cost =  {{1,301,34917},{1,602,36}},
	 -- 属性
	attribute =  {1.05,0,1.05,0,1.05,1.05}
};

gTrainSuit[5022] = {
	 -- 键
	id =  5022,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  22,
	 -- 解锁等级
	unlockLevel =  88,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  105,
	 -- 升级消耗
	cost =  {{1,301,39889},{1,602,38}},
	 -- 属性
	attribute =  {1.1,0,1.1,0,1.1,1.1}
};

gTrainSuit[5023] = {
	 -- 键
	id =  5023,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  23,
	 -- 解锁等级
	unlockLevel =  92,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  110,
	 -- 升级消耗
	cost =  {{1,301,45568},{1,602,40}},
	 -- 属性
	attribute =  {1.15,0,1.15,0,1.15,1.15}
};

gTrainSuit[5024] = {
	 -- 键
	id =  5024,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  24,
	 -- 解锁等级
	unlockLevel =  96,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  115,
	 -- 升级消耗
	cost =  {{1,301,52057},{1,602,42}},
	 -- 属性
	attribute =  {1.2,0,1.2,0,1.2,1.2}
};

gTrainSuit[5025] = {
	 -- 键
	id =  5025,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  25,
	 -- 解锁等级
	unlockLevel =  100,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  120,
	 -- 升级消耗
	cost =  {{1,301,59469},{1,602,44}},
	 -- 属性
	attribute =  {1.25,0,1.25,0,1.25,1.25}
};

gTrainSuit[5026] = {
	 -- 键
	id =  5026,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  26,
	 -- 解锁等级
	unlockLevel =  104,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  125,
	 -- 升级消耗
	cost =  {{1,301,67937},{1,602,46}},
	 -- 属性
	attribute =  {1.3,0,1.3,0,1.3,1.3}
};

gTrainSuit[5027] = {
	 -- 键
	id =  5027,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  27,
	 -- 解锁等级
	unlockLevel =  108,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  130,
	 -- 升级消耗
	cost =  {{1,301,77610},{1,602,48}},
	 -- 属性
	attribute =  {1.35,0,1.35,0,1.35,1.35}
};

gTrainSuit[5028] = {
	 -- 键
	id =  5028,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  28,
	 -- 解锁等级
	unlockLevel =  112,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  135,
	 -- 升级消耗
	cost =  {{1,301,88661},{1,602,50}},
	 -- 属性
	attribute =  {1.4,0,1.4,0,1.4,1.4}
};

gTrainSuit[5029] = {
	 -- 键
	id =  5029,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  29,
	 -- 解锁等级
	unlockLevel =  116,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  140,
	 -- 升级消耗
	cost =  {{1,301,101286},{1,602,52}},
	 -- 属性
	attribute =  {1.45,0,1.45,0,1.45,1.45}
};

gTrainSuit[5030] = {
	 -- 键
	id =  5030,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  30,
	 -- 解锁等级
	unlockLevel =  120,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  145,
	 -- 升级消耗
	cost =  {{1,301,115708},{1,602,54}},
	 -- 属性
	attribute =  {1.5,0,1.5,0,1.5,1.5}
};

gTrainSuit[5031] = {
	 -- 键
	id =  5031,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  31,
	 -- 解锁等级
	unlockLevel =  124,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  150,
	 -- 升级消耗
	cost =  {{1,301,116865},{1,602,58}},
	 -- 属性
	attribute =  {1.55,0,1.55,0,1.55,1.55}
};

gTrainSuit[5032] = {
	 -- 键
	id =  5032,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  32,
	 -- 解锁等级
	unlockLevel =  128,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  155,
	 -- 升级消耗
	cost =  {{1,301,118034},{1,602,62}},
	 -- 属性
	attribute =  {1.6,0,1.6,0,1.6,1.6}
};

gTrainSuit[5033] = {
	 -- 键
	id =  5033,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  33,
	 -- 解锁等级
	unlockLevel =  132,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  160,
	 -- 升级消耗
	cost =  {{1,301,119214},{1,602,66}},
	 -- 属性
	attribute =  {1.65,0,1.65,0,1.65,1.65}
};

gTrainSuit[5034] = {
	 -- 键
	id =  5034,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  34,
	 -- 解锁等级
	unlockLevel =  136,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  165,
	 -- 升级消耗
	cost =  {{1,301,120406},{1,602,70}},
	 -- 属性
	attribute =  {1.7,0,1.7,0,1.7,1.7}
};

gTrainSuit[5035] = {
	 -- 键
	id =  5035,
	 -- 职业
	profession =  5,
	 -- 训练等级
	level =  35,
	 -- 解锁等级
	unlockLevel =  140,
	 -- 套装ID
	suitId =  0,
	 -- 品质组
	qualityArr =  {5,4,4,3,3,3,2,2},
	 -- 最低装备等级
	mineEquipmentLevel =  170,
	 -- 升级消耗
	cost =  {{1,301,121610},{1,602,74}},
	 -- 属性
	attribute =  {1.75,0,1.75,0,1.75,1.75}
};

return gTrainSuit
