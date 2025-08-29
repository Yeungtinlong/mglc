
-- gGuildExpeditionRank.xlsx 公会远征排名奖励表
local gGuildExpeditionRank = {};

-- 数量
gGuildExpeditionRank.count = 9;

-- key数组
gGuildExpeditionRank.keys = {1,2,3,4,5,6,7,8,9};




gGuildExpeditionRank[1] = {
	 -- 键
	key =  1,
	 -- 公会排名
	rankGuild =  {1},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,300},{1,2801,1500},{2,4004,1},{1,901,100},{7,801,1}}
};

gGuildExpeditionRank[2] = {
	 -- 键
	key =  2,
	 -- 公会排名
	rankGuild =  {2},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,200},{1,2801,1200},{2,4003,2},{1,901,80}}
};

gGuildExpeditionRank[3] = {
	 -- 键
	key =  3,
	 -- 公会排名
	rankGuild =  {3},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,100},{1,2801,800},{2,4003,2},{1,901,60}}
};

gGuildExpeditionRank[4] = {
	 -- 键
	key =  4,
	 -- 公会排名
	rankGuild =  {4,5},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,80},{1,2801,600},{2,4003,1},{1,901,40}}
};

gGuildExpeditionRank[5] = {
	 -- 键
	key =  5,
	 -- 公会排名
	rankGuild =  {6,10},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,60},{1,2801,400},{2,4002,1},{1,901,30}}
};

gGuildExpeditionRank[6] = {
	 -- 键
	key =  6,
	 -- 公会排名
	rankGuild =  {11,20},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,50},{1,2801,300},{2,4002,1},{1,901,20}}
};

gGuildExpeditionRank[7] = {
	 -- 键
	key =  7,
	 -- 公会排名
	rankGuild =  {21,35},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,40},{1,2801,200},{2,4001,1},{1,901,15}}
};

gGuildExpeditionRank[8] = {
	 -- 键
	key =  8,
	 -- 公会排名
	rankGuild =  {36,50},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,30},{1,2801,100},{2,4001,1},{1,901,10}}
};

gGuildExpeditionRank[9] = {
	 -- 键
	key =  9,
	 -- 公会排名
	rankGuild =  {51,100},
	 -- 公会排名奖励
	rewardGuild =  {{1,401,20},{1,2801,50},{2,4001,1},{1,901,5}}
};

return gGuildExpeditionRank
