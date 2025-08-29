
-- gTask.xlsx 任务表
local gTask = {};

-- 数量
gTask.count = 111;

-- key数组
gTask.keys = {100,1,103,104,105,106,107,2,3,4,5,6,7,8,9,10,11,108,12,13,14,101,15,16,17,18,19,20,109,21,22,23,24,25,26,110,27,28,29,30,111,31,32,102,112,33,34,35,36,37,38,39,40,41,42,43,113,44,45,46,47,48,49,50,51,52,53,54,55,56,57,114,58,59,60,61,62,63,64,65,66,115,67,68,69,116,70,71,72,73,74,75,117,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93};




gTask[100] = {
	 -- 编号
	id =  100,
	 -- 任务描述
	describe =  "完成任务",
	 -- 对应成就类型
	type =  100,
	 -- 后置任务
	backTaskId =  0,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1000},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {}
};

gTask[1] = {
	 -- 编号
	id =  1,
	 -- 任务描述
	describe =  "打开1个$1   ",
	 -- 对应成就类型
	type =  6,
	 -- 后置任务
	backTaskId =  103,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,201,500}
};

gTask[103] = {
	 -- 编号
	id =  103,
	 -- 任务描述
	describe =  "穿戴4件装备   ",
	 -- 对应成就类型
	type =  23,
	 -- 后置任务
	backTaskId =  104,
	 -- 目标数量
	number =  4,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,201,500}
};

gTask[104] = {
	 -- 编号
	id =  104,
	 -- 任务描述
	describe =  "分解2件装备   ",
	 -- 对应成就类型
	type =  7,
	 -- 后置任务
	backTaskId =  105,
	 -- 目标数量
	number =  2,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,201,500}
};

gTask[105] = {
	 -- 编号
	id =  105,
	 -- 任务描述
	describe =  "打开5个$1   ",
	 -- 对应成就类型
	type =  6,
	 -- 后置任务
	backTaskId =  106,
	 -- 目标数量
	number =  5,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,201,600}
};

gTask[106] = {
	 -- 编号
	id =  106,
	 -- 任务描述
	describe =  "穿戴2件优秀装备",
	 -- 对应成就类型
	type =  25,
	 -- 后置任务
	backTaskId =  107,
	 -- 目标数量
	number =  2,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,201,600}
};

gTask[107] = {
	 -- 编号
	id =  107,
	 -- 任务描述
	describe =  "打开10个$1   ",
	 -- 对应成就类型
	type =  6,
	 -- 后置任务
	backTaskId =  2,
	 -- 目标数量
	number =  10,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,201,600}
};

