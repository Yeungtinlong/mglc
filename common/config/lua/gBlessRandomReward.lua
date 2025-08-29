
-- gBlessRandomReward.xlsx 祈福随机奖励表
local gBlessRandomReward = {};

-- 数量
gBlessRandomReward.count = 10;

-- key数组
gBlessRandomReward.keys = {1,2,3,4,5,6,7,8,9,10};




gBlessRandomReward[1] = {
	 -- 编号
	key =  1,
	 -- 奖励
	reward =  {1,3701,5},
	 -- 权重
	weight =  75
};

gBlessRandomReward[2] = {
	 -- 编号
	key =  2,
	 -- 奖励
	reward =  {2,7401,1},
	 -- 权重
	weight =  4
};

gBlessRandomReward[3] = {
	 -- 编号
	key =  3,
	 -- 奖励
	reward =  {1,401,30},
	 -- 权重
	weight =  100
};

gBlessRandomReward[4] = {
	 -- 编号
	key =  4,
	 -- 奖励
	reward =  {1,1901,10},
	 -- 权重
	weight =  100
};

gBlessRandomReward[5] = {
	 -- 编号
	key =  5,
	 -- 奖励
	reward =  {2,4002,1},
	 -- 权重
	weight =  35
};

gBlessRandomReward[6] = {
	 -- 编号
	key =  6,
	 -- 奖励
	reward =  {1,901,6},
	 -- 权重
	weight =  100
};

gBlessRandomReward[7] = {
	 -- 编号
	key =  7,
	 -- 奖励
	reward =  {1,602,1},
	 -- 权重
	weight =  25
};

gBlessRandomReward[8] = {
	 -- 编号
	key =  8,
	 -- 奖励
	reward =  {1,1801,3},
	 -- 权重
	weight =  50
};

gBlessRandomReward[9] = {
	 -- 编号
	key =  9,
	 -- 奖励
	reward =  {2,5002,1},
	 -- 权重
	weight =  25
};

gBlessRandomReward[10] = {
	 -- 编号
	key =  10,
	 -- 奖励
	reward =  {1,3201,5},
	 -- 权重
	weight =  75
};

return gBlessRandomReward
