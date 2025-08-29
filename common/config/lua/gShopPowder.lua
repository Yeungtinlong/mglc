
-- gShopPowder.xlsx 商店粉尘表
local gShopPowder = {};

-- 数量
gShopPowder.count = 3;

-- key数组
gShopPowder.keys = {1,2,3};




gShopPowder[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "1小时离线粉尘",
	 -- 离线时间（小时）
	num =  1,
	 -- 价格（钻石）
	price =  50,
	 -- 图标
	icon =  "uiTexture/shop/powder_1.png"
};

gShopPowder[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "5小时离线粉尘",
	 -- 离线时间（小时）
	num =  5,
	 -- 价格（钻石）
	price =  200,
	 -- 图标
	icon =  "uiTexture/shop/powder_2.png"
};

gShopPowder[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "24小时离线粉尘",
	 -- 离线时间（小时）
	num =  24,
	 -- 价格（钻石）
	price =  500,
	 -- 图标
	icon =  "uiTexture/shop/powder_3.png"
};

return gShopPowder
