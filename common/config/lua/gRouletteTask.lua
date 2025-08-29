
-- gRouletteTask.xlsx 转盘任务表
local gRouletteTask = {};

-- 数量
gRouletteTask.count = 16;

-- key数组
gRouletteTask.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16};




gRouletteTask[1] = {
	 -- 编号
	key =  1,
	 -- 任务描述
	describe =  "今日签到1次",
	 -- 对应成就类型
	achievementId =  18,
	 -- 目标数量
	num =  1,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  1,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[2] = {
	 -- 编号
	key =  2,
	 -- 任务描述
	describe =  "打开50个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  50,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  1,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[3] = {
	 -- 编号
	key =  3,
	 -- 任务描述
	describe =  "开启3次免费$1",
	 -- 对应成就类型
	achievementId =  22,
	 -- 目标数量
	num =  3,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  1,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[4] = {
	 -- 编号
	key =  4,
	 -- 任务描述
	describe =  "获得1件传说装备",
	 -- 对应成就类型
	achievementId =  12,
	 -- 目标数量
	num =  1,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  1,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[5] = {
	 -- 编号
	key =  5,
	 -- 任务描述
	describe =  "分解50件装备",
	 -- 对应成就类型
	achievementId =  7,
	 -- 目标数量
	num =  50,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  1,
	 -- 互斥分组
	repel =  1
};

gRouletteTask[6] = {
	 -- 编号
	key =  6,
	 -- 任务描述
	describe =  "重铸5次装备",
	 -- 对应成就类型
	achievementId =  9,
	 -- 目标数量
	num =  5,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  1,
	 -- 互斥分组
	repel =  1
};

gRouletteTask[7] = {
	 -- 编号
	key =  7,
	 -- 任务描述
	describe =  "合成5件装备",
	 -- 对应成就类型
	achievementId =  8,
	 -- 目标数量
	num =  5,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  27,
	 -- 互斥分组
	repel =  1
};

gRouletteTask[8] = {
	 -- 编号
	key =  8,
	 -- 任务描述
	describe =  "符石洗练3次",
	 -- 对应成就类型
	achievementId =  37,
	 -- 目标数量
	num =  3,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  25,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[9] = {
	 -- 编号
	key =  9,
	 -- 任务描述
	describe =  "竞技场挑战5次",
	 -- 对应成就类型
	achievementId =  49,
	 -- 目标数量
	num =  5,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  10,
	 -- 互斥分组
	repel =  2
};

gRouletteTask[10] = {
	 -- 编号
	key =  10,
	 -- 任务描述
	describe =  "竞技场挑战胜利3次",
	 -- 对应成就类型
	achievementId =  59,
	 -- 目标数量
	num =  3,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  10,
	 -- 互斥分组
	repel =  2
};

gRouletteTask[11] = {
	 -- 编号
	key =  11,
	 -- 任务描述
	describe =  "光环提升3次",
	 -- 对应成就类型
	achievementId =  60,
	 -- 目标数量
	num =  3,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  10,
	 -- 互斥分组
	repel =  2
};

gRouletteTask[12] = {
	 -- 编号
	key =  12,
	 -- 任务描述
	describe =  "参加2次狩猎",
	 -- 对应成就类型
	achievementId =  41,
	 -- 目标数量
	num =  2,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  15,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[13] = {
	 -- 编号
	key =  13,
	 -- 任务描述
	describe =  "打开5个宠物蛋",
	 -- 对应成就类型
	achievementId =  51,
	 -- 目标数量
	num =  5,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  35,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[14] = {
	 -- 编号
	key =  14,
	 -- 任务描述
	describe =  "钓鱼10次",
	 -- 对应成就类型
	achievementId =  56,
	 -- 目标数量
	num =  10,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  35,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[15] = {
	 -- 编号
	key =  15,
	 -- 任务描述
	describe =  "宠物派遣5次",
	 -- 对应成就类型
	achievementId =  55,
	 -- 目标数量
	num =  5,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  35,
	 -- 互斥分组
	repel =  0
};

gRouletteTask[16] = {
	 -- 编号
	key =  16,
	 -- 任务描述
	describe =  "深渊试练挑战2次",
	 -- 对应成就类型
	achievementId =  33,
	 -- 目标数量
	num =  2,
	 -- 奖励转盘次数
	rouletteCount =  1,
	 -- 出现等级下限（冒险等级）
	showLevel =  50,
	 -- 互斥分组
	repel =  0
};

return gRouletteTask
