
-- gServerTop.xlsx 跨服竞技场历史最高排名表
local gServerTop = {};

-- 数量
gServerTop.count = 5;

-- key数组
gServerTop.keys = {1,2,3,4,5};




gServerTop[1] = {
	 -- id
	id =  1,
	 -- 历史最高排名区间上限
	rankUp =  1,
	 -- 历史最高排名区间下限
	rankDown =  10,
	 -- 获得奖励组
	reward =  {{1,401,10},{1,2601,20}}
};

gServerTop[2] = {
	 -- id
	id =  2,
	 -- 历史最高排名区间上限
	rankUp =  11,
	 -- 历史最高排名区间下限
	rankDown =  50,
	 -- 获得奖励组
	reward =  {{1,401,3},{1,2601,8}}
};

gServerTop[3] = {
	 -- id
	id =  3,
	 -- 历史最高排名区间上限
	rankUp =  51,
	 -- 历史最高排名区间下限
	rankDown =  100,
	 -- 获得奖励组
	reward =  {{1,401,2},{1,2601,3}}
};

gServerTop[4] = {
	 -- id
	id =  4,
	 -- 历史最高排名区间上限
	rankUp =  101,
	 -- 历史最高排名区间下限
	rankDown =  200,
	 -- 获得奖励组
	reward =  {{1,401,1},{1,2601,2}}
};

gServerTop[5] = {
	 -- id
	id =  5,
	 -- 历史最高排名区间上限
	rankUp =  201,
	 -- 历史最高排名区间下限
	rankDown =  1000,
	 -- 获得奖励组
	reward =  {{1,401,0},{1,2601,1}}
};

return gServerTop
