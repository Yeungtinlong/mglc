
-- gScuffleBattleCard.xlsx 地下城乱斗效果表
local gScuffleBattleCard = {};

-- 数量
gScuffleBattleCard.count = 60;

-- key数组
gScuffleBattleCard.keys = {10001,10002,10003,10004,10005,10006,10007,10008,11001,11002,11003,11004,11005,11006,11007,11008,11009,11010,11011,11012,11013,11014,11015,11016,11017,11018,11019,11020,11021,11022,11023,20001,20002,20003,20004,20005,20006,20007,21001,21002,21003,21004,21005,21006,21007,21008,21009,21010,21011,21012,21013,21014,21015,21016,21017,21018,21019,21020,21021,21022};




gScuffleBattleCard[10001] = {
	 -- 键
	key =  10001,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【免疫沉默】5秒",
	 -- 效果参数
	effectPara =  {1100041}
};

gScuffleBattleCard[10002] = {
	 -- 键
	key =  10002,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【免疫抑制】5秒",
	 -- 效果参数
	effectPara =  {1100043}
};

gScuffleBattleCard[10003] = {
	 -- 键
	key =  10003,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【免疫禁锢】5秒",
	 -- 效果参数
	effectPara =  {1100045}
};

gScuffleBattleCard[10004] = {
	 -- 键
	key =  10004,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【免疫昏迷】5秒",
	 -- 效果参数
	effectPara =  {1100047}
};

gScuffleBattleCard[10005] = {
	 -- 键
	key =  10005,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【免疫重伤】5秒",
	 -- 效果参数
	effectPara =  {1100049}
};

gScuffleBattleCard[10006] = {
	 -- 键
	key =  10006,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时获得8%最大生命值的护盾",
	 -- 效果参数
	effectPara =  {1100061}
};

gScuffleBattleCard[10007] = {
	 -- 键
	key =  10007,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时对敌方造成700%所有攻击的伤害",
	 -- 效果参数
	effectPara =  {1100065}
};

gScuffleBattleCard[10008] = {
	 -- 键
	key =  10008,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2【所有技能】冷却时间-30%",
	 -- 效果参数
	effectPara =  {1100067}
};

gScuffleBattleCard[11001] = {
	 -- 键
	key =  11001,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2所有攻击+20%",
	 -- 效果参数
	effectPara =  {1100079}
};

gScuffleBattleCard[11002] = {
	 -- 键
	key =  11002,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2物理攻击+25%",
	 -- 效果参数
	effectPara =  {1100080}
};

gScuffleBattleCard[11003] = {
	 -- 键
	key =  11003,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2火焰攻击+25%",
	 -- 效果参数
	effectPara =  {1100081}
};

