
-- gMonopolyTask.xlsx 大富翁活动任务表
local gMonopolyTask = {};

-- 数量
gMonopolyTask.count = 8;

-- key数组
gMonopolyTask.keys = {101,102,103,104,105,106,107,108};




gMonopolyTask[101] = {
	 -- 编号
	key =  101,
	 -- 任务描述
	describe =  "进行1次签到",
	 -- 对应成就类型
	achievementId =  18,
	 -- 目标数量
	num =  1,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[102] = {
	 -- 编号
	key =  102,
	 -- 任务描述
	describe =  "打开50个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  50,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[103] = {
	 -- 编号
	key =  103,
	 -- 任务描述
	describe =  "获得2件传说装备",
	 -- 对应成就类型
	achievementId =  12,
	 -- 目标数量
	num =  2,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[104] = {
	 -- 编号
	key =  104,
	 -- 任务描述
	describe =  "重铸10次装备",
	 -- 对应成就类型
	achievementId =  9,
	 -- 目标数量
	num =  10,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[105] = {
	 -- 编号
	key =  105,
	 -- 任务描述
	describe =  "竞技场挑战20次",
	 -- 对应成就类型
	achievementId =  49,
	 -- 目标数量
	num =  20,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[106] = {
	 -- 编号
	key =  106,
	 -- 任务描述
	describe =  "竞技场获胜5次",
	 -- 对应成就类型
	achievementId =  59,
	 -- 目标数量
	num =  5,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[107] = {
	 -- 编号
	key =  107,
	 -- 任务描述
	describe =  "公会狩猎挑战2次",
	 -- 对应成就类型
	achievementId =  41,
	 -- 目标数量
	num =  2,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyTask[108] = {
	 -- 编号
	key =  108,
	 -- 任务描述
	describe =  "合成10件装备",
	 -- 对应成就类型
	achievementId =  8,
	 -- 目标数量
	num =  10,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

return gMonopolyTask
