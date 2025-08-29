
-- gServerInterval.xlsx 跨服竞技场表
local gServerInterval = {};

-- 数量
gServerInterval.count = 6;

-- key数组
gServerInterval.keys = {1,2,3,4,5,6};




gServerInterval[1] = {
	 -- 键
	key =  1,
	 -- 玩家排名区间最大
	rankingMax =  5,
	 -- 玩家排名区间最小
	rankingMin =  1,
	 -- 最大能匹配到高于自己当前排名的名次
	pairMax =  5,
	 -- 最低能匹配到低于自己当前排名的名次
	pairMin =  4
};

gServerInterval[2] = {
	 -- 键
	key =  2,
	 -- 玩家排名区间最大
	rankingMax =  14,
	 -- 玩家排名区间最小
	rankingMin =  6,
	 -- 最大能匹配到高于自己当前排名的名次
	pairMax =  5,
	 -- 最低能匹配到低于自己当前排名的名次
	pairMin =  5
};

gServerInterval[3] = {
	 -- 键
	key =  3,
	 -- 玩家排名区间最大
	rankingMax =  49,
	 -- 玩家排名区间最小
	rankingMin =  15,
	 -- 最大能匹配到高于自己当前排名的名次
	pairMax =  10,
	 -- 最低能匹配到低于自己当前排名的名次
	pairMin =  10
};

gServerInterval[4] = {
	 -- 键
	key =  4,
	 -- 玩家排名区间最大
	rankingMax =  99,
	 -- 玩家排名区间最小
	rankingMin =  50,
	 -- 最大能匹配到高于自己当前排名的名次
	pairMax =  20,
	 -- 最低能匹配到低于自己当前排名的名次
	pairMin =  10
};

gServerInterval[5] = {
	 -- 键
	key =  5,
	 -- 玩家排名区间最大
	rankingMax =  199,
	 -- 玩家排名区间最小
	rankingMin =  100,
	 -- 最大能匹配到高于自己当前排名的名次
	pairMax =  50,
	 -- 最低能匹配到低于自己当前排名的名次
	pairMin =  20
};

gServerInterval[6] = {
	 -- 键
	key =  6,
	 -- 玩家排名区间最大
	rankingMax =  300,
	 -- 玩家排名区间最小
	rankingMin =  200,
	 -- 最大能匹配到高于自己当前排名的名次
	pairMax =  50,
	 -- 最低能匹配到低于自己当前排名的名次
	pairMin =  20
};

return gServerInterval
