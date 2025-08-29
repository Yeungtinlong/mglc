
-- gGuildBless.xlsx 公会祈福表
local gGuildBless = {};

-- 数量
gGuildBless.count = 3;

-- key数组
gGuildBless.keys = {101,102,103};




gGuildBless[101] = {
	 -- 编号
	key =  101,
	 -- 祈福名称
	name =  "普通祈福",
	 -- 价格类型
	priceType =  1,
	 -- 价格
	price =  1000,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,80},{10,150},{15,200},{20,250}},
	 -- 普通奖励
	reward2 =  {{1,1401,50},{1,501,10}}
};

gGuildBless[102] = {
	 -- 编号
	key =  102,
	 -- 祈福名称
	name =  "高级祈福",
	 -- 价格类型
	priceType =  2,
	 -- 价格
	price =  100,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,160},{10,300},{15,400},{20,500}},
	 -- 普通奖励
	reward2 =  {{1,1401,100},{1,501,30},{1,901,15}}
};

gGuildBless[103] = {
	 -- 编号
	key =  103,
	 -- 祈福名称
	name =  "豪华祈福",
	 -- 价格类型
	priceType =  2,
	 -- 价格
	price =  300,
	 -- 公会经验奖励（随公会等级提升）
	reward1 =  {{5,320},{10,600},{15,800},{20,1000}},
	 -- 普通奖励
	reward2 =  {{1,1401,200},{1,501,60},{1,901,50}}
};

return gGuildBless
