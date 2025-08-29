
-- gShopSpecialDay.xlsx 每日特价礼包表
local gShopSpecialDay = {};

-- 数量
gShopSpecialDay.count = 5;

-- key数组
gShopSpecialDay.keys = {101,102,103,104,201};




gShopSpecialDay[101] = {
	 -- 键
	key =  101,
	 -- 类型
	type =  0,
	 -- 原价
	price =  0,
	 -- 价格
	priceNew =  0,
	 -- 超值比例
	valueRate =  0,
	 -- 每日限购次数
	buyCount =  1,
	 -- 奖励1
	reward1 =  {{1,401,10},{2,1001,1},{2,4001,1},{1,1101,2}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励2
	reward2 =  {}
};

gShopSpecialDay[102] = {
	 -- 键
	key =  102,
	 -- 类型
	type =  0,
	 -- 原价
	price =  0,
	 -- 价格
	priceNew =  6,
	 -- 超值比例
	valueRate =  5,
	 -- 每日限购次数
	buyCount =  1,
	 -- 奖励1
	reward1 =  {{1,401,60},{2,3005,1},{1,601,15},{1,602,2}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励2
	reward2 =  {}
};

gShopSpecialDay[103] = {
	 -- 键
	key =  103,
	 -- 类型
	type =  0,
	 -- 原价
	price =  0,
	 -- 价格
	priceNew =  12,
	 -- 超值比例
	valueRate =  5,
	 -- 每日限购次数
	buyCount =  1,
	 -- 奖励1
	reward1 =  {{1,401,120},{2,3005,1},{1,1801,12},{1,1901,80}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励2
	reward2 =  {}
};

gShopSpecialDay[104] = {
	 -- 键
	key =  104,
	 -- 类型
	type =  0,
	 -- 原价
	price =  0,
	 -- 价格
	priceNew =  12,
	 -- 超值比例
	valueRate =  5,
	 -- 每日限购次数
	buyCount =  1,
	 -- 奖励1
	reward1 =  {{1,401,120},{2,3006,1},{1,901,60}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励2
	reward2 =  {1,3,711,712,713,714,715}
};

gShopSpecialDay[201] = {
	 -- 键
	key =  201,
	 -- 类型
	type =  1,
	 -- 原价
	price =  30,
	 -- 价格
	priceNew =  18,
	 -- 超值比例
	valueRate =  9,
	 -- 每日限购次数
	buyCount =  1,
	 -- 奖励1
	reward1 =  {},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励2
	reward2 =  {}
};

return gShopSpecialDay
