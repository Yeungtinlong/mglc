
-- gSevenDayReward.xlsx 七天任务奖励表
local gSevenDayReward = {};

-- 数量
gSevenDayReward.count = 8;

-- key数组
gSevenDayReward.keys = {1,2,3,4,5,6,7,8};




gSevenDayReward[1] = {
	 -- 编号
	key =  1,
	 -- 积分节点
	score =  100,
	 -- 奖励
	reward =  {{1,401,50},{1,601,3},{2,4001,3}}
};

gSevenDayReward[2] = {
	 -- 编号
	key =  2,
	 -- 积分节点
	score =  200,
	 -- 奖励
	reward =  {{1,401,60},{1,1701,1},{2,3005,1}}
};

gSevenDayReward[3] = {
	 -- 编号
	key =  3,
	 -- 积分节点
	score =  300,
	 -- 奖励
	reward =  {{10304,20304,30304,40304}}
};

gSevenDayReward[4] = {
	 -- 编号
	key =  4,
	 -- 积分节点
	score =  400,
	 -- 奖励
	reward =  {{1,401,70},{1,2002,1},{1,1801,3}}
};

gSevenDayReward[5] = {
	 -- 编号
	key =  5,
	 -- 积分节点
	score =  500,
	 -- 奖励
	reward =  {{1,401,80},{1,1901,10},{2,3006,1}}
};

gSevenDayReward[6] = {
	 -- 编号
	key =  6,
	 -- 积分节点
	score =  700,
	 -- 奖励
	reward =  {{2,4005,1}}
};

gSevenDayReward[7] = {
	 -- 编号
	key =  7,
	 -- 积分节点
	score =  1000,
	 -- 奖励
	reward =  {{1,401,100},{1,901,10},{2,5001,3}}
};

gSevenDayReward[8] = {
	 -- 编号
	key =  8,
	 -- 积分节点
	score =  1300,
	 -- 奖励
	reward =  {{104,204,304,404,504}}
};

return gSevenDayReward
