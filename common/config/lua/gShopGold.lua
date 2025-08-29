
-- gShopGold.xlsx 商店金币表
local gShopGold = {};

-- 数量
gShopGold.count = 3;

-- key数组
gShopGold.keys = {1,2,3};




gShopGold[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "5小时离线金币",
	 -- 离线时间（小时）
	num =  5,
	 -- 价格（钻石）
	price =  50,
	 -- 图标
	icon =  "uiTexture/shop/gold_1.png"
};

gShopGold[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "25小时离线金币",
	 -- 离线时间（小时）
	num =  25,
	 -- 价格（钻石）
	price =  200,
	 -- 图标
	icon =  "uiTexture/shop/gold_2.png"
};

gShopGold[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "60小时离线金币",
	 -- 离线时间（小时）
	num =  60,
	 -- 价格（钻石）
	price =  500,
	 -- 图标
	icon =  "uiTexture/shop/gold_3.png"
};

return gShopGold
