
-- gTarotTask.xlsx 塔罗牌活动任务表
local gTarotTask = {};

-- 数量
gTarotTask.count = 8;

-- key数组
gTarotTask.keys = {101,102,103,104,105,106,107,108};




gTarotTask[101] = {
	 -- 编号
	key =  101,
	 -- 任务描述
	describe =  "进行1次签到",
	 -- 对应成就类型
	achievementId =  18,
	 -- 目标数量
	num =  1,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[102] = {
	 -- 编号
	key =  102,
	 -- 任务描述
	describe =  "打开30个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  30,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[103] = {
	 -- 编号
	key =  103,
	 -- 任务描述
	describe =  "重铸10次装备",
	 -- 对应成就类型
	achievementId =  9,
	 -- 目标数量
	num =  10,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[104] = {
	 -- 编号
	key =  104,
	 -- 任务描述
	describe =  "竞技场挑战10次",
	 -- 对应成就类型
	achievementId =  49,
	 -- 目标数量
	num =  10,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[105] = {
	 -- 编号
	key =  105,
	 -- 任务描述
	describe =  "公会狩猎2次",
	 -- 对应成就类型
	achievementId =  41,
	 -- 目标数量
	num =  2,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[106] = {
	 -- 编号
	key =  106,
	 -- 任务描述
	describe =  "合成15件装备",
	 -- 对应成就类型
	achievementId =  8,
	 -- 目标数量
	num =  15,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[107] = {
	 -- 编号
	key =  107,
	 -- 任务描述
	describe =  "获得2件传说装备",
	 -- 对应成就类型
	achievementId =  12,
	 -- 目标数量
	num =  2,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

gTarotTask[108] = {
	 -- 编号
	key =  108,
	 -- 任务描述
	describe =  "竞技场获胜5次",
	 -- 对应成就类型
	achievementId =  59,
	 -- 目标数量
	num =  5,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,3}}
};

return gTarotTask
