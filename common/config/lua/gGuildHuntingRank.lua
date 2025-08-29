
-- gGuildHuntingRank.xlsx 狩猎排名奖励表
local gGuildHuntingRank = {};

-- 数量
gGuildHuntingRank.count = 9;

-- key数组
gGuildHuntingRank.keys = {1,2,3,4,5,6,7,8,9};




gGuildHuntingRank[1] = {
	 -- 键
	key =  1,
	 -- 个人排名
	rank =  {1},
	 -- 个人排名奖励
	reward =  {{1,1401,1500},{1,401,300},{1,1101,20},{7,301,1}},
	 -- 公会排名
	rankGuild =  {1},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,300},{1,401,60},{2,4001,10}}
};

gGuildHuntingRank[2] = {
	 -- 键
	key =  2,
	 -- 个人排名
	rank =  {2},
	 -- 个人排名奖励
	reward =  {{1,1401,1000},{1,401,200},{1,1101,16}},
	 -- 公会排名
	rankGuild =  {2},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,200},{1,401,40},{2,4001,8}}
};

gGuildHuntingRank[3] = {
	 -- 键
	key =  3,
	 -- 个人排名
	rank =  {3},
	 -- 个人排名奖励
	reward =  {{1,1401,500},{1,401,100},{1,1101,14}},
	 -- 公会排名
	rankGuild =  {3},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,100},{1,401,30},{2,4001,7}}
};

gGuildHuntingRank[4] = {
	 -- 键
	key =  4,
	 -- 个人排名
	rank =  {4},
	 -- 个人排名奖励
	reward =  {{1,1401,400},{1,401,80},{1,1101,12}},
	 -- 公会排名
	rankGuild =  {4},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,80},{1,401,20},{2,4001,6}}
};

gGuildHuntingRank[5] = {
	 -- 键
	key =  5,
	 -- 个人排名
	rank =  {5,10},
	 -- 个人排名奖励
	reward =  {{1,1401,300},{1,401,60},{1,1101,10}},
	 -- 公会排名
	rankGuild =  {5},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,60},{1,401,20},{2,4001,5}}
};

gGuildHuntingRank[6] = {
	 -- 键
	key =  6,
	 -- 个人排名
	rank =  {11,20},
	 -- 个人排名奖励
	reward =  {{1,1401,250},{1,401,50},{1,1101,8}},
	 -- 公会排名
	rankGuild =  {6,10},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,50},{1,401,15},{2,4001,4}}
};

gGuildHuntingRank[7] = {
	 -- 键
	key =  7,
	 -- 个人排名
	rank =  {21,50},
	 -- 个人排名奖励
	reward =  {{1,1401,200},{1,401,40},{1,1101,6}},
	 -- 公会排名
	rankGuild =  {11,15},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,40},{1,401,15},{2,4001,4}}
};

gGuildHuntingRank[8] = {
	 -- 键
	key =  8,
	 -- 个人排名
	rank =  {51,100},
	 -- 个人排名奖励
	reward =  {{1,1401,150},{1,401,30},{1,1101,4}},
	 -- 公会排名
	rankGuild =  {16,20},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,30},{1,401,10},{2,4001,3}}
};

gGuildHuntingRank[9] = {
	 -- 键
	key =  9,
	 -- 个人排名
	rank =  {101,9999},
	 -- 个人排名奖励
	reward =  {{1,1401,50},{1,401,10},{1,1101,2}},
	 -- 公会排名
	rankGuild =  {20,9999},
	 -- 公会排名奖励
	rewardGuild =  {{1,1401,10},{1,401,10},{2,4001,3}}
};

return gGuildHuntingRank
