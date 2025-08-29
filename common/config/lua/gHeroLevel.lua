
-- gHeroLevel.xlsx 英雄等级表
local gHeroLevel = {};

-- 数量
gHeroLevel.count = 400;

-- key数组
gHeroLevel.keys = {1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1016,1017,1018,1019,1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1046,1047,1048,1049,1050,1051,1052,1053,1054,1055,1056,1057,1058,1059,1060,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079,1080,2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,2011,2012,2013,2014,2015,2016,2017,2018,2019,2020,2021,2022,2023,2024,2025,2026,2027,2028,2029,2030,2031,2032,2033,2034,2035,2036,2037,2038,2039,2040,2041,2042,2043,2044,2045,2046,2047,2048,2049,2050,2051,2052,2053,2054,2055,2056,2057,2058,2059,2060,2061,2062,2063,2064,2065,2066,2067,2068,2069,2070,2071,2072,2073,2074,2075,2076,2077,2078,2079,2080,3001,3002,3003,3004,3005,3006,3007,3008,3009,3010,3011,3012,3013,3014,3015,3016,3017,3018,3019,3020,3021,3022,3023,3024,3025,3026,3027,3028,3029,3030,3031,3032,3033,3034,3035,3036,3037,3038,3039,3040,3041,3042,3043,3044,3045,3046,3047,3048,3049,3050,3051,3052,3053,3054,3055,3056,3057,3058,3059,3060,3061,3062,3063,3064,3065,3066,3067,3068,3069,3070,3071,3072,3073,3074,3075,3076,3077,3078,3079,3080,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4013,4014,4015,4016,4017,4018,4019,4020,4021,4022,4023,4024,4025,4026,4027,4028,4029,4030,4031,4032,4033,4034,4035,4036,4037,4038,4039,4040,4041,4042,4043,4044,4045,4046,4047,4048,4049,4050,4051,4052,4053,4054,4055,4056,4057,4058,4059,4060,4061,4062,4063,4064,4065,4066,4067,4068,4069,4070,4071,4072,4073,4074,4075,4076,4077,4078,4079,4080,5001,5002,5003,5004,5005,5006,5007,5008,5009,5010,5011,5012,5013,5014,5015,5016,5017,5018,5019,5020,5021,5022,5023,5024,5025,5026,5027,5028,5029,5030,5031,5032,5033,5034,5035,5036,5037,5038,5039,5040,5041,5042,5043,5044,5045,5046,5047,5048,5049,5050,5051,5052,5053,5054,5055,5056,5057,5058,5059,5060,5061,5062,5063,5064,5065,5066,5067,5068,5069,5070,5071,5072,5073,5074,5075,5076,5077,5078,5079,5080};




