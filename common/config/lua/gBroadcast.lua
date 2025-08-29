
-- gBroadcast.xlsx 广播表
local gBroadcast = {};

-- 数量
gBroadcast.count = 72;

-- key数组
gBroadcast.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,70,71,72};




gBroadcast[1] = {
	 -- 键
	id =  1,
	 -- 描述
	describe =  "今日竞技场与王座之巅还有[color=#ffe54a]$1[/color]分钟进入结算，请各位勇士尽快前往挑战！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  1,
	 -- 触发条件
	triggerCondition =  {{21,30},{21,45},{21,50}},
	 -- 显示条件
	showCondition =  {30,15,10},
	 -- 播报优先级
	showOrder =  1,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[2] = {
	 -- 键
	id =  2,
	 -- 描述
	describe =  "今日竞技场与王座之巅已完成结算，请各位勇士前往领取每日排名奖励！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  1,
	 -- 触发条件
	triggerCondition =  {{22,0},{22,5},{22,10}},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  2,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[3] = {
	 -- 键
	id =  3,
	 -- 描述
	describe =  "本赛季竞技场与王座之巅还有[color=#ffe54a]$1[/color]分钟进入结算，请各位勇士尽快前往挑战！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  1,
	 -- 触发条件
	triggerCondition =  {{21,30},{21,45},{21,50}},
	 -- 显示条件
	showCondition =  {30,15,10},
	 -- 播报优先级
	showOrder =  3,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[4] = {
	 -- 键
	id =  4,
	 -- 描述
	describe =  "本赛季竞技场与王座之巅已完成结算，请各位勇士前往领取赛季排名奖励！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  1,
	 -- 触发条件
	triggerCondition =  {{0,0},{0,5},{0,10}},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  4,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[5] = {
	 -- 键
	id =  5,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在 [color=#94e7ff]$2[/color]竞技场获得[color=#ffe54a]$3[/color]连胜！可喜可贺！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  2,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {3,5},
	 -- 播报优先级
	showOrder =  5,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[6] = {
	 -- 键
	id =  6,
	 -- 描述
	describe =  "天呐！恐怖如斯！恭喜[color=#ffe54a]$1[/color]在 [color=#94e7ff]$2[/color]竞技场获得[color=#ffe54a]$3[/color]连胜！简直难以置信！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  2,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {6,9},
	 -- 播报优先级
	showOrder =  6,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[7] = {
	 -- 键
	id =  7,
	 -- 描述
	describe =  "超越神的杀戮！恭喜[color=#ffe54a]$1[/color]在 [color=#94e7ff]$2[/color]竞技场获得[color=#ffe54a]$3[/color]连胜！快来人去阻止他吧！！！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  2,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {10,99999},
	 -- 播报优先级
	showOrder =  7,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[8] = {
	 -- 键
	id =  8,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在 [color=#94e7ff]$2[/color]竞技场获胜，排名上升至第[color=#ffe54a]$3[/color]名！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  3,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {1,10},
	 -- 播报优先级
	showOrder =  8,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[9] = {
	 -- 键
	id =  9,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]全服首次通过信仰高塔第[color=#ffe54a]$2[/color]层！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  4,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  9,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[10] = {
	 -- 键
	id =  10,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]经过不懈努力通过信仰高塔第[color=#ffe54a]$2[/color]层！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  5,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {50,100,150,200,250,300,350,400,450,500,550,600,650,700,750,800,850,900},
	 -- 播报优先级
	showOrder =  10,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[11] = {
	 -- 键
	id =  11,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]创建了公会[color=#94e7ff]$2[/color]，请有志之士前往相聚！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  6,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  11,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[12] = {
	 -- 键
	id =  12,
	 -- 描述
	describe =  "经过全员不懈努力，公会[color=#94e7ff]$1[/color]等级提升至[color=#ffe54a]$2[/color]级！可喜可贺！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  7,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {4,6,10},
	 -- 播报优先级
	showOrder =  12,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[13] = {
	 -- 键
	id =  13,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]全服首次通过冒险第[color=#ffe54a]$2[/color]章！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  8,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  13,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[14] = {
	 -- 键
	id =  14,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]经过不懈努力通过冒险第[color=#ffe54a]$2[/color]章！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  9,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {10,20,30},
	 -- 播报优先级
	showOrder =  14,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[15] = {
	 -- 键
	id =  15,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]获得[color=#ffe54a]$2[/color]级[color=#94e7ff]$3[/color]！闪闪发光！简直太稀有了！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  10,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {5,12},
	 -- 播报优先级
	showOrder =  15,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[16] = {
	 -- 键
	id =  16,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]获得[color=#ffe54a]$2[/color]级[color=#94e7ff]$3[/color]！简直太稀有了！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  11,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  16,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[17] = {
	 -- 键
	id =  17,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在宠物派遣中获得神话装备[color=#94e7ff]$2[/color]！简直欧气爆棚！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  12,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  17,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[18] = {
	 -- 键
	id =  18,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在钓鱼时获得神话装备[color=#94e7ff]$2[/color]！简直欧气爆棚！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  13,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  18,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[19] = {
	 -- 键
	id =  19,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]开$3获得神话装备[color=#94e7ff]$2[/color]！简直欧气爆棚！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  14,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  19,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[20] = {
	 -- 键
	id =  20,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]获得神话装备[color=#94e7ff]$2[/color]！简直欧气爆棚！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  15,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  20,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[21] = {
	 -- 键
	id =  21,
	 -- 描述
	describe =  "本期王座之巅争霸结束，恭喜[color=#ffe54a]$1[/color]在王座之巅 [color=#94e7ff]$2[/color]战场中获得第1名，获得了众神的瞻仰！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  16,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  21,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[22] = {
	 -- 键
	id =  22,
	 -- 描述
	describe =  "上期王座之巅[color=#94e7ff]$1[/color]第[color=#94e7ff]$2[/color]名[color=#ffe54a]$3[/color]上线了！引来一阵惊呼！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  17,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  22,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[23] = {
	 -- 键
	id =  23,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在王座之巅[color=#94e7ff]$2[/color]战场连胜数人，登顶第1！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  18,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  23,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[24] = {
	 -- 键
	id =  24,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在王座之巅[color=#94e7ff]$2[/color]战场中将[color=#ffe54a]$3[/color]击败，夺得第1！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  19,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  24,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[25] = {
	 -- 键
	id =  25,
	 -- 描述
	describe =  "王座之巅 [color=#94e7ff]$1[/color]战场中，第1名勇士[color=#ffe54a]$2[/color]竟然连续守擂[color=#ffe54a]$3[/color]次，真是所向无敌！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  20,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {1,3,5,10,20,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  25,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[26] = {
	 -- 键
	id =  26,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在王座之巅[color=#94e7ff]$2[/color]战场击败数人，成为第[color=#94e7ff]$3[/color]！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  21,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[27] = {
	 -- 键
	id =  27,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在王座之巅[color=#94e7ff]$2[/color]战场连续击败[color=#94e7ff]$3[/color]人，真是天神下凡！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  22,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {3,5,10,20,30,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[28] = {
	 -- 键
	id =  28,
	 -- 描述
	describe =  "[color=#ffe54a]$1[/color]在[color=#94e7ff]$2[/color]竞技场竟连续[color=#ffe54a]$3[/color]次未被击败！简直是无敌！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  23,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {3,5,10,20,30,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[29] = {
	 -- 键
	id =  29,
	 -- 描述
	describe =  "王座之巅[color=#94e7ff]$1[/color]战场中，第[color=#ffe54a]$2[/color]名勇士[color=#ffe54a]$3[/color]成功守擂[color=#ffe54a]$4[/color]次，真是所向无敌！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  24,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {1,3,5,10,20,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[30] = {
	 -- 键
	id =  30,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]公会首次击杀远征怪物[color=#ffe54a]$2[/color]！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  25,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {19},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[31] = {
	 -- 键
	id =  31,
	 -- 描述
	describe =  "本期远征活动结束，恭喜由[color=#ffe54a]$1[/color]带领的[color=#ffe54a]$2[/color]公会齐心协力之下获得第一名！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  26,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[32] = {
	 -- 键
	id =  32,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在[color=#ffe54a]$2[/color]中钓出[传说][color=#ffe54a]$3[/color]真是神乎其技!",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  27,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[33] = {
	 -- 键
	id =  33,
	 -- 描述
	describe =  "恭喜[color=#FF0000]$1[/color]在[color=#FF0000]$2[/color]中钓出[神话][color=#FF0000]$3[/color]真是神乎其技!",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  28,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[34] = {
	 -- 键
	id =  34,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在[color=#ffe54a]$2[/color]钓鱼时获得神话装备[color=#94e7ff]$3[/color]！简直欧气爆棚！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  29,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  18,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[35] = {
	 -- 键
	id =  35,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在传奇角斗场获胜，排名上升至第[color=#ffe54a]$2[/color]名！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  30,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {1,10},
	 -- 播报优先级
	showOrder =  8,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[36] = {
	 -- 键
	id =  36,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在传奇角斗场获得[color=#ffe54a]$2[/color]连胜！可喜可贺！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  31,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {3,5,10,20,30,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  5,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[37] = {
	 -- 键
	id =  37,
	 -- 描述
	describe =  "[color=#ffe54a]$1[/color]在传奇角斗场竟连续[color=#ffe54a]$2[/color]次未被击败！真是无与伦比！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  32,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {3,5,10,20,30,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[38] = {
	 -- 键
	id =  38,
	 -- 描述
	describe =  "本期传奇竞技场争夺结束，恭喜[color=#ffe54a]$1[/color]获得第1名！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  33,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  21,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[39] = {
	 -- 键
	id =  39,
	 -- 描述
	describe =  "[color=#ffe54a]$1[/color]公会的[color=#ffe54a]$2[/color]强悍无比，在公会战中击败了对手公会第[color=#ffe54a]$3[/color]名的对手！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  34,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[40] = {
	 -- 键
	id =  40,
	 -- 描述
	describe =  "[color=#ffe54a]$1[/color]公会的[color=#ffe54a]$2[/color]勇猛直前，在公会战中连续击败了[color=#ffe54a]$3[/color]名对手！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  35,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {2,3,4},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[41] = {
	 -- 键
	id =  41,
	 -- 描述
	describe =  "本赛季公会战结束，恭喜由[color=#ffe54a]$1[/color]带领的[color=#ffe54a]$2[/color]公会齐心协力之下获得第一名！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  36,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[42] = {
	 -- 键
	id =  42,
	 -- 描述
	describe =  "欢迎来到地下城！开始你的奇妙冒险吧！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  37,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[43] = {
	 -- 键
	id =  43,
	 -- 描述
	describe =  "所有英雄陆续都可以招募加入您的队伍！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[44] = {
	 -- 键
	id =  44,
	 -- 描述
	describe =  "[color=#ffe54a]圣骑士[/color]更擅长[color=#ffe54a]物理[/color]和[color=#ffe54a]火焰[/color]攻击哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[45] = {
	 -- 键
	id =  45,
	 -- 描述
	describe =  "[color=#ffe54a]魔法师[/color]更擅长[color=#ffe54a]火焰[/color]和[color=#ffe54a]冰霜[/color]攻击哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[46] = {
	 -- 键
	id =  46,
	 -- 描述
	describe =  "[color=#ffe54a]暗猎者[/color]更擅长[color=#ffe54a]冰霜[/color]和[color=#ffe54a]毒素[/color]攻击哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[47] = {
	 -- 键
	id =  47,
	 -- 描述
	describe =  "[color=#ffe54a]德鲁伊[/color]更擅长[color=#ffe54a]物理[/color]和[color=#ffe54a]毒素[/color]攻击哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[48] = {
	 -- 键
	id =  48,
	 -- 描述
	describe =  "战力不够高？前期抽取[color=#ffe54a]符石[/color]可以很快提升英雄战力哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[49] = {
	 -- 键
	id =  49,
	 -- 描述
	describe =  "用多余装备投入[color=#ffe54a]训练[/color]，可以获得超多基础属性！战力提升很大！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[50] = {
	 -- 键
	id =  50,
	 -- 描述
	describe =  "背包满了？没关系，我们还有[color=#ffe54a]仓库[/color]可以放！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[51] = {
	 -- 键
	id =  51,
	 -- 描述
	describe =  "普通攻击是[color=#ffe54a]全属性[/color]伤害！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[52] = {
	 -- 键
	id =  52,
	 -- 描述
	describe =  "[color=#ffe54a]符石[/color]要搭配[color=#ffe54a]职业属性[/color]用呦，这样伤害才更高！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[53] = {
	 -- 键
	id =  53,
	 -- 描述
	describe =  "没有[color=#ffe54a]卷轴[/color]怎么办，快来打[color=#ffe54a]信仰高塔[/color]吧！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[54] = {
	 -- 键
	id =  54,
	 -- 描述
	describe =  "[color=#ffe54a]冒险章节[/color]越高，宝箱怪可[color=#ffe54a]突破[/color]的等级越高，获取装备的等级就越高，快来冒险吧！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[55] = {
	 -- 键
	id =  55,
	 -- 描述
	describe =  "没有金币怎么办？去冒险打怪，不论成功失败都有金币奖励！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[56] = {
	 -- 键
	id =  56,
	 -- 描述
	describe =  "冒险战斗会逐步解锁[color=#ffe54a]加速[/color]战斗、[color=#ffe54a]自动[/color]推关和[color=#ffe54a]扫荡[/color]哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[57] = {
	 -- 键
	id =  57,
	 -- 描述
	describe =  "英雄如何[color=#ffe54a]升级[/color]？去冒险战斗（会消耗体力），不论成功失败都有升级经验！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[58] = {
	 -- 键
	id =  58,
	 -- 描述
	describe =  "体力会自动恢复哦",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[59] = {
	 -- 键
	id =  59,
	 -- 描述
	describe =  "攻击属性分四种：物理、火焰、冰霜、毒素！普通攻击【平A】是[color=#ffe54a]四属性之和[/color]！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[60] = {
	 -- 键
	id =  60,
	 -- 描述
	describe =  "天赋技能分[color=#ffe54a]主动[/color]和[color=#ffe54a]被动[/color]。主动技能耗蓝，被动不耗蓝，不要加太多主动技能，可能会蓝不够哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[61] = {
	 -- 键
	id =  61,
	 -- 描述
	describe =  "[color=#ffe54a]急速[/color]提升攻击速度和减少技能CD，也决定了PVP的出手先后！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[62] = {
	 -- 键
	id =  62,
	 -- 描述
	describe =  "[color=#ffe54a]精准[/color]克制闪避和格挡！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[63] = {
	 -- 键
	id =  63,
	 -- 描述
	describe =  "[color=#ffe54a]韧性[/color]克制暴击和连击！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[64] = {
	 -- 键
	id =  64,
	 -- 描述
	describe =  "天赋、装备不会搭配？点击[color=#ffe54a]其他玩家头像[/color]可以参考其他玩家的英雄哦！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[65] = {
	 -- 键
	id =  65,
	 -- 描述
	describe =  "您已成功邀请[color=#ffe54a]$1[/color]名冒险家！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  39,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,999}
};

gBroadcast[66] = {
	 -- 键
	id =  66,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在幸运塔罗牌中获得大奖[color=#ffe54a]$2[/color]！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  40,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,999}
};

gBroadcast[67] = {
	 -- 键
	id =  67,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在幸运塔罗牌中领取了神秘奖励[color=#ff0000]洪荒神翼[/color]！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  41,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,999}
};

gBroadcast[68] = {
	 -- 键
	id =  68,
	 -- 描述
	describe =  "不要轻易添加陌生人微信，谨防诈骗，以免造成财物损失！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[69] = {
	 -- 键
	id =  69,
	 -- 描述
	describe =  "微信游戏圈、公众号有大量的玩法攻略！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[70] = {
	 -- 键
	id =  70,
	 -- 描述
	describe =  "跟其他玩家交流，请加“游戏公告”里面的官方群号，有加群礼包！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  38,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {1,40}
};

gBroadcast[71] = {
	 -- 键
	id =  71,
	 -- 描述
	describe =  "恭喜[color=#ffe54a]$1[/color]在决战恶魔城中，获得了完胜！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  42,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

gBroadcast[72] = {
	 -- 键
	id =  72,
	 -- 描述
	describe =  "在决战恶魔城中，[color=#ffe54a]$1[/color]竟连续获胜了[color=#ffe54a]$2[/color]盘，他会获得冠军吗！",
	 -- 内容
	content =  "",
	 -- 消息类型
	type =  43,
	 -- 触发条件
	triggerCondition =  {},
	 -- 显示条件
	showCondition =  {3,5,10,20,30,40,50,60,70,80,90,100,110,120,130,140,150,160,170,180,190,200,210,220},
	 -- 播报优先级
	showOrder =  0,
	 -- 边框
	frame =  "",
	 -- 广播开启/关闭等级
	functionLv =  {10,999}
};

return gBroadcast
