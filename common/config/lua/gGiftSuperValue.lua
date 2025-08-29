
-- gGiftSuperValue.xlsx 超值放送表
local gGiftSuperValue = {};

-- 数量
gGiftSuperValue.count = 6;

-- key数组
gGiftSuperValue.keys = {1,2,3,4,5,6};




gGiftSuperValue[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "训练卷轴",
	 -- 原价
	price =  54,
	 -- 现价
	priceNew =  6,
	 -- 超值
	value =  9,
	 -- 商品id
	product =  1001,
	 -- 限时（分钟）
	limit =  4320,
	 -- 奖励
	reward =  {{1,601,48},{1,401,60}}
};

gGiftSuperValue[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "4级符石",
	 -- 原价
	price =  72,
	 -- 现价
	priceNew =  8,
	 -- 超值
	value =  9,
	 -- 商品id
	product =  1002,
	 -- 限时（分钟）
	limit =  4320,
	 -- 奖励
	reward =  {{2,4004,1},{1,401,120}}
};

gGiftSuperValue[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "光环令牌",
	 -- 原价
	price =  108,
	 -- 现价
	priceNew =  12,
	 -- 超值
	value =  9,
	 -- 商品id
	product =  1003,
	 -- 限时（分钟）
	limit =  4320,
	 -- 奖励
	reward =  {{1,2001,24},{1,401,120}}
};

gGiftSuperValue[4] = {
	 -- 键
	key =  4,
	 -- 名称
	name =  "A级宠物蛋",
	 -- 原价
	price =  72,
	 -- 现价
	priceNew =  8,
	 -- 超值
	value =  9,
	 -- 商品id
	product =  1004,
	 -- 限时（分钟）
	limit =  4320,
	 -- 奖励
	reward =  {{2,7401,1},{1,401,70}}
};

gGiftSuperValue[5] = {
	 -- 键
	key =  5,
	 -- 名称
	name =  "宠物食物",
	 -- 原价
	price =  54,
	 -- 现价
	priceNew =  6,
	 -- 超值
	value =  9,
	 -- 商品id
	product =  1005,
	 -- 限时（分钟）
	limit =  4320,
	 -- 奖励
	reward =  {{1,1901,160},{1,401,60}}
};

gGiftSuperValue[6] = {
	 -- 键
	key =  6,
	 -- 名称
	name =  "强化石",
	 -- 原价
	price =  54,
	 -- 现价
	priceNew =  6,
	 -- 超值
	value =  9,
	 -- 商品id
	product =  1006,
	 -- 限时（分钟）
	limit =  4320,
	 -- 奖励
	reward =  {{1,901,96},{1,401,60}}
};

return gGiftSuperValue
