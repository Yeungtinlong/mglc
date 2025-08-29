
-- gSign.xlsx 签到表
local gSign = {};

-- 数量
gSign.count = 7;

-- key数组
gSign.keys = {1,2,3,4,5,6,7};




gSign[1] = {
	 -- 天数
	day =  1,
	 -- 描述
	describe =  "第1天",
	 -- 奖励
	reward =  {{1,401,30}},
	 -- 连续签到奖励
	continueReward =  {}
};

gSign[2] = {
	 -- 天数
	day =  2,
	 -- 描述
	describe =  "第2天",
	 -- 奖励
	reward =  {{2,3005,1}},
	 -- 连续签到奖励
	continueReward =  {}
};

gSign[3] = {
	 -- 天数
	day =  3,
	 -- 描述
	describe =  "第3天",
	 -- 奖励
	reward =  {{1,4401,50}},
	 -- 连续签到奖励
	continueReward =  {2,3005,1}
};

gSign[4] = {
	 -- 天数
	day =  4,
	 -- 描述
	describe =  "第4天",
	 -- 奖励
	reward =  {{1,4201,1}},
	 -- 连续签到奖励
	continueReward =  {}
};

gSign[5] = {
	 -- 天数
	day =  5,
	 -- 描述
	describe =  "第5天",
	 -- 奖励
	reward =  {{1,401,30}},
	 -- 连续签到奖励
	continueReward =  {2,3005,1}
};

gSign[6] = {
	 -- 天数
	day =  6,
	 -- 描述
	describe =  "第6天",
	 -- 奖励
	reward =  {{1,3801,1}},
	 -- 连续签到奖励
	continueReward =  {}
};

gSign[7] = {
	 -- 天数
	day =  7,
	 -- 描述
	describe =  "第7天",
	 -- 奖励
	reward =  {{1,401,100},{1,4201,1},{1,4401,100}},
	 -- 连续签到奖励
	continueReward =  {2,3006,1}
};

return gSign
