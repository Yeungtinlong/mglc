
-- gDayChallengeRank.xlsx 每日Boss挑战排名奖励表
local gDayChallengeRank = {};

-- 数量
gDayChallengeRank.count = 9;

-- key数组
gDayChallengeRank.keys = {1,2,3,4,5,6,7,8,9};




gDayChallengeRank[1] = {
	 -- 键
	key =  1,
	 -- 个人排名
	rank =  {1},
	 -- 个人排名奖励
	reward =  {{1,401,300},{1,601,30},{7,1401,1}}
};

gDayChallengeRank[2] = {
	 -- 键
	key =  2,
	 -- 个人排名
	rank =  {2},
	 -- 个人排名奖励
	reward =  {{1,401,200},{1,601,25}}
};

gDayChallengeRank[3] = {
	 -- 键
	key =  3,
	 -- 个人排名
	rank =  {3},
	 -- 个人排名奖励
	reward =  {{1,401,100},{1,601,20}}
};

gDayChallengeRank[4] = {
	 -- 键
	key =  4,
	 -- 个人排名
	rank =  {4},
	 -- 个人排名奖励
	reward =  {{1,401,80},{1,601,18}}
};

gDayChallengeRank[5] = {
	 -- 键
	key =  5,
	 -- 个人排名
	rank =  {5,10},
	 -- 个人排名奖励
	reward =  {{1,401,60},{1,601,15}}
};

gDayChallengeRank[6] = {
	 -- 键
	key =  6,
	 -- 个人排名
	rank =  {11,20},
	 -- 个人排名奖励
	reward =  {{1,401,50},{1,601,12}}
};

gDayChallengeRank[7] = {
	 -- 键
	key =  7,
	 -- 个人排名
	rank =  {21,50},
	 -- 个人排名奖励
	reward =  {{1,401,30},{1,601,10}}
};

gDayChallengeRank[8] = {
	 -- 键
	key =  8,
	 -- 个人排名
	rank =  {51,100},
	 -- 个人排名奖励
	reward =  {{1,401,20},{1,601,8}}
};

gDayChallengeRank[9] = {
	 -- 键
	key =  9,
	 -- 个人排名
	rank =  {101,1000},
	 -- 个人排名奖励
	reward =  {{1,401,10},{1,601,5}}
};

return gDayChallengeRank
