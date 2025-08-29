
-- gGuildTask.xlsx 公会任务表
local gGuildTask = {};

-- 数量
gGuildTask.count = 5;

-- key数组
gGuildTask.keys = {101,102,103,104,105};




gGuildTask[101] = {
	 -- 编号
	key =  101,
	 -- 任务描述
	describe =  "打开30个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  30,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,80},{10,150},{15,200},{20,250}},
	 -- 公会活跃奖励
	reward2 =  10,
	 -- 普通奖励
	reward3 =  {{1,1401,100}}
};

gGuildTask[102] = {
	 -- 编号
	key =  102,
	 -- 任务描述
	describe =  "打开60个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  60,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,80},{10,150},{15,200},{20,250}},
	 -- 公会活跃奖励
	reward2 =  10,
	 -- 普通奖励
	reward3 =  {{1,1401,100}}
};

gGuildTask[103] = {
	 -- 编号
	key =  103,
	 -- 任务描述
	describe =  "打开90个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  90,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,80},{10,150},{15,200},{20,250}},
	 -- 公会活跃奖励
	reward2 =  10,
	 -- 普通奖励
	reward3 =  {{1,1401,100}}
};

gGuildTask[104] = {
	 -- 编号
	key =  104,
	 -- 任务描述
	describe =  "打开120个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  120,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,80},{10,150},{15,200},{20,250}},
	 -- 公会活跃奖励
	reward2 =  10,
	 -- 普通奖励
	reward3 =  {{1,1401,100}}
};

gGuildTask[105] = {
	 -- 编号
	key =  105,
	 -- 任务描述
	describe =  "打开150个$1",
	 -- 对应成就类型
	achievementId =  6,
	 -- 目标数量
	num =  150,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,80},{10,150},{15,200},{20,250}},
	 -- 公会活跃奖励
	reward2 =  10,
	 -- 普通奖励
	reward3 =  {{1,1401,100}}
};

return gGuildTask