gTask[2] = {
	 -- 编号
	id =  2,
	 -- 任务描述
	describe =  "穿戴8件装备   ",
	 -- 对应成就类型
	type =  23,
	 -- 后置任务
	backTaskId =  3,
	 -- 目标数量
	number =  8,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[3] = {
	 -- 编号
	id =  3,
	 -- 任务描述
	describe =  "通过冒险关卡   1-1",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  4,
	 -- 目标数量
	number =  10101,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[4] = {
	 -- 编号
	id =  4,
	 -- 任务描述
	describe =  "通过冒险关卡   1-2",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  5,
	 -- 目标数量
	number =  10102,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[5] = {
	 -- 编号
	id =  5,
	 -- 任务描述
	describe =  "打开5个$1   ",
	 -- 对应成就类型
	type =  6,
	 -- 后置任务
	backTaskId =  6,
	 -- 目标数量
	number =  5,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[6] = {
	 -- 编号
	id =  6,
	 -- 任务描述
	describe =  "$1等级升到3级",
	 -- 对应成就类型
	type =  58,
	 -- 后置任务
	backTaskId =  7,
	 -- 目标数量
	number =  3,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[7] = {
	 -- 编号
	id =  7,
	 -- 任务描述
	describe =  "通过冒险关卡  1-3",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  8,
	 -- 目标数量
	number =  10103,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[8] = {
	 -- 编号
	id =  8,
	 -- 任务描述
	describe =  "打开5个$1   ",
	 -- 对应成就类型
	type =  6,
	 -- 后置任务
	backTaskId =  9,
	 -- 目标数量
	number =  5,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[9] = {
	 -- 编号
	id =  9,
	 -- 任务描述
	describe =  "分解5件装备   ",
	 -- 对应成就类型
	type =  7,
	 -- 后置任务
	backTaskId =  10,
	 -- 目标数量
	number =  5,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[10] = {
	 -- 编号
	id =  10,
	 -- 任务描述
	describe =  "通过冒险关卡   1-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  11,
	 -- 目标数量
	number =  10104,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[11] = {
	 -- 编号
	id =  11,
	 -- 任务描述
	describe =  "$1等级升到4级",
	 -- 对应成就类型
	type =  58,
	 -- 后置任务
	backTaskId =  108,
	 -- 目标数量
	number =  4,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[108] = {
	 -- 编号
	id =  108,
	 -- 任务描述
	describe =  "英雄升级3次   ",
	 -- 对应成就类型
	type =  4,
	 -- 后置任务
	backTaskId =  12,
	 -- 目标数量
	number =  3,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[12] = {
	 -- 编号
	id =  12,
	 -- 任务描述
	describe =  "天赋加点1次   ",
	 -- 对应成就类型
	type =  34,
	 -- 后置任务
	backTaskId =  13,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[13] = {
	 -- 编号
	id =  13,
	 -- 任务描述
	describe =  "打开5个$1   ",
	 -- 对应成就类型
	type =  6,
	 -- 后置任务
	backTaskId =  101,
	 -- 目标数量
	number =  5,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[14] = {
	 -- 编号
	id =  14,
	 -- 任务描述
	describe =  "获得1件传说装备",
	 -- 对应成就类型
	type =  12,
	 -- 后置任务
	backTaskId =  101,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[101] = {
	 -- 编号
	id =  101,
	 -- 任务描述
	describe =  "通过冒险关卡   1-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  16,
	 -- 目标数量
	number =  10105,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[15] = {
	 -- 编号
	id =  15,
	 -- 任务描述
	describe =  "进行1次签到   ",
	 -- 对应成就类型
	type =  18,
	 -- 后置任务
	backTaskId =  16,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,4},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[16] = {
	 -- 编号
	id =  16,
	 -- 任务描述
	describe =  "突破1次$1   ",
	 -- 对应成就类型
	type =  21,
	 -- 后置任务
	backTaskId =  17,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[17] = {
	 -- 编号
	id =  17,
	 -- 任务描述
	describe =  "穿戴4件5级装备",
	 -- 对应成就类型
	type =  24,
	 -- 后置任务
	backTaskId =  18,
	 -- 目标数量
	number =  4,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[18] = {
	 -- 编号
	id =  18,
	 -- 任务描述
	describe =  "通过冒险关卡   2-2",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  19,
	 -- 目标数量
	number =  10202,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[19] = {
	 -- 编号
	id =  19,
	 -- 任务描述
	describe =  "通过冒险关卡   2-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  109,
	 -- 目标数量
	number =  10204,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[20] = {
	 -- 编号
	id =  20,
	 -- 任务描述
	describe =  "购买1个符石宝箱",
	 -- 对应成就类型
	type =  43,
	 -- 后置任务
	backTaskId =  21,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {2,8},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {2,4001,1}
};

gTask[109] = {
	 -- 编号
	id =  109,
	 -- 任务描述
	describe =  "英雄升级7次   ",
	 -- 对应成就类型
	type =  4,
	 -- 后置任务
	backTaskId =  21,
	 -- 目标数量
	number =  7,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {2,4001,1}
};

gTask[21] = {
	 -- 编号
	id =  21,
	 -- 任务描述
	describe =  "镶嵌1个符石   ",
	 -- 对应成就类型
	type =  36,
	 -- 后置任务
	backTaskId =  22,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {2,4001,1}
};

gTask[22] = {
	 -- 编号
	id =  22,
	 -- 任务描述
	describe =  "通过冒险关卡   2-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  23,
	 -- 目标数量
	number =  10205,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {2,4002,1}
};

gTask[23] = {
	 -- 编号
	id =  23,
	 -- 任务描述
	describe =  "通过冒险关卡   2-7",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  24,
	 -- 目标数量
	number =  10207,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[24] = {
	 -- 编号
	id =  24,
	 -- 任务描述
	describe =  "突破2次$1   ",
	 -- 对应成就类型
	type =  21,
	 -- 后置任务
	backTaskId =  25,
	 -- 目标数量
	number =  2,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[25] = {
	 -- 编号
	id =  25,
	 -- 任务描述
	describe =  "通过冒险关卡   3-3",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  26,
	 -- 目标数量
	number =  10303,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[26] = {
	 -- 编号
	id =  26,
	 -- 任务描述
	describe =  "通过冒险关卡   3-6",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  110,
	 -- 目标数量
	number =  10306,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[110] = {
	 -- 编号
	id =  110,
	 -- 任务描述
	describe =  "英雄升级11次   ",
	 -- 对应成就类型
	type =  4,
	 -- 后置任务
	backTaskId =  27,
	 -- 目标数量
	number =  11,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,601,10}
};

gTask[27] = {
	 -- 编号
	id =  27,
	 -- 任务描述
	describe =  "进行1次训练   ",
	 -- 对应成就类型
	type =  5,
	 -- 后置任务
	backTaskId =  28,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,601,10}
};

gTask[28] = {
	 -- 编号
	id =  28,
	 -- 任务描述
	describe =  "通过冒险关卡   3-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  29,
	 -- 目标数量
	number =  10308,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,601,10}
};

gTask[29] = {
	 -- 编号
	id =  29,
	 -- 任务描述
	describe =  "通过冒险关卡   4-3",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  30,
	 -- 目标数量
	number =  10403,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[30] = {
	 -- 编号
	id =  30,
	 -- 任务描述
	describe =  "通过冒险关卡   4-6",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  111,
	 -- 目标数量
	number =  10406,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[111] = {
	 -- 编号
	id =  111,
	 -- 任务描述
	describe =  "玩家等级达到15级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  31,
	 -- 目标数量
	number =  15,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[31] = {
	 -- 编号
	id =  31,
	 -- 任务描述
	describe =  "通过3层信仰高塔",
	 -- 对应成就类型
	type =  3,
	 -- 后置任务
	backTaskId =  32,
	 -- 目标数量
	number =  3,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,602,3}
};

gTask[32] = {
	 -- 编号
	id =  32,
	 -- 任务描述
	describe =  "通过冒险关卡   4-9",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  102,
	 -- 目标数量
	number =  10409,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[102] = {
	 -- 编号
	id =  102,
	 -- 任务描述
	describe =  "通过冒险关卡  4-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  112,
	 -- 目标数量
	number =  10410,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[112] = {
	 -- 编号
	id =  112,
	 -- 任务描述
	describe =  "玩家等级达到17级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  33,
	 -- 目标数量
	number =  17,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[33] = {
	 -- 编号
	id =  33,
	 -- 任务描述
	describe =  "重铸3次装备   ",
	 -- 对应成就类型
	type =  9,
	 -- 后置任务
	backTaskId =  34,
	 -- 目标数量
	number =  3,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[34] = {
	 -- 编号
	id =  34,
	 -- 任务描述
	describe =  "通过10层信仰高塔",
	 -- 对应成就类型
	type =  3,
	 -- 后置任务
	backTaskId =  35,
	 -- 目标数量
	number =  10,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[35] = {
	 -- 编号
	id =  35,
	 -- 任务描述
	describe =  "通过冒险关卡   5-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  36,
	 -- 目标数量
	number =  10504,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[36] = {
	 -- 编号
	id =  36,
	 -- 任务描述
	describe =  "通过冒险关卡   5-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  37,
	 -- 目标数量
	number =  10508,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[37] = {
	 -- 编号
	id =  37,
	 -- 任务描述
	describe =  "通过冒险关卡  5-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  38,
	 -- 目标数量
	number =  10510,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[38] = {
	 -- 编号
	id =  38,
	 -- 任务描述
	describe =  "通过冒险关卡   6-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  39,
	 -- 目标数量
	number =  10604,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[39] = {
	 -- 编号
	id =  39,
	 -- 任务描述
	describe =  "通过冒险关卡   6-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  40,
	 -- 目标数量
	number =  10608,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[40] = {
	 -- 编号
	id =  40,
	 -- 任务描述
	describe =  "通过冒险关卡  6-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  41,
	 -- 目标数量
	number =  10610,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[41] = {
	 -- 编号
	id =  41,
	 -- 任务描述
	describe =  "通过冒险关卡   7-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  42,
	 -- 目标数量
	number =  10704,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[42] = {
	 -- 编号
	id =  42,
	 -- 任务描述
	describe =  "通过冒险关卡   7-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  43,
	 -- 目标数量
	number =  10708,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[43] = {
	 -- 编号
	id =  43,
	 -- 任务描述
	describe =  "通过冒险关卡  7-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  113,
	 -- 目标数量
	number =  10710,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[113] = {
	 -- 编号
	id =  113,
	 -- 任务描述
	describe =  "玩家等级达到25级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  44,
	 -- 目标数量
	number =  25,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[44] = {
	 -- 编号
	id =  44,
	 -- 任务描述
	describe =  "加入1个公会   ",
	 -- 对应成就类型
	type =  42,
	 -- 后置任务
	backTaskId =  45,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1401,200}
};

gTask[45] = {
	 -- 编号
	id =  45,
	 -- 任务描述
	describe =  "参加1次公会狩猎",
	 -- 对应成就类型
	type =  41,
	 -- 后置任务
	backTaskId =  46,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1401,200}
};

gTask[46] = {
	 -- 编号
	id =  46,
	 -- 任务描述
	describe =  "通过20层信仰高塔",
	 -- 对应成就类型
	type =  3,
	 -- 后置任务
	backTaskId =  47,
	 -- 目标数量
	number =  20,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[47] = {
	 -- 编号
	id =  47,
	 -- 任务描述
	describe =  "通过冒险关卡   8-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  48,
	 -- 目标数量
	number =  10804,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[48] = {
	 -- 编号
	id =  48,
	 -- 任务描述
	describe =  "通过冒险关卡   8-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  49,
	 -- 目标数量
	number =  10808,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[49] = {
	 -- 编号
	id =  49,
	 -- 任务描述
	describe =  "通过冒险关卡  8-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  50,
	 -- 目标数量
	number =  10810,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[50] = {
	 -- 编号
	id =  50,
	 -- 任务描述
	describe =  "通过冒险关卡   9-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  51,
	 -- 目标数量
	number =  10904,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[51] = {
	 -- 编号
	id =  51,
	 -- 任务描述
	describe =  "通过冒险关卡   9-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  52,
	 -- 目标数量
	number =  10908,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[52] = {
	 -- 编号
	id =  52,
	 -- 任务描述
	describe =  "通过冒险关卡  9-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  53,
	 -- 目标数量
	number =  10910,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1101,6}
};

gTask[53] = {
	 -- 编号
	id =  53,
	 -- 任务描述
	describe =  "符石洗练2次   ",
	 -- 对应成就类型
	type =  37,
	 -- 后置任务
	backTaskId =  54,
	 -- 目标数量
	number =  2,
	 -- 开启条件
	showCondition =  {2,30},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1101,6}
};

gTask[54] = {
	 -- 编号
	id =  54,
	 -- 任务描述
	describe =  "通过冒险关卡  10-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  55,
	 -- 目标数量
	number =  11004,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[55] = {
	 -- 编号
	id =  55,
	 -- 任务描述
	describe =  "通过冒险关卡  10-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  56,
	 -- 目标数量
	number =  11008,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[56] = {
	 -- 编号
	id =  56,
	 -- 任务描述
	describe =  "通过冒险关卡 10-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  57,
	 -- 目标数量
	number =  11010,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[57] = {
	 -- 编号
	id =  57,
	 -- 任务描述
	describe =  "通过30层信仰高塔",
	 -- 对应成就类型
	type =  3,
	 -- 后置任务
	backTaskId =  114,
	 -- 目标数量
	number =  30,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[114] = {
	 -- 编号
	id =  114,
	 -- 任务描述
	describe =  "玩家等级达到32级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  58,
	 -- 目标数量
	number =  32,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[58] = {
	 -- 编号
	id =  58,
	 -- 任务描述
	describe =  "合成3件装备   ",
	 -- 对应成就类型
	type =  8,
	 -- 后置任务
	backTaskId =  59,
	 -- 目标数量
	number =  3,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[59] = {
	 -- 编号
	id =  59,
	 -- 任务描述
	describe =  "通过冒险关卡  11-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  60,
	 -- 目标数量
	number =  11104,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[60] = {
	 -- 编号
	id =  60,
	 -- 任务描述
	describe =  "通过冒险关卡  11-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  61,
	 -- 目标数量
	number =  11108,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[61] = {
	 -- 编号
	id =  61,
	 -- 任务描述
	describe =  "通过冒险关卡 11-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  62,
	 -- 目标数量
	number =  11110,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1901,50}
};

gTask[62] = {
	 -- 编号
	id =  62,
	 -- 任务描述
	describe =  "通过冒险关卡  12-4",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  63,
	 -- 目标数量
	number =  11204,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[63] = {
	 -- 编号
	id =  63,
	 -- 任务描述
	describe =  "通过冒险关卡  12-8",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  64,
	 -- 目标数量
	number =  11208,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[64] = {
	 -- 编号
	id =  64,
	 -- 任务描述
	describe =  "通过冒险关卡 12-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  65,
	 -- 目标数量
	number =  11210,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1901,50}
};

gTask[65] = {
	 -- 编号
	id =  65,
	 -- 任务描述
	describe =  "通过冒险关卡  13-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  66,
	 -- 目标数量
	number =  11305,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[66] = {
	 -- 编号
	id =  66,
	 -- 任务描述
	describe =  "通过冒险关卡 13-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  115,
	 -- 目标数量
	number =  11310,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,1901,50}
};

gTask[115] = {
	 -- 编号
	id =  115,
	 -- 任务描述
	describe =  "玩家等级达到45级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  67,
	 -- 目标数量
	number =  45,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[67] = {
	 -- 编号
	id =  67,
	 -- 任务描述
	describe =  "黑市购买1次装备",
	 -- 对应成就类型
	type =  39,
	 -- 后置任务
	backTaskId =  68,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[68] = {
	 -- 编号
	id =  68,
	 -- 任务描述
	describe =  "通过冒险关卡  14-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  69,
	 -- 目标数量
	number =  11405,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[69] = {
	 -- 编号
	id =  69,
	 -- 任务描述
	describe =  "通过冒险关卡 14-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  116,
	 -- 目标数量
	number =  11410,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[116] = {
	 -- 编号
	id =  116,
	 -- 任务描述
	describe =  "玩家等级达到50级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  70,
	 -- 目标数量
	number =  50,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,901,50}
};

gTask[70] = {
	 -- 编号
	id =  70,
	 -- 任务描述
	describe =  "强化3次装备   ",
	 -- 对应成就类型
	type =  10,
	 -- 后置任务
	backTaskId =  71,
	 -- 目标数量
	number =  3,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  0,
	 -- 奖励
	reward =  {1,901,50}
};

gTask[71] = {
	 -- 编号
	id =  71,
	 -- 任务描述
	describe =  "通过40层信仰高塔",
	 -- 对应成就类型
	type =  3,
	 -- 后置任务
	backTaskId =  72,
	 -- 目标数量
	number =  40,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[72] = {
	 -- 编号
	id =  72,
	 -- 任务描述
	describe =  "通过冒险关卡   15-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  73,
	 -- 目标数量
	number =  11505,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[73] = {
	 -- 编号
	id =  73,
	 -- 任务描述
	describe =  "通过冒险关卡 15-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  74,
	 -- 目标数量
	number =  11510,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[74] = {
	 -- 编号
	id =  74,
	 -- 任务描述
	describe =  "通过冒险关卡   16-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  75,
	 -- 目标数量
	number =  11605,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[75] = {
	 -- 编号
	id =  75,
	 -- 任务描述
	describe =  "通过冒险关卡 16-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  117,
	 -- 目标数量
	number =  11610,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[117] = {
	 -- 编号
	id =  117,
	 -- 任务描述
	describe =  "玩家等级达到55级",
	 -- 对应成就类型
	type =  57,
	 -- 后置任务
	backTaskId =  76,
	 -- 目标数量
	number =  55,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[76] = {
	 -- 编号
	id =  76,
	 -- 任务描述
	describe =  "进行1次深渊试练",
	 -- 对应成就类型
	type =  33,
	 -- 后置任务
	backTaskId =  77,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[77] = {
	 -- 编号
	id =  77,
	 -- 任务描述
	describe =  "升级1次皮肤   ",
	 -- 对应成就类型
	type =  35,
	 -- 后置任务
	backTaskId =  78,
	 -- 目标数量
	number =  1,
	 -- 开启条件
	showCondition =  {2,60},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[78] = {
	 -- 编号
	id =  78,
	 -- 任务描述
	describe =  "通过冒险关卡   17-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  79,
	 -- 目标数量
	number =  11705,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[79] = {
	 -- 编号
	id =  79,
	 -- 任务描述
	describe =  "通过冒险关卡 17-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  80,
	 -- 目标数量
	number =  11710,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[80] = {
	 -- 编号
	id =  80,
	 -- 任务描述
	describe =  "通过冒险关卡   18-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  81,
	 -- 目标数量
	number =  11805,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[81] = {
	 -- 编号
	id =  81,
	 -- 任务描述
	describe =  "通过冒险关卡 18-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  82,
	 -- 目标数量
	number =  11810,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[82] = {
	 -- 编号
	id =  82,
	 -- 任务描述
	describe =  "通过冒险关卡   19-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  83,
	 -- 目标数量
	number =  11905,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[83] = {
	 -- 编号
	id =  83,
	 -- 任务描述
	describe =  "通过冒险关卡 19-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  84,
	 -- 目标数量
	number =  11910,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[84] = {
	 -- 编号
	id =  84,
	 -- 任务描述
	describe =  "通过冒险关卡   20-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  85,
	 -- 目标数量
	number =  12005,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[85] = {
	 -- 编号
	id =  85,
	 -- 任务描述
	describe =  "通过冒险关卡 20-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  86,
	 -- 目标数量
	number =  12010,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[86] = {
	 -- 编号
	id =  86,
	 -- 任务描述
	describe =  "通过冒险关卡   21-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  87,
	 -- 目标数量
	number =  12105,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[87] = {
	 -- 编号
	id =  87,
	 -- 任务描述
	describe =  "通过冒险关卡 21-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  88,
	 -- 目标数量
	number =  12110,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[88] = {
	 -- 编号
	id =  88,
	 -- 任务描述
	describe =  "通过冒险关卡   22-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  89,
	 -- 目标数量
	number =  12205,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[89] = {
	 -- 编号
	id =  89,
	 -- 任务描述
	describe =  "通过冒险关卡 22-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  90,
	 -- 目标数量
	number =  12210,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[90] = {
	 -- 编号
	id =  90,
	 -- 任务描述
	describe =  "通过冒险关卡   23-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  91,
	 -- 目标数量
	number =  12305,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[91] = {
	 -- 编号
	id =  91,
	 -- 任务描述
	describe =  "通过冒险关卡 23-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  92,
	 -- 目标数量
	number =  12310,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[92] = {
	 -- 编号
	id =  92,
	 -- 任务描述
	describe =  "通过冒险关卡   24-5",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  93,
	 -- 目标数量
	number =  12405,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

gTask[93] = {
	 -- 编号
	id =  93,
	 -- 任务描述
	describe =  "通过冒险关卡 24-10",
	 -- 对应成就类型
	type =  44,
	 -- 后置任务
	backTaskId =  100,
	 -- 目标数量
	number =  12410,
	 -- 开启条件
	showCondition =  {3,1},
	 -- 是否累计
	isCount =  1,
	 -- 奖励
	reward =  {1,401,20}
};

return gTask
