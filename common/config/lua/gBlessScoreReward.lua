
-- gBlessScoreReward.xlsx 神宠祈福积分奖励表
local gBlessScoreReward = {};

-- 数量
gBlessScoreReward.count = 5;

-- key数组
gBlessScoreReward.keys = {1,2,3,4,5};




gBlessScoreReward[1] = {
	 -- 编号
	key =  1,
	 -- 轮次
	round =  1,
	 -- 顺序
	order =  1,
	 -- 祈福次数
	count =  60,
	 -- 奖励
	reward =  {2,4005,1}
};

gBlessScoreReward[2] = {
	 -- 编号
	key =  2,
	 -- 轮次
	round =  1,
	 -- 顺序
	order =  2,
	 -- 祈福次数
	count =  120,
	 -- 奖励
	reward =  {1,901,500}
};

gBlessScoreReward[3] = {
	 -- 编号
	key =  3,
	 -- 轮次
	round =  1,
	 -- 顺序
	order =  3,
	 -- 祈福次数
	count =  180,
	 -- 奖励
	reward =  {1,1901,500}
};

gBlessScoreReward[4] = {
	 -- 编号
	key =  4,
	 -- 轮次
	round =  1,
	 -- 顺序
	order =  4,
	 -- 祈福次数
	count =  240,
	 -- 奖励
	reward =  {2,7402,1}
};

gBlessScoreReward[5] = {
	 -- 编号
	key =  5,
	 -- 轮次
	round =  1,
	 -- 顺序
	order =  5,
	 -- 祈福次数
	count =  300,
	 -- 奖励
	reward =  {10505,20505,30505,40505,50105,50205}
};

return gBlessScoreReward
