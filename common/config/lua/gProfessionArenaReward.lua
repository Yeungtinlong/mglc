
-- gProfessionArenaReward.xlsx 跨职业竞技场奖励表
local gProfessionArenaReward = {};

-- 数量
gProfessionArenaReward.count = 9;

-- key数组
gProfessionArenaReward.keys = {101,102,103,104,105,106,107,108,109};




gProfessionArenaReward[101] = {
	 -- 键
	key =  101,
	 -- 排名
	rank =  {1},
	 -- 每日排名奖励
	dayReward =  {{1,401,300},{1,2001,15},{1,3701,100}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,2000},{1,4201,10},{1,3801,20},{7,1701,1}}
};

gProfessionArenaReward[102] = {
	 -- 键
	key =  102,
	 -- 排名
	rank =  {2},
	 -- 每日排名奖励
	dayReward =  {{1,401,200},{1,2001,12},{1,3701,80}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,1500},{1,4201,8},{1,3801,15}}
};

gProfessionArenaReward[103] = {
	 -- 键
	key =  103,
	 -- 排名
	rank =  {3},
	 -- 每日排名奖励
	dayReward =  {{1,401,100},{1,2001,10},{1,3701,60}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,1000},{1,4201,7},{1,3801,10}}
};

gProfessionArenaReward[104] = {
	 -- 键
	key =  104,
	 -- 排名
	rank =  {4,6},
	 -- 每日排名奖励
	dayReward =  {{1,401,80},{1,2001,8},{1,3701,50}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,800},{1,4201,6},{1,3801,8}}
};

gProfessionArenaReward[105] = {
	 -- 键
	key =  105,
	 -- 排名
	rank =  {7,10},
	 -- 每日排名奖励
	dayReward =  {{1,401,60},{1,2001,6},{1,3701,40}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,600},{1,4201,5},{1,3801,6}}
};

gProfessionArenaReward[106] = {
	 -- 键
	key =  106,
	 -- 排名
	rank =  {11,20},
	 -- 每日排名奖励
	dayReward =  {{1,401,50},{1,2001,4},{1,3701,30}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,500},{1,4201,4},{1,3801,5}}
};

gProfessionArenaReward[107] = {
	 -- 键
	key =  107,
	 -- 排名
	rank =  {21,50},
	 -- 每日排名奖励
	dayReward =  {{1,401,30},{1,2001,3},{1,3701,20}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,300},{1,4201,3},{1,3801,4}}
};

gProfessionArenaReward[108] = {
	 -- 键
	key =  108,
	 -- 排名
	rank =  {51,100},
	 -- 每日排名奖励
	dayReward =  {{1,401,20},{1,2001,2},{1,3701,10}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,200},{1,4201,2},{1,3801,3}}
};

gProfessionArenaReward[109] = {
	 -- 键
	key =  109,
	 -- 排名
	rank =  {101,1000},
	 -- 每日排名奖励
	dayReward =  {{1,401,10},{1,2001,1},{1,3701,5}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,50},{1,4201,1},{1,3801,2}}
};

return gProfessionArenaReward
