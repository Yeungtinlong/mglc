
-- gTarotGift.xlsx 塔罗牌活动礼包表
local gTarotGift = {};

-- 数量
gTarotGift.count = 8;

-- key数组
gTarotGift.keys = {101,102,103,104,105,106,107,108};




gTarotGift[101] = {
	 -- 编号
	key =  101,
	 -- 礼包名
	name =  "龙舟祈愿免费礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  0,
	 -- 现价
	priceNew =  0,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,10},{1,4101,1}}
};

gTarotGift[102] = {
	 -- 编号
	key =  102,
	 -- 礼包名
	name =  "龙舟祈愿幸运礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  12,
	 -- 现价
	priceNew =  6,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,60},{1,4101,5}}
};

gTarotGift[103] = {
	 -- 编号
	key =  103,
	 -- 礼包名
	name =  "龙舟祈愿祝福礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  60,
	 -- 现价
	priceNew =  30,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,300},{1,4101,15}}
};

gTarotGift[104] = {
	 -- 编号
	key =  104,
	 -- 礼包名
	name =  "龙舟祈愿高贵礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  136,
	 -- 现价
	priceNew =  68,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,680},{1,4101,25}}
};

gTarotGift[105] = {
	 -- 编号
	key =  105,
	 -- 礼包名
	name =  "龙舟祈愿闪耀礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  256,
	 -- 现价
	priceNew =  128,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,1280},{1,4101,40}}
};

gTarotGift[106] = {
	 -- 编号
	key =  106,
	 -- 礼包名
	name =  "龙舟祈愿尊贵礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  396,
	 -- 现价
	priceNew =  198,
	 -- 每日限购
	num =  1,
	 -- 奖励
	reward =  {{1,401,1980},{1,4101,55}}
};

gTarotGift[107] = {
	 -- 编号
	key =  107,
	 -- 礼包名
	name =  "龙舟祈愿极品礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  656,
	 -- 现价
	priceNew =  328,
	 -- 每日限购
	num =  2,
	 -- 奖励
	reward =  {{1,401,3280},{1,4101,85}}
};

gTarotGift[108] = {
	 -- 编号
	key =  108,
	 -- 礼包名
	name =  "龙舟祈愿至高礼包",
	 -- 货币类型
	type =  1,
	 -- 原价
	price =  1296,
	 -- 现价
	priceNew =  648,
	 -- 每日限购
	num =  2,
	 -- 奖励
	reward =  {{1,401,6480},{1,4101,170}}
};

return gTarotGift
