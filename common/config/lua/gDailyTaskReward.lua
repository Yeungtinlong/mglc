
-- gDailyTaskReward.xlsx 每日活跃任务奖励表
local gDailyTaskReward = {};

-- 数量
gDailyTaskReward.count = 10;

-- key数组
gDailyTaskReward.keys = {101,102,103,104,105,201,202,203,204,205};




gDailyTaskReward[101] = {
	 -- 编号
	key =  101,
	 -- 活跃点数
	score =  20,
	 -- 奖励
	scoreReward =  {2,4002,1},
	 -- 类型
	type =  1
};

gDailyTaskReward[102] = {
	 -- 编号
	key =  102,
	 -- 活跃点数
	score =  40,
	 -- 奖励
	scoreReward =  {1,601,10},
	 -- 类型
	type =  1
};

gDailyTaskReward[103] = {
	 -- 编号
	key =  103,
	 -- 活跃点数
	score =  60,
	 -- 奖励
	scoreReward =  {1,401,50},
	 -- 类型
	type =  1
};

gDailyTaskReward[104] = {
	 -- 编号
	key =  104,
	 -- 活跃点数
	score =  80,
	 -- 奖励
	scoreReward =  {1,901,10},
	 -- 类型
	type =  1
};

gDailyTaskReward[105] = {
	 -- 编号
	key =  105,
	 -- 活跃点数
	score =  100,
	 -- 奖励
	scoreReward =  {1,4401,80},
	 -- 类型
	type =  1
};

gDailyTaskReward[201] = {
	 -- 编号
	key =  201,
	 -- 活跃点数
	score =  100,
	 -- 奖励
	scoreReward =  {1,4201,2},
	 -- 类型
	type =  2
};

gDailyTaskReward[202] = {
	 -- 编号
	key =  202,
	 -- 活跃点数
	score =  250,
	 -- 奖励
	scoreReward =  {1,3801,2},
	 -- 类型
	type =  2
};

gDailyTaskReward[203] = {
	 -- 编号
	key =  203,
	 -- 活跃点数
	score =  400,
	 -- 奖励
	scoreReward =  {1,1901,100},
	 -- 类型
	type =  2
};

gDailyTaskReward[204] = {
	 -- 编号
	key =  204,
	 -- 活跃点数
	score =  650,
	 -- 奖励
	scoreReward =  {1,4302,5},
	 -- 类型
	type =  2
};

gDailyTaskReward[205] = {
	 -- 编号
	key =  205,
	 -- 活跃点数
	score =  900,
	 -- 奖励
	scoreReward =  {1,4401,300},
	 -- 类型
	type =  2
};

return gDailyTaskReward
