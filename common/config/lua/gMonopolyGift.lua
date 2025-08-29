
-- gMonopolyGift.xlsx 大富翁活动礼包表
local gMonopolyGift = {};

-- 数量
gMonopolyGift.count = 8;

-- key数组
gMonopolyGift.keys = {101,102,103,104,105,106,107,108};




gMonopolyGift[101] = {
	 -- 编号
	key =  101,
	 -- 礼包名
	name =  "春光露营助力礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  0,
	 -- 现价
	priceNew =  0,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,10},{1,3401,2}}
};

gMonopolyGift[102] = {
	 -- 编号
	key =  102,
	 -- 礼包名
	name =  "春光露营特惠礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  12,
	 -- 现价
	priceNew =  6,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,60},{1,3401,4}}
};

gMonopolyGift[103] = {
	 -- 编号
	key =  103,
	 -- 礼包名
	name =  "春光露营进阶礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  60,
	 -- 现价
	priceNew =  30,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,300},{1,3401,8}}
};

gMonopolyGift[104] = {
	 -- 编号
	key =  104,
	 -- 礼包名
	name =  "春光露营惊喜礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  136,
	 -- 现价
	priceNew =  68,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,680},{1,3401,14}}
};

gMonopolyGift[105] = {
	 -- 编号
	key =  105,
	 -- 礼包名
	name =  "春光露营高级礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  256,
	 -- 现价
	priceNew =  128,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,1280},{1,3401,22}}
};

gMonopolyGift[106] = {
	 -- 编号
	key =  106,
	 -- 礼包名
	name =  "春光露营豪华礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  396,
	 -- 现价
	priceNew =  198,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,1980},{1,3401,32}}
};

gMonopolyGift[107] = {
	 -- 编号
	key =  107,
	 -- 礼包名
	name =  "春光露营极品礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  656,
	 -- 现价
	priceNew =  328,
	 -- 每日限购
	num =  2,
	 -- 奖励
	reward =  {{1,401,3280},{1,3401,50}}
};

gMonopolyGift[108] = {
	 -- 编号
	key =  108,
	 -- 礼包名
	name =  "春光露营至尊礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  1296,
	 -- 现价
	priceNew =  648,
	 -- 每日限购
	num =  2,
	 -- 奖励
	reward =  {{1,401,6480},{1,3401,100}}
};

return gMonopolyGift
