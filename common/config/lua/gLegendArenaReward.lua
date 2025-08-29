
-- gLegendArenaReward.xlsx 传奇竞技场奖励表
local gLegendArenaReward = {};

-- 数量
gLegendArenaReward.count = 9;

-- key数组
gLegendArenaReward.keys = {101,102,103,104,105,106,107,108,109};




gLegendArenaReward[101] = {
	 -- 键
	key =  101,
	 -- 排名
	rank =  {1},
	 -- 每日排名奖励
	dayReward =  {{1,401,300},{1,901,100},{1,3601,200}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,2000},{2,4006,1},{1,3602,20},{7,901,1}}
};

gLegendArenaReward[102] = {
	 -- 键
	key =  102,
	 -- 排名
	rank =  {2},
	 -- 每日排名奖励
	dayReward =  {{1,401,200},{1,901,80},{1,3601,150}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,1500},{2,4005,1},{1,3602,19},{7,902,1}}
};

gLegendArenaReward[103] = {
	 -- 键
	key =  103,
	 -- 排名
	rank =  {3},
	 -- 每日排名奖励
	dayReward =  {{1,401,100},{1,901,60},{1,3601,130}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,1000},{2,4004,1},{1,3602,18},{7,903,1}}
};

gLegendArenaReward[104] = {
	 -- 键
	key =  104,
	 -- 排名
	rank =  {4},
	 -- 每日排名奖励
	dayReward =  {{1,401,80},{1,901,40},{1,3601,120}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,800},{2,4004,1},{1,3602,17}}
};

gLegendArenaReward[105] = {
	 -- 键
	key =  105,
	 -- 排名
	rank =  {5,10},
	 -- 每日排名奖励
	dayReward =  {{1,401,60},{1,901,30},{1,3601,110}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,600},{2,4003,1},{1,3602,16}}
};

gLegendArenaReward[106] = {
	 -- 键
	key =  106,
	 -- 排名
	rank =  {11,20},
	 -- 每日排名奖励
	dayReward =  {{1,401,50},{1,901,20},{1,3601,100}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,500},{2,4003,1},{1,3602,15}}
};

gLegendArenaReward[107] = {
	 -- 键
	key =  107,
	 -- 排名
	rank =  {21,50},
	 -- 每日排名奖励
	dayReward =  {{1,401,30},{1,901,15},{1,3601,90}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,300},{2,4003,1},{1,3602,12}}
};

gLegendArenaReward[108] = {
	 -- 键
	key =  108,
	 -- 排名
	rank =  {51,100},
	 -- 每日排名奖励
	dayReward =  {{1,401,20},{1,901,10},{1,3601,60}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,200},{2,4003,1},{1,3602,8}}
};

gLegendArenaReward[109] = {
	 -- 键
	key =  109,
	 -- 排名
	rank =  {101,1000},
	 -- 每日排名奖励
	dayReward =  {{1,401,10},{1,901,5},{1,3601,30}},
	 -- 赛季排名奖励
	seasonReward =  {{1,401,50},{2,4003,1},{1,3602,4}}
};

return gLegendArenaReward
