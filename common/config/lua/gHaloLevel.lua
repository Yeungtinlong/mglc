
-- gHaloLevel.xlsx 光环等级表
local gHaloLevel = {};

-- 数量
gHaloLevel.count = 190;

-- key数组
gHaloLevel.keys = {1,2,3,4,5,101,102,103,104,105,106,107,108,109,110,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,301,302,303,304,305,306,307,308,309,310,311,312,313,314,315,401,402,403,404,405,406,407,408,409,410,411,412,413,414,415,501,502,503,504,505,506,507,508,509,510,511,512,513,514,515,601,602,603,604,605,606,607,608,609,610,611,612,613,614,615,701,702,703,704,705,706,707,708,709,710,711,712,713,714,715,801,802,803,804,805,806,807,808,809,810,811,812,813,814,815,901,902,903,904,905,906,907,908,909,910,911,912,913,914,915,1001,1002,1003,1004,1005,1006,1007,1008,1009,1010,1011,1012,1013,1014,1015,1101,1102,1103,1104,1105,1106,1107,1108,1109,1110,1111,1112,1113,1114,1115,1116,1117,1118,1119,1120,1201,1202,1203,1204,1205,1206,1207,1208,1209,1210,1211,1212,1213,1214,1215,1216,1217,1218,1219,1220};




gHaloLevel[1] = {
	 -- 键
	key =  1,
	 -- 阶段
	stage =  0,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  1,
	 -- 实际经验
	exp =  9,
	 -- 显示经验
	expShow =  13,
	 -- 每次消耗粉尘
	costPowder =  10,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  800,
	 -- 属性攻击1
	atk1 =  40,
	 -- 属性攻击2
	atk2 =  40,
	 -- 法力值
	mp =  100,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1},
	 -- 进阶基础属性
	stageBaseAttribute =  {0,0,0,0}
};

gHaloLevel[2] = {
	 -- 键
	key =  2,
	 -- 阶段
	stage =  0,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  1,
	 -- 实际经验
	exp =  9,
	 -- 显示经验
	expShow =  14,
	 -- 每次消耗粉尘
	costPowder =  13,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  1200,
	 -- 属性攻击1
	atk1 =  60,
	 -- 属性攻击2
	atk2 =  60,
	 -- 法力值
	mp =  115,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1},
	 -- 进阶基础属性
	stageBaseAttribute =  {0,0,0,0}
};

gHaloLevel[3] = {
	 -- 键
	key =  3,
	 -- 阶段
	stage =  0,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  1,
	 -- 实际经验
	exp =  10,
	 -- 显示经验
	expShow =  15,
	 -- 每次消耗粉尘
	costPowder =  18,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  1600,
	 -- 属性攻击1
	atk1 =  80,
	 -- 属性攻击2
	atk2 =  80,
	 -- 法力值
	mp =  130,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1},
	 -- 进阶基础属性
	stageBaseAttribute =  {0,0,0,0}
};

gHaloLevel[4] = {
	 -- 键
	key =  4,
	 -- 阶段
	stage =  0,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  1,
	 -- 实际经验
	exp =  11,
	 -- 显示经验
	expShow =  16,
	 -- 每次消耗粉尘
	costPowder =  23,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  2020,
	 -- 属性攻击1
	atk1 =  101,
	 -- 属性攻击2
	atk2 =  101,
	 -- 法力值
	mp =  145,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1},
	 -- 进阶基础属性
	stageBaseAttribute =  {0,0,0,0}
};

gHaloLevel[5] = {
	 -- 键
	key =  5,
	 -- 阶段
	stage =  0,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  1,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  2440,
	 -- 属性攻击1
	atk1 =  122,
	 -- 属性攻击2
	atk2 =  122,
	 -- 法力值
	mp =  160,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  172,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  1,
	 -- 光环属性
	Attribute =  {0.1,0.1,0.1,0.1,0.1,0.1,0.1,0.1},
	 -- 进阶基础属性
	stageBaseAttribute =  {0,0,0,0}
};

