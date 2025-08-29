
-- gDailyTask.xlsx 每日任务表
local gDailyTask = {};

-- 数量
gDailyTask.count = 12;

-- key数组
gDailyTask.keys = {101,102,103,104,105,106,107,108,109,110,111,112};




gDailyTask[101] = {
	 -- 编号
	key =  101,
	 -- 任务描述
	describe =  "签到1次",
	 -- 对应成就类型
	achievementId =  18,
	 -- 目标数量
	num =  1,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  1,
	 -- 跳转路径
	pathId =  502
};

gDailyTask[102] = {
	 -- 编号
	key =  102,
	 -- 任务描述
	describe =  "分享游戏1次",
	 -- 对应成就类型
	achievementId =  83,
	 -- 目标数量
	num =  1,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  2,
	 -- 跳转路径
	pathId =  1
};

gDailyTask[103] = {
	 -- 编号
	key =  103,
	 -- 任务描述
	describe =  "打开30个宝箱",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  30,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  3,
	 -- 跳转路径
	pathId =  201
};

gDailyTask[104] = {
	 -- 编号
	key =  104,
	 -- 任务描述
	describe =  "分解10件装备",
	 -- 对应成就类型
	achievementId =  7,
	 -- 目标数量
	num =  10,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  4,
	 -- 跳转路径
	pathId =  201
};

gDailyTask[105] = {
	 -- 编号
	key =  105,
	 -- 任务描述
	describe =  "每日商店购买1次",
	 -- 对应成就类型
	achievementId =  84,
	 -- 目标数量
	num =  1,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  5,
	 -- 跳转路径
	pathId =  106
};

gDailyTask[106] = {
	 -- 编号
	key =  106,
	 -- 任务描述
	describe =  "符石抽奖1次",
	 -- 对应成就类型
	achievementId =  43,
	 -- 目标数量
	num =  1,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  6,
	 -- 跳转路径
	pathId =  202
};

gDailyTask[107] = {
	 -- 编号
	key =  107,
	 -- 任务描述
	describe =  "竞技场挑战5次",
	 -- 对应成就类型
	achievementId =  49,
	 -- 目标数量
	num =  5,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  7,
	 -- 跳转路径
	pathId =  402
};

gDailyTask[108] = {
	 -- 编号
	key =  108,
	 -- 任务描述
	describe =  "公会祈福3次",
	 -- 对应成就类型
	achievementId =  70,
	 -- 目标数量
	num =  3,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  8,
	 -- 跳转路径
	pathId =  503
};

gDailyTask[109] = {
	 -- 编号
	key =  109,
	 -- 任务描述
	describe =  "羽翼寻宝3次",
	 -- 对应成就类型
	achievementId =  78,
	 -- 目标数量
	num =  3,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  9,
	 -- 跳转路径
	pathId =  204
};

gDailyTask[110] = {
	 -- 编号
	key =  110,
	 -- 任务描述
	describe =  "打开5个任意品质宠物蛋",
	 -- 对应成就类型
	achievementId =  51,
	 -- 目标数量
	num =  5,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  0,
	 -- 任务排序
	order =  10,
	 -- 跳转路径
	pathId =  205
};

gDailyTask[111] = {
	 -- 编号
	key =  111,
	 -- 任务描述
	describe =  "公会远征挑战2次",
	 -- 对应成就类型
	achievementId =  73,
	 -- 目标数量
	num =  2,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  69,
	 -- 任务排序
	order =  11,
	 -- 跳转路径
	pathId =  504
};

gDailyTask[112] = {
	 -- 编号
	key =  112,
	 -- 任务描述
	describe =  "传奇角斗场获胜1次",
	 -- 对应成就类型
	achievementId =  76,
	 -- 目标数量
	num =  1,
	 -- 任务分值
	score =  15,
	 -- 任务解锁类型
	lockType =  70,
	 -- 任务排序
	order =  12,
	 -- 跳转路径
	pathId =  403
};

return gDailyTask