gHeroLevel[1001] = {
	 -- 键
	key =  1001,
	 -- 等级
	level =  1,
	 -- 升级经验
	exp =  400,
	 -- 升级经验新
	expNew =  400,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1,
	 -- 生命值
	hp =  234,
	 -- 法力值
	mp =  147,
	 -- 物理攻击
	physics =  11,
	 -- 火焰攻击
	fire =  11,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  2,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1002] = {
	 -- 键
	key =  1002,
	 -- 等级
	level =  2,
	 -- 升级经验
	exp =  800,
	 -- 升级经验新
	expNew =  800,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.01922,
	 -- 生命值
	hp =  291,
	 -- 法力值
	mp =  179,
	 -- 物理攻击
	physics =  14,
	 -- 火焰攻击
	fire =  14,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  3,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1003] = {
	 -- 键
	key =  1003,
	 -- 等级
	level =  3,
	 -- 升级经验
	exp =  1200,
	 -- 升级经验新
	expNew =  1200,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.0388094084000001,
	 -- 生命值
	hp =  351,
	 -- 法力值
	mp =  213,
	 -- 物理攻击
	physics =  17,
	 -- 火焰攻击
	fire =  17,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1004] = {
	 -- 键
	key =  1004,
	 -- 等级
	level =  4,
	 -- 升级经验
	exp =  1300,
	 -- 升级经验新
	expNew =  1300,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.058775325229448,
	 -- 生命值
	hp =  415,
	 -- 法力值
	mp =  248,
	 -- 物理攻击
	physics =  20,
	 -- 火焰攻击
	fire =  20,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1005] = {
	 -- 键
	key =  1005,
	 -- 等级
	level =  5,
	 -- 升级经验
	exp =  1400,
	 -- 升级经验新
	expNew =  1400,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.079124986980358,
	 -- 生命值
	hp =  482,
	 -- 法力值
	mp =  286,
	 -- 物理攻击
	physics =  23,
	 -- 火焰攻击
	fire =  23,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  5,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1006] = {
	 -- 键
	key =  1006,
	 -- 等级
	level =  6,
	 -- 升级经验
	exp =  1600,
	 -- 升级经验新
	expNew =  1600,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.0998657692301206,
	 -- 生命值
	hp =  554,
	 -- 法力值
	mp =  325,
	 -- 物理攻击
	physics =  26,
	 -- 火焰攻击
	fire =  26,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1007] = {
	 -- 键
	key =  1007,
	 -- 等级
	level =  7,
	 -- 升级经验
	exp =  1700,
	 -- 升级经验新
	expNew =  1700,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.1210051893147235,
	 -- 生命值
	hp =  628,
	 -- 法力值
	mp =  366,
	 -- 物理攻击
	physics =  30,
	 -- 火焰攻击
	fire =  30,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1008] = {
	 -- 键
	key =  1008,
	 -- 等级
	level =  8,
	 -- 升级经验
	exp =  2000,
	 -- 升级经验新
	expNew =  2000,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.1425509090533525,
	 -- 生命值
	hp =  705,
	 -- 法力值
	mp =  408,
	 -- 物理攻击
	physics =  33,
	 -- 火焰攻击
	fire =  33,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  7,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1009] = {
	 -- 键
	key =  1009,
	 -- 等级
	level =  9,
	 -- 升级经验
	exp =  2100,
	 -- 升级经验新
	expNew =  2100,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.164510737525358,
	 -- 生命值
	hp =  787,
	 -- 法力值
	mp =  453,
	 -- 物理攻击
	physics =  38,
	 -- 火焰攻击
	fire =  38,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  8,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1010] = {
	 -- 键
	key =  1010,
	 -- 等级
	level =  10,
	 -- 升级经验
	exp =  2200,
	 -- 升级经验新
	expNew =  2200,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.1868926339005954,
	 -- 生命值
	hp =  871,
	 -- 法力值
	mp =  499,
	 -- 物理攻击
	physics =  42,
	 -- 火焰攻击
	fire =  42,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  9,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1011] = {
	 -- 键
	key =  1011,
	 -- 等级
	level =  11,
	 -- 升级经验
	exp =  2600,
	 -- 升级经验新
	expNew =  2600,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.209704710324165,
	 -- 生命值
	hp =  960,
	 -- 法力值
	mp =  546,
	 -- 物理攻击
	physics =  45,
	 -- 火焰攻击
	fire =  45,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  10,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1012] = {
	 -- 键
	key =  1012,
	 -- 等级
	level =  12,
	 -- 升级经验
	exp =  2760,
	 -- 升级经验新
	expNew =  2760,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.2329552348565953,
	 -- 生命值
	hp =  1052,
	 -- 法力值
	mp =  596,
	 -- 物理攻击
	physics =  50,
	 -- 火焰攻击
	fire =  50,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1013] = {
	 -- 键
	key =  1013,
	 -- 等级
	level =  13,
	 -- 升级经验
	exp =  2920,
	 -- 升级经验新
	expNew =  2920,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.256652634470539,
	 -- 生命值
	hp =  1146,
	 -- 法力值
	mp =  646,
	 -- 物理攻击
	physics =  54,
	 -- 火焰攻击
	fire =  54,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1014] = {
	 -- 键
	key =  1014,
	 -- 等级
	level =  14,
	 -- 升级经验
	exp =  3080,
	 -- 升级经验新
	expNew =  3080,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.280805498105063,
	 -- 生命值
	hp =  1245,
	 -- 法力值
	mp =  699,
	 -- 物理攻击
	physics =  59,
	 -- 火焰攻击
	fire =  59,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  12,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1015] = {
	 -- 键
	key =  1015,
	 -- 等级
	level =  15,
	 -- 升级经验
	exp =  3240,
	 -- 升级经验新
	expNew =  3240,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.3054225797786423,
	 -- 生命值
	hp =  1347,
	 -- 法力值
	mp =  753,
	 -- 物理攻击
	physics =  63,
	 -- 火焰攻击
	fire =  63,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  13,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1016] = {
	 -- 键
	key =  1016,
	 -- 等级
	level =  16,
	 -- 升级经验
	exp =  3400,
	 -- 升级经验新
	expNew =  3400,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.3305128017619878,
	 -- 生命值
	hp =  1453,
	 -- 法力值
	mp =  809,
	 -- 物理攻击
	physics =  68,
	 -- 火焰攻击
	fire =  68,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  15,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1017] = {
	 -- 键
	key =  1017,
	 -- 等级
	level =  17,
	 -- 升级经验
	exp =  3560,
	 -- 升级经验新
	expNew =  3560,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.3560852578118532,
	 -- 生命值
	hp =  1562,
	 -- 法力值
	mp =  867,
	 -- 物理攻击
	physics =  73,
	 -- 火焰攻击
	fire =  73,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  16,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1018] = {
	 -- 键
	key =  1018,
	 -- 等级
	level =  18,
	 -- 升级经验
	exp =  3720,
	 -- 升级经验新
	expNew =  3720,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.382149216466997,
	 -- 生命值
	hp =  1674,
	 -- 法力值
	mp =  926,
	 -- 物理攻击
	physics =  78,
	 -- 火焰攻击
	fire =  78,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  17,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1019] = {
	 -- 键
	key =  1019,
	 -- 等级
	level =  19,
	 -- 升级经验
	exp =  3880,
	 -- 升级经验新
	expNew =  3880,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.4087141244074928,
	 -- 生命值
	hp =  1790,
	 -- 法力值
	mp =  987,
	 -- 物理攻击
	physics =  84,
	 -- 火焰攻击
	fire =  84,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  18,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1020] = {
	 -- 键
	key =  1020,
	 -- 等级
	level =  20,
	 -- 升级经验
	exp =  4040,
	 -- 升级经验新
	expNew =  4040,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.4357896098786047,
	 -- 生命值
	hp =  1909,
	 -- 法力值
	mp =  1050,
	 -- 物理攻击
	physics =  89,
	 -- 火焰攻击
	fire =  89,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  19,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1021] = {
	 -- 键
	key =  1021,
	 -- 等级
	level =  21,
	 -- 升级经验
	exp =  4222,
	 -- 升级经验新
	expNew =  4222,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.4633854861804716,
	 -- 生命值
	hp =  2033,
	 -- 法力值
	mp =  1115,
	 -- 物理攻击
	physics =  95,
	 -- 火焰攻击
	fire =  95,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  20,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1022] = {
	 -- 键
	key =  1022,
	 -- 等级
	level =  22,
	 -- 升级经验
	exp =  4404,
	 -- 升级经验新
	expNew =  4404,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.4915117552248602,
	 -- 生命值
	hp =  2159,
	 -- 法力值
	mp =  1180,
	 -- 物理攻击
	physics =  100,
	 -- 火焰攻击
	fire =  100,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  22,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1023] = {
	 -- 键
	key =  1023,
	 -- 等级
	level =  23,
	 -- 升级经验
	exp =  4586,
	 -- 升级经验新
	expNew =  4586,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.520178611160282,
	 -- 生命值
	hp =  2288,
	 -- 法力值
	mp =  1248,
	 -- 物理攻击
	physics =  107,
	 -- 火焰攻击
	fire =  107,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  23,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1024] = {
	 -- 键
	key =  1024,
	 -- 等级
	level =  24,
	 -- 升级经验
	exp =  4768,
	 -- 升级经验新
	expNew =  4768,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.5493964440667827,
	 -- 生命值
	hp =  2422,
	 -- 法力值
	mp =  1317,
	 -- 物理攻击
	physics =  112,
	 -- 火焰攻击
	fire =  112,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  24,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1025] = {
	 -- 键
	key =  1025,
	 -- 等级
	level =  25,
	 -- 升级经验
	exp =  4950,
	 -- 升级经验新
	expNew =  4950,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.5791758437217462,
	 -- 生命值
	hp =  2558,
	 -- 法力值
	mp =  1388,
	 -- 物理攻击
	physics =  119,
	 -- 火焰攻击
	fire =  119,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  26,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1026] = {
	 -- 键
	key =  1026,
	 -- 等级
	level =  26,
	 -- 升级经验
	exp =  5132,
	 -- 升级经验新
	expNew =  5132,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.6095276034380783,
	 -- 生命值
	hp =  2699,
	 -- 法力值
	mp =  1461,
	 -- 物理攻击
	physics =  125,
	 -- 火焰攻击
	fire =  125,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  27,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1027] = {
	 -- 键
	key =  1027,
	 -- 等级
	level =  27,
	 -- 升级经验
	exp =  5314,
	 -- 升级经验新
	expNew =  5314,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.6404627239761582,
	 -- 生命值
	hp =  2842,
	 -- 法力值
	mp =  1535,
	 -- 物理攻击
	physics =  132,
	 -- 火焰攻击
	fire =  132,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  28,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1028] = {
	 -- 键
	key =  1028,
	 -- 等级
	level =  28,
	 -- 升级经验
	exp =  5496,
	 -- 升级经验新
	expNew =  5496,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.67199241753098,
	 -- 生命值
	hp =  2989,
	 -- 法力值
	mp =  1611,
	 -- 物理攻击
	physics =  138,
	 -- 火焰攻击
	fire =  138,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  30,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1029] = {
	 -- 键
	key =  1029,
	 -- 等级
	level =  29,
	 -- 升级经验
	exp =  5678,
	 -- 升级经验新
	expNew =  5678,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.7041281117959255,
	 -- 生命值
	hp =  3140,
	 -- 法力值
	mp =  1689,
	 -- 物理攻击
	physics =  144,
	 -- 火焰攻击
	fire =  144,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  31,
	 -- 法力恢复
	mpRecover =  13,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1030] = {
	 -- 键
	key =  1030,
	 -- 等级
	level =  30,
	 -- 升级经验
	exp =  5860,
	 -- 升级经验新
	expNew =  5860,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.7368814541046431,
	 -- 生命值
	hp =  3294,
	 -- 法力值
	mp =  1769,
	 -- 物理攻击
	physics =  152,
	 -- 火焰攻击
	fire =  152,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  33,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1031] = {
	 -- 键
	key =  1031,
	 -- 等级
	level =  31,
	 -- 升级经验
	exp =  7823,
	 -- 升级经验新
	expNew =  7578,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.7702643156525344,
	 -- 生命值
	hp =  3452,
	 -- 法力值
	mp =  1850,
	 -- 物理攻击
	physics =  159,
	 -- 火焰攻击
	fire =  159,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  35,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1032] = {
	 -- 键
	key =  1032,
	 -- 等级
	level =  32,
	 -- 升级经验
	exp =  7927,
	 -- 升级经验新
	expNew =  7908,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.804288795799376,
	 -- 生命值
	hp =  3613,
	 -- 法力值
	mp =  1933,
	 -- 物理攻击
	physics =  166,
	 -- 火焰攻击
	fire =  166,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  36,
	 -- 法力恢复
	mpRecover =  15,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1033] = {
	 -- 键
	key =  1033,
	 -- 等级
	level =  33,
	 -- 升级经验
	exp =  8031,
	 -- 升级经验新
	expNew =  8238,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.8389672264546402,
	 -- 生命值
	hp =  3777,
	 -- 法力值
	mp =  2017,
	 -- 物理攻击
	physics =  174,
	 -- 火焰攻击
	fire =  174,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  38,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1034] = {
	 -- 键
	key =  1034,
	 -- 等级
	level =  34,
	 -- 升级经验
	exp =  8135,
	 -- 升级经验新
	expNew =  8568,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.8743121765470985,
	 -- 生命值
	hp =  3945,
	 -- 法力值
	mp =  2104,
	 -- 物理攻击
	physics =  181,
	 -- 火焰攻击
	fire =  181,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  39,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1035] = {
	 -- 键
	key =  1035,
	 -- 等级
	level =  35,
	 -- 升级经验
	exp =  8239,
	 -- 升级经验新
	expNew =  8898,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.9103364565803338,
	 -- 生命值
	hp =  4116,
	 -- 法力值
	mp =  2192,
	 -- 物理攻击
	physics =  189,
	 -- 火焰攻击
	fire =  189,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  41,
	 -- 法力恢复
	mpRecover =  17,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1036] = {
	 -- 键
	key =  1036,
	 -- 等级
	level =  36,
	 -- 升级经验
	exp =  8343,
	 -- 升级经验新
	expNew =  9228,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.947053123275808,
	 -- 生命值
	hp =  4291,
	 -- 法力值
	mp =  2281,
	 -- 物理攻击
	physics =  196,
	 -- 火焰攻击
	fire =  196,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  43,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1037] = {
	 -- 键
	key =  1037,
	 -- 等级
	level =  37,
	 -- 升级经验
	exp =  8447,
	 -- 升级经验新
	expNew =  9558,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  1.984475484305169,
	 -- 生命值
	hp =  4470,
	 -- 法力值
	mp =  2372,
	 -- 物理攻击
	physics =  205,
	 -- 火焰攻击
	fire =  205,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  45,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1038] = {
	 -- 键
	key =  1038,
	 -- 等级
	level =  38,
	 -- 升级经验
	exp =  8551,
	 -- 升级经验新
	expNew =  9888,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.0226171031135145,
	 -- 生命值
	hp =  4651,
	 -- 法力值
	mp =  2464,
	 -- 物理攻击
	physics =  214,
	 -- 火焰攻击
	fire =  214,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  47,
	 -- 法力恢复
	mpRecover =  19,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1039] = {
	 -- 键
	key =  1039,
	 -- 等级
	level =  39,
	 -- 升级经验
	exp =  8655,
	 -- 升级经验新
	expNew =  10218,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.0614918038353562,
	 -- 生命值
	hp =  4836,
	 -- 法力值
	mp =  2559,
	 -- 物理攻击
	physics =  221,
	 -- 火焰攻击
	fire =  221,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  48,
	 -- 法力恢复
	mpRecover =  20,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1040] = {
	 -- 键
	key =  1040,
	 -- 等级
	level =  40,
	 -- 升级经验
	exp =  8759,
	 -- 升级经验新
	expNew =  10548,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.1011136763050717,
	 -- 生命值
	hp =  5025,
	 -- 法力值
	mp =  2656,
	 -- 物理攻击
	physics =  230,
	 -- 火焰攻击
	fire =  230,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  50,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1041] = {
	 -- 键
	key =  1041,
	 -- 等级
	level =  41,
	 -- 升级经验
	exp =  8863,
	 -- 升级经验新
	expNew =  10878,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.141497081163655,
	 -- 生命值
	hp =  5217,
	 -- 法力值
	mp =  2753,
	 -- 物理攻击
	physics =  239,
	 -- 火焰攻击
	fire =  239,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  52,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1042] = {
	 -- 键
	key =  1042,
	 -- 等级
	level =  42,
	 -- 升级经验
	exp =  8967,
	 -- 升级经验新
	expNew =  11208,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.1826566550636204,
	 -- 生命值
	hp =  5413,
	 -- 法力值
	mp =  2853,
	 -- 物理攻击
	physics =  248,
	 -- 火焰攻击
	fire =  248,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  54,
	 -- 法力恢复
	mpRecover =  22,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1043] = {
	 -- 键
	key =  1043,
	 -- 等级
	level =  43,
	 -- 升级经验
	exp =  9267,
	 -- 升级经验新
	expNew =  11583,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.2246073159739432,
	 -- 生命值
	hp =  5612,
	 -- 法力值
	mp =  2954,
	 -- 物理攻击
	physics =  257,
	 -- 火焰攻击
	fire =  257,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  56,
	 -- 法力恢复
	mpRecover =  23,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1044] = {
	 -- 键
	key =  1044,
	 -- 等级
	level =  44,
	 -- 升级经验
	exp =  9386,
	 -- 升级经验新
	expNew =  11732,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.2673642685869626,
	 -- 生命值
	hp =  5815,
	 -- 法力值
	mp =  3057,
	 -- 物理攻击
	physics =  266,
	 -- 火焰攻击
	fire =  266,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  58,
	 -- 法力恢复
	mpRecover =  24,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1045] = {
	 -- 键
	key =  1045,
	 -- 等级
	level =  45,
	 -- 升级经验
	exp =  9505,
	 -- 升级经验新
	expNew =  11881,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.310943009829204,
	 -- 生命值
	hp =  6020,
	 -- 法力值
	mp =  3162,
	 -- 物理攻击
	physics =  275,
	 -- 火焰攻击
	fire =  275,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  60,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1046] = {
	 -- 键
	key =  1046,
	 -- 等级
	level =  46,
	 -- 升级经验
	exp =  9624,
	 -- 升级经验新
	expNew =  12030,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.3553593344781216,
	 -- 生命值
	hp =  6230,
	 -- 法力值
	mp =  3268,
	 -- 物理攻击
	physics =  284,
	 -- 火焰攻击
	fire =  284,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  62,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1047] = {
	 -- 键
	key =  1047,
	 -- 等级
	level =  47,
	 -- 升级经验
	exp =  9743,
	 -- 升级经验新
	expNew =  12178,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.400629340886791,
	 -- 生命值
	hp =  6443,
	 -- 法力值
	mp =  3376,
	 -- 物理攻击
	physics =  293,
	 -- 火焰攻击
	fire =  293,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  64,
	 -- 法力恢复
	mpRecover =  26,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1048] = {
	 -- 键
	key =  1048,
	 -- 等级
	level =  48,
	 -- 升级经验
	exp =  9862,
	 -- 升级经验新
	expNew =  12327,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.4467694368186352,
	 -- 生命值
	hp =  6659,
	 -- 法力值
	mp =  3486,
	 -- 物理攻击
	physics =  304,
	 -- 火焰攻击
	fire =  304,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  67,
	 -- 法力恢复
	mpRecover =  27,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1049] = {
	 -- 键
	key =  1049,
	 -- 等级
	level =  49,
	 -- 升级经验
	exp =  9981,
	 -- 升级经验新
	expNew =  12476,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.4937963453942893,
	 -- 生命值
	hp =  6879,
	 -- 法力值
	mp =  3597,
	 -- 物理攻击
	physics =  313,
	 -- 火焰攻击
	fire =  313,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  69,
	 -- 法力恢复
	mpRecover =  28,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1050] = {
	 -- 键
	key =  1050,
	 -- 等级
	level =  50,
	 -- 升级经验
	exp =  10100,
	 -- 升级经验新
	expNew =  12625,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.5417271111527677,
	 -- 生命值
	hp =  7103,
	 -- 法力值
	mp =  3710,
	 -- 物理攻击
	physics =  323,
	 -- 火焰攻击
	fire =  323,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  71,
	 -- 法力恢复
	mpRecover =  29,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1051] = {
	 -- 键
	key =  1051,
	 -- 等级
	level =  51,
	 -- 升级经验
	exp =  10219,
	 -- 升级经验新
	expNew =  12773,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.590579106229124,
	 -- 生命值
	hp =  7330,
	 -- 法力值
	mp =  3825,
	 -- 物理攻击
	physics =  333,
	 -- 火焰攻击
	fire =  333,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  73,
	 -- 法力恢复
	mpRecover =  30,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1052] = {
	 -- 键
	key =  1052,
	 -- 等级
	level =  52,
	 -- 升级经验
	exp =  10338,
	 -- 升级经验新
	expNew =  12922,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.640370036650848,
	 -- 生命值
	hp =  7560,
	 -- 法力值
	mp =  3942,
	 -- 物理攻击
	physics =  344,
	 -- 火焰攻击
	fire =  344,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  76,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1053] = {
	 -- 键
	key =  1053,
	 -- 等级
	level =  53,
	 -- 升级经验
	exp =  10457,
	 -- 升级经验新
	expNew =  13071,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.691117948755277,
	 -- 生命值
	hp =  7794,
	 -- 法力值
	mp =  4060,
	 -- 物理攻击
	physics =  354,
	 -- 火焰攻击
	fire =  354,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  78,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1054] = {
	 -- 键
	key =  1054,
	 -- 等级
	level =  54,
	 -- 升级经验
	exp =  10576,
	 -- 升级经验新
	expNew =  13220,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.7428412357303538,
	 -- 生命值
	hp =  8031,
	 -- 法力值
	mp =  4179,
	 -- 物理攻击
	physics =  365,
	 -- 火焰攻击
	fire =  365,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  80,
	 -- 法力恢复
	mpRecover =  32,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1055] = {
	 -- 键
	key =  1055,
	 -- 等级
	level =  55,
	 -- 升级经验
	exp =  10695,
	 -- 升级经验新
	expNew =  13368,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.7955586442810914,
	 -- 生命值
	hp =  8271,
	 -- 法力值
	mp =  4301,
	 -- 物理攻击
	physics =  376,
	 -- 火焰攻击
	fire =  376,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  83,
	 -- 法力恢复
	mpRecover =  33,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1056] = {
	 -- 键
	key =  1056,
	 -- 等级
	level =  56,
	 -- 升级经验
	exp =  10814,
	 -- 升级经验新
	expNew =  13517,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.849289281424174,
	 -- 生命值
	hp =  8516,
	 -- 法力值
	mp =  4424,
	 -- 物理攻击
	physics =  387,
	 -- 火焰攻击
	fire =  387,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  85,
	 -- 法力恢复
	mpRecover =  34,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1057] = {
	 -- 键
	key =  1057,
	 -- 等级
	level =  57,
	 -- 升级经验
	exp =  10933,
	 -- 升级经验新
	expNew =  13666,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.904052621413147,
	 -- 生命值
	hp =  8764,
	 -- 法力值
	mp =  4548,
	 -- 物理攻击
	physics =  398,
	 -- 火焰攻击
	fire =  398,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  88,
	 -- 法力恢复
	mpRecover =  35,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1058] = {
	 -- 键
	key =  1058,
	 -- 等级
	level =  58,
	 -- 升级经验
	exp =  11195,
	 -- 升级经验新
	expNew =  14126,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  2.9598685127967075,
	 -- 生命值
	hp =  9014,
	 -- 法力值
	mp =  4675,
	 -- 物理攻击
	physics =  409,
	 -- 火焰攻击
	fire =  409,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  90,
	 -- 法力恢复
	mpRecover =  36,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1059] = {
	 -- 键
	key =  1059,
	 -- 等级
	level =  59,
	 -- 升级经验
	exp =  11450,
	 -- 升级经验新
	expNew =  14538,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.01675718561266,
	 -- 生命值
	hp =  9269,
	 -- 法力值
	mp =  4803,
	 -- 物理攻击
	physics =  421,
	 -- 火焰攻击
	fire =  421,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  93,
	 -- 法力恢复
	mpRecover =  37,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1060] = {
	 -- 键
	key =  1060,
	 -- 等级
	level =  60,
	 -- 升级经验
	exp =  11705,
	 -- 升级经验新
	expNew =  14950,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.074739258720135,
	 -- 生命值
	hp =  9527,
	 -- 法力值
	mp =  4933,
	 -- 物理攻击
	physics =  432,
	 -- 火焰攻击
	fire =  432,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  95,
	 -- 法力恢复
	mpRecover =  38,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1061] = {
	 -- 键
	key =  1061,
	 -- 等级
	level =  61,
	 -- 升级经验
	exp =  11960,
	 -- 升级经验新
	expNew =  15362,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.133835747272736,
	 -- 生命值
	hp =  9789,
	 -- 法力值
	mp =  5064,
	 -- 物理攻击
	physics =  443,
	 -- 火焰攻击
	fire =  443,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  98,
	 -- 法力恢复
	mpRecover =  39,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1062] = {
	 -- 键
	key =  1062,
	 -- 等级
	level =  62,
	 -- 升级经验
	exp =  12215,
	 -- 升级经验新
	expNew =  15774,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.194068070335318,
	 -- 生命值
	hp =  10054,
	 -- 法力值
	mp =  5198,
	 -- 物理攻击
	physics =  455,
	 -- 火焰攻击
	fire =  455,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  101,
	 -- 法力恢复
	mpRecover =  40,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1063] = {
	 -- 键
	key =  1063,
	 -- 等级
	level =  63,
	 -- 升级经验
	exp =  12470,
	 -- 升级经验新
	expNew =  16186,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.255458058647163,
	 -- 生命值
	hp =  10322,
	 -- 法力值
	mp =  5332,
	 -- 物理攻击
	physics =  468,
	 -- 火焰攻击
	fire =  468,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  103,
	 -- 法力恢复
	mpRecover =  41,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1064] = {
	 -- 键
	key =  1064,
	 -- 等级
	level =  64,
	 -- 升级经验
	exp =  12725,
	 -- 升级经验新
	expNew =  16598,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.318027962534362,
	 -- 生命值
	hp =  10594,
	 -- 法力值
	mp =  5469,
	 -- 物理攻击
	physics =  479,
	 -- 火焰攻击
	fire =  479,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  106,
	 -- 法力恢复
	mpRecover =  42,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1065] = {
	 -- 键
	key =  1065,
	 -- 等级
	level =  65,
	 -- 升级经验
	exp =  12980,
	 -- 升级经验新
	expNew =  17010,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.381800459974272,
	 -- 生命值
	hp =  10869,
	 -- 法力值
	mp =  5607,
	 -- 物理攻击
	physics =  492,
	 -- 火焰攻击
	fire =  492,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  109,
	 -- 法力恢复
	mpRecover =  43,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1066] = {
	 -- 键
	key =  1066,
	 -- 等级
	level =  66,
	 -- 升级经验
	exp =  13235,
	 -- 升级经验新
	expNew =  17422,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.4467986648149775,
	 -- 生命值
	hp =  11148,
	 -- 法力值
	mp =  5746,
	 -- 物理攻击
	physics =  504,
	 -- 火焰攻击
	fire =  504,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  111,
	 -- 法力恢复
	mpRecover =  45,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1067] = {
	 -- 键
	key =  1067,
	 -- 等级
	level =  67,
	 -- 升级经验
	exp =  13490,
	 -- 升级经验新
	expNew =  17834,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.5130461351527216,
	 -- 生命值
	hp =  11431,
	 -- 法力值
	mp =  5888,
	 -- 物理攻击
	physics =  517,
	 -- 火焰攻击
	fire =  517,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  114,
	 -- 法力恢复
	mpRecover =  46,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1068] = {
	 -- 键
	key =  1068,
	 -- 等级
	level =  68,
	 -- 升级经验
	exp =  13745,
	 -- 升级经验新
	expNew =  18246,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.580566881870357,
	 -- 生命值
	hp =  11716,
	 -- 法力值
	mp =  6032,
	 -- 物理攻击
	physics =  530,
	 -- 火焰攻击
	fire =  530,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  117,
	 -- 法力恢复
	mpRecover =  47,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1069] = {
	 -- 键
	key =  1069,
	 -- 等级
	level =  69,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  18658,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.649385377339905,
	 -- 生命值
	hp =  12005,
	 -- 法力值
	mp =  6176,
	 -- 物理攻击
	physics =  542,
	 -- 火焰攻击
	fire =  542,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  120,
	 -- 法力恢复
	mpRecover =  48,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1070] = {
	 -- 键
	key =  1070,
	 -- 等级
	level =  70,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  19070,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.7195265642923783,
	 -- 生命值
	hp =  12298,
	 -- 法力值
	mp =  6323,
	 -- 物理攻击
	physics =  555,
	 -- 火焰攻击
	fire =  555,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  123,
	 -- 法力恢复
	mpRecover =  49,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1071] = {
	 -- 键
	key =  1071,
	 -- 等级
	level =  71,
	 -- 升级经验
	exp =  14700,
	 -- 升级经验新
	expNew =  20004,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.791015864858078,
	 -- 生命值
	hp =  12594,
	 -- 法力值
	mp =  6472,
	 -- 物理攻击
	physics =  569,
	 -- 火焰攻击
	fire =  569,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  126,
	 -- 法力恢复
	mpRecover =  50,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1072] = {
	 -- 键
	key =  1072,
	 -- 等级
	level =  72,
	 -- 升级经验
	exp =  15400,
	 -- 升级经验新
	expNew =  20937,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.86387918978065,
	 -- 生命值
	hp =  12894,
	 -- 法力值
	mp =  6621,
	 -- 物理攻击
	physics =  582,
	 -- 火焰攻击
	fire =  582,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  129,
	 -- 法力恢复
	mpRecover =  51,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1073] = {
	 -- 键
	key =  1073,
	 -- 等级
	level =  73,
	 -- 升级经验
	exp =  16100,
	 -- 升级经验新
	expNew =  21870,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  3.938142947808234,
	 -- 生命值
	hp =  13197,
	 -- 法力值
	mp =  6773,
	 -- 物理攻击
	physics =  595,
	 -- 火焰攻击
	fire =  595,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  132,
	 -- 法力恢复
	mpRecover =  52,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1074] = {
	 -- 键
	key =  1074,
	 -- 等级
	level =  74,
	 -- 升级经验
	exp =  16800,
	 -- 升级经验新
	expNew =  22804,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.013834055265108,
	 -- 生命值
	hp =  13503,
	 -- 法力值
	mp =  6926,
	 -- 物理攻击
	physics =  609,
	 -- 火焰攻击
	fire =  609,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  135,
	 -- 法力恢复
	mpRecover =  54,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1075] = {
	 -- 键
	key =  1075,
	 -- 等级
	level =  75,
	 -- 升级经验
	exp =  17500,
	 -- 升级经验新
	expNew =  23737,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.0909799458073035,
	 -- 生命值
	hp =  13813,
	 -- 法力值
	mp =  7081,
	 -- 物理攻击
	physics =  624,
	 -- 火焰攻击
	fire =  624,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  138,
	 -- 法力恢复
	mpRecover =  55,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1076] = {
	 -- 键
	key =  1076,
	 -- 等级
	level =  76,
	 -- 升级经验
	exp =  18200,
	 -- 升级经验新
	expNew =  24670,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.16960858036572,
	 -- 生命值
	hp =  14127,
	 -- 法力值
	mp =  7237,
	 -- 物理攻击
	physics =  637,
	 -- 火焰攻击
	fire =  637,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  141,
	 -- 法力恢复
	mpRecover =  56,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1077] = {
	 -- 键
	key =  1077,
	 -- 等级
	level =  77,
	 -- 升级经验
	exp =  18900,
	 -- 升级经验新
	expNew =  25604,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.249748457280349,
	 -- 生命值
	hp =  14444,
	 -- 法力值
	mp =  7396,
	 -- 物理攻击
	physics =  651,
	 -- 火焰攻击
	fire =  651,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  144,
	 -- 法力恢复
	mpRecover =  57,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1078] = {
	 -- 键
	key =  1078,
	 -- 等级
	level =  78,
	 -- 升级经验
	exp =  19600,
	 -- 升级经验新
	expNew =  26537,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.331428622629278,
	 -- 生命值
	hp =  14764,
	 -- 法力值
	mp =  7556,
	 -- 物理攻击
	physics =  666,
	 -- 火焰攻击
	fire =  666,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  148,
	 -- 法力恢复
	mpRecover =  59,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1079] = {
	 -- 键
	key =  1079,
	 -- 等级
	level =  79,
	 -- 升级经验
	exp =  23000,
	 -- 升级经验新
	expNew =  31070,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.414678680756213,
	 -- 生命值
	hp =  15088,
	 -- 法力值
	mp =  7718,
	 -- 物理攻击
	physics =  680,
	 -- 火焰攻击
	fire =  680,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  151,
	 -- 法力恢复
	mpRecover =  60,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[1080] = {
	 -- 键
	key =  1080,
	 -- 等级
	level =  80,
	 -- 升级经验
	exp =  27400,
	 -- 升级经验新
	expNew =  36937,
	 -- 职业
	profession =  1,
	 -- 技能消耗系数
	mpRate =  4.499528805000347,
	 -- 生命值
	hp =  15415,
	 -- 法力值
	mp =  7880,
	 -- 物理攻击
	physics =  695,
	 -- 火焰攻击
	fire =  695,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  154,
	 -- 法力恢复
	mpRecover =  61,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.03,
	 -- 防御
	def =  0.04,
	 -- 韧性
	toughness =  0.03,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2001] = {
	 -- 键
	key =  2001,
	 -- 等级
	level =  1,
	 -- 升级经验
	exp =  400,
	 -- 升级经验新
	expNew =  400,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1,
	 -- 生命值
	hp =  234,
	 -- 法力值
	mp =  147,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  11,
	 -- 冰霜攻击
	ice =  11,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  2,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2002] = {
	 -- 键
	key =  2002,
	 -- 等级
	level =  2,
	 -- 升级经验
	exp =  800,
	 -- 升级经验新
	expNew =  800,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.01922,
	 -- 生命值
	hp =  291,
	 -- 法力值
	mp =  179,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  14,
	 -- 冰霜攻击
	ice =  14,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  3,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2003] = {
	 -- 键
	key =  2003,
	 -- 等级
	level =  3,
	 -- 升级经验
	exp =  1200,
	 -- 升级经验新
	expNew =  1200,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.0388094084000001,
	 -- 生命值
	hp =  351,
	 -- 法力值
	mp =  213,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  17,
	 -- 冰霜攻击
	ice =  17,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2004] = {
	 -- 键
	key =  2004,
	 -- 等级
	level =  4,
	 -- 升级经验
	exp =  1300,
	 -- 升级经验新
	expNew =  1300,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.058775325229448,
	 -- 生命值
	hp =  415,
	 -- 法力值
	mp =  248,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  20,
	 -- 冰霜攻击
	ice =  20,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2005] = {
	 -- 键
	key =  2005,
	 -- 等级
	level =  5,
	 -- 升级经验
	exp =  1400,
	 -- 升级经验新
	expNew =  1400,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.079124986980358,
	 -- 生命值
	hp =  482,
	 -- 法力值
	mp =  286,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  23,
	 -- 冰霜攻击
	ice =  23,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  5,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2006] = {
	 -- 键
	key =  2006,
	 -- 等级
	level =  6,
	 -- 升级经验
	exp =  1600,
	 -- 升级经验新
	expNew =  1600,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.0998657692301206,
	 -- 生命值
	hp =  554,
	 -- 法力值
	mp =  325,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  26,
	 -- 冰霜攻击
	ice =  26,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2007] = {
	 -- 键
	key =  2007,
	 -- 等级
	level =  7,
	 -- 升级经验
	exp =  1700,
	 -- 升级经验新
	expNew =  1700,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.1210051893147235,
	 -- 生命值
	hp =  628,
	 -- 法力值
	mp =  366,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  30,
	 -- 冰霜攻击
	ice =  30,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2008] = {
	 -- 键
	key =  2008,
	 -- 等级
	level =  8,
	 -- 升级经验
	exp =  2000,
	 -- 升级经验新
	expNew =  2000,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.1425509090533525,
	 -- 生命值
	hp =  705,
	 -- 法力值
	mp =  408,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  33,
	 -- 冰霜攻击
	ice =  33,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  7,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2009] = {
	 -- 键
	key =  2009,
	 -- 等级
	level =  9,
	 -- 升级经验
	exp =  2100,
	 -- 升级经验新
	expNew =  2100,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.164510737525358,
	 -- 生命值
	hp =  787,
	 -- 法力值
	mp =  453,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  38,
	 -- 冰霜攻击
	ice =  38,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  8,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2010] = {
	 -- 键
	key =  2010,
	 -- 等级
	level =  10,
	 -- 升级经验
	exp =  2200,
	 -- 升级经验新
	expNew =  2200,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.1868926339005954,
	 -- 生命值
	hp =  871,
	 -- 法力值
	mp =  499,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  42,
	 -- 冰霜攻击
	ice =  42,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  9,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2011] = {
	 -- 键
	key =  2011,
	 -- 等级
	level =  11,
	 -- 升级经验
	exp =  2600,
	 -- 升级经验新
	expNew =  2600,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.209704710324165,
	 -- 生命值
	hp =  960,
	 -- 法力值
	mp =  546,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  45,
	 -- 冰霜攻击
	ice =  45,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  10,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2012] = {
	 -- 键
	key =  2012,
	 -- 等级
	level =  12,
	 -- 升级经验
	exp =  2760,
	 -- 升级经验新
	expNew =  2760,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.2329552348565953,
	 -- 生命值
	hp =  1052,
	 -- 法力值
	mp =  596,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  50,
	 -- 冰霜攻击
	ice =  50,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2013] = {
	 -- 键
	key =  2013,
	 -- 等级
	level =  13,
	 -- 升级经验
	exp =  2920,
	 -- 升级经验新
	expNew =  2920,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.256652634470539,
	 -- 生命值
	hp =  1146,
	 -- 法力值
	mp =  646,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  54,
	 -- 冰霜攻击
	ice =  54,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2014] = {
	 -- 键
	key =  2014,
	 -- 等级
	level =  14,
	 -- 升级经验
	exp =  3080,
	 -- 升级经验新
	expNew =  3080,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.280805498105063,
	 -- 生命值
	hp =  1245,
	 -- 法力值
	mp =  699,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  59,
	 -- 冰霜攻击
	ice =  59,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  12,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2015] = {
	 -- 键
	key =  2015,
	 -- 等级
	level =  15,
	 -- 升级经验
	exp =  3240,
	 -- 升级经验新
	expNew =  3240,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.3054225797786423,
	 -- 生命值
	hp =  1347,
	 -- 法力值
	mp =  753,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  63,
	 -- 冰霜攻击
	ice =  63,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  13,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2016] = {
	 -- 键
	key =  2016,
	 -- 等级
	level =  16,
	 -- 升级经验
	exp =  3400,
	 -- 升级经验新
	expNew =  3400,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.3305128017619878,
	 -- 生命值
	hp =  1453,
	 -- 法力值
	mp =  809,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  68,
	 -- 冰霜攻击
	ice =  68,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  15,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2017] = {
	 -- 键
	key =  2017,
	 -- 等级
	level =  17,
	 -- 升级经验
	exp =  3560,
	 -- 升级经验新
	expNew =  3560,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.3560852578118532,
	 -- 生命值
	hp =  1562,
	 -- 法力值
	mp =  867,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  73,
	 -- 冰霜攻击
	ice =  73,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  16,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2018] = {
	 -- 键
	key =  2018,
	 -- 等级
	level =  18,
	 -- 升级经验
	exp =  3720,
	 -- 升级经验新
	expNew =  3720,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.382149216466997,
	 -- 生命值
	hp =  1674,
	 -- 法力值
	mp =  926,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  78,
	 -- 冰霜攻击
	ice =  78,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  17,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2019] = {
	 -- 键
	key =  2019,
	 -- 等级
	level =  19,
	 -- 升级经验
	exp =  3880,
	 -- 升级经验新
	expNew =  3880,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.4087141244074928,
	 -- 生命值
	hp =  1790,
	 -- 法力值
	mp =  987,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  84,
	 -- 冰霜攻击
	ice =  84,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  18,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2020] = {
	 -- 键
	key =  2020,
	 -- 等级
	level =  20,
	 -- 升级经验
	exp =  4040,
	 -- 升级经验新
	expNew =  4040,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.4357896098786047,
	 -- 生命值
	hp =  1909,
	 -- 法力值
	mp =  1050,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  89,
	 -- 冰霜攻击
	ice =  89,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  19,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2021] = {
	 -- 键
	key =  2021,
	 -- 等级
	level =  21,
	 -- 升级经验
	exp =  4222,
	 -- 升级经验新
	expNew =  4222,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.4633854861804716,
	 -- 生命值
	hp =  2033,
	 -- 法力值
	mp =  1115,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  95,
	 -- 冰霜攻击
	ice =  95,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  20,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2022] = {
	 -- 键
	key =  2022,
	 -- 等级
	level =  22,
	 -- 升级经验
	exp =  4404,
	 -- 升级经验新
	expNew =  4404,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.4915117552248602,
	 -- 生命值
	hp =  2159,
	 -- 法力值
	mp =  1180,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  100,
	 -- 冰霜攻击
	ice =  100,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  22,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2023] = {
	 -- 键
	key =  2023,
	 -- 等级
	level =  23,
	 -- 升级经验
	exp =  4586,
	 -- 升级经验新
	expNew =  4586,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.520178611160282,
	 -- 生命值
	hp =  2288,
	 -- 法力值
	mp =  1248,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  107,
	 -- 冰霜攻击
	ice =  107,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  23,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2024] = {
	 -- 键
	key =  2024,
	 -- 等级
	level =  24,
	 -- 升级经验
	exp =  4768,
	 -- 升级经验新
	expNew =  4768,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.5493964440667827,
	 -- 生命值
	hp =  2422,
	 -- 法力值
	mp =  1317,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  112,
	 -- 冰霜攻击
	ice =  112,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  24,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2025] = {
	 -- 键
	key =  2025,
	 -- 等级
	level =  25,
	 -- 升级经验
	exp =  4950,
	 -- 升级经验新
	expNew =  4950,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.5791758437217462,
	 -- 生命值
	hp =  2558,
	 -- 法力值
	mp =  1388,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  119,
	 -- 冰霜攻击
	ice =  119,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  26,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2026] = {
	 -- 键
	key =  2026,
	 -- 等级
	level =  26,
	 -- 升级经验
	exp =  5132,
	 -- 升级经验新
	expNew =  5132,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.6095276034380783,
	 -- 生命值
	hp =  2699,
	 -- 法力值
	mp =  1461,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  125,
	 -- 冰霜攻击
	ice =  125,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  27,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2027] = {
	 -- 键
	key =  2027,
	 -- 等级
	level =  27,
	 -- 升级经验
	exp =  5314,
	 -- 升级经验新
	expNew =  5314,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.6404627239761582,
	 -- 生命值
	hp =  2842,
	 -- 法力值
	mp =  1535,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  132,
	 -- 冰霜攻击
	ice =  132,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  28,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2028] = {
	 -- 键
	key =  2028,
	 -- 等级
	level =  28,
	 -- 升级经验
	exp =  5496,
	 -- 升级经验新
	expNew =  5496,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.67199241753098,
	 -- 生命值
	hp =  2989,
	 -- 法力值
	mp =  1611,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  138,
	 -- 冰霜攻击
	ice =  138,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  30,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2029] = {
	 -- 键
	key =  2029,
	 -- 等级
	level =  29,
	 -- 升级经验
	exp =  5678,
	 -- 升级经验新
	expNew =  5678,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.7041281117959255,
	 -- 生命值
	hp =  3140,
	 -- 法力值
	mp =  1689,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  144,
	 -- 冰霜攻击
	ice =  144,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  31,
	 -- 法力恢复
	mpRecover =  13,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2030] = {
	 -- 键
	key =  2030,
	 -- 等级
	level =  30,
	 -- 升级经验
	exp =  5860,
	 -- 升级经验新
	expNew =  5860,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.7368814541046431,
	 -- 生命值
	hp =  3294,
	 -- 法力值
	mp =  1769,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  152,
	 -- 冰霜攻击
	ice =  152,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  33,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2031] = {
	 -- 键
	key =  2031,
	 -- 等级
	level =  31,
	 -- 升级经验
	exp =  7823,
	 -- 升级经验新
	expNew =  7578,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.7702643156525344,
	 -- 生命值
	hp =  3452,
	 -- 法力值
	mp =  1850,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  159,
	 -- 冰霜攻击
	ice =  159,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  35,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2032] = {
	 -- 键
	key =  2032,
	 -- 等级
	level =  32,
	 -- 升级经验
	exp =  7927,
	 -- 升级经验新
	expNew =  7908,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.804288795799376,
	 -- 生命值
	hp =  3613,
	 -- 法力值
	mp =  1933,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  166,
	 -- 冰霜攻击
	ice =  166,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  36,
	 -- 法力恢复
	mpRecover =  15,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2033] = {
	 -- 键
	key =  2033,
	 -- 等级
	level =  33,
	 -- 升级经验
	exp =  8031,
	 -- 升级经验新
	expNew =  8238,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.8389672264546402,
	 -- 生命值
	hp =  3777,
	 -- 法力值
	mp =  2017,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  174,
	 -- 冰霜攻击
	ice =  174,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  38,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2034] = {
	 -- 键
	key =  2034,
	 -- 等级
	level =  34,
	 -- 升级经验
	exp =  8135,
	 -- 升级经验新
	expNew =  8568,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.8743121765470985,
	 -- 生命值
	hp =  3945,
	 -- 法力值
	mp =  2104,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  181,
	 -- 冰霜攻击
	ice =  181,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  39,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2035] = {
	 -- 键
	key =  2035,
	 -- 等级
	level =  35,
	 -- 升级经验
	exp =  8239,
	 -- 升级经验新
	expNew =  8898,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.9103364565803338,
	 -- 生命值
	hp =  4116,
	 -- 法力值
	mp =  2192,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  189,
	 -- 冰霜攻击
	ice =  189,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  41,
	 -- 法力恢复
	mpRecover =  17,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2036] = {
	 -- 键
	key =  2036,
	 -- 等级
	level =  36,
	 -- 升级经验
	exp =  8343,
	 -- 升级经验新
	expNew =  9228,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.947053123275808,
	 -- 生命值
	hp =  4291,
	 -- 法力值
	mp =  2281,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  196,
	 -- 冰霜攻击
	ice =  196,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  43,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2037] = {
	 -- 键
	key =  2037,
	 -- 等级
	level =  37,
	 -- 升级经验
	exp =  8447,
	 -- 升级经验新
	expNew =  9558,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  1.984475484305169,
	 -- 生命值
	hp =  4470,
	 -- 法力值
	mp =  2372,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  205,
	 -- 冰霜攻击
	ice =  205,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  45,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2038] = {
	 -- 键
	key =  2038,
	 -- 等级
	level =  38,
	 -- 升级经验
	exp =  8551,
	 -- 升级经验新
	expNew =  9888,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.0226171031135145,
	 -- 生命值
	hp =  4651,
	 -- 法力值
	mp =  2464,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  214,
	 -- 冰霜攻击
	ice =  214,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  47,
	 -- 法力恢复
	mpRecover =  19,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2039] = {
	 -- 键
	key =  2039,
	 -- 等级
	level =  39,
	 -- 升级经验
	exp =  8655,
	 -- 升级经验新
	expNew =  10218,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.0614918038353562,
	 -- 生命值
	hp =  4836,
	 -- 法力值
	mp =  2559,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  221,
	 -- 冰霜攻击
	ice =  221,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  48,
	 -- 法力恢复
	mpRecover =  20,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2040] = {
	 -- 键
	key =  2040,
	 -- 等级
	level =  40,
	 -- 升级经验
	exp =  8759,
	 -- 升级经验新
	expNew =  10548,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.1011136763050717,
	 -- 生命值
	hp =  5025,
	 -- 法力值
	mp =  2656,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  230,
	 -- 冰霜攻击
	ice =  230,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  50,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2041] = {
	 -- 键
	key =  2041,
	 -- 等级
	level =  41,
	 -- 升级经验
	exp =  8863,
	 -- 升级经验新
	expNew =  10878,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.141497081163655,
	 -- 生命值
	hp =  5217,
	 -- 法力值
	mp =  2753,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  239,
	 -- 冰霜攻击
	ice =  239,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  52,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2042] = {
	 -- 键
	key =  2042,
	 -- 等级
	level =  42,
	 -- 升级经验
	exp =  8967,
	 -- 升级经验新
	expNew =  11208,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.1826566550636204,
	 -- 生命值
	hp =  5413,
	 -- 法力值
	mp =  2853,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  248,
	 -- 冰霜攻击
	ice =  248,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  54,
	 -- 法力恢复
	mpRecover =  22,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2043] = {
	 -- 键
	key =  2043,
	 -- 等级
	level =  43,
	 -- 升级经验
	exp =  9267,
	 -- 升级经验新
	expNew =  11583,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.2246073159739432,
	 -- 生命值
	hp =  5612,
	 -- 法力值
	mp =  2954,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  257,
	 -- 冰霜攻击
	ice =  257,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  56,
	 -- 法力恢复
	mpRecover =  23,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2044] = {
	 -- 键
	key =  2044,
	 -- 等级
	level =  44,
	 -- 升级经验
	exp =  9386,
	 -- 升级经验新
	expNew =  11732,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.2673642685869626,
	 -- 生命值
	hp =  5815,
	 -- 法力值
	mp =  3057,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  266,
	 -- 冰霜攻击
	ice =  266,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  58,
	 -- 法力恢复
	mpRecover =  24,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2045] = {
	 -- 键
	key =  2045,
	 -- 等级
	level =  45,
	 -- 升级经验
	exp =  9505,
	 -- 升级经验新
	expNew =  11881,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.310943009829204,
	 -- 生命值
	hp =  6020,
	 -- 法力值
	mp =  3162,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  275,
	 -- 冰霜攻击
	ice =  275,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  60,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2046] = {
	 -- 键
	key =  2046,
	 -- 等级
	level =  46,
	 -- 升级经验
	exp =  9624,
	 -- 升级经验新
	expNew =  12030,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.3553593344781216,
	 -- 生命值
	hp =  6230,
	 -- 法力值
	mp =  3268,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  284,
	 -- 冰霜攻击
	ice =  284,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  62,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2047] = {
	 -- 键
	key =  2047,
	 -- 等级
	level =  47,
	 -- 升级经验
	exp =  9743,
	 -- 升级经验新
	expNew =  12178,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.400629340886791,
	 -- 生命值
	hp =  6443,
	 -- 法力值
	mp =  3376,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  293,
	 -- 冰霜攻击
	ice =  293,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  64,
	 -- 法力恢复
	mpRecover =  26,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2048] = {
	 -- 键
	key =  2048,
	 -- 等级
	level =  48,
	 -- 升级经验
	exp =  9862,
	 -- 升级经验新
	expNew =  12327,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.4467694368186352,
	 -- 生命值
	hp =  6659,
	 -- 法力值
	mp =  3486,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  304,
	 -- 冰霜攻击
	ice =  304,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  67,
	 -- 法力恢复
	mpRecover =  27,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2049] = {
	 -- 键
	key =  2049,
	 -- 等级
	level =  49,
	 -- 升级经验
	exp =  9981,
	 -- 升级经验新
	expNew =  12476,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.4937963453942893,
	 -- 生命值
	hp =  6879,
	 -- 法力值
	mp =  3597,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  313,
	 -- 冰霜攻击
	ice =  313,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  69,
	 -- 法力恢复
	mpRecover =  28,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2050] = {
	 -- 键
	key =  2050,
	 -- 等级
	level =  50,
	 -- 升级经验
	exp =  10100,
	 -- 升级经验新
	expNew =  12625,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.5417271111527677,
	 -- 生命值
	hp =  7103,
	 -- 法力值
	mp =  3710,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  323,
	 -- 冰霜攻击
	ice =  323,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  71,
	 -- 法力恢复
	mpRecover =  29,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2051] = {
	 -- 键
	key =  2051,
	 -- 等级
	level =  51,
	 -- 升级经验
	exp =  10219,
	 -- 升级经验新
	expNew =  12773,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.590579106229124,
	 -- 生命值
	hp =  7330,
	 -- 法力值
	mp =  3825,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  333,
	 -- 冰霜攻击
	ice =  333,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  73,
	 -- 法力恢复
	mpRecover =  30,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2052] = {
	 -- 键
	key =  2052,
	 -- 等级
	level =  52,
	 -- 升级经验
	exp =  10338,
	 -- 升级经验新
	expNew =  12922,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.640370036650848,
	 -- 生命值
	hp =  7560,
	 -- 法力值
	mp =  3942,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  344,
	 -- 冰霜攻击
	ice =  344,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  76,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2053] = {
	 -- 键
	key =  2053,
	 -- 等级
	level =  53,
	 -- 升级经验
	exp =  10457,
	 -- 升级经验新
	expNew =  13071,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.691117948755277,
	 -- 生命值
	hp =  7794,
	 -- 法力值
	mp =  4060,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  354,
	 -- 冰霜攻击
	ice =  354,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  78,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2054] = {
	 -- 键
	key =  2054,
	 -- 等级
	level =  54,
	 -- 升级经验
	exp =  10576,
	 -- 升级经验新
	expNew =  13220,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.7428412357303538,
	 -- 生命值
	hp =  8031,
	 -- 法力值
	mp =  4179,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  365,
	 -- 冰霜攻击
	ice =  365,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  80,
	 -- 法力恢复
	mpRecover =  32,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2055] = {
	 -- 键
	key =  2055,
	 -- 等级
	level =  55,
	 -- 升级经验
	exp =  10695,
	 -- 升级经验新
	expNew =  13368,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.7955586442810914,
	 -- 生命值
	hp =  8271,
	 -- 法力值
	mp =  4301,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  376,
	 -- 冰霜攻击
	ice =  376,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  83,
	 -- 法力恢复
	mpRecover =  33,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2056] = {
	 -- 键
	key =  2056,
	 -- 等级
	level =  56,
	 -- 升级经验
	exp =  10814,
	 -- 升级经验新
	expNew =  13517,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.849289281424174,
	 -- 生命值
	hp =  8516,
	 -- 法力值
	mp =  4424,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  387,
	 -- 冰霜攻击
	ice =  387,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  85,
	 -- 法力恢复
	mpRecover =  34,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2057] = {
	 -- 键
	key =  2057,
	 -- 等级
	level =  57,
	 -- 升级经验
	exp =  10933,
	 -- 升级经验新
	expNew =  13666,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.904052621413147,
	 -- 生命值
	hp =  8764,
	 -- 法力值
	mp =  4548,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  398,
	 -- 冰霜攻击
	ice =  398,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  88,
	 -- 法力恢复
	mpRecover =  35,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2058] = {
	 -- 键
	key =  2058,
	 -- 等级
	level =  58,
	 -- 升级经验
	exp =  11195,
	 -- 升级经验新
	expNew =  14126,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  2.9598685127967075,
	 -- 生命值
	hp =  9014,
	 -- 法力值
	mp =  4675,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  409,
	 -- 冰霜攻击
	ice =  409,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  90,
	 -- 法力恢复
	mpRecover =  36,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2059] = {
	 -- 键
	key =  2059,
	 -- 等级
	level =  59,
	 -- 升级经验
	exp =  11450,
	 -- 升级经验新
	expNew =  14538,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.01675718561266,
	 -- 生命值
	hp =  9269,
	 -- 法力值
	mp =  4803,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  421,
	 -- 冰霜攻击
	ice =  421,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  93,
	 -- 法力恢复
	mpRecover =  37,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2060] = {
	 -- 键
	key =  2060,
	 -- 等级
	level =  60,
	 -- 升级经验
	exp =  11705,
	 -- 升级经验新
	expNew =  14950,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.074739258720135,
	 -- 生命值
	hp =  9527,
	 -- 法力值
	mp =  4933,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  432,
	 -- 冰霜攻击
	ice =  432,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  95,
	 -- 法力恢复
	mpRecover =  38,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2061] = {
	 -- 键
	key =  2061,
	 -- 等级
	level =  61,
	 -- 升级经验
	exp =  11960,
	 -- 升级经验新
	expNew =  15362,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.133835747272736,
	 -- 生命值
	hp =  9789,
	 -- 法力值
	mp =  5064,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  443,
	 -- 冰霜攻击
	ice =  443,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  98,
	 -- 法力恢复
	mpRecover =  39,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2062] = {
	 -- 键
	key =  2062,
	 -- 等级
	level =  62,
	 -- 升级经验
	exp =  12215,
	 -- 升级经验新
	expNew =  15774,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.194068070335318,
	 -- 生命值
	hp =  10054,
	 -- 法力值
	mp =  5198,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  455,
	 -- 冰霜攻击
	ice =  455,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  101,
	 -- 法力恢复
	mpRecover =  40,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2063] = {
	 -- 键
	key =  2063,
	 -- 等级
	level =  63,
	 -- 升级经验
	exp =  12470,
	 -- 升级经验新
	expNew =  16186,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.255458058647163,
	 -- 生命值
	hp =  10322,
	 -- 法力值
	mp =  5332,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  468,
	 -- 冰霜攻击
	ice =  468,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  103,
	 -- 法力恢复
	mpRecover =  41,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2064] = {
	 -- 键
	key =  2064,
	 -- 等级
	level =  64,
	 -- 升级经验
	exp =  12725,
	 -- 升级经验新
	expNew =  16598,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.318027962534362,
	 -- 生命值
	hp =  10594,
	 -- 法力值
	mp =  5469,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  479,
	 -- 冰霜攻击
	ice =  479,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  106,
	 -- 法力恢复
	mpRecover =  42,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2065] = {
	 -- 键
	key =  2065,
	 -- 等级
	level =  65,
	 -- 升级经验
	exp =  12980,
	 -- 升级经验新
	expNew =  17010,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.381800459974272,
	 -- 生命值
	hp =  10869,
	 -- 法力值
	mp =  5607,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  492,
	 -- 冰霜攻击
	ice =  492,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  109,
	 -- 法力恢复
	mpRecover =  43,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2066] = {
	 -- 键
	key =  2066,
	 -- 等级
	level =  66,
	 -- 升级经验
	exp =  13235,
	 -- 升级经验新
	expNew =  17422,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.4467986648149775,
	 -- 生命值
	hp =  11148,
	 -- 法力值
	mp =  5746,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  504,
	 -- 冰霜攻击
	ice =  504,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  111,
	 -- 法力恢复
	mpRecover =  45,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2067] = {
	 -- 键
	key =  2067,
	 -- 等级
	level =  67,
	 -- 升级经验
	exp =  13490,
	 -- 升级经验新
	expNew =  17834,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.5130461351527216,
	 -- 生命值
	hp =  11431,
	 -- 法力值
	mp =  5888,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  517,
	 -- 冰霜攻击
	ice =  517,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  114,
	 -- 法力恢复
	mpRecover =  46,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2068] = {
	 -- 键
	key =  2068,
	 -- 等级
	level =  68,
	 -- 升级经验
	exp =  13745,
	 -- 升级经验新
	expNew =  18246,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.580566881870357,
	 -- 生命值
	hp =  11716,
	 -- 法力值
	mp =  6032,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  530,
	 -- 冰霜攻击
	ice =  530,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  117,
	 -- 法力恢复
	mpRecover =  47,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2069] = {
	 -- 键
	key =  2069,
	 -- 等级
	level =  69,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  18658,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.649385377339905,
	 -- 生命值
	hp =  12005,
	 -- 法力值
	mp =  6176,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  542,
	 -- 冰霜攻击
	ice =  542,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  120,
	 -- 法力恢复
	mpRecover =  48,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2070] = {
	 -- 键
	key =  2070,
	 -- 等级
	level =  70,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  19070,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.7195265642923783,
	 -- 生命值
	hp =  12298,
	 -- 法力值
	mp =  6323,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  555,
	 -- 冰霜攻击
	ice =  555,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  123,
	 -- 法力恢复
	mpRecover =  49,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2071] = {
	 -- 键
	key =  2071,
	 -- 等级
	level =  71,
	 -- 升级经验
	exp =  14700,
	 -- 升级经验新
	expNew =  20004,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.791015864858078,
	 -- 生命值
	hp =  12594,
	 -- 法力值
	mp =  6472,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  569,
	 -- 冰霜攻击
	ice =  569,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  126,
	 -- 法力恢复
	mpRecover =  50,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2072] = {
	 -- 键
	key =  2072,
	 -- 等级
	level =  72,
	 -- 升级经验
	exp =  15400,
	 -- 升级经验新
	expNew =  20937,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.86387918978065,
	 -- 生命值
	hp =  12894,
	 -- 法力值
	mp =  6621,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  582,
	 -- 冰霜攻击
	ice =  582,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  129,
	 -- 法力恢复
	mpRecover =  51,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2073] = {
	 -- 键
	key =  2073,
	 -- 等级
	level =  73,
	 -- 升级经验
	exp =  16100,
	 -- 升级经验新
	expNew =  21870,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  3.938142947808234,
	 -- 生命值
	hp =  13197,
	 -- 法力值
	mp =  6773,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  595,
	 -- 冰霜攻击
	ice =  595,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  132,
	 -- 法力恢复
	mpRecover =  52,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2074] = {
	 -- 键
	key =  2074,
	 -- 等级
	level =  74,
	 -- 升级经验
	exp =  16800,
	 -- 升级经验新
	expNew =  22804,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.013834055265108,
	 -- 生命值
	hp =  13503,
	 -- 法力值
	mp =  6926,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  609,
	 -- 冰霜攻击
	ice =  609,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  135,
	 -- 法力恢复
	mpRecover =  54,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2075] = {
	 -- 键
	key =  2075,
	 -- 等级
	level =  75,
	 -- 升级经验
	exp =  17500,
	 -- 升级经验新
	expNew =  23737,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.0909799458073035,
	 -- 生命值
	hp =  13813,
	 -- 法力值
	mp =  7081,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  624,
	 -- 冰霜攻击
	ice =  624,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  138,
	 -- 法力恢复
	mpRecover =  55,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2076] = {
	 -- 键
	key =  2076,
	 -- 等级
	level =  76,
	 -- 升级经验
	exp =  18200,
	 -- 升级经验新
	expNew =  24670,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.16960858036572,
	 -- 生命值
	hp =  14127,
	 -- 法力值
	mp =  7237,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  637,
	 -- 冰霜攻击
	ice =  637,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  141,
	 -- 法力恢复
	mpRecover =  56,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2077] = {
	 -- 键
	key =  2077,
	 -- 等级
	level =  77,
	 -- 升级经验
	exp =  18900,
	 -- 升级经验新
	expNew =  25604,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.249748457280349,
	 -- 生命值
	hp =  14444,
	 -- 法力值
	mp =  7396,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  651,
	 -- 冰霜攻击
	ice =  651,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  144,
	 -- 法力恢复
	mpRecover =  57,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2078] = {
	 -- 键
	key =  2078,
	 -- 等级
	level =  78,
	 -- 升级经验
	exp =  19600,
	 -- 升级经验新
	expNew =  26537,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.331428622629278,
	 -- 生命值
	hp =  14764,
	 -- 法力值
	mp =  7556,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  666,
	 -- 冰霜攻击
	ice =  666,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  148,
	 -- 法力恢复
	mpRecover =  59,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2079] = {
	 -- 键
	key =  2079,
	 -- 等级
	level =  79,
	 -- 升级经验
	exp =  23000,
	 -- 升级经验新
	expNew =  31070,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.414678680756213,
	 -- 生命值
	hp =  15088,
	 -- 法力值
	mp =  7718,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  680,
	 -- 冰霜攻击
	ice =  680,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  151,
	 -- 法力恢复
	mpRecover =  60,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[2080] = {
	 -- 键
	key =  2080,
	 -- 等级
	level =  80,
	 -- 升级经验
	exp =  27400,
	 -- 升级经验新
	expNew =  36937,
	 -- 职业
	profession =  2,
	 -- 技能消耗系数
	mpRate =  4.499528805000347,
	 -- 生命值
	hp =  15415,
	 -- 法力值
	mp =  7880,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  695,
	 -- 冰霜攻击
	ice =  695,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  154,
	 -- 法力恢复
	mpRecover =  61,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.05,
	 -- 精准
	accurate =  0.03,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[3001] = {
	 -- 键
	key =  3001,
	 -- 等级
	level =  1,
	 -- 升级经验
	exp =  400,
	 -- 升级经验新
	expNew =  400,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1,
	 -- 生命值
	hp =  234,
	 -- 法力值
	mp =  147,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  11,
	 -- 毒素攻击
	poison =  11,
	 -- 生命恢复
	hpRecover =  2,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3002] = {
	 -- 键
	key =  3002,
	 -- 等级
	level =  2,
	 -- 升级经验
	exp =  800,
	 -- 升级经验新
	expNew =  800,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.01922,
	 -- 生命值
	hp =  291,
	 -- 法力值
	mp =  179,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  14,
	 -- 毒素攻击
	poison =  14,
	 -- 生命恢复
	hpRecover =  3,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3003] = {
	 -- 键
	key =  3003,
	 -- 等级
	level =  3,
	 -- 升级经验
	exp =  1200,
	 -- 升级经验新
	expNew =  1200,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.0388094084000001,
	 -- 生命值
	hp =  351,
	 -- 法力值
	mp =  213,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  17,
	 -- 毒素攻击
	poison =  17,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3004] = {
	 -- 键
	key =  3004,
	 -- 等级
	level =  4,
	 -- 升级经验
	exp =  1300,
	 -- 升级经验新
	expNew =  1300,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.058775325229448,
	 -- 生命值
	hp =  415,
	 -- 法力值
	mp =  248,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  20,
	 -- 毒素攻击
	poison =  20,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3005] = {
	 -- 键
	key =  3005,
	 -- 等级
	level =  5,
	 -- 升级经验
	exp =  1400,
	 -- 升级经验新
	expNew =  1400,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.079124986980358,
	 -- 生命值
	hp =  482,
	 -- 法力值
	mp =  286,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  23,
	 -- 毒素攻击
	poison =  23,
	 -- 生命恢复
	hpRecover =  5,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3006] = {
	 -- 键
	key =  3006,
	 -- 等级
	level =  6,
	 -- 升级经验
	exp =  1600,
	 -- 升级经验新
	expNew =  1600,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.0998657692301206,
	 -- 生命值
	hp =  554,
	 -- 法力值
	mp =  325,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  26,
	 -- 毒素攻击
	poison =  26,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3007] = {
	 -- 键
	key =  3007,
	 -- 等级
	level =  7,
	 -- 升级经验
	exp =  1700,
	 -- 升级经验新
	expNew =  1700,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.1210051893147235,
	 -- 生命值
	hp =  628,
	 -- 法力值
	mp =  366,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  30,
	 -- 毒素攻击
	poison =  30,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3008] = {
	 -- 键
	key =  3008,
	 -- 等级
	level =  8,
	 -- 升级经验
	exp =  2000,
	 -- 升级经验新
	expNew =  2000,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.1425509090533525,
	 -- 生命值
	hp =  705,
	 -- 法力值
	mp =  408,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  33,
	 -- 毒素攻击
	poison =  33,
	 -- 生命恢复
	hpRecover =  7,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3009] = {
	 -- 键
	key =  3009,
	 -- 等级
	level =  9,
	 -- 升级经验
	exp =  2100,
	 -- 升级经验新
	expNew =  2100,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.164510737525358,
	 -- 生命值
	hp =  787,
	 -- 法力值
	mp =  453,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  38,
	 -- 毒素攻击
	poison =  38,
	 -- 生命恢复
	hpRecover =  8,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3010] = {
	 -- 键
	key =  3010,
	 -- 等级
	level =  10,
	 -- 升级经验
	exp =  2200,
	 -- 升级经验新
	expNew =  2200,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.1868926339005954,
	 -- 生命值
	hp =  871,
	 -- 法力值
	mp =  499,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  42,
	 -- 毒素攻击
	poison =  42,
	 -- 生命恢复
	hpRecover =  9,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3011] = {
	 -- 键
	key =  3011,
	 -- 等级
	level =  11,
	 -- 升级经验
	exp =  2600,
	 -- 升级经验新
	expNew =  2600,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.209704710324165,
	 -- 生命值
	hp =  960,
	 -- 法力值
	mp =  546,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  45,
	 -- 毒素攻击
	poison =  45,
	 -- 生命恢复
	hpRecover =  10,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3012] = {
	 -- 键
	key =  3012,
	 -- 等级
	level =  12,
	 -- 升级经验
	exp =  2760,
	 -- 升级经验新
	expNew =  2760,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.2329552348565953,
	 -- 生命值
	hp =  1052,
	 -- 法力值
	mp =  596,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  50,
	 -- 毒素攻击
	poison =  50,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3013] = {
	 -- 键
	key =  3013,
	 -- 等级
	level =  13,
	 -- 升级经验
	exp =  2920,
	 -- 升级经验新
	expNew =  2920,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.256652634470539,
	 -- 生命值
	hp =  1146,
	 -- 法力值
	mp =  646,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  54,
	 -- 毒素攻击
	poison =  54,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3014] = {
	 -- 键
	key =  3014,
	 -- 等级
	level =  14,
	 -- 升级经验
	exp =  3080,
	 -- 升级经验新
	expNew =  3080,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.280805498105063,
	 -- 生命值
	hp =  1245,
	 -- 法力值
	mp =  699,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  59,
	 -- 毒素攻击
	poison =  59,
	 -- 生命恢复
	hpRecover =  12,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3015] = {
	 -- 键
	key =  3015,
	 -- 等级
	level =  15,
	 -- 升级经验
	exp =  3240,
	 -- 升级经验新
	expNew =  3240,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.3054225797786423,
	 -- 生命值
	hp =  1347,
	 -- 法力值
	mp =  753,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  63,
	 -- 毒素攻击
	poison =  63,
	 -- 生命恢复
	hpRecover =  13,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3016] = {
	 -- 键
	key =  3016,
	 -- 等级
	level =  16,
	 -- 升级经验
	exp =  3400,
	 -- 升级经验新
	expNew =  3400,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.3305128017619878,
	 -- 生命值
	hp =  1453,
	 -- 法力值
	mp =  809,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  68,
	 -- 毒素攻击
	poison =  68,
	 -- 生命恢复
	hpRecover =  15,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3017] = {
	 -- 键
	key =  3017,
	 -- 等级
	level =  17,
	 -- 升级经验
	exp =  3560,
	 -- 升级经验新
	expNew =  3560,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.3560852578118532,
	 -- 生命值
	hp =  1562,
	 -- 法力值
	mp =  867,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  73,
	 -- 毒素攻击
	poison =  73,
	 -- 生命恢复
	hpRecover =  16,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3018] = {
	 -- 键
	key =  3018,
	 -- 等级
	level =  18,
	 -- 升级经验
	exp =  3720,
	 -- 升级经验新
	expNew =  3720,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.382149216466997,
	 -- 生命值
	hp =  1674,
	 -- 法力值
	mp =  926,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  78,
	 -- 毒素攻击
	poison =  78,
	 -- 生命恢复
	hpRecover =  17,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3019] = {
	 -- 键
	key =  3019,
	 -- 等级
	level =  19,
	 -- 升级经验
	exp =  3880,
	 -- 升级经验新
	expNew =  3880,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.4087141244074928,
	 -- 生命值
	hp =  1790,
	 -- 法力值
	mp =  987,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  84,
	 -- 毒素攻击
	poison =  84,
	 -- 生命恢复
	hpRecover =  18,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3020] = {
	 -- 键
	key =  3020,
	 -- 等级
	level =  20,
	 -- 升级经验
	exp =  4040,
	 -- 升级经验新
	expNew =  4040,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.4357896098786047,
	 -- 生命值
	hp =  1909,
	 -- 法力值
	mp =  1050,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  89,
	 -- 毒素攻击
	poison =  89,
	 -- 生命恢复
	hpRecover =  19,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3021] = {
	 -- 键
	key =  3021,
	 -- 等级
	level =  21,
	 -- 升级经验
	exp =  4222,
	 -- 升级经验新
	expNew =  4222,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.4633854861804716,
	 -- 生命值
	hp =  2033,
	 -- 法力值
	mp =  1115,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  95,
	 -- 毒素攻击
	poison =  95,
	 -- 生命恢复
	hpRecover =  20,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3022] = {
	 -- 键
	key =  3022,
	 -- 等级
	level =  22,
	 -- 升级经验
	exp =  4404,
	 -- 升级经验新
	expNew =  4404,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.4915117552248602,
	 -- 生命值
	hp =  2159,
	 -- 法力值
	mp =  1180,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  100,
	 -- 毒素攻击
	poison =  100,
	 -- 生命恢复
	hpRecover =  22,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3023] = {
	 -- 键
	key =  3023,
	 -- 等级
	level =  23,
	 -- 升级经验
	exp =  4586,
	 -- 升级经验新
	expNew =  4586,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.520178611160282,
	 -- 生命值
	hp =  2288,
	 -- 法力值
	mp =  1248,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  107,
	 -- 毒素攻击
	poison =  107,
	 -- 生命恢复
	hpRecover =  23,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3024] = {
	 -- 键
	key =  3024,
	 -- 等级
	level =  24,
	 -- 升级经验
	exp =  4768,
	 -- 升级经验新
	expNew =  4768,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.5493964440667827,
	 -- 生命值
	hp =  2422,
	 -- 法力值
	mp =  1317,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  112,
	 -- 毒素攻击
	poison =  112,
	 -- 生命恢复
	hpRecover =  24,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3025] = {
	 -- 键
	key =  3025,
	 -- 等级
	level =  25,
	 -- 升级经验
	exp =  4950,
	 -- 升级经验新
	expNew =  4950,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.5791758437217462,
	 -- 生命值
	hp =  2558,
	 -- 法力值
	mp =  1388,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  119,
	 -- 毒素攻击
	poison =  119,
	 -- 生命恢复
	hpRecover =  26,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3026] = {
	 -- 键
	key =  3026,
	 -- 等级
	level =  26,
	 -- 升级经验
	exp =  5132,
	 -- 升级经验新
	expNew =  5132,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.6095276034380783,
	 -- 生命值
	hp =  2699,
	 -- 法力值
	mp =  1461,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  125,
	 -- 毒素攻击
	poison =  125,
	 -- 生命恢复
	hpRecover =  27,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3027] = {
	 -- 键
	key =  3027,
	 -- 等级
	level =  27,
	 -- 升级经验
	exp =  5314,
	 -- 升级经验新
	expNew =  5314,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.6404627239761582,
	 -- 生命值
	hp =  2842,
	 -- 法力值
	mp =  1535,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  132,
	 -- 毒素攻击
	poison =  132,
	 -- 生命恢复
	hpRecover =  28,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3028] = {
	 -- 键
	key =  3028,
	 -- 等级
	level =  28,
	 -- 升级经验
	exp =  5496,
	 -- 升级经验新
	expNew =  5496,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.67199241753098,
	 -- 生命值
	hp =  2989,
	 -- 法力值
	mp =  1611,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  138,
	 -- 毒素攻击
	poison =  138,
	 -- 生命恢复
	hpRecover =  30,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3029] = {
	 -- 键
	key =  3029,
	 -- 等级
	level =  29,
	 -- 升级经验
	exp =  5678,
	 -- 升级经验新
	expNew =  5678,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.7041281117959255,
	 -- 生命值
	hp =  3140,
	 -- 法力值
	mp =  1689,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  144,
	 -- 毒素攻击
	poison =  144,
	 -- 生命恢复
	hpRecover =  31,
	 -- 法力恢复
	mpRecover =  13,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3030] = {
	 -- 键
	key =  3030,
	 -- 等级
	level =  30,
	 -- 升级经验
	exp =  5860,
	 -- 升级经验新
	expNew =  5860,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.7368814541046431,
	 -- 生命值
	hp =  3294,
	 -- 法力值
	mp =  1769,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  152,
	 -- 毒素攻击
	poison =  152,
	 -- 生命恢复
	hpRecover =  33,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3031] = {
	 -- 键
	key =  3031,
	 -- 等级
	level =  31,
	 -- 升级经验
	exp =  7823,
	 -- 升级经验新
	expNew =  7578,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.7702643156525344,
	 -- 生命值
	hp =  3452,
	 -- 法力值
	mp =  1850,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  159,
	 -- 毒素攻击
	poison =  159,
	 -- 生命恢复
	hpRecover =  35,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3032] = {
	 -- 键
	key =  3032,
	 -- 等级
	level =  32,
	 -- 升级经验
	exp =  7927,
	 -- 升级经验新
	expNew =  7908,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.804288795799376,
	 -- 生命值
	hp =  3613,
	 -- 法力值
	mp =  1933,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  166,
	 -- 毒素攻击
	poison =  166,
	 -- 生命恢复
	hpRecover =  36,
	 -- 法力恢复
	mpRecover =  15,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3033] = {
	 -- 键
	key =  3033,
	 -- 等级
	level =  33,
	 -- 升级经验
	exp =  8031,
	 -- 升级经验新
	expNew =  8238,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.8389672264546402,
	 -- 生命值
	hp =  3777,
	 -- 法力值
	mp =  2017,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  174,
	 -- 毒素攻击
	poison =  174,
	 -- 生命恢复
	hpRecover =  38,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3034] = {
	 -- 键
	key =  3034,
	 -- 等级
	level =  34,
	 -- 升级经验
	exp =  8135,
	 -- 升级经验新
	expNew =  8568,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.8743121765470985,
	 -- 生命值
	hp =  3945,
	 -- 法力值
	mp =  2104,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  181,
	 -- 毒素攻击
	poison =  181,
	 -- 生命恢复
	hpRecover =  39,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3035] = {
	 -- 键
	key =  3035,
	 -- 等级
	level =  35,
	 -- 升级经验
	exp =  8239,
	 -- 升级经验新
	expNew =  8898,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.9103364565803338,
	 -- 生命值
	hp =  4116,
	 -- 法力值
	mp =  2192,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  189,
	 -- 毒素攻击
	poison =  189,
	 -- 生命恢复
	hpRecover =  41,
	 -- 法力恢复
	mpRecover =  17,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3036] = {
	 -- 键
	key =  3036,
	 -- 等级
	level =  36,
	 -- 升级经验
	exp =  8343,
	 -- 升级经验新
	expNew =  9228,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.947053123275808,
	 -- 生命值
	hp =  4291,
	 -- 法力值
	mp =  2281,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  196,
	 -- 毒素攻击
	poison =  196,
	 -- 生命恢复
	hpRecover =  43,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3037] = {
	 -- 键
	key =  3037,
	 -- 等级
	level =  37,
	 -- 升级经验
	exp =  8447,
	 -- 升级经验新
	expNew =  9558,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  1.984475484305169,
	 -- 生命值
	hp =  4470,
	 -- 法力值
	mp =  2372,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  205,
	 -- 毒素攻击
	poison =  205,
	 -- 生命恢复
	hpRecover =  45,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3038] = {
	 -- 键
	key =  3038,
	 -- 等级
	level =  38,
	 -- 升级经验
	exp =  8551,
	 -- 升级经验新
	expNew =  9888,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.0226171031135145,
	 -- 生命值
	hp =  4651,
	 -- 法力值
	mp =  2464,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  214,
	 -- 毒素攻击
	poison =  214,
	 -- 生命恢复
	hpRecover =  47,
	 -- 法力恢复
	mpRecover =  19,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3039] = {
	 -- 键
	key =  3039,
	 -- 等级
	level =  39,
	 -- 升级经验
	exp =  8655,
	 -- 升级经验新
	expNew =  10218,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.0614918038353562,
	 -- 生命值
	hp =  4836,
	 -- 法力值
	mp =  2559,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  221,
	 -- 毒素攻击
	poison =  221,
	 -- 生命恢复
	hpRecover =  48,
	 -- 法力恢复
	mpRecover =  20,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3040] = {
	 -- 键
	key =  3040,
	 -- 等级
	level =  40,
	 -- 升级经验
	exp =  8759,
	 -- 升级经验新
	expNew =  10548,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.1011136763050717,
	 -- 生命值
	hp =  5025,
	 -- 法力值
	mp =  2656,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  230,
	 -- 毒素攻击
	poison =  230,
	 -- 生命恢复
	hpRecover =  50,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3041] = {
	 -- 键
	key =  3041,
	 -- 等级
	level =  41,
	 -- 升级经验
	exp =  8863,
	 -- 升级经验新
	expNew =  10878,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.141497081163655,
	 -- 生命值
	hp =  5217,
	 -- 法力值
	mp =  2753,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  239,
	 -- 毒素攻击
	poison =  239,
	 -- 生命恢复
	hpRecover =  52,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3042] = {
	 -- 键
	key =  3042,
	 -- 等级
	level =  42,
	 -- 升级经验
	exp =  8967,
	 -- 升级经验新
	expNew =  11208,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.1826566550636204,
	 -- 生命值
	hp =  5413,
	 -- 法力值
	mp =  2853,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  248,
	 -- 毒素攻击
	poison =  248,
	 -- 生命恢复
	hpRecover =  54,
	 -- 法力恢复
	mpRecover =  22,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3043] = {
	 -- 键
	key =  3043,
	 -- 等级
	level =  43,
	 -- 升级经验
	exp =  9267,
	 -- 升级经验新
	expNew =  11583,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.2246073159739432,
	 -- 生命值
	hp =  5612,
	 -- 法力值
	mp =  2954,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  257,
	 -- 毒素攻击
	poison =  257,
	 -- 生命恢复
	hpRecover =  56,
	 -- 法力恢复
	mpRecover =  23,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3044] = {
	 -- 键
	key =  3044,
	 -- 等级
	level =  44,
	 -- 升级经验
	exp =  9386,
	 -- 升级经验新
	expNew =  11732,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.2673642685869626,
	 -- 生命值
	hp =  5815,
	 -- 法力值
	mp =  3057,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  266,
	 -- 毒素攻击
	poison =  266,
	 -- 生命恢复
	hpRecover =  58,
	 -- 法力恢复
	mpRecover =  24,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3045] = {
	 -- 键
	key =  3045,
	 -- 等级
	level =  45,
	 -- 升级经验
	exp =  9505,
	 -- 升级经验新
	expNew =  11881,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.310943009829204,
	 -- 生命值
	hp =  6020,
	 -- 法力值
	mp =  3162,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  275,
	 -- 毒素攻击
	poison =  275,
	 -- 生命恢复
	hpRecover =  60,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3046] = {
	 -- 键
	key =  3046,
	 -- 等级
	level =  46,
	 -- 升级经验
	exp =  9624,
	 -- 升级经验新
	expNew =  12030,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.3553593344781216,
	 -- 生命值
	hp =  6230,
	 -- 法力值
	mp =  3268,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  284,
	 -- 毒素攻击
	poison =  284,
	 -- 生命恢复
	hpRecover =  62,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3047] = {
	 -- 键
	key =  3047,
	 -- 等级
	level =  47,
	 -- 升级经验
	exp =  9743,
	 -- 升级经验新
	expNew =  12178,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.400629340886791,
	 -- 生命值
	hp =  6443,
	 -- 法力值
	mp =  3376,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  293,
	 -- 毒素攻击
	poison =  293,
	 -- 生命恢复
	hpRecover =  64,
	 -- 法力恢复
	mpRecover =  26,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3048] = {
	 -- 键
	key =  3048,
	 -- 等级
	level =  48,
	 -- 升级经验
	exp =  9862,
	 -- 升级经验新
	expNew =  12327,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.4467694368186352,
	 -- 生命值
	hp =  6659,
	 -- 法力值
	mp =  3486,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  304,
	 -- 毒素攻击
	poison =  304,
	 -- 生命恢复
	hpRecover =  67,
	 -- 法力恢复
	mpRecover =  27,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3049] = {
	 -- 键
	key =  3049,
	 -- 等级
	level =  49,
	 -- 升级经验
	exp =  9981,
	 -- 升级经验新
	expNew =  12476,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.4937963453942893,
	 -- 生命值
	hp =  6879,
	 -- 法力值
	mp =  3597,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  313,
	 -- 毒素攻击
	poison =  313,
	 -- 生命恢复
	hpRecover =  69,
	 -- 法力恢复
	mpRecover =  28,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3050] = {
	 -- 键
	key =  3050,
	 -- 等级
	level =  50,
	 -- 升级经验
	exp =  10100,
	 -- 升级经验新
	expNew =  12625,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.5417271111527677,
	 -- 生命值
	hp =  7103,
	 -- 法力值
	mp =  3710,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  323,
	 -- 毒素攻击
	poison =  323,
	 -- 生命恢复
	hpRecover =  71,
	 -- 法力恢复
	mpRecover =  29,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3051] = {
	 -- 键
	key =  3051,
	 -- 等级
	level =  51,
	 -- 升级经验
	exp =  10219,
	 -- 升级经验新
	expNew =  12773,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.590579106229124,
	 -- 生命值
	hp =  7330,
	 -- 法力值
	mp =  3825,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  333,
	 -- 毒素攻击
	poison =  333,
	 -- 生命恢复
	hpRecover =  73,
	 -- 法力恢复
	mpRecover =  30,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3052] = {
	 -- 键
	key =  3052,
	 -- 等级
	level =  52,
	 -- 升级经验
	exp =  10338,
	 -- 升级经验新
	expNew =  12922,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.640370036650848,
	 -- 生命值
	hp =  7560,
	 -- 法力值
	mp =  3942,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  344,
	 -- 毒素攻击
	poison =  344,
	 -- 生命恢复
	hpRecover =  76,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3053] = {
	 -- 键
	key =  3053,
	 -- 等级
	level =  53,
	 -- 升级经验
	exp =  10457,
	 -- 升级经验新
	expNew =  13071,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.691117948755277,
	 -- 生命值
	hp =  7794,
	 -- 法力值
	mp =  4060,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  354,
	 -- 毒素攻击
	poison =  354,
	 -- 生命恢复
	hpRecover =  78,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3054] = {
	 -- 键
	key =  3054,
	 -- 等级
	level =  54,
	 -- 升级经验
	exp =  10576,
	 -- 升级经验新
	expNew =  13220,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.7428412357303538,
	 -- 生命值
	hp =  8031,
	 -- 法力值
	mp =  4179,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  365,
	 -- 毒素攻击
	poison =  365,
	 -- 生命恢复
	hpRecover =  80,
	 -- 法力恢复
	mpRecover =  32,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3055] = {
	 -- 键
	key =  3055,
	 -- 等级
	level =  55,
	 -- 升级经验
	exp =  10695,
	 -- 升级经验新
	expNew =  13368,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.7955586442810914,
	 -- 生命值
	hp =  8271,
	 -- 法力值
	mp =  4301,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  376,
	 -- 毒素攻击
	poison =  376,
	 -- 生命恢复
	hpRecover =  83,
	 -- 法力恢复
	mpRecover =  33,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3056] = {
	 -- 键
	key =  3056,
	 -- 等级
	level =  56,
	 -- 升级经验
	exp =  10814,
	 -- 升级经验新
	expNew =  13517,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.849289281424174,
	 -- 生命值
	hp =  8516,
	 -- 法力值
	mp =  4424,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  387,
	 -- 毒素攻击
	poison =  387,
	 -- 生命恢复
	hpRecover =  85,
	 -- 法力恢复
	mpRecover =  34,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3057] = {
	 -- 键
	key =  3057,
	 -- 等级
	level =  57,
	 -- 升级经验
	exp =  10933,
	 -- 升级经验新
	expNew =  13666,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.904052621413147,
	 -- 生命值
	hp =  8764,
	 -- 法力值
	mp =  4548,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  398,
	 -- 毒素攻击
	poison =  398,
	 -- 生命恢复
	hpRecover =  88,
	 -- 法力恢复
	mpRecover =  35,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3058] = {
	 -- 键
	key =  3058,
	 -- 等级
	level =  58,
	 -- 升级经验
	exp =  11195,
	 -- 升级经验新
	expNew =  14126,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  2.9598685127967075,
	 -- 生命值
	hp =  9014,
	 -- 法力值
	mp =  4675,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  409,
	 -- 毒素攻击
	poison =  409,
	 -- 生命恢复
	hpRecover =  90,
	 -- 法力恢复
	mpRecover =  36,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3059] = {
	 -- 键
	key =  3059,
	 -- 等级
	level =  59,
	 -- 升级经验
	exp =  11450,
	 -- 升级经验新
	expNew =  14538,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.01675718561266,
	 -- 生命值
	hp =  9269,
	 -- 法力值
	mp =  4803,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  421,
	 -- 毒素攻击
	poison =  421,
	 -- 生命恢复
	hpRecover =  93,
	 -- 法力恢复
	mpRecover =  37,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3060] = {
	 -- 键
	key =  3060,
	 -- 等级
	level =  60,
	 -- 升级经验
	exp =  11705,
	 -- 升级经验新
	expNew =  14950,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.074739258720135,
	 -- 生命值
	hp =  9527,
	 -- 法力值
	mp =  4933,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  432,
	 -- 毒素攻击
	poison =  432,
	 -- 生命恢复
	hpRecover =  95,
	 -- 法力恢复
	mpRecover =  38,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3061] = {
	 -- 键
	key =  3061,
	 -- 等级
	level =  61,
	 -- 升级经验
	exp =  11960,
	 -- 升级经验新
	expNew =  15362,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.133835747272736,
	 -- 生命值
	hp =  9789,
	 -- 法力值
	mp =  5064,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  443,
	 -- 毒素攻击
	poison =  443,
	 -- 生命恢复
	hpRecover =  98,
	 -- 法力恢复
	mpRecover =  39,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3062] = {
	 -- 键
	key =  3062,
	 -- 等级
	level =  62,
	 -- 升级经验
	exp =  12215,
	 -- 升级经验新
	expNew =  15774,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.194068070335318,
	 -- 生命值
	hp =  10054,
	 -- 法力值
	mp =  5198,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  455,
	 -- 毒素攻击
	poison =  455,
	 -- 生命恢复
	hpRecover =  101,
	 -- 法力恢复
	mpRecover =  40,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3063] = {
	 -- 键
	key =  3063,
	 -- 等级
	level =  63,
	 -- 升级经验
	exp =  12470,
	 -- 升级经验新
	expNew =  16186,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.255458058647163,
	 -- 生命值
	hp =  10322,
	 -- 法力值
	mp =  5332,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  468,
	 -- 毒素攻击
	poison =  468,
	 -- 生命恢复
	hpRecover =  103,
	 -- 法力恢复
	mpRecover =  41,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3064] = {
	 -- 键
	key =  3064,
	 -- 等级
	level =  64,
	 -- 升级经验
	exp =  12725,
	 -- 升级经验新
	expNew =  16598,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.318027962534362,
	 -- 生命值
	hp =  10594,
	 -- 法力值
	mp =  5469,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  479,
	 -- 毒素攻击
	poison =  479,
	 -- 生命恢复
	hpRecover =  106,
	 -- 法力恢复
	mpRecover =  42,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3065] = {
	 -- 键
	key =  3065,
	 -- 等级
	level =  65,
	 -- 升级经验
	exp =  12980,
	 -- 升级经验新
	expNew =  17010,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.381800459974272,
	 -- 生命值
	hp =  10869,
	 -- 法力值
	mp =  5607,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  492,
	 -- 毒素攻击
	poison =  492,
	 -- 生命恢复
	hpRecover =  109,
	 -- 法力恢复
	mpRecover =  43,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3066] = {
	 -- 键
	key =  3066,
	 -- 等级
	level =  66,
	 -- 升级经验
	exp =  13235,
	 -- 升级经验新
	expNew =  17422,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.4467986648149775,
	 -- 生命值
	hp =  11148,
	 -- 法力值
	mp =  5746,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  504,
	 -- 毒素攻击
	poison =  504,
	 -- 生命恢复
	hpRecover =  111,
	 -- 法力恢复
	mpRecover =  45,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3067] = {
	 -- 键
	key =  3067,
	 -- 等级
	level =  67,
	 -- 升级经验
	exp =  13490,
	 -- 升级经验新
	expNew =  17834,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.5130461351527216,
	 -- 生命值
	hp =  11431,
	 -- 法力值
	mp =  5888,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  517,
	 -- 毒素攻击
	poison =  517,
	 -- 生命恢复
	hpRecover =  114,
	 -- 法力恢复
	mpRecover =  46,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3068] = {
	 -- 键
	key =  3068,
	 -- 等级
	level =  68,
	 -- 升级经验
	exp =  13745,
	 -- 升级经验新
	expNew =  18246,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.580566881870357,
	 -- 生命值
	hp =  11716,
	 -- 法力值
	mp =  6032,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  530,
	 -- 毒素攻击
	poison =  530,
	 -- 生命恢复
	hpRecover =  117,
	 -- 法力恢复
	mpRecover =  47,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3069] = {
	 -- 键
	key =  3069,
	 -- 等级
	level =  69,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  18658,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.649385377339905,
	 -- 生命值
	hp =  12005,
	 -- 法力值
	mp =  6176,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  542,
	 -- 毒素攻击
	poison =  542,
	 -- 生命恢复
	hpRecover =  120,
	 -- 法力恢复
	mpRecover =  48,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3070] = {
	 -- 键
	key =  3070,
	 -- 等级
	level =  70,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  19070,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.7195265642923783,
	 -- 生命值
	hp =  12298,
	 -- 法力值
	mp =  6323,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  555,
	 -- 毒素攻击
	poison =  555,
	 -- 生命恢复
	hpRecover =  123,
	 -- 法力恢复
	mpRecover =  49,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3071] = {
	 -- 键
	key =  3071,
	 -- 等级
	level =  71,
	 -- 升级经验
	exp =  14700,
	 -- 升级经验新
	expNew =  20004,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.791015864858078,
	 -- 生命值
	hp =  12594,
	 -- 法力值
	mp =  6472,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  569,
	 -- 毒素攻击
	poison =  569,
	 -- 生命恢复
	hpRecover =  126,
	 -- 法力恢复
	mpRecover =  50,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3072] = {
	 -- 键
	key =  3072,
	 -- 等级
	level =  72,
	 -- 升级经验
	exp =  15400,
	 -- 升级经验新
	expNew =  20937,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.86387918978065,
	 -- 生命值
	hp =  12894,
	 -- 法力值
	mp =  6621,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  582,
	 -- 毒素攻击
	poison =  582,
	 -- 生命恢复
	hpRecover =  129,
	 -- 法力恢复
	mpRecover =  51,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3073] = {
	 -- 键
	key =  3073,
	 -- 等级
	level =  73,
	 -- 升级经验
	exp =  16100,
	 -- 升级经验新
	expNew =  21870,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  3.938142947808234,
	 -- 生命值
	hp =  13197,
	 -- 法力值
	mp =  6773,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  595,
	 -- 毒素攻击
	poison =  595,
	 -- 生命恢复
	hpRecover =  132,
	 -- 法力恢复
	mpRecover =  52,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3074] = {
	 -- 键
	key =  3074,
	 -- 等级
	level =  74,
	 -- 升级经验
	exp =  16800,
	 -- 升级经验新
	expNew =  22804,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.013834055265108,
	 -- 生命值
	hp =  13503,
	 -- 法力值
	mp =  6926,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  609,
	 -- 毒素攻击
	poison =  609,
	 -- 生命恢复
	hpRecover =  135,
	 -- 法力恢复
	mpRecover =  54,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3075] = {
	 -- 键
	key =  3075,
	 -- 等级
	level =  75,
	 -- 升级经验
	exp =  17500,
	 -- 升级经验新
	expNew =  23737,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.0909799458073035,
	 -- 生命值
	hp =  13813,
	 -- 法力值
	mp =  7081,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  624,
	 -- 毒素攻击
	poison =  624,
	 -- 生命恢复
	hpRecover =  138,
	 -- 法力恢复
	mpRecover =  55,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3076] = {
	 -- 键
	key =  3076,
	 -- 等级
	level =  76,
	 -- 升级经验
	exp =  18200,
	 -- 升级经验新
	expNew =  24670,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.16960858036572,
	 -- 生命值
	hp =  14127,
	 -- 法力值
	mp =  7237,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  637,
	 -- 毒素攻击
	poison =  637,
	 -- 生命恢复
	hpRecover =  141,
	 -- 法力恢复
	mpRecover =  56,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3077] = {
	 -- 键
	key =  3077,
	 -- 等级
	level =  77,
	 -- 升级经验
	exp =  18900,
	 -- 升级经验新
	expNew =  25604,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.249748457280349,
	 -- 生命值
	hp =  14444,
	 -- 法力值
	mp =  7396,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  651,
	 -- 毒素攻击
	poison =  651,
	 -- 生命恢复
	hpRecover =  144,
	 -- 法力恢复
	mpRecover =  57,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3078] = {
	 -- 键
	key =  3078,
	 -- 等级
	level =  78,
	 -- 升级经验
	exp =  19600,
	 -- 升级经验新
	expNew =  26537,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.331428622629278,
	 -- 生命值
	hp =  14764,
	 -- 法力值
	mp =  7556,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  666,
	 -- 毒素攻击
	poison =  666,
	 -- 生命恢复
	hpRecover =  148,
	 -- 法力恢复
	mpRecover =  59,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3079] = {
	 -- 键
	key =  3079,
	 -- 等级
	level =  79,
	 -- 升级经验
	exp =  23000,
	 -- 升级经验新
	expNew =  31070,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.414678680756213,
	 -- 生命值
	hp =  15088,
	 -- 法力值
	mp =  7718,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  680,
	 -- 毒素攻击
	poison =  680,
	 -- 生命恢复
	hpRecover =  151,
	 -- 法力恢复
	mpRecover =  60,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[3080] = {
	 -- 键
	key =  3080,
	 -- 等级
	level =  80,
	 -- 升级经验
	exp =  27400,
	 -- 升级经验新
	expNew =  36937,
	 -- 职业
	profession =  3,
	 -- 技能消耗系数
	mpRate =  4.499528805000347,
	 -- 生命值
	hp =  15415,
	 -- 法力值
	mp =  7880,
	 -- 物理攻击
	physics =  0,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  695,
	 -- 毒素攻击
	poison =  695,
	 -- 生命恢复
	hpRecover =  154,
	 -- 法力恢复
	mpRecover =  61,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0.02,
	 -- 连击
	combo =  0.04,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[4001] = {
	 -- 键
	key =  4001,
	 -- 等级
	level =  1,
	 -- 升级经验
	exp =  400,
	 -- 升级经验新
	expNew =  400,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1,
	 -- 生命值
	hp =  234,
	 -- 法力值
	mp =  147,
	 -- 物理攻击
	physics =  11,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  11,
	 -- 生命恢复
	hpRecover =  2,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4002] = {
	 -- 键
	key =  4002,
	 -- 等级
	level =  2,
	 -- 升级经验
	exp =  800,
	 -- 升级经验新
	expNew =  800,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.01922,
	 -- 生命值
	hp =  291,
	 -- 法力值
	mp =  179,
	 -- 物理攻击
	physics =  14,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  14,
	 -- 生命恢复
	hpRecover =  3,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4003] = {
	 -- 键
	key =  4003,
	 -- 等级
	level =  3,
	 -- 升级经验
	exp =  1200,
	 -- 升级经验新
	expNew =  1200,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.0388094084000001,
	 -- 生命值
	hp =  351,
	 -- 法力值
	mp =  213,
	 -- 物理攻击
	physics =  17,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  17,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4004] = {
	 -- 键
	key =  4004,
	 -- 等级
	level =  4,
	 -- 升级经验
	exp =  1300,
	 -- 升级经验新
	expNew =  1300,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.058775325229448,
	 -- 生命值
	hp =  415,
	 -- 法力值
	mp =  248,
	 -- 物理攻击
	physics =  20,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  20,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4005] = {
	 -- 键
	key =  4005,
	 -- 等级
	level =  5,
	 -- 升级经验
	exp =  1400,
	 -- 升级经验新
	expNew =  1400,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.079124986980358,
	 -- 生命值
	hp =  482,
	 -- 法力值
	mp =  286,
	 -- 物理攻击
	physics =  23,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  23,
	 -- 生命恢复
	hpRecover =  5,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4006] = {
	 -- 键
	key =  4006,
	 -- 等级
	level =  6,
	 -- 升级经验
	exp =  1600,
	 -- 升级经验新
	expNew =  1600,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.0998657692301206,
	 -- 生命值
	hp =  554,
	 -- 法力值
	mp =  325,
	 -- 物理攻击
	physics =  26,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  26,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4007] = {
	 -- 键
	key =  4007,
	 -- 等级
	level =  7,
	 -- 升级经验
	exp =  1700,
	 -- 升级经验新
	expNew =  1700,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.1210051893147235,
	 -- 生命值
	hp =  628,
	 -- 法力值
	mp =  366,
	 -- 物理攻击
	physics =  30,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  30,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4008] = {
	 -- 键
	key =  4008,
	 -- 等级
	level =  8,
	 -- 升级经验
	exp =  2000,
	 -- 升级经验新
	expNew =  2000,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.1425509090533525,
	 -- 生命值
	hp =  705,
	 -- 法力值
	mp =  408,
	 -- 物理攻击
	physics =  33,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  33,
	 -- 生命恢复
	hpRecover =  7,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4009] = {
	 -- 键
	key =  4009,
	 -- 等级
	level =  9,
	 -- 升级经验
	exp =  2100,
	 -- 升级经验新
	expNew =  2100,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.164510737525358,
	 -- 生命值
	hp =  787,
	 -- 法力值
	mp =  453,
	 -- 物理攻击
	physics =  38,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  38,
	 -- 生命恢复
	hpRecover =  8,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4010] = {
	 -- 键
	key =  4010,
	 -- 等级
	level =  10,
	 -- 升级经验
	exp =  2200,
	 -- 升级经验新
	expNew =  2200,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.1868926339005954,
	 -- 生命值
	hp =  871,
	 -- 法力值
	mp =  499,
	 -- 物理攻击
	physics =  42,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  42,
	 -- 生命恢复
	hpRecover =  9,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4011] = {
	 -- 键
	key =  4011,
	 -- 等级
	level =  11,
	 -- 升级经验
	exp =  2600,
	 -- 升级经验新
	expNew =  2600,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.209704710324165,
	 -- 生命值
	hp =  960,
	 -- 法力值
	mp =  546,
	 -- 物理攻击
	physics =  45,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  45,
	 -- 生命恢复
	hpRecover =  10,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4012] = {
	 -- 键
	key =  4012,
	 -- 等级
	level =  12,
	 -- 升级经验
	exp =  2760,
	 -- 升级经验新
	expNew =  2760,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.2329552348565953,
	 -- 生命值
	hp =  1052,
	 -- 法力值
	mp =  596,
	 -- 物理攻击
	physics =  50,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  50,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4013] = {
	 -- 键
	key =  4013,
	 -- 等级
	level =  13,
	 -- 升级经验
	exp =  2920,
	 -- 升级经验新
	expNew =  2920,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.256652634470539,
	 -- 生命值
	hp =  1146,
	 -- 法力值
	mp =  646,
	 -- 物理攻击
	physics =  54,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  54,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4014] = {
	 -- 键
	key =  4014,
	 -- 等级
	level =  14,
	 -- 升级经验
	exp =  3080,
	 -- 升级经验新
	expNew =  3080,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.280805498105063,
	 -- 生命值
	hp =  1245,
	 -- 法力值
	mp =  699,
	 -- 物理攻击
	physics =  59,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  59,
	 -- 生命恢复
	hpRecover =  12,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4015] = {
	 -- 键
	key =  4015,
	 -- 等级
	level =  15,
	 -- 升级经验
	exp =  3240,
	 -- 升级经验新
	expNew =  3240,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.3054225797786423,
	 -- 生命值
	hp =  1347,
	 -- 法力值
	mp =  753,
	 -- 物理攻击
	physics =  63,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  63,
	 -- 生命恢复
	hpRecover =  13,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4016] = {
	 -- 键
	key =  4016,
	 -- 等级
	level =  16,
	 -- 升级经验
	exp =  3400,
	 -- 升级经验新
	expNew =  3400,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.3305128017619878,
	 -- 生命值
	hp =  1453,
	 -- 法力值
	mp =  809,
	 -- 物理攻击
	physics =  68,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  68,
	 -- 生命恢复
	hpRecover =  15,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4017] = {
	 -- 键
	key =  4017,
	 -- 等级
	level =  17,
	 -- 升级经验
	exp =  3560,
	 -- 升级经验新
	expNew =  3560,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.3560852578118532,
	 -- 生命值
	hp =  1562,
	 -- 法力值
	mp =  867,
	 -- 物理攻击
	physics =  73,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  73,
	 -- 生命恢复
	hpRecover =  16,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4018] = {
	 -- 键
	key =  4018,
	 -- 等级
	level =  18,
	 -- 升级经验
	exp =  3720,
	 -- 升级经验新
	expNew =  3720,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.382149216466997,
	 -- 生命值
	hp =  1674,
	 -- 法力值
	mp =  926,
	 -- 物理攻击
	physics =  78,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  78,
	 -- 生命恢复
	hpRecover =  17,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4019] = {
	 -- 键
	key =  4019,
	 -- 等级
	level =  19,
	 -- 升级经验
	exp =  3880,
	 -- 升级经验新
	expNew =  3880,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.4087141244074928,
	 -- 生命值
	hp =  1790,
	 -- 法力值
	mp =  987,
	 -- 物理攻击
	physics =  84,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  84,
	 -- 生命恢复
	hpRecover =  18,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4020] = {
	 -- 键
	key =  4020,
	 -- 等级
	level =  20,
	 -- 升级经验
	exp =  4040,
	 -- 升级经验新
	expNew =  4040,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.4357896098786047,
	 -- 生命值
	hp =  1909,
	 -- 法力值
	mp =  1050,
	 -- 物理攻击
	physics =  89,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  89,
	 -- 生命恢复
	hpRecover =  19,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4021] = {
	 -- 键
	key =  4021,
	 -- 等级
	level =  21,
	 -- 升级经验
	exp =  4222,
	 -- 升级经验新
	expNew =  4222,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.4633854861804716,
	 -- 生命值
	hp =  2033,
	 -- 法力值
	mp =  1115,
	 -- 物理攻击
	physics =  95,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  95,
	 -- 生命恢复
	hpRecover =  20,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4022] = {
	 -- 键
	key =  4022,
	 -- 等级
	level =  22,
	 -- 升级经验
	exp =  4404,
	 -- 升级经验新
	expNew =  4404,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.4915117552248602,
	 -- 生命值
	hp =  2159,
	 -- 法力值
	mp =  1180,
	 -- 物理攻击
	physics =  100,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  100,
	 -- 生命恢复
	hpRecover =  22,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4023] = {
	 -- 键
	key =  4023,
	 -- 等级
	level =  23,
	 -- 升级经验
	exp =  4586,
	 -- 升级经验新
	expNew =  4586,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.520178611160282,
	 -- 生命值
	hp =  2288,
	 -- 法力值
	mp =  1248,
	 -- 物理攻击
	physics =  107,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  107,
	 -- 生命恢复
	hpRecover =  23,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4024] = {
	 -- 键
	key =  4024,
	 -- 等级
	level =  24,
	 -- 升级经验
	exp =  4768,
	 -- 升级经验新
	expNew =  4768,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.5493964440667827,
	 -- 生命值
	hp =  2422,
	 -- 法力值
	mp =  1317,
	 -- 物理攻击
	physics =  112,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  112,
	 -- 生命恢复
	hpRecover =  24,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4025] = {
	 -- 键
	key =  4025,
	 -- 等级
	level =  25,
	 -- 升级经验
	exp =  4950,
	 -- 升级经验新
	expNew =  4950,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.5791758437217462,
	 -- 生命值
	hp =  2558,
	 -- 法力值
	mp =  1388,
	 -- 物理攻击
	physics =  119,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  119,
	 -- 生命恢复
	hpRecover =  26,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4026] = {
	 -- 键
	key =  4026,
	 -- 等级
	level =  26,
	 -- 升级经验
	exp =  5132,
	 -- 升级经验新
	expNew =  5132,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.6095276034380783,
	 -- 生命值
	hp =  2699,
	 -- 法力值
	mp =  1461,
	 -- 物理攻击
	physics =  125,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  125,
	 -- 生命恢复
	hpRecover =  27,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4027] = {
	 -- 键
	key =  4027,
	 -- 等级
	level =  27,
	 -- 升级经验
	exp =  5314,
	 -- 升级经验新
	expNew =  5314,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.6404627239761582,
	 -- 生命值
	hp =  2842,
	 -- 法力值
	mp =  1535,
	 -- 物理攻击
	physics =  132,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  132,
	 -- 生命恢复
	hpRecover =  28,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4028] = {
	 -- 键
	key =  4028,
	 -- 等级
	level =  28,
	 -- 升级经验
	exp =  5496,
	 -- 升级经验新
	expNew =  5496,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.67199241753098,
	 -- 生命值
	hp =  2989,
	 -- 法力值
	mp =  1611,
	 -- 物理攻击
	physics =  138,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  138,
	 -- 生命恢复
	hpRecover =  30,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4029] = {
	 -- 键
	key =  4029,
	 -- 等级
	level =  29,
	 -- 升级经验
	exp =  5678,
	 -- 升级经验新
	expNew =  5678,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.7041281117959255,
	 -- 生命值
	hp =  3140,
	 -- 法力值
	mp =  1689,
	 -- 物理攻击
	physics =  144,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  144,
	 -- 生命恢复
	hpRecover =  31,
	 -- 法力恢复
	mpRecover =  13,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4030] = {
	 -- 键
	key =  4030,
	 -- 等级
	level =  30,
	 -- 升级经验
	exp =  5860,
	 -- 升级经验新
	expNew =  5860,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.7368814541046431,
	 -- 生命值
	hp =  3294,
	 -- 法力值
	mp =  1769,
	 -- 物理攻击
	physics =  152,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  152,
	 -- 生命恢复
	hpRecover =  33,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4031] = {
	 -- 键
	key =  4031,
	 -- 等级
	level =  31,
	 -- 升级经验
	exp =  7823,
	 -- 升级经验新
	expNew =  7578,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.7702643156525344,
	 -- 生命值
	hp =  3452,
	 -- 法力值
	mp =  1850,
	 -- 物理攻击
	physics =  159,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  159,
	 -- 生命恢复
	hpRecover =  35,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4032] = {
	 -- 键
	key =  4032,
	 -- 等级
	level =  32,
	 -- 升级经验
	exp =  7927,
	 -- 升级经验新
	expNew =  7908,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.804288795799376,
	 -- 生命值
	hp =  3613,
	 -- 法力值
	mp =  1933,
	 -- 物理攻击
	physics =  166,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  166,
	 -- 生命恢复
	hpRecover =  36,
	 -- 法力恢复
	mpRecover =  15,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4033] = {
	 -- 键
	key =  4033,
	 -- 等级
	level =  33,
	 -- 升级经验
	exp =  8031,
	 -- 升级经验新
	expNew =  8238,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.8389672264546402,
	 -- 生命值
	hp =  3777,
	 -- 法力值
	mp =  2017,
	 -- 物理攻击
	physics =  174,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  174,
	 -- 生命恢复
	hpRecover =  38,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4034] = {
	 -- 键
	key =  4034,
	 -- 等级
	level =  34,
	 -- 升级经验
	exp =  8135,
	 -- 升级经验新
	expNew =  8568,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.8743121765470985,
	 -- 生命值
	hp =  3945,
	 -- 法力值
	mp =  2104,
	 -- 物理攻击
	physics =  181,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  181,
	 -- 生命恢复
	hpRecover =  39,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4035] = {
	 -- 键
	key =  4035,
	 -- 等级
	level =  35,
	 -- 升级经验
	exp =  8239,
	 -- 升级经验新
	expNew =  8898,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.9103364565803338,
	 -- 生命值
	hp =  4116,
	 -- 法力值
	mp =  2192,
	 -- 物理攻击
	physics =  189,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  189,
	 -- 生命恢复
	hpRecover =  41,
	 -- 法力恢复
	mpRecover =  17,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4036] = {
	 -- 键
	key =  4036,
	 -- 等级
	level =  36,
	 -- 升级经验
	exp =  8343,
	 -- 升级经验新
	expNew =  9228,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.947053123275808,
	 -- 生命值
	hp =  4291,
	 -- 法力值
	mp =  2281,
	 -- 物理攻击
	physics =  196,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  196,
	 -- 生命恢复
	hpRecover =  43,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4037] = {
	 -- 键
	key =  4037,
	 -- 等级
	level =  37,
	 -- 升级经验
	exp =  8447,
	 -- 升级经验新
	expNew =  9558,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  1.984475484305169,
	 -- 生命值
	hp =  4470,
	 -- 法力值
	mp =  2372,
	 -- 物理攻击
	physics =  205,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  205,
	 -- 生命恢复
	hpRecover =  45,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4038] = {
	 -- 键
	key =  4038,
	 -- 等级
	level =  38,
	 -- 升级经验
	exp =  8551,
	 -- 升级经验新
	expNew =  9888,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.0226171031135145,
	 -- 生命值
	hp =  4651,
	 -- 法力值
	mp =  2464,
	 -- 物理攻击
	physics =  214,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  214,
	 -- 生命恢复
	hpRecover =  47,
	 -- 法力恢复
	mpRecover =  19,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4039] = {
	 -- 键
	key =  4039,
	 -- 等级
	level =  39,
	 -- 升级经验
	exp =  8655,
	 -- 升级经验新
	expNew =  10218,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.0614918038353562,
	 -- 生命值
	hp =  4836,
	 -- 法力值
	mp =  2559,
	 -- 物理攻击
	physics =  221,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  221,
	 -- 生命恢复
	hpRecover =  48,
	 -- 法力恢复
	mpRecover =  20,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4040] = {
	 -- 键
	key =  4040,
	 -- 等级
	level =  40,
	 -- 升级经验
	exp =  8759,
	 -- 升级经验新
	expNew =  10548,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.1011136763050717,
	 -- 生命值
	hp =  5025,
	 -- 法力值
	mp =  2656,
	 -- 物理攻击
	physics =  230,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  230,
	 -- 生命恢复
	hpRecover =  50,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4041] = {
	 -- 键
	key =  4041,
	 -- 等级
	level =  41,
	 -- 升级经验
	exp =  8863,
	 -- 升级经验新
	expNew =  10878,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.141497081163655,
	 -- 生命值
	hp =  5217,
	 -- 法力值
	mp =  2753,
	 -- 物理攻击
	physics =  239,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  239,
	 -- 生命恢复
	hpRecover =  52,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4042] = {
	 -- 键
	key =  4042,
	 -- 等级
	level =  42,
	 -- 升级经验
	exp =  8967,
	 -- 升级经验新
	expNew =  11208,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.1826566550636204,
	 -- 生命值
	hp =  5413,
	 -- 法力值
	mp =  2853,
	 -- 物理攻击
	physics =  248,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  248,
	 -- 生命恢复
	hpRecover =  54,
	 -- 法力恢复
	mpRecover =  22,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4043] = {
	 -- 键
	key =  4043,
	 -- 等级
	level =  43,
	 -- 升级经验
	exp =  9267,
	 -- 升级经验新
	expNew =  11583,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.2246073159739432,
	 -- 生命值
	hp =  5612,
	 -- 法力值
	mp =  2954,
	 -- 物理攻击
	physics =  257,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  257,
	 -- 生命恢复
	hpRecover =  56,
	 -- 法力恢复
	mpRecover =  23,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4044] = {
	 -- 键
	key =  4044,
	 -- 等级
	level =  44,
	 -- 升级经验
	exp =  9386,
	 -- 升级经验新
	expNew =  11732,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.2673642685869626,
	 -- 生命值
	hp =  5815,
	 -- 法力值
	mp =  3057,
	 -- 物理攻击
	physics =  266,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  266,
	 -- 生命恢复
	hpRecover =  58,
	 -- 法力恢复
	mpRecover =  24,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4045] = {
	 -- 键
	key =  4045,
	 -- 等级
	level =  45,
	 -- 升级经验
	exp =  9505,
	 -- 升级经验新
	expNew =  11881,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.310943009829204,
	 -- 生命值
	hp =  6020,
	 -- 法力值
	mp =  3162,
	 -- 物理攻击
	physics =  275,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  275,
	 -- 生命恢复
	hpRecover =  60,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4046] = {
	 -- 键
	key =  4046,
	 -- 等级
	level =  46,
	 -- 升级经验
	exp =  9624,
	 -- 升级经验新
	expNew =  12030,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.3553593344781216,
	 -- 生命值
	hp =  6230,
	 -- 法力值
	mp =  3268,
	 -- 物理攻击
	physics =  284,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  284,
	 -- 生命恢复
	hpRecover =  62,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4047] = {
	 -- 键
	key =  4047,
	 -- 等级
	level =  47,
	 -- 升级经验
	exp =  9743,
	 -- 升级经验新
	expNew =  12178,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.400629340886791,
	 -- 生命值
	hp =  6443,
	 -- 法力值
	mp =  3376,
	 -- 物理攻击
	physics =  293,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  293,
	 -- 生命恢复
	hpRecover =  64,
	 -- 法力恢复
	mpRecover =  26,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4048] = {
	 -- 键
	key =  4048,
	 -- 等级
	level =  48,
	 -- 升级经验
	exp =  9862,
	 -- 升级经验新
	expNew =  12327,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.4467694368186352,
	 -- 生命值
	hp =  6659,
	 -- 法力值
	mp =  3486,
	 -- 物理攻击
	physics =  304,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  304,
	 -- 生命恢复
	hpRecover =  67,
	 -- 法力恢复
	mpRecover =  27,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4049] = {
	 -- 键
	key =  4049,
	 -- 等级
	level =  49,
	 -- 升级经验
	exp =  9981,
	 -- 升级经验新
	expNew =  12476,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.4937963453942893,
	 -- 生命值
	hp =  6879,
	 -- 法力值
	mp =  3597,
	 -- 物理攻击
	physics =  313,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  313,
	 -- 生命恢复
	hpRecover =  69,
	 -- 法力恢复
	mpRecover =  28,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4050] = {
	 -- 键
	key =  4050,
	 -- 等级
	level =  50,
	 -- 升级经验
	exp =  10100,
	 -- 升级经验新
	expNew =  12625,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.5417271111527677,
	 -- 生命值
	hp =  7103,
	 -- 法力值
	mp =  3710,
	 -- 物理攻击
	physics =  323,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  323,
	 -- 生命恢复
	hpRecover =  71,
	 -- 法力恢复
	mpRecover =  29,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4051] = {
	 -- 键
	key =  4051,
	 -- 等级
	level =  51,
	 -- 升级经验
	exp =  10219,
	 -- 升级经验新
	expNew =  12773,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.590579106229124,
	 -- 生命值
	hp =  7330,
	 -- 法力值
	mp =  3825,
	 -- 物理攻击
	physics =  333,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  333,
	 -- 生命恢复
	hpRecover =  73,
	 -- 法力恢复
	mpRecover =  30,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4052] = {
	 -- 键
	key =  4052,
	 -- 等级
	level =  52,
	 -- 升级经验
	exp =  10338,
	 -- 升级经验新
	expNew =  12922,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.640370036650848,
	 -- 生命值
	hp =  7560,
	 -- 法力值
	mp =  3942,
	 -- 物理攻击
	physics =  344,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  344,
	 -- 生命恢复
	hpRecover =  76,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4053] = {
	 -- 键
	key =  4053,
	 -- 等级
	level =  53,
	 -- 升级经验
	exp =  10457,
	 -- 升级经验新
	expNew =  13071,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.691117948755277,
	 -- 生命值
	hp =  7794,
	 -- 法力值
	mp =  4060,
	 -- 物理攻击
	physics =  354,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  354,
	 -- 生命恢复
	hpRecover =  78,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4054] = {
	 -- 键
	key =  4054,
	 -- 等级
	level =  54,
	 -- 升级经验
	exp =  10576,
	 -- 升级经验新
	expNew =  13220,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.7428412357303538,
	 -- 生命值
	hp =  8031,
	 -- 法力值
	mp =  4179,
	 -- 物理攻击
	physics =  365,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  365,
	 -- 生命恢复
	hpRecover =  80,
	 -- 法力恢复
	mpRecover =  32,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4055] = {
	 -- 键
	key =  4055,
	 -- 等级
	level =  55,
	 -- 升级经验
	exp =  10695,
	 -- 升级经验新
	expNew =  13368,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.7955586442810914,
	 -- 生命值
	hp =  8271,
	 -- 法力值
	mp =  4301,
	 -- 物理攻击
	physics =  376,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  376,
	 -- 生命恢复
	hpRecover =  83,
	 -- 法力恢复
	mpRecover =  33,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4056] = {
	 -- 键
	key =  4056,
	 -- 等级
	level =  56,
	 -- 升级经验
	exp =  10814,
	 -- 升级经验新
	expNew =  13517,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.849289281424174,
	 -- 生命值
	hp =  8516,
	 -- 法力值
	mp =  4424,
	 -- 物理攻击
	physics =  387,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  387,
	 -- 生命恢复
	hpRecover =  85,
	 -- 法力恢复
	mpRecover =  34,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4057] = {
	 -- 键
	key =  4057,
	 -- 等级
	level =  57,
	 -- 升级经验
	exp =  10933,
	 -- 升级经验新
	expNew =  13666,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.904052621413147,
	 -- 生命值
	hp =  8764,
	 -- 法力值
	mp =  4548,
	 -- 物理攻击
	physics =  398,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  398,
	 -- 生命恢复
	hpRecover =  88,
	 -- 法力恢复
	mpRecover =  35,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4058] = {
	 -- 键
	key =  4058,
	 -- 等级
	level =  58,
	 -- 升级经验
	exp =  11195,
	 -- 升级经验新
	expNew =  14126,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  2.9598685127967075,
	 -- 生命值
	hp =  9014,
	 -- 法力值
	mp =  4675,
	 -- 物理攻击
	physics =  409,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  409,
	 -- 生命恢复
	hpRecover =  90,
	 -- 法力恢复
	mpRecover =  36,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4059] = {
	 -- 键
	key =  4059,
	 -- 等级
	level =  59,
	 -- 升级经验
	exp =  11450,
	 -- 升级经验新
	expNew =  14538,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.01675718561266,
	 -- 生命值
	hp =  9269,
	 -- 法力值
	mp =  4803,
	 -- 物理攻击
	physics =  421,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  421,
	 -- 生命恢复
	hpRecover =  93,
	 -- 法力恢复
	mpRecover =  37,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4060] = {
	 -- 键
	key =  4060,
	 -- 等级
	level =  60,
	 -- 升级经验
	exp =  11705,
	 -- 升级经验新
	expNew =  14950,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.074739258720135,
	 -- 生命值
	hp =  9527,
	 -- 法力值
	mp =  4933,
	 -- 物理攻击
	physics =  432,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  432,
	 -- 生命恢复
	hpRecover =  95,
	 -- 法力恢复
	mpRecover =  38,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4061] = {
	 -- 键
	key =  4061,
	 -- 等级
	level =  61,
	 -- 升级经验
	exp =  11960,
	 -- 升级经验新
	expNew =  15362,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.133835747272736,
	 -- 生命值
	hp =  9789,
	 -- 法力值
	mp =  5064,
	 -- 物理攻击
	physics =  443,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  443,
	 -- 生命恢复
	hpRecover =  98,
	 -- 法力恢复
	mpRecover =  39,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4062] = {
	 -- 键
	key =  4062,
	 -- 等级
	level =  62,
	 -- 升级经验
	exp =  12215,
	 -- 升级经验新
	expNew =  15774,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.194068070335318,
	 -- 生命值
	hp =  10054,
	 -- 法力值
	mp =  5198,
	 -- 物理攻击
	physics =  455,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  455,
	 -- 生命恢复
	hpRecover =  101,
	 -- 法力恢复
	mpRecover =  40,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4063] = {
	 -- 键
	key =  4063,
	 -- 等级
	level =  63,
	 -- 升级经验
	exp =  12470,
	 -- 升级经验新
	expNew =  16186,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.255458058647163,
	 -- 生命值
	hp =  10322,
	 -- 法力值
	mp =  5332,
	 -- 物理攻击
	physics =  468,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  468,
	 -- 生命恢复
	hpRecover =  103,
	 -- 法力恢复
	mpRecover =  41,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4064] = {
	 -- 键
	key =  4064,
	 -- 等级
	level =  64,
	 -- 升级经验
	exp =  12725,
	 -- 升级经验新
	expNew =  16598,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.318027962534362,
	 -- 生命值
	hp =  10594,
	 -- 法力值
	mp =  5469,
	 -- 物理攻击
	physics =  479,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  479,
	 -- 生命恢复
	hpRecover =  106,
	 -- 法力恢复
	mpRecover =  42,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4065] = {
	 -- 键
	key =  4065,
	 -- 等级
	level =  65,
	 -- 升级经验
	exp =  12980,
	 -- 升级经验新
	expNew =  17010,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.381800459974272,
	 -- 生命值
	hp =  10869,
	 -- 法力值
	mp =  5607,
	 -- 物理攻击
	physics =  492,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  492,
	 -- 生命恢复
	hpRecover =  109,
	 -- 法力恢复
	mpRecover =  43,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4066] = {
	 -- 键
	key =  4066,
	 -- 等级
	level =  66,
	 -- 升级经验
	exp =  13235,
	 -- 升级经验新
	expNew =  17422,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.4467986648149775,
	 -- 生命值
	hp =  11148,
	 -- 法力值
	mp =  5746,
	 -- 物理攻击
	physics =  504,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  504,
	 -- 生命恢复
	hpRecover =  111,
	 -- 法力恢复
	mpRecover =  45,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4067] = {
	 -- 键
	key =  4067,
	 -- 等级
	level =  67,
	 -- 升级经验
	exp =  13490,
	 -- 升级经验新
	expNew =  17834,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.5130461351527216,
	 -- 生命值
	hp =  11431,
	 -- 法力值
	mp =  5888,
	 -- 物理攻击
	physics =  517,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  517,
	 -- 生命恢复
	hpRecover =  114,
	 -- 法力恢复
	mpRecover =  46,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4068] = {
	 -- 键
	key =  4068,
	 -- 等级
	level =  68,
	 -- 升级经验
	exp =  13745,
	 -- 升级经验新
	expNew =  18246,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.580566881870357,
	 -- 生命值
	hp =  11716,
	 -- 法力值
	mp =  6032,
	 -- 物理攻击
	physics =  530,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  530,
	 -- 生命恢复
	hpRecover =  117,
	 -- 法力恢复
	mpRecover =  47,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4069] = {
	 -- 键
	key =  4069,
	 -- 等级
	level =  69,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  18658,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.649385377339905,
	 -- 生命值
	hp =  12005,
	 -- 法力值
	mp =  6176,
	 -- 物理攻击
	physics =  542,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  542,
	 -- 生命恢复
	hpRecover =  120,
	 -- 法力恢复
	mpRecover =  48,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4070] = {
	 -- 键
	key =  4070,
	 -- 等级
	level =  70,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  19070,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.7195265642923783,
	 -- 生命值
	hp =  12298,
	 -- 法力值
	mp =  6323,
	 -- 物理攻击
	physics =  555,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  555,
	 -- 生命恢复
	hpRecover =  123,
	 -- 法力恢复
	mpRecover =  49,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4071] = {
	 -- 键
	key =  4071,
	 -- 等级
	level =  71,
	 -- 升级经验
	exp =  14700,
	 -- 升级经验新
	expNew =  20004,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.791015864858078,
	 -- 生命值
	hp =  12594,
	 -- 法力值
	mp =  6472,
	 -- 物理攻击
	physics =  569,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  569,
	 -- 生命恢复
	hpRecover =  126,
	 -- 法力恢复
	mpRecover =  50,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4072] = {
	 -- 键
	key =  4072,
	 -- 等级
	level =  72,
	 -- 升级经验
	exp =  15400,
	 -- 升级经验新
	expNew =  20937,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.86387918978065,
	 -- 生命值
	hp =  12894,
	 -- 法力值
	mp =  6621,
	 -- 物理攻击
	physics =  582,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  582,
	 -- 生命恢复
	hpRecover =  129,
	 -- 法力恢复
	mpRecover =  51,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4073] = {
	 -- 键
	key =  4073,
	 -- 等级
	level =  73,
	 -- 升级经验
	exp =  16100,
	 -- 升级经验新
	expNew =  21870,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  3.938142947808234,
	 -- 生命值
	hp =  13197,
	 -- 法力值
	mp =  6773,
	 -- 物理攻击
	physics =  595,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  595,
	 -- 生命恢复
	hpRecover =  132,
	 -- 法力恢复
	mpRecover =  52,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4074] = {
	 -- 键
	key =  4074,
	 -- 等级
	level =  74,
	 -- 升级经验
	exp =  16800,
	 -- 升级经验新
	expNew =  22804,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.013834055265108,
	 -- 生命值
	hp =  13503,
	 -- 法力值
	mp =  6926,
	 -- 物理攻击
	physics =  609,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  609,
	 -- 生命恢复
	hpRecover =  135,
	 -- 法力恢复
	mpRecover =  54,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4075] = {
	 -- 键
	key =  4075,
	 -- 等级
	level =  75,
	 -- 升级经验
	exp =  17500,
	 -- 升级经验新
	expNew =  23737,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.0909799458073035,
	 -- 生命值
	hp =  13813,
	 -- 法力值
	mp =  7081,
	 -- 物理攻击
	physics =  624,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  624,
	 -- 生命恢复
	hpRecover =  138,
	 -- 法力恢复
	mpRecover =  55,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4076] = {
	 -- 键
	key =  4076,
	 -- 等级
	level =  76,
	 -- 升级经验
	exp =  18200,
	 -- 升级经验新
	expNew =  24670,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.16960858036572,
	 -- 生命值
	hp =  14127,
	 -- 法力值
	mp =  7237,
	 -- 物理攻击
	physics =  637,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  637,
	 -- 生命恢复
	hpRecover =  141,
	 -- 法力恢复
	mpRecover =  56,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4077] = {
	 -- 键
	key =  4077,
	 -- 等级
	level =  77,
	 -- 升级经验
	exp =  18900,
	 -- 升级经验新
	expNew =  25604,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.249748457280349,
	 -- 生命值
	hp =  14444,
	 -- 法力值
	mp =  7396,
	 -- 物理攻击
	physics =  651,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  651,
	 -- 生命恢复
	hpRecover =  144,
	 -- 法力恢复
	mpRecover =  57,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4078] = {
	 -- 键
	key =  4078,
	 -- 等级
	level =  78,
	 -- 升级经验
	exp =  19600,
	 -- 升级经验新
	expNew =  26537,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.331428622629278,
	 -- 生命值
	hp =  14764,
	 -- 法力值
	mp =  7556,
	 -- 物理攻击
	physics =  666,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  666,
	 -- 生命恢复
	hpRecover =  148,
	 -- 法力恢复
	mpRecover =  59,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4079] = {
	 -- 键
	key =  4079,
	 -- 等级
	level =  79,
	 -- 升级经验
	exp =  23000,
	 -- 升级经验新
	expNew =  31070,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.414678680756213,
	 -- 生命值
	hp =  15088,
	 -- 法力值
	mp =  7718,
	 -- 物理攻击
	physics =  680,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  680,
	 -- 生命恢复
	hpRecover =  151,
	 -- 法力恢复
	mpRecover =  60,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[4080] = {
	 -- 键
	key =  4080,
	 -- 等级
	level =  80,
	 -- 升级经验
	exp =  27400,
	 -- 升级经验新
	expNew =  36937,
	 -- 职业
	profession =  4,
	 -- 技能消耗系数
	mpRate =  4.499528805000347,
	 -- 生命值
	hp =  15415,
	 -- 法力值
	mp =  7880,
	 -- 物理攻击
	physics =  695,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  0,
	 -- 毒素攻击
	poison =  695,
	 -- 生命恢复
	hpRecover =  154,
	 -- 法力恢复
	mpRecover =  61,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0.04,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0,
	 -- 防御
	def =  0.02,
	 -- 韧性
	toughness =  0.04,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0
};

gHeroLevel[5001] = {
	 -- 键
	key =  5001,
	 -- 等级
	level =  1,
	 -- 升级经验
	exp =  400,
	 -- 升级经验新
	expNew =  400,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1,
	 -- 生命值
	hp =  234,
	 -- 法力值
	mp =  147,
	 -- 物理攻击
	physics =  11,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  11,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  2,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5002] = {
	 -- 键
	key =  5002,
	 -- 等级
	level =  2,
	 -- 升级经验
	exp =  800,
	 -- 升级经验新
	expNew =  800,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.01922,
	 -- 生命值
	hp =  291,
	 -- 法力值
	mp =  179,
	 -- 物理攻击
	physics =  14,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  14,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  3,
	 -- 法力恢复
	mpRecover =  1,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5003] = {
	 -- 键
	key =  5003,
	 -- 等级
	level =  3,
	 -- 升级经验
	exp =  1200,
	 -- 升级经验新
	expNew =  1200,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.0388094084000001,
	 -- 生命值
	hp =  351,
	 -- 法力值
	mp =  213,
	 -- 物理攻击
	physics =  17,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  17,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5004] = {
	 -- 键
	key =  5004,
	 -- 等级
	level =  4,
	 -- 升级经验
	exp =  1300,
	 -- 升级经验新
	expNew =  1300,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.058775325229448,
	 -- 生命值
	hp =  415,
	 -- 法力值
	mp =  248,
	 -- 物理攻击
	physics =  20,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  20,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  4,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5005] = {
	 -- 键
	key =  5005,
	 -- 等级
	level =  5,
	 -- 升级经验
	exp =  1400,
	 -- 升级经验新
	expNew =  1400,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.079124986980358,
	 -- 生命值
	hp =  482,
	 -- 法力值
	mp =  286,
	 -- 物理攻击
	physics =  23,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  23,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  5,
	 -- 法力恢复
	mpRecover =  2,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5006] = {
	 -- 键
	key =  5006,
	 -- 等级
	level =  6,
	 -- 升级经验
	exp =  1600,
	 -- 升级经验新
	expNew =  1600,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.0998657692301206,
	 -- 生命值
	hp =  554,
	 -- 法力值
	mp =  325,
	 -- 物理攻击
	physics =  26,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  26,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5007] = {
	 -- 键
	key =  5007,
	 -- 等级
	level =  7,
	 -- 升级经验
	exp =  1700,
	 -- 升级经验新
	expNew =  1700,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.1210051893147235,
	 -- 生命值
	hp =  628,
	 -- 法力值
	mp =  366,
	 -- 物理攻击
	physics =  30,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  30,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  6,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5008] = {
	 -- 键
	key =  5008,
	 -- 等级
	level =  8,
	 -- 升级经验
	exp =  2000,
	 -- 升级经验新
	expNew =  2000,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.1425509090533525,
	 -- 生命值
	hp =  705,
	 -- 法力值
	mp =  408,
	 -- 物理攻击
	physics =  33,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  33,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  7,
	 -- 法力恢复
	mpRecover =  3,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5009] = {
	 -- 键
	key =  5009,
	 -- 等级
	level =  9,
	 -- 升级经验
	exp =  2100,
	 -- 升级经验新
	expNew =  2100,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.164510737525358,
	 -- 生命值
	hp =  787,
	 -- 法力值
	mp =  453,
	 -- 物理攻击
	physics =  38,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  38,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  8,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5010] = {
	 -- 键
	key =  5010,
	 -- 等级
	level =  10,
	 -- 升级经验
	exp =  2200,
	 -- 升级经验新
	expNew =  2200,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.1868926339005954,
	 -- 生命值
	hp =  871,
	 -- 法力值
	mp =  499,
	 -- 物理攻击
	physics =  42,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  42,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  9,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5011] = {
	 -- 键
	key =  5011,
	 -- 等级
	level =  11,
	 -- 升级经验
	exp =  2600,
	 -- 升级经验新
	expNew =  2600,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.209704710324165,
	 -- 生命值
	hp =  960,
	 -- 法力值
	mp =  546,
	 -- 物理攻击
	physics =  45,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  45,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  10,
	 -- 法力恢复
	mpRecover =  4,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5012] = {
	 -- 键
	key =  5012,
	 -- 等级
	level =  12,
	 -- 升级经验
	exp =  2760,
	 -- 升级经验新
	expNew =  2760,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.2329552348565953,
	 -- 生命值
	hp =  1052,
	 -- 法力值
	mp =  596,
	 -- 物理攻击
	physics =  50,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  50,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5013] = {
	 -- 键
	key =  5013,
	 -- 等级
	level =  13,
	 -- 升级经验
	exp =  2920,
	 -- 升级经验新
	expNew =  2920,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.256652634470539,
	 -- 生命值
	hp =  1146,
	 -- 法力值
	mp =  646,
	 -- 物理攻击
	physics =  54,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  54,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  11,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5014] = {
	 -- 键
	key =  5014,
	 -- 等级
	level =  14,
	 -- 升级经验
	exp =  3080,
	 -- 升级经验新
	expNew =  3080,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.280805498105063,
	 -- 生命值
	hp =  1245,
	 -- 法力值
	mp =  699,
	 -- 物理攻击
	physics =  59,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  59,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  12,
	 -- 法力恢复
	mpRecover =  5,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5015] = {
	 -- 键
	key =  5015,
	 -- 等级
	level =  15,
	 -- 升级经验
	exp =  3240,
	 -- 升级经验新
	expNew =  3240,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.3054225797786423,
	 -- 生命值
	hp =  1347,
	 -- 法力值
	mp =  753,
	 -- 物理攻击
	physics =  63,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  63,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  13,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5016] = {
	 -- 键
	key =  5016,
	 -- 等级
	level =  16,
	 -- 升级经验
	exp =  3400,
	 -- 升级经验新
	expNew =  3400,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.3305128017619878,
	 -- 生命值
	hp =  1453,
	 -- 法力值
	mp =  809,
	 -- 物理攻击
	physics =  68,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  68,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  15,
	 -- 法力恢复
	mpRecover =  6,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5017] = {
	 -- 键
	key =  5017,
	 -- 等级
	level =  17,
	 -- 升级经验
	exp =  3560,
	 -- 升级经验新
	expNew =  3560,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.3560852578118532,
	 -- 生命值
	hp =  1562,
	 -- 法力值
	mp =  867,
	 -- 物理攻击
	physics =  73,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  73,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  16,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5018] = {
	 -- 键
	key =  5018,
	 -- 等级
	level =  18,
	 -- 升级经验
	exp =  3720,
	 -- 升级经验新
	expNew =  3720,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.382149216466997,
	 -- 生命值
	hp =  1674,
	 -- 法力值
	mp =  926,
	 -- 物理攻击
	physics =  78,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  78,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  17,
	 -- 法力恢复
	mpRecover =  7,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5019] = {
	 -- 键
	key =  5019,
	 -- 等级
	level =  19,
	 -- 升级经验
	exp =  3880,
	 -- 升级经验新
	expNew =  3880,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.4087141244074928,
	 -- 生命值
	hp =  1790,
	 -- 法力值
	mp =  987,
	 -- 物理攻击
	physics =  84,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  84,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  18,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5020] = {
	 -- 键
	key =  5020,
	 -- 等级
	level =  20,
	 -- 升级经验
	exp =  4040,
	 -- 升级经验新
	expNew =  4040,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.4357896098786047,
	 -- 生命值
	hp =  1909,
	 -- 法力值
	mp =  1050,
	 -- 物理攻击
	physics =  89,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  89,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  19,
	 -- 法力恢复
	mpRecover =  8,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5021] = {
	 -- 键
	key =  5021,
	 -- 等级
	level =  21,
	 -- 升级经验
	exp =  4222,
	 -- 升级经验新
	expNew =  4222,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.4633854861804716,
	 -- 生命值
	hp =  2033,
	 -- 法力值
	mp =  1115,
	 -- 物理攻击
	physics =  95,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  95,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  20,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5022] = {
	 -- 键
	key =  5022,
	 -- 等级
	level =  22,
	 -- 升级经验
	exp =  4404,
	 -- 升级经验新
	expNew =  4404,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.4915117552248602,
	 -- 生命值
	hp =  2159,
	 -- 法力值
	mp =  1180,
	 -- 物理攻击
	physics =  100,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  100,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  22,
	 -- 法力恢复
	mpRecover =  9,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5023] = {
	 -- 键
	key =  5023,
	 -- 等级
	level =  23,
	 -- 升级经验
	exp =  4586,
	 -- 升级经验新
	expNew =  4586,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.520178611160282,
	 -- 生命值
	hp =  2288,
	 -- 法力值
	mp =  1248,
	 -- 物理攻击
	physics =  107,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  107,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  23,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5024] = {
	 -- 键
	key =  5024,
	 -- 等级
	level =  24,
	 -- 升级经验
	exp =  4768,
	 -- 升级经验新
	expNew =  4768,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.5493964440667827,
	 -- 生命值
	hp =  2422,
	 -- 法力值
	mp =  1317,
	 -- 物理攻击
	physics =  112,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  112,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  24,
	 -- 法力恢复
	mpRecover =  10,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5025] = {
	 -- 键
	key =  5025,
	 -- 等级
	level =  25,
	 -- 升级经验
	exp =  4950,
	 -- 升级经验新
	expNew =  4950,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.5791758437217462,
	 -- 生命值
	hp =  2558,
	 -- 法力值
	mp =  1388,
	 -- 物理攻击
	physics =  119,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  119,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  26,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5026] = {
	 -- 键
	key =  5026,
	 -- 等级
	level =  26,
	 -- 升级经验
	exp =  5132,
	 -- 升级经验新
	expNew =  5132,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.6095276034380783,
	 -- 生命值
	hp =  2699,
	 -- 法力值
	mp =  1461,
	 -- 物理攻击
	physics =  125,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  125,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  27,
	 -- 法力恢复
	mpRecover =  11,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5027] = {
	 -- 键
	key =  5027,
	 -- 等级
	level =  27,
	 -- 升级经验
	exp =  5314,
	 -- 升级经验新
	expNew =  5314,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.6404627239761582,
	 -- 生命值
	hp =  2842,
	 -- 法力值
	mp =  1535,
	 -- 物理攻击
	physics =  132,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  132,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  28,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5028] = {
	 -- 键
	key =  5028,
	 -- 等级
	level =  28,
	 -- 升级经验
	exp =  5496,
	 -- 升级经验新
	expNew =  5496,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.67199241753098,
	 -- 生命值
	hp =  2989,
	 -- 法力值
	mp =  1611,
	 -- 物理攻击
	physics =  138,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  138,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  30,
	 -- 法力恢复
	mpRecover =  12,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5029] = {
	 -- 键
	key =  5029,
	 -- 等级
	level =  29,
	 -- 升级经验
	exp =  5678,
	 -- 升级经验新
	expNew =  5678,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.7041281117959255,
	 -- 生命值
	hp =  3140,
	 -- 法力值
	mp =  1689,
	 -- 物理攻击
	physics =  144,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  144,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  31,
	 -- 法力恢复
	mpRecover =  13,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5030] = {
	 -- 键
	key =  5030,
	 -- 等级
	level =  30,
	 -- 升级经验
	exp =  5860,
	 -- 升级经验新
	expNew =  5860,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.7368814541046431,
	 -- 生命值
	hp =  3294,
	 -- 法力值
	mp =  1769,
	 -- 物理攻击
	physics =  152,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  152,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  33,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5031] = {
	 -- 键
	key =  5031,
	 -- 等级
	level =  31,
	 -- 升级经验
	exp =  7823,
	 -- 升级经验新
	expNew =  7578,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.7702643156525344,
	 -- 生命值
	hp =  3452,
	 -- 法力值
	mp =  1850,
	 -- 物理攻击
	physics =  159,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  159,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  35,
	 -- 法力恢复
	mpRecover =  14,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5032] = {
	 -- 键
	key =  5032,
	 -- 等级
	level =  32,
	 -- 升级经验
	exp =  7927,
	 -- 升级经验新
	expNew =  7908,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.804288795799376,
	 -- 生命值
	hp =  3613,
	 -- 法力值
	mp =  1933,
	 -- 物理攻击
	physics =  166,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  166,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  36,
	 -- 法力恢复
	mpRecover =  15,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5033] = {
	 -- 键
	key =  5033,
	 -- 等级
	level =  33,
	 -- 升级经验
	exp =  8031,
	 -- 升级经验新
	expNew =  8238,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.8389672264546402,
	 -- 生命值
	hp =  3777,
	 -- 法力值
	mp =  2017,
	 -- 物理攻击
	physics =  174,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  174,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  38,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5034] = {
	 -- 键
	key =  5034,
	 -- 等级
	level =  34,
	 -- 升级经验
	exp =  8135,
	 -- 升级经验新
	expNew =  8568,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.8743121765470985,
	 -- 生命值
	hp =  3945,
	 -- 法力值
	mp =  2104,
	 -- 物理攻击
	physics =  181,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  181,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  39,
	 -- 法力恢复
	mpRecover =  16,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5035] = {
	 -- 键
	key =  5035,
	 -- 等级
	level =  35,
	 -- 升级经验
	exp =  8239,
	 -- 升级经验新
	expNew =  8898,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.9103364565803338,
	 -- 生命值
	hp =  4116,
	 -- 法力值
	mp =  2192,
	 -- 物理攻击
	physics =  189,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  189,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  41,
	 -- 法力恢复
	mpRecover =  17,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5036] = {
	 -- 键
	key =  5036,
	 -- 等级
	level =  36,
	 -- 升级经验
	exp =  8343,
	 -- 升级经验新
	expNew =  9228,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.947053123275808,
	 -- 生命值
	hp =  4291,
	 -- 法力值
	mp =  2281,
	 -- 物理攻击
	physics =  196,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  196,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  43,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5037] = {
	 -- 键
	key =  5037,
	 -- 等级
	level =  37,
	 -- 升级经验
	exp =  8447,
	 -- 升级经验新
	expNew =  9558,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  1.984475484305169,
	 -- 生命值
	hp =  4470,
	 -- 法力值
	mp =  2372,
	 -- 物理攻击
	physics =  205,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  205,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  45,
	 -- 法力恢复
	mpRecover =  18,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5038] = {
	 -- 键
	key =  5038,
	 -- 等级
	level =  38,
	 -- 升级经验
	exp =  8551,
	 -- 升级经验新
	expNew =  9888,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.0226171031135145,
	 -- 生命值
	hp =  4651,
	 -- 法力值
	mp =  2464,
	 -- 物理攻击
	physics =  214,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  214,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  47,
	 -- 法力恢复
	mpRecover =  19,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5039] = {
	 -- 键
	key =  5039,
	 -- 等级
	level =  39,
	 -- 升级经验
	exp =  8655,
	 -- 升级经验新
	expNew =  10218,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.0614918038353562,
	 -- 生命值
	hp =  4836,
	 -- 法力值
	mp =  2559,
	 -- 物理攻击
	physics =  221,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  221,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  48,
	 -- 法力恢复
	mpRecover =  20,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5040] = {
	 -- 键
	key =  5040,
	 -- 等级
	level =  40,
	 -- 升级经验
	exp =  8759,
	 -- 升级经验新
	expNew =  10548,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.1011136763050717,
	 -- 生命值
	hp =  5025,
	 -- 法力值
	mp =  2656,
	 -- 物理攻击
	physics =  230,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  230,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  50,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5041] = {
	 -- 键
	key =  5041,
	 -- 等级
	level =  41,
	 -- 升级经验
	exp =  8863,
	 -- 升级经验新
	expNew =  10878,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.141497081163655,
	 -- 生命值
	hp =  5217,
	 -- 法力值
	mp =  2753,
	 -- 物理攻击
	physics =  239,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  239,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  52,
	 -- 法力恢复
	mpRecover =  21,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5042] = {
	 -- 键
	key =  5042,
	 -- 等级
	level =  42,
	 -- 升级经验
	exp =  8967,
	 -- 升级经验新
	expNew =  11208,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.1826566550636204,
	 -- 生命值
	hp =  5413,
	 -- 法力值
	mp =  2853,
	 -- 物理攻击
	physics =  248,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  248,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  54,
	 -- 法力恢复
	mpRecover =  22,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5043] = {
	 -- 键
	key =  5043,
	 -- 等级
	level =  43,
	 -- 升级经验
	exp =  9267,
	 -- 升级经验新
	expNew =  11583,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.2246073159739432,
	 -- 生命值
	hp =  5612,
	 -- 法力值
	mp =  2954,
	 -- 物理攻击
	physics =  257,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  257,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  56,
	 -- 法力恢复
	mpRecover =  23,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5044] = {
	 -- 键
	key =  5044,
	 -- 等级
	level =  44,
	 -- 升级经验
	exp =  9386,
	 -- 升级经验新
	expNew =  11732,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.2673642685869626,
	 -- 生命值
	hp =  5815,
	 -- 法力值
	mp =  3057,
	 -- 物理攻击
	physics =  266,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  266,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  58,
	 -- 法力恢复
	mpRecover =  24,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5045] = {
	 -- 键
	key =  5045,
	 -- 等级
	level =  45,
	 -- 升级经验
	exp =  9505,
	 -- 升级经验新
	expNew =  11881,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.310943009829204,
	 -- 生命值
	hp =  6020,
	 -- 法力值
	mp =  3162,
	 -- 物理攻击
	physics =  275,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  275,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  60,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5046] = {
	 -- 键
	key =  5046,
	 -- 等级
	level =  46,
	 -- 升级经验
	exp =  9624,
	 -- 升级经验新
	expNew =  12030,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.3553593344781216,
	 -- 生命值
	hp =  6230,
	 -- 法力值
	mp =  3268,
	 -- 物理攻击
	physics =  284,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  284,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  62,
	 -- 法力恢复
	mpRecover =  25,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5047] = {
	 -- 键
	key =  5047,
	 -- 等级
	level =  47,
	 -- 升级经验
	exp =  9743,
	 -- 升级经验新
	expNew =  12178,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.400629340886791,
	 -- 生命值
	hp =  6443,
	 -- 法力值
	mp =  3376,
	 -- 物理攻击
	physics =  293,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  293,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  64,
	 -- 法力恢复
	mpRecover =  26,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5048] = {
	 -- 键
	key =  5048,
	 -- 等级
	level =  48,
	 -- 升级经验
	exp =  9862,
	 -- 升级经验新
	expNew =  12327,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.4467694368186352,
	 -- 生命值
	hp =  6659,
	 -- 法力值
	mp =  3486,
	 -- 物理攻击
	physics =  304,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  304,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  67,
	 -- 法力恢复
	mpRecover =  27,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5049] = {
	 -- 键
	key =  5049,
	 -- 等级
	level =  49,
	 -- 升级经验
	exp =  9981,
	 -- 升级经验新
	expNew =  12476,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.4937963453942893,
	 -- 生命值
	hp =  6879,
	 -- 法力值
	mp =  3597,
	 -- 物理攻击
	physics =  313,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  313,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  69,
	 -- 法力恢复
	mpRecover =  28,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5050] = {
	 -- 键
	key =  5050,
	 -- 等级
	level =  50,
	 -- 升级经验
	exp =  10100,
	 -- 升级经验新
	expNew =  12625,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.5417271111527677,
	 -- 生命值
	hp =  7103,
	 -- 法力值
	mp =  3710,
	 -- 物理攻击
	physics =  323,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  323,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  71,
	 -- 法力恢复
	mpRecover =  29,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5051] = {
	 -- 键
	key =  5051,
	 -- 等级
	level =  51,
	 -- 升级经验
	exp =  10219,
	 -- 升级经验新
	expNew =  12773,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.590579106229124,
	 -- 生命值
	hp =  7330,
	 -- 法力值
	mp =  3825,
	 -- 物理攻击
	physics =  333,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  333,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  73,
	 -- 法力恢复
	mpRecover =  30,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5052] = {
	 -- 键
	key =  5052,
	 -- 等级
	level =  52,
	 -- 升级经验
	exp =  10338,
	 -- 升级经验新
	expNew =  12922,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.640370036650848,
	 -- 生命值
	hp =  7560,
	 -- 法力值
	mp =  3942,
	 -- 物理攻击
	physics =  344,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  344,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  76,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5053] = {
	 -- 键
	key =  5053,
	 -- 等级
	level =  53,
	 -- 升级经验
	exp =  10457,
	 -- 升级经验新
	expNew =  13071,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.691117948755277,
	 -- 生命值
	hp =  7794,
	 -- 法力值
	mp =  4060,
	 -- 物理攻击
	physics =  354,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  354,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  78,
	 -- 法力恢复
	mpRecover =  31,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5054] = {
	 -- 键
	key =  5054,
	 -- 等级
	level =  54,
	 -- 升级经验
	exp =  10576,
	 -- 升级经验新
	expNew =  13220,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.7428412357303538,
	 -- 生命值
	hp =  8031,
	 -- 法力值
	mp =  4179,
	 -- 物理攻击
	physics =  365,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  365,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  80,
	 -- 法力恢复
	mpRecover =  32,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5055] = {
	 -- 键
	key =  5055,
	 -- 等级
	level =  55,
	 -- 升级经验
	exp =  10695,
	 -- 升级经验新
	expNew =  13368,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.7955586442810914,
	 -- 生命值
	hp =  8271,
	 -- 法力值
	mp =  4301,
	 -- 物理攻击
	physics =  376,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  376,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  83,
	 -- 法力恢复
	mpRecover =  33,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5056] = {
	 -- 键
	key =  5056,
	 -- 等级
	level =  56,
	 -- 升级经验
	exp =  10814,
	 -- 升级经验新
	expNew =  13517,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.849289281424174,
	 -- 生命值
	hp =  8516,
	 -- 法力值
	mp =  4424,
	 -- 物理攻击
	physics =  387,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  387,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  85,
	 -- 法力恢复
	mpRecover =  34,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5057] = {
	 -- 键
	key =  5057,
	 -- 等级
	level =  57,
	 -- 升级经验
	exp =  10933,
	 -- 升级经验新
	expNew =  13666,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.904052621413147,
	 -- 生命值
	hp =  8764,
	 -- 法力值
	mp =  4548,
	 -- 物理攻击
	physics =  398,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  398,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  88,
	 -- 法力恢复
	mpRecover =  35,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5058] = {
	 -- 键
	key =  5058,
	 -- 等级
	level =  58,
	 -- 升级经验
	exp =  11195,
	 -- 升级经验新
	expNew =  14126,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  2.9598685127967075,
	 -- 生命值
	hp =  9014,
	 -- 法力值
	mp =  4675,
	 -- 物理攻击
	physics =  409,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  409,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  90,
	 -- 法力恢复
	mpRecover =  36,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5059] = {
	 -- 键
	key =  5059,
	 -- 等级
	level =  59,
	 -- 升级经验
	exp =  11450,
	 -- 升级经验新
	expNew =  14538,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.01675718561266,
	 -- 生命值
	hp =  9269,
	 -- 法力值
	mp =  4803,
	 -- 物理攻击
	physics =  421,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  421,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  93,
	 -- 法力恢复
	mpRecover =  37,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5060] = {
	 -- 键
	key =  5060,
	 -- 等级
	level =  60,
	 -- 升级经验
	exp =  11705,
	 -- 升级经验新
	expNew =  14950,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.074739258720135,
	 -- 生命值
	hp =  9527,
	 -- 法力值
	mp =  4933,
	 -- 物理攻击
	physics =  432,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  432,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  95,
	 -- 法力恢复
	mpRecover =  38,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5061] = {
	 -- 键
	key =  5061,
	 -- 等级
	level =  61,
	 -- 升级经验
	exp =  11960,
	 -- 升级经验新
	expNew =  15362,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.133835747272736,
	 -- 生命值
	hp =  9789,
	 -- 法力值
	mp =  5064,
	 -- 物理攻击
	physics =  443,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  443,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  98,
	 -- 法力恢复
	mpRecover =  39,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5062] = {
	 -- 键
	key =  5062,
	 -- 等级
	level =  62,
	 -- 升级经验
	exp =  12215,
	 -- 升级经验新
	expNew =  15774,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.194068070335318,
	 -- 生命值
	hp =  10054,
	 -- 法力值
	mp =  5198,
	 -- 物理攻击
	physics =  455,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  455,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  101,
	 -- 法力恢复
	mpRecover =  40,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5063] = {
	 -- 键
	key =  5063,
	 -- 等级
	level =  63,
	 -- 升级经验
	exp =  12470,
	 -- 升级经验新
	expNew =  16186,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.255458058647163,
	 -- 生命值
	hp =  10322,
	 -- 法力值
	mp =  5332,
	 -- 物理攻击
	physics =  468,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  468,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  103,
	 -- 法力恢复
	mpRecover =  41,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5064] = {
	 -- 键
	key =  5064,
	 -- 等级
	level =  64,
	 -- 升级经验
	exp =  12725,
	 -- 升级经验新
	expNew =  16598,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.318027962534362,
	 -- 生命值
	hp =  10594,
	 -- 法力值
	mp =  5469,
	 -- 物理攻击
	physics =  479,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  479,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  106,
	 -- 法力恢复
	mpRecover =  42,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5065] = {
	 -- 键
	key =  5065,
	 -- 等级
	level =  65,
	 -- 升级经验
	exp =  12980,
	 -- 升级经验新
	expNew =  17010,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.381800459974272,
	 -- 生命值
	hp =  10869,
	 -- 法力值
	mp =  5607,
	 -- 物理攻击
	physics =  492,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  492,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  109,
	 -- 法力恢复
	mpRecover =  43,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5066] = {
	 -- 键
	key =  5066,
	 -- 等级
	level =  66,
	 -- 升级经验
	exp =  13235,
	 -- 升级经验新
	expNew =  17422,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.4467986648149775,
	 -- 生命值
	hp =  11148,
	 -- 法力值
	mp =  5746,
	 -- 物理攻击
	physics =  504,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  504,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  111,
	 -- 法力恢复
	mpRecover =  45,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5067] = {
	 -- 键
	key =  5067,
	 -- 等级
	level =  67,
	 -- 升级经验
	exp =  13490,
	 -- 升级经验新
	expNew =  17834,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.5130461351527216,
	 -- 生命值
	hp =  11431,
	 -- 法力值
	mp =  5888,
	 -- 物理攻击
	physics =  517,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  517,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  114,
	 -- 法力恢复
	mpRecover =  46,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5068] = {
	 -- 键
	key =  5068,
	 -- 等级
	level =  68,
	 -- 升级经验
	exp =  13745,
	 -- 升级经验新
	expNew =  18246,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.580566881870357,
	 -- 生命值
	hp =  11716,
	 -- 法力值
	mp =  6032,
	 -- 物理攻击
	physics =  530,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  530,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  117,
	 -- 法力恢复
	mpRecover =  47,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5069] = {
	 -- 键
	key =  5069,
	 -- 等级
	level =  69,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  18658,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.649385377339905,
	 -- 生命值
	hp =  12005,
	 -- 法力值
	mp =  6176,
	 -- 物理攻击
	physics =  542,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  542,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  120,
	 -- 法力恢复
	mpRecover =  48,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5070] = {
	 -- 键
	key =  5070,
	 -- 等级
	level =  70,
	 -- 升级经验
	exp =  14000,
	 -- 升级经验新
	expNew =  19070,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.7195265642923783,
	 -- 生命值
	hp =  12298,
	 -- 法力值
	mp =  6323,
	 -- 物理攻击
	physics =  555,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  555,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  123,
	 -- 法力恢复
	mpRecover =  49,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5071] = {
	 -- 键
	key =  5071,
	 -- 等级
	level =  71,
	 -- 升级经验
	exp =  14700,
	 -- 升级经验新
	expNew =  20004,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.791015864858078,
	 -- 生命值
	hp =  12594,
	 -- 法力值
	mp =  6472,
	 -- 物理攻击
	physics =  569,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  569,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  126,
	 -- 法力恢复
	mpRecover =  50,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5072] = {
	 -- 键
	key =  5072,
	 -- 等级
	level =  72,
	 -- 升级经验
	exp =  15400,
	 -- 升级经验新
	expNew =  20937,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.86387918978065,
	 -- 生命值
	hp =  12894,
	 -- 法力值
	mp =  6621,
	 -- 物理攻击
	physics =  582,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  582,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  129,
	 -- 法力恢复
	mpRecover =  51,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5073] = {
	 -- 键
	key =  5073,
	 -- 等级
	level =  73,
	 -- 升级经验
	exp =  16100,
	 -- 升级经验新
	expNew =  21870,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  3.938142947808234,
	 -- 生命值
	hp =  13197,
	 -- 法力值
	mp =  6773,
	 -- 物理攻击
	physics =  595,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  595,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  132,
	 -- 法力恢复
	mpRecover =  52,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5074] = {
	 -- 键
	key =  5074,
	 -- 等级
	level =  74,
	 -- 升级经验
	exp =  16800,
	 -- 升级经验新
	expNew =  22804,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.013834055265108,
	 -- 生命值
	hp =  13503,
	 -- 法力值
	mp =  6926,
	 -- 物理攻击
	physics =  609,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  609,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  135,
	 -- 法力恢复
	mpRecover =  54,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5075] = {
	 -- 键
	key =  5075,
	 -- 等级
	level =  75,
	 -- 升级经验
	exp =  17500,
	 -- 升级经验新
	expNew =  23737,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.0909799458073035,
	 -- 生命值
	hp =  13813,
	 -- 法力值
	mp =  7081,
	 -- 物理攻击
	physics =  624,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  624,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  138,
	 -- 法力恢复
	mpRecover =  55,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5076] = {
	 -- 键
	key =  5076,
	 -- 等级
	level =  76,
	 -- 升级经验
	exp =  18200,
	 -- 升级经验新
	expNew =  24670,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.16960858036572,
	 -- 生命值
	hp =  14127,
	 -- 法力值
	mp =  7237,
	 -- 物理攻击
	physics =  637,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  637,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  141,
	 -- 法力恢复
	mpRecover =  56,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5077] = {
	 -- 键
	key =  5077,
	 -- 等级
	level =  77,
	 -- 升级经验
	exp =  18900,
	 -- 升级经验新
	expNew =  25604,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.249748457280349,
	 -- 生命值
	hp =  14444,
	 -- 法力值
	mp =  7396,
	 -- 物理攻击
	physics =  651,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  651,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  144,
	 -- 法力恢复
	mpRecover =  57,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5078] = {
	 -- 键
	key =  5078,
	 -- 等级
	level =  78,
	 -- 升级经验
	exp =  19600,
	 -- 升级经验新
	expNew =  26537,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.331428622629278,
	 -- 生命值
	hp =  14764,
	 -- 法力值
	mp =  7556,
	 -- 物理攻击
	physics =  666,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  666,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  148,
	 -- 法力恢复
	mpRecover =  59,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5079] = {
	 -- 键
	key =  5079,
	 -- 等级
	level =  79,
	 -- 升级经验
	exp =  23000,
	 -- 升级经验新
	expNew =  31070,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.414678680756213,
	 -- 生命值
	hp =  15088,
	 -- 法力值
	mp =  7718,
	 -- 物理攻击
	physics =  680,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  680,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  151,
	 -- 法力恢复
	mpRecover =  60,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

gHeroLevel[5080] = {
	 -- 键
	key =  5080,
	 -- 等级
	level =  80,
	 -- 升级经验
	exp =  27400,
	 -- 升级经验新
	expNew =  36937,
	 -- 职业
	profession =  5,
	 -- 技能消耗系数
	mpRate =  4.499528805000347,
	 -- 生命值
	hp =  15415,
	 -- 法力值
	mp =  7880,
	 -- 物理攻击
	physics =  695,
	 -- 火焰攻击
	fire =  0,
	 -- 冰霜攻击
	ice =  695,
	 -- 毒素攻击
	poison =  0,
	 -- 生命恢复
	hpRecover =  154,
	 -- 法力恢复
	mpRecover =  61,
	 -- 初始攻击间隔
	atkInterval =  1.5,
	 -- 急速
	haste =  0,
	 -- 精准
	accurate =  0,
	 -- 连击
	combo =  0,
	 -- 暴击
	crit =  0.04,
	 -- 防御
	def =  0,
	 -- 韧性
	toughness =  0.02,
	 -- 格挡
	parry =  0,
	 -- 闪避
	dodge =  0.04
};

return gHeroLevel