gScuffleBattleCard[11004] = {
	 -- 键
	key =  11004,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {2,3,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2冰霜攻击+25%",
	 -- 效果参数
	effectPara =  {1100082}
};

gScuffleBattleCard[11005] = {
	 -- 键
	key =  11005,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {3,4},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2毒素攻击+25%",
	 -- 效果参数
	effectPara =  {1100083}
};

gScuffleBattleCard[11006] = {
	 -- 键
	key =  11006,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2急速+20%",
	 -- 效果参数
	effectPara =  {1100084}
};

gScuffleBattleCard[11007] = {
	 -- 键
	key =  11007,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2命中+20%",
	 -- 效果参数
	effectPara =  {1100085}
};

gScuffleBattleCard[11008] = {
	 -- 键
	key =  11008,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2连击+20%",
	 -- 效果参数
	effectPara =  {1100086}
};

gScuffleBattleCard[11009] = {
	 -- 键
	key =  11009,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2暴击+20%",
	 -- 效果参数
	effectPara =  {1100087}
};

gScuffleBattleCard[11010] = {
	 -- 键
	key =  11010,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2连击伤害+30%",
	 -- 效果参数
	effectPara =  {1100088}
};

gScuffleBattleCard[11011] = {
	 -- 键
	key =  11011,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2暴击伤害+30%",
	 -- 效果参数
	effectPara =  {1100089}
};

gScuffleBattleCard[11012] = {
	 -- 键
	key =  11012,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2所有抗性+20%",
	 -- 效果参数
	effectPara =  {1100090}
};

gScuffleBattleCard[11013] = {
	 -- 键
	key =  11013,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2物理抗性+50%",
	 -- 效果参数
	effectPara =  {1100091}
};

gScuffleBattleCard[11014] = {
	 -- 键
	key =  11014,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2火焰抗性+50%",
	 -- 效果参数
	effectPara =  {1100092}
};

gScuffleBattleCard[11015] = {
	 -- 键
	key =  11015,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {2,3,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2冰霜抗性+50%",
	 -- 效果参数
	effectPara =  {1100093}
};

gScuffleBattleCard[11016] = {
	 -- 键
	key =  11016,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {3,4},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2毒素抗性+50%",
	 -- 效果参数
	effectPara =  {1100094}
};

gScuffleBattleCard[11017] = {
	 -- 键
	key =  11017,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2防御+20%",
	 -- 效果参数
	effectPara =  {1100095}
};

gScuffleBattleCard[11018] = {
	 -- 键
	key =  11018,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2韧性+20%",
	 -- 效果参数
	effectPara =  {1100096}
};

gScuffleBattleCard[11019] = {
	 -- 键
	key =  11019,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2闪避+20%",
	 -- 效果参数
	effectPara =  {1100097}
};

gScuffleBattleCard[11020] = {
	 -- 键
	key =  11020,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2格挡+20%",
	 -- 效果参数
	effectPara =  {1100098}
};

gScuffleBattleCard[11021] = {
	 -- 键
	key =  11021,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {11},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时获得15%最大生命值的护盾",
	 -- 效果参数
	effectPara =  {1100062}
};

gScuffleBattleCard[11022] = {
	 -- 键
	key =  11022,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {11},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时对敌方造成1000%所有攻击的伤害",
	 -- 效果参数
	effectPara =  {1100066}
};

gScuffleBattleCard[11023] = {
	 -- 键
	key =  11023,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {1},
	 -- 指定目标
	target =  {11},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2【所有技能】冷却时间-50%",
	 -- 效果参数
	effectPara =  {1100070}
};

gScuffleBattleCard[20001] = {
	 -- 键
	key =  20001,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【沉默】3秒",
	 -- 效果参数
	effectPara =  {1100051}
};

gScuffleBattleCard[20002] = {
	 -- 键
	key =  20002,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【抑制】3秒",
	 -- 效果参数
	effectPara =  {1100053}
};

gScuffleBattleCard[20003] = {
	 -- 键
	key =  20003,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【禁锢】3秒",
	 -- 效果参数
	effectPara =  {1100055}
};

gScuffleBattleCard[20004] = {
	 -- 键
	key =  20004,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【昏迷】3秒",
	 -- 效果参数
	effectPara =  {1100057}
};

gScuffleBattleCard[20005] = {
	 -- 键
	key =  20005,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时【重伤】3秒",
	 -- 效果参数
	effectPara =  {1100059}
};

gScuffleBattleCard[20006] = {
	 -- 键
	key =  20006,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时扣除8%生命值",
	 -- 效果参数
	effectPara =  {1100063}
};

gScuffleBattleCard[20007] = {
	 -- 键
	key =  20007,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2【所有技能】冷却时间+30%",
	 -- 效果参数
	effectPara =  {1100073}
};

gScuffleBattleCard[21001] = {
	 -- 键
	key =  21001,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2所有攻击-20%",
	 -- 效果参数
	effectPara =  {1100099}
};

gScuffleBattleCard[21002] = {
	 -- 键
	key =  21002,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2物理攻击-25%",
	 -- 效果参数
	effectPara =  {1100100}
};

gScuffleBattleCard[21003] = {
	 -- 键
	key =  21003,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2火焰攻击-25%",
	 -- 效果参数
	effectPara =  {1100101}
};

gScuffleBattleCard[21004] = {
	 -- 键
	key =  21004,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {2,3,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2冰霜攻击-25%",
	 -- 效果参数
	effectPara =  {1100102}
};

gScuffleBattleCard[21005] = {
	 -- 键
	key =  21005,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {3,4},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2毒素攻击-25%",
	 -- 效果参数
	effectPara =  {1100103}
};

gScuffleBattleCard[21006] = {
	 -- 键
	key =  21006,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2急速-20%",
	 -- 效果参数
	effectPara =  {1100104}
};

gScuffleBattleCard[21007] = {
	 -- 键
	key =  21007,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2命中-20%",
	 -- 效果参数
	effectPara =  {1100105}
};

gScuffleBattleCard[21008] = {
	 -- 键
	key =  21008,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2连击-20%",
	 -- 效果参数
	effectPara =  {1100106}
};

gScuffleBattleCard[21009] = {
	 -- 键
	key =  21009,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2暴击-20%",
	 -- 效果参数
	effectPara =  {1100107}
};

gScuffleBattleCard[21010] = {
	 -- 键
	key =  21010,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2连击伤害-30%",
	 -- 效果参数
	effectPara =  {1100108}
};

gScuffleBattleCard[21011] = {
	 -- 键
	key =  21011,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2暴击伤害-30%",
	 -- 效果参数
	effectPara =  {1100109}
};

gScuffleBattleCard[21012] = {
	 -- 键
	key =  21012,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2所有抗性-20%",
	 -- 效果参数
	effectPara =  {1100110}
};

gScuffleBattleCard[21013] = {
	 -- 键
	key =  21013,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2物理抗性-50%",
	 -- 效果参数
	effectPara =  {1100111}
};

gScuffleBattleCard[21014] = {
	 -- 键
	key =  21014,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2火焰抗性-50%",
	 -- 效果参数
	effectPara =  {1100112}
};

gScuffleBattleCard[21015] = {
	 -- 键
	key =  21015,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {2,3,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2冰霜抗性-50%",
	 -- 效果参数
	effectPara =  {1100113}
};

gScuffleBattleCard[21016] = {
	 -- 键
	key =  21016,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {3,4},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2毒素抗性-50%",
	 -- 效果参数
	effectPara =  {1100114}
};

gScuffleBattleCard[21017] = {
	 -- 键
	key =  21017,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2防御-20%",
	 -- 效果参数
	effectPara =  {1100115}
};

gScuffleBattleCard[21018] = {
	 -- 键
	key =  21018,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2韧性-20%",
	 -- 效果参数
	effectPara =  {1100116}
};

gScuffleBattleCard[21019] = {
	 -- 键
	key =  21019,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2闪避-20%",
	 -- 效果参数
	effectPara =  {1100117}
};

gScuffleBattleCard[21020] = {
	 -- 键
	key =  21020,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {1,2,3,4,5},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2格挡-20%",
	 -- 效果参数
	effectPara =  {1100118}
};

gScuffleBattleCard[21021] = {
	 -- 键
	key =  21021,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {11},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2进入战斗时扣除15%生命值",
	 -- 效果参数
	effectPara =  {1100064}
};

gScuffleBattleCard[21022] = {
	 -- 键
	key =  21022,
	 -- 互斥分组
	mutexGroup =  0,
	 -- 目标类型
	targetType =  {0},
	 -- 指定目标
	target =  {11},
	 -- 图标
	icon =  "",
	 -- 效果描述
	effectDesc =  "本场$1$2【所有技能】冷却时间+50%",
	 -- 效果参数
	effectPara =  {1100076}
};

return gScuffleBattleCard
