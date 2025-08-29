
-- gGuildTaskReward.xlsx 公会活跃奖励表
local gGuildTaskReward = {};

-- 数量
gGuildTaskReward.count = 5;

-- key数组
gGuildTaskReward.keys = {1,2,3,4,5};




gGuildTaskReward[1] = {
	 -- 编号
	key =  1,
	 -- 活跃值
	score =  150,
	 -- 奖励
	reward =  {{2,4002,1},{1,1101,2}}
};

gGuildTaskReward[2] = {
	 -- 编号
	key =  2,
	 -- 活跃值
	score =  250,
	 -- 奖励
	reward =  {{1,601,5},{1,2001,2}}
};

gGuildTaskReward[3] = {
	 -- 编号
	key =  3,
	 -- 活跃值
	score =  400,
	 -- 奖励
	reward =  {{1,401,30},{2,3005,1}}
};

gGuildTaskReward[4] = {
	 -- 编号
	key =  4,
	 -- 活跃值
	score =  600,
	 -- 奖励
	reward =  {{1,1801,2},{1,1901,30}}
};

gGuildTaskReward[5] = {
	 -- 编号
	key =  5,
	 -- 活跃值
	score =  750,
	 -- 奖励
	reward =  {{1,401,50},{1,901,30}}
};

return gGuildTaskReward
