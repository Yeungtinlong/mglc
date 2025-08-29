
-- gBlessGift.xlsx 神宠祈福礼包表
local gBlessGift = {};

-- 数量
gBlessGift.count = 7;

-- key数组
gBlessGift.keys = {101,102,103,104,105,106,107};




gBlessGift[101] = {
	 -- 编号
	key =  101,
	 -- 礼包名
	name =  "祈福助力礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  0,
	 -- 现价
	priceNew =  0,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,10},{1,3901,1}}
};

gBlessGift[102] = {
	 -- 编号
	key =  102,
	 -- 礼包名
	name =  "祈福特惠礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  12,
	 -- 现价
	priceNew =  6,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,60},{1,3901,4}}
};

gBlessGift[103] = {
	 -- 编号
	key =  103,
	 -- 礼包名
	name =  "祈福进阶礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  60,
	 -- 现价
	priceNew =  30,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,300},{1,3901,8}}
};

gBlessGift[104] = {
	 -- 编号
	key =  104,
	 -- 礼包名
	name =  "祈福惊喜礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  136,
	 -- 现价
	priceNew =  68,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,680},{1,3901,14}}
};

gBlessGift[105] = {
	 -- 编号
	key =  105,
	 -- 礼包名
	name =  "祈福高级礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  256,
	 -- 现价
	priceNew =  128,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,1280},{1,3901,22}}
};

gBlessGift[106] = {
	 -- 编号
	key =  106,
	 -- 礼包名
	name =  "祈福极品礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  656,
	 -- 现价
	priceNew =  328,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,3280},{1,3901,50}}
};

gBlessGift[107] = {
	 -- 编号
	key =  107,
	 -- 礼包名
	name =  "祈福至尊礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  1296,
	 -- 现价
	priceNew =  648,
	 -- 每日限购
	num =  2,
	 -- 奖励
	reward =  {{1,401,6480},{1,3901,100}}
};

return gBlessGift
