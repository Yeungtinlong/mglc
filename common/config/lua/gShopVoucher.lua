
-- gShopVoucher.xlsx 代金券充值表
local gShopVoucher = {};

-- 数量
gShopVoucher.count = 6;

-- key数组
gShopVoucher.keys = {1,2,3,4,5,6};




gShopVoucher[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "一些点券",
	 -- 代金券数量
	num =  600,
	 -- 首充赠送数量
	firstNum =  120,
	 -- 价格（RMB）
	price =  6,
	 -- 图标
	icon =  "uiTexture/shop/voucher_1.png"
};

gShopVoucher[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "一捆点券",
	 -- 代金券数量
	num =  3000,
	 -- 首充赠送数量
	firstNum =  600,
	 -- 价格（RMB）
	price =  30,
	 -- 图标
	icon =  "uiTexture/shop/voucher_2.png"
};

gShopVoucher[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "一堆点券",
	 -- 代金券数量
	num =  6800,
	 -- 首充赠送数量
	firstNum =  1360,
	 -- 价格（RMB）
	price =  68,
	 -- 图标
	icon =  "uiTexture/shop/voucher_3.png"
};

gShopVoucher[4] = {
	 -- 键
	key =  4,
	 -- 名称
	name =  "一袋点券",
	 -- 代金券数量
	num =  12800,
	 -- 首充赠送数量
	firstNum =  2560,
	 -- 价格（RMB）
	price =  128,
	 -- 图标
	icon =  "uiTexture/shop/voucher_4.png"
};

gShopVoucher[5] = {
	 -- 键
	key =  5,
	 -- 名称
	name =  "一箱点券",
	 -- 代金券数量
	num =  32800,
	 -- 首充赠送数量
	firstNum =  6560,
	 -- 价格（RMB）
	price =  328,
	 -- 图标
	icon =  "uiTexture/shop/voucher_5.png"
};

gShopVoucher[6] = {
	 -- 键
	key =  6,
	 -- 名称
	name =  "一车点券",
	 -- 代金券数量
	num =  64800,
	 -- 首充赠送数量
	firstNum =  12960,
	 -- 价格（RMB）
	price =  648,
	 -- 图标
	icon =  "uiTexture/shop/voucher_6.png"
};

return gShopVoucher