gHaloLevel[101] = {
	 -- 键
	key =  101,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  12,
	 -- 显示经验
	expShow =  18,
	 -- 每次消耗粉尘
	costPowder =  35,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  2860,
	 -- 属性攻击1
	atk1 =  143,
	 -- 属性攻击2
	atk2 =  143,
	 -- 法力值
	mp =  175,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[102] = {
	 -- 键
	key =  102,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  12,
	 -- 显示经验
	expShow =  18,
	 -- 每次消耗粉尘
	costPowder =  42,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  3300,
	 -- 属性攻击1
	atk1 =  165,
	 -- 属性攻击2
	atk2 =  165,
	 -- 法力值
	mp =  190,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[103] = {
	 -- 键
	key =  103,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  13,
	 -- 显示经验
	expShow =  19,
	 -- 每次消耗粉尘
	costPowder =  49,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  3720,
	 -- 属性攻击1
	atk1 =  186,
	 -- 属性攻击2
	atk2 =  186,
	 -- 法力值
	mp =  205,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[104] = {
	 -- 键
	key =  104,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  13,
	 -- 显示经验
	expShow =  20,
	 -- 每次消耗粉尘
	costPowder =  57,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  4160,
	 -- 属性攻击1
	atk1 =  208,
	 -- 属性攻击2
	atk2 =  208,
	 -- 法力值
	mp =  220,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[105] = {
	 -- 键
	key =  105,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  14,
	 -- 显示经验
	expShow =  21,
	 -- 每次消耗粉尘
	costPowder =  65,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  4620,
	 -- 属性攻击1
	atk1 =  231,
	 -- 属性攻击2
	atk2 =  231,
	 -- 法力值
	mp =  235,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[106] = {
	 -- 键
	key =  106,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  15,
	 -- 显示经验
	expShow =  22,
	 -- 每次消耗粉尘
	costPowder =  73,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  5080,
	 -- 属性攻击1
	atk1 =  254,
	 -- 属性攻击2
	atk2 =  254,
	 -- 法力值
	mp =  250,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[107] = {
	 -- 键
	key =  107,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  15,
	 -- 显示经验
	expShow =  23,
	 -- 每次消耗粉尘
	costPowder =  82,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  5540,
	 -- 属性攻击1
	atk1 =  277,
	 -- 属性攻击2
	atk2 =  277,
	 -- 法力值
	mp =  265,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[108] = {
	 -- 键
	key =  108,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  16,
	 -- 显示经验
	expShow =  24,
	 -- 每次消耗粉尘
	costPowder =  91,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  6000,
	 -- 属性攻击1
	atk1 =  300,
	 -- 属性攻击2
	atk2 =  300,
	 -- 法力值
	mp =  280,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[109] = {
	 -- 键
	key =  109,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  16,
	 -- 显示经验
	expShow =  25,
	 -- 每次消耗粉尘
	costPowder =  101,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  6460,
	 -- 属性攻击1
	atk1 =  323,
	 -- 属性攻击2
	atk2 =  323,
	 -- 法力值
	mp =  295,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[110] = {
	 -- 键
	key =  110,
	 -- 阶段
	stage =  1,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  2,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  6940,
	 -- 属性攻击1
	atk1 =  347,
	 -- 属性攻击2
	atk2 =  347,
	 -- 法力值
	mp =  310,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  967,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  5,
	 -- 光环属性
	Attribute =  {0.13,0.13,0.13,0.13,0.13,0.13,0.13,0.13},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.03,0.03,0.03,0.03}
};

gHaloLevel[201] = {
	 -- 键
	key =  201,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  18,
	 -- 显示经验
	expShow =  26,
	 -- 每次消耗粉尘
	costPowder =  120,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  7440,
	 -- 属性攻击1
	atk1 =  372,
	 -- 属性攻击2
	atk2 =  372,
	 -- 法力值
	mp =  325,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[202] = {
	 -- 键
	key =  202,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  18,
	 -- 显示经验
	expShow =  27,
	 -- 每次消耗粉尘
	costPowder =  130,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  7920,
	 -- 属性攻击1
	atk1 =  396,
	 -- 属性攻击2
	atk2 =  396,
	 -- 法力值
	mp =  340,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[203] = {
	 -- 键
	key =  203,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  19,
	 -- 显示经验
	expShow =  28,
	 -- 每次消耗粉尘
	costPowder =  140,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  8420,
	 -- 属性攻击1
	atk1 =  421,
	 -- 属性攻击2
	atk2 =  421,
	 -- 法力值
	mp =  355,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[204] = {
	 -- 键
	key =  204,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  19,
	 -- 显示经验
	expShow =  29,
	 -- 每次消耗粉尘
	costPowder =  150,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  8920,
	 -- 属性攻击1
	atk1 =  446,
	 -- 属性攻击2
	atk2 =  446,
	 -- 法力值
	mp =  370,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[205] = {
	 -- 键
	key =  205,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  20,
	 -- 显示经验
	expShow =  30,
	 -- 每次消耗粉尘
	costPowder =  161,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  9420,
	 -- 属性攻击1
	atk1 =  471,
	 -- 属性攻击2
	atk2 =  471,
	 -- 法力值
	mp =  385,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[206] = {
	 -- 键
	key =  206,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  21,
	 -- 显示经验
	expShow =  31,
	 -- 每次消耗粉尘
	costPowder =  171,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  9940,
	 -- 属性攻击1
	atk1 =  497,
	 -- 属性攻击2
	atk2 =  497,
	 -- 法力值
	mp =  400,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[207] = {
	 -- 键
	key =  207,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  21,
	 -- 显示经验
	expShow =  32,
	 -- 每次消耗粉尘
	costPowder =  182,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  10460,
	 -- 属性攻击1
	atk1 =  523,
	 -- 属性攻击2
	atk2 =  523,
	 -- 法力值
	mp =  415,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[208] = {
	 -- 键
	key =  208,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  22,
	 -- 显示经验
	expShow =  33,
	 -- 每次消耗粉尘
	costPowder =  192,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  10980,
	 -- 属性攻击1
	atk1 =  549,
	 -- 属性攻击2
	atk2 =  549,
	 -- 法力值
	mp =  430,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[209] = {
	 -- 键
	key =  209,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  22,
	 -- 显示经验
	expShow =  34,
	 -- 每次消耗粉尘
	costPowder =  203,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  11520,
	 -- 属性攻击1
	atk1 =  576,
	 -- 属性攻击2
	atk2 =  576,
	 -- 法力值
	mp =  445,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[210] = {
	 -- 键
	key =  210,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  23,
	 -- 显示经验
	expShow =  34,
	 -- 每次消耗粉尘
	costPowder =  214,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  12060,
	 -- 属性攻击1
	atk1 =  603,
	 -- 属性攻击2
	atk2 =  603,
	 -- 法力值
	mp =  460,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[211] = {
	 -- 键
	key =  211,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  24,
	 -- 显示经验
	expShow =  35,
	 -- 每次消耗粉尘
	costPowder =  225,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  12600,
	 -- 属性攻击1
	atk1 =  630,
	 -- 属性攻击2
	atk2 =  630,
	 -- 法力值
	mp =  475,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[212] = {
	 -- 键
	key =  212,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  24,
	 -- 显示经验
	expShow =  36,
	 -- 每次消耗粉尘
	costPowder =  237,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  13160,
	 -- 属性攻击1
	atk1 =  658,
	 -- 属性攻击2
	atk2 =  658,
	 -- 法力值
	mp =  490,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[213] = {
	 -- 键
	key =  213,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  25,
	 -- 显示经验
	expShow =  37,
	 -- 每次消耗粉尘
	costPowder =  248,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  13700,
	 -- 属性攻击1
	atk1 =  685,
	 -- 属性攻击2
	atk2 =  685,
	 -- 法力值
	mp =  505,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[214] = {
	 -- 键
	key =  214,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  25,
	 -- 显示经验
	expShow =  38,
	 -- 每次消耗粉尘
	costPowder =  259,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  14260,
	 -- 属性攻击1
	atk1 =  713,
	 -- 属性攻击2
	atk2 =  713,
	 -- 法力值
	mp =  520,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[215] = {
	 -- 键
	key =  215,
	 -- 阶段
	stage =  2,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  3,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  14840,
	 -- 属性攻击1
	atk1 =  742,
	 -- 属性攻击2
	atk2 =  742,
	 -- 法力值
	mp =  535,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  3472,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  10,
	 -- 光环属性
	Attribute =  {0.16,0.16,0.16,0.16,0.16,0.16,0.16,0.16},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.06,0.06,0.06,0.06}
};

gHaloLevel[301] = {
	 -- 键
	key =  301,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  26,
	 -- 显示经验
	expShow =  40,
	 -- 每次消耗粉尘
	costPowder =  282,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  15420,
	 -- 属性攻击1
	atk1 =  771,
	 -- 属性攻击2
	atk2 =  771,
	 -- 法力值
	mp =  550,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[302] = {
	 -- 键
	key =  302,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  27,
	 -- 显示经验
	expShow =  41,
	 -- 每次消耗粉尘
	costPowder =  293,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  16000,
	 -- 属性攻击1
	atk1 =  800,
	 -- 属性攻击2
	atk2 =  800,
	 -- 法力值
	mp =  565,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[303] = {
	 -- 键
	key =  303,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  28,
	 -- 显示经验
	expShow =  42,
	 -- 每次消耗粉尘
	costPowder =  305,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  16580,
	 -- 属性攻击1
	atk1 =  829,
	 -- 属性攻击2
	atk2 =  829,
	 -- 法力值
	mp =  580,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[304] = {
	 -- 键
	key =  304,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  28,
	 -- 显示经验
	expShow =  42,
	 -- 每次消耗粉尘
	costPowder =  317,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  17160,
	 -- 属性攻击1
	atk1 =  858,
	 -- 属性攻击2
	atk2 =  858,
	 -- 法力值
	mp =  595,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[305] = {
	 -- 键
	key =  305,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  29,
	 -- 显示经验
	expShow =  43,
	 -- 每次消耗粉尘
	costPowder =  328,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  17760,
	 -- 属性攻击1
	atk1 =  888,
	 -- 属性攻击2
	atk2 =  888,
	 -- 法力值
	mp =  610,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[306] = {
	 -- 键
	key =  306,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  29,
	 -- 显示经验
	expShow =  44,
	 -- 每次消耗粉尘
	costPowder =  340,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  18380,
	 -- 属性攻击1
	atk1 =  919,
	 -- 属性攻击2
	atk2 =  919,
	 -- 法力值
	mp =  625,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[307] = {
	 -- 键
	key =  307,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  30,
	 -- 显示经验
	expShow =  45,
	 -- 每次消耗粉尘
	costPowder =  352,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  18980,
	 -- 属性攻击1
	atk1 =  949,
	 -- 属性攻击2
	atk2 =  949,
	 -- 法力值
	mp =  640,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[308] = {
	 -- 键
	key =  308,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  31,
	 -- 显示经验
	expShow =  46,
	 -- 每次消耗粉尘
	costPowder =  363,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  19600,
	 -- 属性攻击1
	atk1 =  980,
	 -- 属性攻击2
	atk2 =  980,
	 -- 法力值
	mp =  655,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[309] = {
	 -- 键
	key =  309,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  31,
	 -- 显示经验
	expShow =  47,
	 -- 每次消耗粉尘
	costPowder =  375,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  20220,
	 -- 属性攻击1
	atk1 =  1011,
	 -- 属性攻击2
	atk2 =  1011,
	 -- 法力值
	mp =  670,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[310] = {
	 -- 键
	key =  310,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  32,
	 -- 显示经验
	expShow =  48,
	 -- 每次消耗粉尘
	costPowder =  387,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  20840,
	 -- 属性攻击1
	atk1 =  1042,
	 -- 属性攻击2
	atk2 =  1042,
	 -- 法力值
	mp =  685,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[311] = {
	 -- 键
	key =  311,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  32,
	 -- 显示经验
	expShow =  49,
	 -- 每次消耗粉尘
	costPowder =  399,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  21480,
	 -- 属性攻击1
	atk1 =  1074,
	 -- 属性攻击2
	atk2 =  1074,
	 -- 法力值
	mp =  700,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[312] = {
	 -- 键
	key =  312,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  33,
	 -- 显示经验
	expShow =  49,
	 -- 每次消耗粉尘
	costPowder =  411,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  22120,
	 -- 属性攻击1
	atk1 =  1106,
	 -- 属性攻击2
	atk2 =  1106,
	 -- 法力值
	mp =  715,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[313] = {
	 -- 键
	key =  313,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  34,
	 -- 显示经验
	expShow =  50,
	 -- 每次消耗粉尘
	costPowder =  423,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  22760,
	 -- 属性攻击1
	atk1 =  1138,
	 -- 属性攻击2
	atk2 =  1138,
	 -- 法力值
	mp =  730,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[314] = {
	 -- 键
	key =  314,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  34,
	 -- 显示经验
	expShow =  51,
	 -- 每次消耗粉尘
	costPowder =  435,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  23420,
	 -- 属性攻击1
	atk1 =  1171,
	 -- 属性攻击2
	atk2 =  1171,
	 -- 法力值
	mp =  745,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[315] = {
	 -- 键
	key =  315,
	 -- 阶段
	stage =  3,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  4,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  24080,
	 -- 属性攻击1
	atk1 =  1204,
	 -- 属性攻击2
	atk2 =  1204,
	 -- 法力值
	mp =  760,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  7552,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  20,
	 -- 光环属性
	Attribute =  {0.19,0.19,0.19,0.19,0.19,0.19,0.19,0.19},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.09,0.09,0.09,0.09}
};

gHaloLevel[401] = {
	 -- 键
	key =  401,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  35,
	 -- 显示经验
	expShow =  53,
	 -- 每次消耗粉尘
	costPowder =  459,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  24740,
	 -- 属性攻击1
	atk1 =  1237,
	 -- 属性攻击2
	atk2 =  1237,
	 -- 法力值
	mp =  775,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[402] = {
	 -- 键
	key =  402,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  36,
	 -- 显示经验
	expShow =  54,
	 -- 每次消耗粉尘
	costPowder =  471,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  25420,
	 -- 属性攻击1
	atk1 =  1271,
	 -- 属性攻击2
	atk2 =  1271,
	 -- 法力值
	mp =  790,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[403] = {
	 -- 键
	key =  403,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  37,
	 -- 显示经验
	expShow =  55,
	 -- 每次消耗粉尘
	costPowder =  483,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  26080,
	 -- 属性攻击1
	atk1 =  1304,
	 -- 属性攻击2
	atk2 =  1304,
	 -- 法力值
	mp =  805,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[404] = {
	 -- 键
	key =  404,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  37,
	 -- 显示经验
	expShow =  56,
	 -- 每次消耗粉尘
	costPowder =  496,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  26760,
	 -- 属性攻击1
	atk1 =  1338,
	 -- 属性攻击2
	atk2 =  1338,
	 -- 法力值
	mp =  820,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[405] = {
	 -- 键
	key =  405,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  38,
	 -- 显示经验
	expShow =  57,
	 -- 每次消耗粉尘
	costPowder =  508,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  27460,
	 -- 属性攻击1
	atk1 =  1373,
	 -- 属性攻击2
	atk2 =  1373,
	 -- 法力值
	mp =  835,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[406] = {
	 -- 键
	key =  406,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  38,
	 -- 显示经验
	expShow =  57,
	 -- 每次消耗粉尘
	costPowder =  520,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  28160,
	 -- 属性攻击1
	atk1 =  1408,
	 -- 属性攻击2
	atk2 =  1408,
	 -- 法力值
	mp =  850,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[407] = {
	 -- 键
	key =  407,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  39,
	 -- 显示经验
	expShow =  58,
	 -- 每次消耗粉尘
	costPowder =  532,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  28860,
	 -- 属性攻击1
	atk1 =  1443,
	 -- 属性攻击2
	atk2 =  1443,
	 -- 法力值
	mp =  865,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[408] = {
	 -- 键
	key =  408,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  39,
	 -- 显示经验
	expShow =  59,
	 -- 每次消耗粉尘
	costPowder =  544,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  29560,
	 -- 属性攻击1
	atk1 =  1478,
	 -- 属性攻击2
	atk2 =  1478,
	 -- 法力值
	mp =  880,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[409] = {
	 -- 键
	key =  409,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  40,
	 -- 显示经验
	expShow =  60,
	 -- 每次消耗粉尘
	costPowder =  557,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  30260,
	 -- 属性攻击1
	atk1 =  1513,
	 -- 属性攻击2
	atk2 =  1513,
	 -- 法力值
	mp =  895,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[410] = {
	 -- 键
	key =  410,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  41,
	 -- 显示经验
	expShow =  61,
	 -- 每次消耗粉尘
	costPowder =  569,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  30980,
	 -- 属性攻击1
	atk1 =  1549,
	 -- 属性攻击2
	atk2 =  1549,
	 -- 法力值
	mp =  910,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[411] = {
	 -- 键
	key =  411,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  41,
	 -- 显示经验
	expShow =  62,
	 -- 每次消耗粉尘
	costPowder =  581,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  31720,
	 -- 属性攻击1
	atk1 =  1586,
	 -- 属性攻击2
	atk2 =  1586,
	 -- 法力值
	mp =  925,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[412] = {
	 -- 键
	key =  412,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  42,
	 -- 显示经验
	expShow =  63,
	 -- 每次消耗粉尘
	costPowder =  593,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  32440,
	 -- 属性攻击1
	atk1 =  1622,
	 -- 属性攻击2
	atk2 =  1622,
	 -- 法力值
	mp =  940,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[413] = {
	 -- 键
	key =  413,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  42,
	 -- 显示经验
	expShow =  64,
	 -- 每次消耗粉尘
	costPowder =  606,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  33180,
	 -- 属性攻击1
	atk1 =  1659,
	 -- 属性攻击2
	atk2 =  1659,
	 -- 法力值
	mp =  955,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[414] = {
	 -- 键
	key =  414,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  43,
	 -- 显示经验
	expShow =  65,
	 -- 每次消耗粉尘
	costPowder =  618,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  33920,
	 -- 属性攻击1
	atk1 =  1696,
	 -- 属性攻击2
	atk2 =  1696,
	 -- 法力值
	mp =  970,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[415] = {
	 -- 键
	key =  415,
	 -- 阶段
	stage =  4,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  5,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  34660,
	 -- 属性攻击1
	atk1 =  1733,
	 -- 属性攻击2
	atk2 =  1733,
	 -- 法力值
	mp =  985,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  13207,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  30,
	 -- 光环属性
	Attribute =  {0.22,0.22,0.22,0.22,0.22,0.22,0.22,0.22},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.12,0.12,0.12,0.12}
};

gHaloLevel[501] = {
	 -- 键
	key =  501,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  44,
	 -- 显示经验
	expShow =  66,
	 -- 每次消耗粉尘
	costPowder =  643,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  35420,
	 -- 属性攻击1
	atk1 =  1771,
	 -- 属性攻击2
	atk2 =  1771,
	 -- 法力值
	mp =  1000,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[502] = {
	 -- 键
	key =  502,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  45,
	 -- 显示经验
	expShow =  67,
	 -- 每次消耗粉尘
	costPowder =  655,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  36180,
	 -- 属性攻击1
	atk1 =  1809,
	 -- 属性攻击2
	atk2 =  1809,
	 -- 法力值
	mp =  1015,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[503] = {
	 -- 键
	key =  503,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  45,
	 -- 显示经验
	expShow =  68,
	 -- 每次消耗粉尘
	costPowder =  668,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  36940,
	 -- 属性攻击1
	atk1 =  1847,
	 -- 属性攻击2
	atk2 =  1847,
	 -- 法力值
	mp =  1030,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[504] = {
	 -- 键
	key =  504,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  46,
	 -- 显示经验
	expShow =  69,
	 -- 每次消耗粉尘
	costPowder =  680,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  37720,
	 -- 属性攻击1
	atk1 =  1886,
	 -- 属性攻击2
	atk2 =  1886,
	 -- 法力值
	mp =  1045,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[505] = {
	 -- 键
	key =  505,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  47,
	 -- 显示经验
	expShow =  70,
	 -- 每次消耗粉尘
	costPowder =  693,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  38500,
	 -- 属性攻击1
	atk1 =  1925,
	 -- 属性攻击2
	atk2 =  1925,
	 -- 法力值
	mp =  1060,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[506] = {
	 -- 键
	key =  506,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  47,
	 -- 显示经验
	expShow =  71,
	 -- 每次消耗粉尘
	costPowder =  705,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  39280,
	 -- 属性攻击1
	atk1 =  1964,
	 -- 属性攻击2
	atk2 =  1964,
	 -- 法力值
	mp =  1075,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[507] = {
	 -- 键
	key =  507,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  48,
	 -- 显示经验
	expShow =  72,
	 -- 每次消耗粉尘
	costPowder =  717,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  40080,
	 -- 属性攻击1
	atk1 =  2004,
	 -- 属性攻击2
	atk2 =  2004,
	 -- 法力值
	mp =  1090,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[508] = {
	 -- 键
	key =  508,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  48,
	 -- 显示经验
	expShow =  73,
	 -- 每次消耗粉尘
	costPowder =  730,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  40860,
	 -- 属性攻击1
	atk1 =  2043,
	 -- 属性攻击2
	atk2 =  2043,
	 -- 法力值
	mp =  1105,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[509] = {
	 -- 键
	key =  509,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  49,
	 -- 显示经验
	expShow =  73,
	 -- 每次消耗粉尘
	costPowder =  742,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  41660,
	 -- 属性攻击1
	atk1 =  2083,
	 -- 属性攻击2
	atk2 =  2083,
	 -- 法力值
	mp =  1120,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[510] = {
	 -- 键
	key =  510,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  50,
	 -- 显示经验
	expShow =  74,
	 -- 每次消耗粉尘
	costPowder =  755,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  42480,
	 -- 属性攻击1
	atk1 =  2124,
	 -- 属性攻击2
	atk2 =  2124,
	 -- 法力值
	mp =  1135,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[511] = {
	 -- 键
	key =  511,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  50,
	 -- 显示经验
	expShow =  75,
	 -- 每次消耗粉尘
	costPowder =  767,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  43300,
	 -- 属性攻击1
	atk1 =  2165,
	 -- 属性攻击2
	atk2 =  2165,
	 -- 法力值
	mp =  1150,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[512] = {
	 -- 键
	key =  512,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  51,
	 -- 显示经验
	expShow =  76,
	 -- 每次消耗粉尘
	costPowder =  780,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  44120,
	 -- 属性攻击1
	atk1 =  2206,
	 -- 属性攻击2
	atk2 =  2206,
	 -- 法力值
	mp =  1165,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[513] = {
	 -- 键
	key =  513,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  51,
	 -- 显示经验
	expShow =  77,
	 -- 每次消耗粉尘
	costPowder =  792,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  44940,
	 -- 属性攻击1
	atk1 =  2247,
	 -- 属性攻击2
	atk2 =  2247,
	 -- 法力值
	mp =  1180,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[514] = {
	 -- 键
	key =  514,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  52,
	 -- 显示经验
	expShow =  78,
	 -- 每次消耗粉尘
	costPowder =  805,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  45760,
	 -- 属性攻击1
	atk1 =  2288,
	 -- 属性攻击2
	atk2 =  2288,
	 -- 法力值
	mp =  1195,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[515] = {
	 -- 键
	key =  515,
	 -- 阶段
	stage =  5,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  46600,
	 -- 属性攻击1
	atk1 =  2330,
	 -- 属性攻击2
	atk2 =  2330,
	 -- 法力值
	mp =  1210,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  20437,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  40,
	 -- 光环属性
	Attribute =  {0.25,0.25,0.25,0.25,0.25,0.25,0.25,0.25},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.15,0.15,0.15,0.15}
};

gHaloLevel[601] = {
	 -- 键
	key =  601,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  54,
	 -- 显示经验
	expShow =  81,
	 -- 每次消耗粉尘
	costPowder =  830,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  47460,
	 -- 属性攻击1
	atk1 =  2373,
	 -- 属性攻击2
	atk2 =  2373,
	 -- 法力值
	mp =  1225,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[602] = {
	 -- 键
	key =  602,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  55,
	 -- 显示经验
	expShow =  83,
	 -- 每次消耗粉尘
	costPowder =  843,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  48300,
	 -- 属性攻击1
	atk1 =  2415,
	 -- 属性攻击2
	atk2 =  2415,
	 -- 法力值
	mp =  1240,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[603] = {
	 -- 键
	key =  603,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  57,
	 -- 显示经验
	expShow =  85,
	 -- 每次消耗粉尘
	costPowder =  855,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  49160,
	 -- 属性攻击1
	atk1 =  2458,
	 -- 属性攻击2
	atk2 =  2458,
	 -- 法力值
	mp =  1255,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[604] = {
	 -- 键
	key =  604,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  58,
	 -- 显示经验
	expShow =  87,
	 -- 每次消耗粉尘
	costPowder =  868,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  50020,
	 -- 属性攻击1
	atk1 =  2501,
	 -- 属性攻击2
	atk2 =  2501,
	 -- 法力值
	mp =  1270,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[605] = {
	 -- 键
	key =  605,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  60,
	 -- 显示经验
	expShow =  89,
	 -- 每次消耗粉尘
	costPowder =  880,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  50880,
	 -- 属性攻击1
	atk1 =  2544,
	 -- 属性攻击2
	atk2 =  2544,
	 -- 法力值
	mp =  1285,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[606] = {
	 -- 键
	key =  606,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  61,
	 -- 显示经验
	expShow =  91,
	 -- 每次消耗粉尘
	costPowder =  893,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  51760,
	 -- 属性攻击1
	atk1 =  2588,
	 -- 属性攻击2
	atk2 =  2588,
	 -- 法力值
	mp =  1300,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[607] = {
	 -- 键
	key =  607,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  62,
	 -- 显示经验
	expShow =  93,
	 -- 每次消耗粉尘
	costPowder =  905,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  52640,
	 -- 属性攻击1
	atk1 =  2632,
	 -- 属性攻击2
	atk2 =  2632,
	 -- 法力值
	mp =  1315,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[608] = {
	 -- 键
	key =  608,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  64,
	 -- 显示经验
	expShow =  96,
	 -- 每次消耗粉尘
	costPowder =  918,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  53520,
	 -- 属性攻击1
	atk1 =  2676,
	 -- 属性攻击2
	atk2 =  2676,
	 -- 法力值
	mp =  1330,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[609] = {
	 -- 键
	key =  609,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  65,
	 -- 显示经验
	expShow =  98,
	 -- 每次消耗粉尘
	costPowder =  931,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  54420,
	 -- 属性攻击1
	atk1 =  2721,
	 -- 属性攻击2
	atk2 =  2721,
	 -- 法力值
	mp =  1345,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[610] = {
	 -- 键
	key =  610,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  67,
	 -- 显示经验
	expShow =  100,
	 -- 每次消耗粉尘
	costPowder =  943,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  55320,
	 -- 属性攻击1
	atk1 =  2766,
	 -- 属性攻击2
	atk2 =  2766,
	 -- 法力值
	mp =  1360,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[611] = {
	 -- 键
	key =  611,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  68,
	 -- 显示经验
	expShow =  102,
	 -- 每次消耗粉尘
	costPowder =  956,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  56220,
	 -- 属性攻击1
	atk1 =  2811,
	 -- 属性攻击2
	atk2 =  2811,
	 -- 法力值
	mp =  1375,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[612] = {
	 -- 键
	key =  612,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  69,
	 -- 显示经验
	expShow =  104,
	 -- 每次消耗粉尘
	costPowder =  969,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  57140,
	 -- 属性攻击1
	atk1 =  2857,
	 -- 属性攻击2
	atk2 =  2857,
	 -- 法力值
	mp =  1390,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[613] = {
	 -- 键
	key =  613,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  71,
	 -- 显示经验
	expShow =  106,
	 -- 每次消耗粉尘
	costPowder =  981,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  58040,
	 -- 属性攻击1
	atk1 =  2902,
	 -- 属性攻击2
	atk2 =  2902,
	 -- 法力值
	mp =  1405,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[614] = {
	 -- 键
	key =  614,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  72,
	 -- 显示经验
	expShow =  108,
	 -- 每次消耗粉尘
	costPowder =  994,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  58960,
	 -- 属性攻击1
	atk1 =  2948,
	 -- 属性攻击2
	atk2 =  2948,
	 -- 法力值
	mp =  1420,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[615] = {
	 -- 键
	key =  615,
	 -- 阶段
	stage =  6,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  59900,
	 -- 属性攻击1
	atk1 =  2995,
	 -- 属性攻击2
	atk2 =  2995,
	 -- 法力值
	mp =  1435,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  29242,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  60,
	 -- 光环属性
	Attribute =  {0.28,0.28,0.28,0.28,0.28,0.28,0.28,0.28},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.18,0.18,0.18,0.18}
};

gHaloLevel[701] = {
	 -- 键
	key =  701,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  75,
	 -- 显示经验
	expShow =  112,
	 -- 每次消耗粉尘
	costPowder =  1019,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  60840,
	 -- 属性攻击1
	atk1 =  3042,
	 -- 属性攻击2
	atk2 =  3042,
	 -- 法力值
	mp =  1450,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[702] = {
	 -- 键
	key =  702,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  76,
	 -- 显示经验
	expShow =  114,
	 -- 每次消耗粉尘
	costPowder =  1032,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  61780,
	 -- 属性攻击1
	atk1 =  3089,
	 -- 属性攻击2
	atk2 =  3089,
	 -- 法力值
	mp =  1465,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[703] = {
	 -- 键
	key =  703,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  78,
	 -- 显示经验
	expShow =  117,
	 -- 每次消耗粉尘
	costPowder =  1044,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  62720,
	 -- 属性攻击1
	atk1 =  3136,
	 -- 属性攻击2
	atk2 =  3136,
	 -- 法力值
	mp =  1480,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[704] = {
	 -- 键
	key =  704,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  79,
	 -- 显示经验
	expShow =  119,
	 -- 每次消耗粉尘
	costPowder =  1057,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  63660,
	 -- 属性攻击1
	atk1 =  3183,
	 -- 属性攻击2
	atk2 =  3183,
	 -- 法力值
	mp =  1495,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[705] = {
	 -- 键
	key =  705,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  81,
	 -- 显示经验
	expShow =  121,
	 -- 每次消耗粉尘
	costPowder =  1070,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  64620,
	 -- 属性攻击1
	atk1 =  3231,
	 -- 属性攻击2
	atk2 =  3231,
	 -- 法力值
	mp =  1510,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[706] = {
	 -- 键
	key =  706,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  82,
	 -- 显示经验
	expShow =  123,
	 -- 每次消耗粉尘
	costPowder =  1082,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  65600,
	 -- 属性攻击1
	atk1 =  3280,
	 -- 属性攻击2
	atk2 =  3280,
	 -- 法力值
	mp =  1525,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[707] = {
	 -- 键
	key =  707,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  83,
	 -- 显示经验
	expShow =  125,
	 -- 每次消耗粉尘
	costPowder =  1095,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  66560,
	 -- 属性攻击1
	atk1 =  3328,
	 -- 属性攻击2
	atk2 =  3328,
	 -- 法力值
	mp =  1540,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[708] = {
	 -- 键
	key =  708,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  85,
	 -- 显示经验
	expShow =  127,
	 -- 每次消耗粉尘
	costPowder =  1108,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  67540,
	 -- 属性攻击1
	atk1 =  3377,
	 -- 属性攻击2
	atk2 =  3377,
	 -- 法力值
	mp =  1555,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[709] = {
	 -- 键
	key =  709,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  86,
	 -- 显示经验
	expShow =  129,
	 -- 每次消耗粉尘
	costPowder =  1121,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  68520,
	 -- 属性攻击1
	atk1 =  3426,
	 -- 属性攻击2
	atk2 =  3426,
	 -- 法力值
	mp =  1570,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[710] = {
	 -- 键
	key =  710,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  88,
	 -- 显示经验
	expShow =  131,
	 -- 每次消耗粉尘
	costPowder =  1133,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  69500,
	 -- 属性攻击1
	atk1 =  3475,
	 -- 属性攻击2
	atk2 =  3475,
	 -- 法力值
	mp =  1585,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[711] = {
	 -- 键
	key =  711,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  89,
	 -- 显示经验
	expShow =  133,
	 -- 每次消耗粉尘
	costPowder =  1146,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  70500,
	 -- 属性攻击1
	atk1 =  3525,
	 -- 属性攻击2
	atk2 =  3525,
	 -- 法力值
	mp =  1600,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[712] = {
	 -- 键
	key =  712,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  90,
	 -- 显示经验
	expShow =  135,
	 -- 每次消耗粉尘
	costPowder =  1159,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  71500,
	 -- 属性攻击1
	atk1 =  3575,
	 -- 属性攻击2
	atk2 =  3575,
	 -- 法力值
	mp =  1615,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[713] = {
	 -- 键
	key =  713,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  92,
	 -- 显示经验
	expShow =  138,
	 -- 每次消耗粉尘
	costPowder =  1171,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  72500,
	 -- 属性攻击1
	atk1 =  3625,
	 -- 属性攻击2
	atk2 =  3625,
	 -- 法力值
	mp =  1630,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[714] = {
	 -- 键
	key =  714,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  93,
	 -- 显示经验
	expShow =  140,
	 -- 每次消耗粉尘
	costPowder =  1184,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  73520,
	 -- 属性攻击1
	atk1 =  3676,
	 -- 属性攻击2
	atk2 =  3676,
	 -- 法力值
	mp =  1645,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[715] = {
	 -- 键
	key =  715,
	 -- 阶段
	stage =  7,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  74540,
	 -- 属性攻击1
	atk1 =  3727,
	 -- 属性攻击2
	atk2 =  3727,
	 -- 法力值
	mp =  1660,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  39622,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  80,
	 -- 光环属性
	Attribute =  {0.31,0.31,0.31,0.31,0.31,0.31,0.31,0.31},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.21,0.21,0.21,0.21}
};

gHaloLevel[801] = {
	 -- 键
	key =  801,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  96,
	 -- 显示经验
	expShow =  144,
	 -- 每次消耗粉尘
	costPowder =  1209,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  75560,
	 -- 属性攻击1
	atk1 =  3778,
	 -- 属性攻击2
	atk2 =  3778,
	 -- 法力值
	mp =  1675,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[802] = {
	 -- 键
	key =  802,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  97,
	 -- 显示经验
	expShow =  146,
	 -- 每次消耗粉尘
	costPowder =  1222,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  76600,
	 -- 属性攻击1
	atk1 =  3830,
	 -- 属性攻击2
	atk2 =  3830,
	 -- 法力值
	mp =  1690,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[803] = {
	 -- 键
	key =  803,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  99,
	 -- 显示经验
	expShow =  148,
	 -- 每次消耗粉尘
	costPowder =  1235,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  77620,
	 -- 属性攻击1
	atk1 =  3881,
	 -- 属性攻击2
	atk2 =  3881,
	 -- 法力值
	mp =  1705,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[804] = {
	 -- 键
	key =  804,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  100,
	 -- 显示经验
	expShow =  150,
	 -- 每次消耗粉尘
	costPowder =  1248,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  78660,
	 -- 属性攻击1
	atk1 =  3933,
	 -- 属性攻击2
	atk2 =  3933,
	 -- 法力值
	mp =  1720,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[805] = {
	 -- 键
	key =  805,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  102,
	 -- 显示经验
	expShow =  152,
	 -- 每次消耗粉尘
	costPowder =  1260,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  79720,
	 -- 属性攻击1
	atk1 =  3986,
	 -- 属性攻击2
	atk2 =  3986,
	 -- 法力值
	mp =  1735,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[806] = {
	 -- 键
	key =  806,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  103,
	 -- 显示经验
	expShow =  154,
	 -- 每次消耗粉尘
	costPowder =  1273,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  80780,
	 -- 属性攻击1
	atk1 =  4039,
	 -- 属性攻击2
	atk2 =  4039,
	 -- 法力值
	mp =  1750,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[807] = {
	 -- 键
	key =  807,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  104,
	 -- 显示经验
	expShow =  156,
	 -- 每次消耗粉尘
	costPowder =  1286,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  81840,
	 -- 属性攻击1
	atk1 =  4092,
	 -- 属性攻击2
	atk2 =  4092,
	 -- 法力值
	mp =  1765,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[808] = {
	 -- 键
	key =  808,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  106,
	 -- 显示经验
	expShow =  159,
	 -- 每次消耗粉尘
	costPowder =  1299,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  82900,
	 -- 属性攻击1
	atk1 =  4145,
	 -- 属性攻击2
	atk2 =  4145,
	 -- 法力值
	mp =  1780,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[809] = {
	 -- 键
	key =  809,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  107,
	 -- 显示经验
	expShow =  161,
	 -- 每次消耗粉尘
	costPowder =  1311,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  83960,
	 -- 属性攻击1
	atk1 =  4198,
	 -- 属性攻击2
	atk2 =  4198,
	 -- 法力值
	mp =  1795,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[810] = {
	 -- 键
	key =  810,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  109,
	 -- 显示经验
	expShow =  163,
	 -- 每次消耗粉尘
	costPowder =  1324,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  85040,
	 -- 属性攻击1
	atk1 =  4252,
	 -- 属性攻击2
	atk2 =  4252,
	 -- 法力值
	mp =  1810,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[811] = {
	 -- 键
	key =  811,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  110,
	 -- 显示经验
	expShow =  165,
	 -- 每次消耗粉尘
	costPowder =  1337,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  86120,
	 -- 属性攻击1
	atk1 =  4306,
	 -- 属性攻击2
	atk2 =  4306,
	 -- 法力值
	mp =  1825,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[812] = {
	 -- 键
	key =  812,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  111,
	 -- 显示经验
	expShow =  167,
	 -- 每次消耗粉尘
	costPowder =  1350,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  87220,
	 -- 属性攻击1
	atk1 =  4361,
	 -- 属性攻击2
	atk2 =  4361,
	 -- 法力值
	mp =  1840,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[813] = {
	 -- 键
	key =  813,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  113,
	 -- 显示经验
	expShow =  169,
	 -- 每次消耗粉尘
	costPowder =  1362,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  88320,
	 -- 属性攻击1
	atk1 =  4416,
	 -- 属性攻击2
	atk2 =  4416,
	 -- 法力值
	mp =  1855,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[814] = {
	 -- 键
	key =  814,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  114,
	 -- 显示经验
	expShow =  171,
	 -- 每次消耗粉尘
	costPowder =  1375,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  89420,
	 -- 属性攻击1
	atk1 =  4471,
	 -- 属性攻击2
	atk2 =  4471,
	 -- 法力值
	mp =  1870,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[815] = {
	 -- 键
	key =  815,
	 -- 阶段
	stage =  8,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  90520,
	 -- 属性攻击1
	atk1 =  4526,
	 -- 属性攻击2
	atk2 =  4526,
	 -- 法力值
	mp =  1885,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  51577,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  100,
	 -- 光环属性
	Attribute =  {0.34,0.34,0.34,0.34,0.34,0.34,0.34,0.34},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.24,0.24,0.24,0.24}
};

gHaloLevel[901] = {
	 -- 键
	key =  901,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  117,
	 -- 显示经验
	expShow =  175,
	 -- 每次消耗粉尘
	costPowder =  1401,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  91640,
	 -- 属性攻击1
	atk1 =  4582,
	 -- 属性攻击2
	atk2 =  4582,
	 -- 法力值
	mp =  1900,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[902] = {
	 -- 键
	key =  902,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  118,
	 -- 显示经验
	expShow =  177,
	 -- 每次消耗粉尘
	costPowder =  1413,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  92760,
	 -- 属性攻击1
	atk1 =  4638,
	 -- 属性攻击2
	atk2 =  4638,
	 -- 法力值
	mp =  1915,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[903] = {
	 -- 键
	key =  903,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  120,
	 -- 显示经验
	expShow =  180,
	 -- 每次消耗粉尘
	costPowder =  1426,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  93880,
	 -- 属性攻击1
	atk1 =  4694,
	 -- 属性攻击2
	atk2 =  4694,
	 -- 法力值
	mp =  1930,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[904] = {
	 -- 键
	key =  904,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  121,
	 -- 显示经验
	expShow =  182,
	 -- 每次消耗粉尘
	costPowder =  1439,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  95020,
	 -- 属性攻击1
	atk1 =  4751,
	 -- 属性攻击2
	atk2 =  4751,
	 -- 法力值
	mp =  1945,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[905] = {
	 -- 键
	key =  905,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  123,
	 -- 显示经验
	expShow =  184,
	 -- 每次消耗粉尘
	costPowder =  1452,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  96160,
	 -- 属性攻击1
	atk1 =  4808,
	 -- 属性攻击2
	atk2 =  4808,
	 -- 法力值
	mp =  1960,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[906] = {
	 -- 键
	key =  906,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  124,
	 -- 显示经验
	expShow =  186,
	 -- 每次消耗粉尘
	costPowder =  1465,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  97300,
	 -- 属性攻击1
	atk1 =  4865,
	 -- 属性攻击2
	atk2 =  4865,
	 -- 法力值
	mp =  1975,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[907] = {
	 -- 键
	key =  907,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  125,
	 -- 显示经验
	expShow =  188,
	 -- 每次消耗粉尘
	costPowder =  1477,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  98440,
	 -- 属性攻击1
	atk1 =  4922,
	 -- 属性攻击2
	atk2 =  4922,
	 -- 法力值
	mp =  1990,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[908] = {
	 -- 键
	key =  908,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  127,
	 -- 显示经验
	expShow =  190,
	 -- 每次消耗粉尘
	costPowder =  1490,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  99600,
	 -- 属性攻击1
	atk1 =  4980,
	 -- 属性攻击2
	atk2 =  4980,
	 -- 法力值
	mp =  2005,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[909] = {
	 -- 键
	key =  909,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  128,
	 -- 显示经验
	expShow =  192,
	 -- 每次消耗粉尘
	costPowder =  1503,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  100760,
	 -- 属性攻击1
	atk1 =  5038,
	 -- 属性攻击2
	atk2 =  5038,
	 -- 法力值
	mp =  2020,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[910] = {
	 -- 键
	key =  910,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  130,
	 -- 显示经验
	expShow =  194,
	 -- 每次消耗粉尘
	costPowder =  1516,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  101940,
	 -- 属性攻击1
	atk1 =  5097,
	 -- 属性攻击2
	atk2 =  5097,
	 -- 法力值
	mp =  2035,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[911] = {
	 -- 键
	key =  911,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  131,
	 -- 显示经验
	expShow =  196,
	 -- 每次消耗粉尘
	costPowder =  1528,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  103100,
	 -- 属性攻击1
	atk1 =  5155,
	 -- 属性攻击2
	atk2 =  5155,
	 -- 法力值
	mp =  2050,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[912] = {
	 -- 键
	key =  912,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  132,
	 -- 显示经验
	expShow =  198,
	 -- 每次消耗粉尘
	costPowder =  1541,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  104280,
	 -- 属性攻击1
	atk1 =  5214,
	 -- 属性攻击2
	atk2 =  5214,
	 -- 法力值
	mp =  2065,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[913] = {
	 -- 键
	key =  913,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  134,
	 -- 显示经验
	expShow =  201,
	 -- 每次消耗粉尘
	costPowder =  1554,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  105480,
	 -- 属性攻击1
	atk1 =  5274,
	 -- 属性攻击2
	atk2 =  5274,
	 -- 法力值
	mp =  2080,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[914] = {
	 -- 键
	key =  914,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  135,
	 -- 显示经验
	expShow =  203,
	 -- 每次消耗粉尘
	costPowder =  1567,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  106660,
	 -- 属性攻击1
	atk1 =  5333,
	 -- 属性攻击2
	atk2 =  5333,
	 -- 法力值
	mp =  2095,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[915] = {
	 -- 键
	key =  915,
	 -- 阶段
	stage =  9,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  107860,
	 -- 属性攻击1
	atk1 =  5393,
	 -- 属性攻击2
	atk2 =  5393,
	 -- 法力值
	mp =  2110,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  65107,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  120,
	 -- 光环属性
	Attribute =  {0.37,0.37,0.37,0.37,0.37,0.37,0.37,0.37},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.27,0.27,0.27,0.27}
};

gHaloLevel[1001] = {
	 -- 键
	key =  1001,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  138,
	 -- 显示经验
	expShow =  207,
	 -- 每次消耗粉尘
	costPowder =  1592,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  109060,
	 -- 属性攻击1
	atk1 =  5453,
	 -- 属性攻击2
	atk2 =  5453,
	 -- 法力值
	mp =  2125,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1002] = {
	 -- 键
	key =  1002,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  139,
	 -- 显示经验
	expShow =  209,
	 -- 每次消耗粉尘
	costPowder =  1605,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  110280,
	 -- 属性攻击1
	atk1 =  5514,
	 -- 属性攻击2
	atk2 =  5514,
	 -- 法力值
	mp =  2140,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1003] = {
	 -- 键
	key =  1003,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  141,
	 -- 显示经验
	expShow =  211,
	 -- 每次消耗粉尘
	costPowder =  1618,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  111500,
	 -- 属性攻击1
	atk1 =  5575,
	 -- 属性攻击2
	atk2 =  5575,
	 -- 法力值
	mp =  2155,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1004] = {
	 -- 键
	key =  1004,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  142,
	 -- 显示经验
	expShow =  213,
	 -- 每次消耗粉尘
	costPowder =  1631,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  112720,
	 -- 属性攻击1
	atk1 =  5636,
	 -- 属性攻击2
	atk2 =  5636,
	 -- 法力值
	mp =  2170,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1005] = {
	 -- 键
	key =  1005,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  144,
	 -- 显示经验
	expShow =  215,
	 -- 每次消耗粉尘
	costPowder =  1644,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  113940,
	 -- 属性攻击1
	atk1 =  5697,
	 -- 属性攻击2
	atk2 =  5697,
	 -- 法力值
	mp =  2185,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1006] = {
	 -- 键
	key =  1006,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  145,
	 -- 显示经验
	expShow =  217,
	 -- 每次消耗粉尘
	costPowder =  1656,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  115180,
	 -- 属性攻击1
	atk1 =  5759,
	 -- 属性攻击2
	atk2 =  5759,
	 -- 法力值
	mp =  2200,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1007] = {
	 -- 键
	key =  1007,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  146,
	 -- 显示经验
	expShow =  219,
	 -- 每次消耗粉尘
	costPowder =  1669,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  116420,
	 -- 属性攻击1
	atk1 =  5821,
	 -- 属性攻击2
	atk2 =  5821,
	 -- 法力值
	mp =  2215,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1008] = {
	 -- 键
	key =  1008,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  148,
	 -- 显示经验
	expShow =  222,
	 -- 每次消耗粉尘
	costPowder =  1682,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  117660,
	 -- 属性攻击1
	atk1 =  5883,
	 -- 属性攻击2
	atk2 =  5883,
	 -- 法力值
	mp =  2230,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1009] = {
	 -- 键
	key =  1009,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  149,
	 -- 显示经验
	expShow =  224,
	 -- 每次消耗粉尘
	costPowder =  1695,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  118920,
	 -- 属性攻击1
	atk1 =  5946,
	 -- 属性攻击2
	atk2 =  5946,
	 -- 法力值
	mp =  2245,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1010] = {
	 -- 键
	key =  1010,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  151,
	 -- 显示经验
	expShow =  226,
	 -- 每次消耗粉尘
	costPowder =  1708,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  120180,
	 -- 属性攻击1
	atk1 =  6009,
	 -- 属性攻击2
	atk2 =  6009,
	 -- 法力值
	mp =  2260,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1011] = {
	 -- 键
	key =  1011,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  152,
	 -- 显示经验
	expShow =  228,
	 -- 每次消耗粉尘
	costPowder =  1721,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  121440,
	 -- 属性攻击1
	atk1 =  6072,
	 -- 属性攻击2
	atk2 =  6072,
	 -- 法力值
	mp =  2275,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1012] = {
	 -- 键
	key =  1012,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  153,
	 -- 显示经验
	expShow =  230,
	 -- 每次消耗粉尘
	costPowder =  1733,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  122700,
	 -- 属性攻击1
	atk1 =  6135,
	 -- 属性攻击2
	atk2 =  6135,
	 -- 法力值
	mp =  2290,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1013] = {
	 -- 键
	key =  1013,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  155,
	 -- 显示经验
	expShow =  232,
	 -- 每次消耗粉尘
	costPowder =  1746,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  123980,
	 -- 属性攻击1
	atk1 =  6199,
	 -- 属性攻击2
	atk2 =  6199,
	 -- 法力值
	mp =  2305,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1014] = {
	 -- 键
	key =  1014,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  156,
	 -- 显示经验
	expShow =  234,
	 -- 每次消耗粉尘
	costPowder =  1759,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  125260,
	 -- 属性攻击1
	atk1 =  6263,
	 -- 属性攻击2
	atk2 =  6263,
	 -- 法力值
	mp =  2320,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1015] = {
	 -- 键
	key =  1015,
	 -- 阶段
	stage =  10,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  126560,
	 -- 属性攻击1
	atk1 =  6328,
	 -- 属性攻击2
	atk2 =  6328,
	 -- 法力值
	mp =  2335,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  80212,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  140,
	 -- 光环属性
	Attribute =  {0.4,0.4,0.4,0.4,0.4,0.4,0.4,0.4},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.3,0.3,0.3,0.3}
};

gHaloLevel[1101] = {
	 -- 键
	key =  1101,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  160,
	 -- 显示经验
	expShow =  240,
	 -- 每次消耗粉尘
	costPowder =  1760,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  127880,
	 -- 属性攻击1
	atk1 =  6394,
	 -- 属性攻击2
	atk2 =  6394,
	 -- 法力值
	mp =  2350,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1102] = {
	 -- 键
	key =  1102,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  163,
	 -- 显示经验
	expShow =  245,
	 -- 每次消耗粉尘
	costPowder =  1765,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  129200,
	 -- 属性攻击1
	atk1 =  6460,
	 -- 属性攻击2
	atk2 =  6460,
	 -- 法力值
	mp =  2365,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1103] = {
	 -- 键
	key =  1103,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  166,
	 -- 显示经验
	expShow =  249,
	 -- 每次消耗粉尘
	costPowder =  1770,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  130520,
	 -- 属性攻击1
	atk1 =  6526,
	 -- 属性攻击2
	atk2 =  6526,
	 -- 法力值
	mp =  2380,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1104] = {
	 -- 键
	key =  1104,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  169,
	 -- 显示经验
	expShow =  254,
	 -- 每次消耗粉尘
	costPowder =  1775,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  131860,
	 -- 属性攻击1
	atk1 =  6593,
	 -- 属性攻击2
	atk2 =  6593,
	 -- 法力值
	mp =  2395,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1105] = {
	 -- 键
	key =  1105,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  172,
	 -- 显示经验
	expShow =  258,
	 -- 每次消耗粉尘
	costPowder =  1780,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  133200,
	 -- 属性攻击1
	atk1 =  6660,
	 -- 属性攻击2
	atk2 =  6660,
	 -- 法力值
	mp =  2410,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1106] = {
	 -- 键
	key =  1106,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  175,
	 -- 显示经验
	expShow =  263,
	 -- 每次消耗粉尘
	costPowder =  1785,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  134540,
	 -- 属性攻击1
	atk1 =  6727,
	 -- 属性攻击2
	atk2 =  6727,
	 -- 法力值
	mp =  2425,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1107] = {
	 -- 键
	key =  1107,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  178,
	 -- 显示经验
	expShow =  267,
	 -- 每次消耗粉尘
	costPowder =  1790,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  135900,
	 -- 属性攻击1
	atk1 =  6795,
	 -- 属性攻击2
	atk2 =  6795,
	 -- 法力值
	mp =  2440,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1108] = {
	 -- 键
	key =  1108,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  181,
	 -- 显示经验
	expShow =  272,
	 -- 每次消耗粉尘
	costPowder =  1795,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  137260,
	 -- 属性攻击1
	atk1 =  6863,
	 -- 属性攻击2
	atk2 =  6863,
	 -- 法力值
	mp =  2455,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1109] = {
	 -- 键
	key =  1109,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  184,
	 -- 显示经验
	expShow =  276,
	 -- 每次消耗粉尘
	costPowder =  1800,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  138620,
	 -- 属性攻击1
	atk1 =  6931,
	 -- 属性攻击2
	atk2 =  6931,
	 -- 法力值
	mp =  2470,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1110] = {
	 -- 键
	key =  1110,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  187,
	 -- 显示经验
	expShow =  281,
	 -- 每次消耗粉尘
	costPowder =  1805,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  140000,
	 -- 属性攻击1
	atk1 =  7000,
	 -- 属性攻击2
	atk2 =  7000,
	 -- 法力值
	mp =  2485,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1111] = {
	 -- 键
	key =  1111,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  190,
	 -- 显示经验
	expShow =  285,
	 -- 每次消耗粉尘
	costPowder =  1810,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  141380,
	 -- 属性攻击1
	atk1 =  7069,
	 -- 属性攻击2
	atk2 =  7069,
	 -- 法力值
	mp =  2500,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1112] = {
	 -- 键
	key =  1112,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  193,
	 -- 显示经验
	expShow =  290,
	 -- 每次消耗粉尘
	costPowder =  1815,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  142760,
	 -- 属性攻击1
	atk1 =  7138,
	 -- 属性攻击2
	atk2 =  7138,
	 -- 法力值
	mp =  2515,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1113] = {
	 -- 键
	key =  1113,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  196,
	 -- 显示经验
	expShow =  294,
	 -- 每次消耗粉尘
	costPowder =  1820,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  144160,
	 -- 属性攻击1
	atk1 =  7208,
	 -- 属性攻击2
	atk2 =  7208,
	 -- 法力值
	mp =  2530,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1114] = {
	 -- 键
	key =  1114,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  199,
	 -- 显示经验
	expShow =  299,
	 -- 每次消耗粉尘
	costPowder =  1825,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  145560,
	 -- 属性攻击1
	atk1 =  7278,
	 -- 属性攻击2
	atk2 =  7278,
	 -- 法力值
	mp =  2545,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1115] = {
	 -- 键
	key =  1115,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  202,
	 -- 显示经验
	expShow =  303,
	 -- 每次消耗粉尘
	costPowder =  1830,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  146960,
	 -- 属性攻击1
	atk1 =  7348,
	 -- 属性攻击2
	atk2 =  7348,
	 -- 法力值
	mp =  2560,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1116] = {
	 -- 键
	key =  1116,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  16,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  205,
	 -- 显示经验
	expShow =  308,
	 -- 每次消耗粉尘
	costPowder =  1835,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  148380,
	 -- 属性攻击1
	atk1 =  7419,
	 -- 属性攻击2
	atk2 =  7419,
	 -- 法力值
	mp =  2575,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1117] = {
	 -- 键
	key =  1117,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  17,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  208,
	 -- 显示经验
	expShow =  312,
	 -- 每次消耗粉尘
	costPowder =  1840,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  149800,
	 -- 属性攻击1
	atk1 =  7490,
	 -- 属性攻击2
	atk2 =  7490,
	 -- 法力值
	mp =  2590,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1118] = {
	 -- 键
	key =  1118,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  18,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  211,
	 -- 显示经验
	expShow =  317,
	 -- 每次消耗粉尘
	costPowder =  1845,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  151220,
	 -- 属性攻击1
	atk1 =  7561,
	 -- 属性攻击2
	atk2 =  7561,
	 -- 法力值
	mp =  2605,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1119] = {
	 -- 键
	key =  1119,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  19,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  214,
	 -- 显示经验
	expShow =  321,
	 -- 每次消耗粉尘
	costPowder =  1850,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  152660,
	 -- 属性攻击1
	atk1 =  7633,
	 -- 属性攻击2
	atk2 =  7633,
	 -- 法力值
	mp =  2620,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1120] = {
	 -- 键
	key =  1120,
	 -- 阶段
	stage =  11,
	 -- 等级
	level =  20,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  154100,
	 -- 属性攻击1
	atk1 =  7705,
	 -- 属性攻击2
	atk2 =  7705,
	 -- 法力值
	mp =  2635,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  85000,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  180,
	 -- 光环属性
	Attribute =  {0.43,0.43,0.43,0.43,0.43,0.43,0.43,0.43},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.33,0.33,0.33,0.33}
};

gHaloLevel[1201] = {
	 -- 键
	key =  1201,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  1,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  220,
	 -- 显示经验
	expShow =  330,
	 -- 每次消耗粉尘
	costPowder =  1855,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  155540,
	 -- 属性攻击1
	atk1 =  7777,
	 -- 属性攻击2
	atk2 =  7777,
	 -- 法力值
	mp =  2650,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1202] = {
	 -- 键
	key =  1202,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  2,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  224,
	 -- 显示经验
	expShow =  336,
	 -- 每次消耗粉尘
	costPowder =  1860,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  157000,
	 -- 属性攻击1
	atk1 =  7850,
	 -- 属性攻击2
	atk2 =  7850,
	 -- 法力值
	mp =  2665,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1203] = {
	 -- 键
	key =  1203,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  3,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  228,
	 -- 显示经验
	expShow =  342,
	 -- 每次消耗粉尘
	costPowder =  1865,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  158460,
	 -- 属性攻击1
	atk1 =  7923,
	 -- 属性攻击2
	atk2 =  7923,
	 -- 法力值
	mp =  2680,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1204] = {
	 -- 键
	key =  1204,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  4,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  232,
	 -- 显示经验
	expShow =  348,
	 -- 每次消耗粉尘
	costPowder =  1870,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  159920,
	 -- 属性攻击1
	atk1 =  7996,
	 -- 属性攻击2
	atk2 =  7996,
	 -- 法力值
	mp =  2695,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1205] = {
	 -- 键
	key =  1205,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  5,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  236,
	 -- 显示经验
	expShow =  354,
	 -- 每次消耗粉尘
	costPowder =  1875,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  161400,
	 -- 属性攻击1
	atk1 =  8070,
	 -- 属性攻击2
	atk2 =  8070,
	 -- 法力值
	mp =  2710,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1206] = {
	 -- 键
	key =  1206,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  6,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  240,
	 -- 显示经验
	expShow =  360,
	 -- 每次消耗粉尘
	costPowder =  1880,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  162880,
	 -- 属性攻击1
	atk1 =  8144,
	 -- 属性攻击2
	atk2 =  8144,
	 -- 法力值
	mp =  2725,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1207] = {
	 -- 键
	key =  1207,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  7,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  244,
	 -- 显示经验
	expShow =  366,
	 -- 每次消耗粉尘
	costPowder =  1885,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  164360,
	 -- 属性攻击1
	atk1 =  8218,
	 -- 属性攻击2
	atk2 =  8218,
	 -- 法力值
	mp =  2740,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1208] = {
	 -- 键
	key =  1208,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  8,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  248,
	 -- 显示经验
	expShow =  372,
	 -- 每次消耗粉尘
	costPowder =  1890,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  165860,
	 -- 属性攻击1
	atk1 =  8293,
	 -- 属性攻击2
	atk2 =  8293,
	 -- 法力值
	mp =  2755,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1209] = {
	 -- 键
	key =  1209,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  9,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  252,
	 -- 显示经验
	expShow =  378,
	 -- 每次消耗粉尘
	costPowder =  1895,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  167360,
	 -- 属性攻击1
	atk1 =  8368,
	 -- 属性攻击2
	atk2 =  8368,
	 -- 法力值
	mp =  2770,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1210] = {
	 -- 键
	key =  1210,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  10,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  256,
	 -- 显示经验
	expShow =  384,
	 -- 每次消耗粉尘
	costPowder =  1900,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  168860,
	 -- 属性攻击1
	atk1 =  8443,
	 -- 属性攻击2
	atk2 =  8443,
	 -- 法力值
	mp =  2785,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1211] = {
	 -- 键
	key =  1211,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  11,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  260,
	 -- 显示经验
	expShow =  390,
	 -- 每次消耗粉尘
	costPowder =  1905,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  170380,
	 -- 属性攻击1
	atk1 =  8519,
	 -- 属性攻击2
	atk2 =  8519,
	 -- 法力值
	mp =  2800,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1212] = {
	 -- 键
	key =  1212,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  12,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  264,
	 -- 显示经验
	expShow =  396,
	 -- 每次消耗粉尘
	costPowder =  1910,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  171900,
	 -- 属性攻击1
	atk1 =  8595,
	 -- 属性攻击2
	atk2 =  8595,
	 -- 法力值
	mp =  2815,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1213] = {
	 -- 键
	key =  1213,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  13,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  268,
	 -- 显示经验
	expShow =  402,
	 -- 每次消耗粉尘
	costPowder =  1915,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  173420,
	 -- 属性攻击1
	atk1 =  8671,
	 -- 属性攻击2
	atk2 =  8671,
	 -- 法力值
	mp =  2830,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1214] = {
	 -- 键
	key =  1214,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  14,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  272,
	 -- 显示经验
	expShow =  408,
	 -- 每次消耗粉尘
	costPowder =  1920,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  174960,
	 -- 属性攻击1
	atk1 =  8748,
	 -- 属性攻击2
	atk2 =  8748,
	 -- 法力值
	mp =  2845,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1215] = {
	 -- 键
	key =  1215,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  15,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  276,
	 -- 显示经验
	expShow =  414,
	 -- 每次消耗粉尘
	costPowder =  1925,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  176500,
	 -- 属性攻击1
	atk1 =  8825,
	 -- 属性攻击2
	atk2 =  8825,
	 -- 法力值
	mp =  2860,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1216] = {
	 -- 键
	key =  1216,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  16,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  280,
	 -- 显示经验
	expShow =  420,
	 -- 每次消耗粉尘
	costPowder =  1930,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  178040,
	 -- 属性攻击1
	atk1 =  8902,
	 -- 属性攻击2
	atk2 =  8902,
	 -- 法力值
	mp =  2875,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1217] = {
	 -- 键
	key =  1217,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  17,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  284,
	 -- 显示经验
	expShow =  426,
	 -- 每次消耗粉尘
	costPowder =  1935,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  179600,
	 -- 属性攻击1
	atk1 =  8980,
	 -- 属性攻击2
	atk2 =  8980,
	 -- 法力值
	mp =  2890,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1218] = {
	 -- 键
	key =  1218,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  18,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  288,
	 -- 显示经验
	expShow =  432,
	 -- 每次消耗粉尘
	costPowder =  1940,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  181160,
	 -- 属性攻击1
	atk1 =  9058,
	 -- 属性攻击2
	atk2 =  9058,
	 -- 法力值
	mp =  2905,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1219] = {
	 -- 键
	key =  1219,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  19,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  292,
	 -- 显示经验
	expShow =  438,
	 -- 每次消耗粉尘
	costPowder =  1945,
	 -- 每次消耗令牌
	costGlory =  1,
	 -- 事件权重
	eventWeight =  {{1,55},{2,30},{3,15}},
	 -- 生命值
	hp =  182720,
	 -- 属性攻击1
	atk1 =  9136,
	 -- 属性攻击2
	atk2 =  9136,
	 -- 法力值
	mp =  2920,
	 -- 是否进阶
	isStage =  0,
	 -- 进阶消耗粉尘
	costPowderStage =  0,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  0,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

gHaloLevel[1220] = {
	 -- 键
	key =  1220,
	 -- 阶段
	stage =  12,
	 -- 等级
	level =  20,
	 -- 光环展示
	halo =  6,
	 -- 实际经验
	exp =  0,
	 -- 显示经验
	expShow =  0,
	 -- 每次消耗粉尘
	costPowder =  0,
	 -- 每次消耗令牌
	costGlory =  0,
	 -- 事件权重
	eventWeight =  {},
	 -- 生命值
	hp =  184300,
	 -- 属性攻击1
	atk1 =  9215,
	 -- 属性攻击2
	atk2 =  9215,
	 -- 法力值
	mp =  2935,
	 -- 是否进阶
	isStage =  1,
	 -- 进阶消耗粉尘
	costPowderStage =  90000,
	 -- 进阶消耗（高级令牌）
	costGloryHigh =  220,
	 -- 光环属性
	Attribute =  {0.46,0.46,0.46,0.46,0.46,0.46,0.46,0.46},
	 -- 进阶基础属性
	stageBaseAttribute =  {0.36,0.36,0.36,0.36}
};

return gHaloLevel
