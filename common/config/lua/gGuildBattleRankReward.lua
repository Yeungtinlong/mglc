
-- gGuildBattleRankReward.xlsx 公会战赛季排名奖励表
local gGuildBattleRankReward = {};

-- 数量
gGuildBattleRankReward.count = 8;

-- key数组
gGuildBattleRankReward.keys = {1,2,3,4,5,6,7,8};




gGuildBattleRankReward[1] = {
	 -- 编号
	key =  1,
	 -- 排名
	rank =  {1},
	 -- 奖励
	reward =  {{1,401,800},{1,3301,1500},{2,7401,2},{1,901,100},{7,1101,1}}
};

gGuildBattleRankReward[2] = {
	 -- 编号
	key =  2,
	 -- 排名
	rank =  {2},
	 -- 奖励
	reward =  {{1,401,600},{1,3301,1200},{2,7401,1},{1,901,80},{7,1102,1}}
};

gGuildBattleRankReward[3] = {
	 -- 编号
	key =  3,
	 -- 排名
	rank =  {3},
	 -- 奖励
	reward =  {{1,401,400},{1,3301,800},{1,1801,12},{1,901,60},{7,1103,1}}
};

gGuildBattleRankReward[4] = {
	 -- 编号
	key =  4,
	 -- 排名
	rank =  {4,5},
	 -- 奖励
	reward =  {{1,401,200},{1,3301,600},{1,1801,10},{1,901,40}}
};

gGuildBattleRankReward[5] = {
	 -- 编号
	key =  5,
	 -- 排名
	rank =  {6,10},
	 -- 奖励
	reward =  {{1,401,100},{1,3301,400},{1,1801,8},{1,901,30}}
};

gGuildBattleRankReward[6] = {
	 -- 编号
	key =  6,
	 -- 排名
	rank =  {11,20},
	 -- 奖励
	reward =  {{1,401,80},{1,3301,200},{1,1801,6},{1,901,20}}
};

gGuildBattleRankReward[7] = {
	 -- 编号
	key =  7,
	 -- 排名
	rank =  {21,50},
	 -- 奖励
	reward =  {{1,401,50},{1,3301,100},{1,1801,4},{1,901,10}}
};

gGuildBattleRankReward[8] = {
	 -- 编号
	key =  8,
	 -- 排名
	rank =  {51,100},
	 -- 奖励
	reward =  {{1,401,20},{1,3301,50},{1,1801,2},{1,901,5}}
};

return gGuildBattleRankReward
