
-- gBoxQuality.xlsx 宝箱品质表
local gBoxQuality = {};

-- 数量
gBoxQuality.count = 8;

-- key数组
gBoxQuality.keys = {1,2,3,4,5,103,104,105};




gBoxQuality[1] = {
	 -- 品质
	quality =  1,
	 -- 名称
	name =  "普通",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_1.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_1.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_1.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_gray.png",
	 -- 套装宝箱背景
	iconSuitBg =  "uiTexture/uiIcons/box/bg_boxSuit_gray.png",
	 -- 价格系数
	priceRate =  1,
	 -- 开出装备品质权重
	qualityRate =  {176000,26880,4480,640,0,0}
};

gBoxQuality[2] = {
	 -- 品质
	quality =  2,
	 -- 名称
	name =  "优质",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_2.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_2.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_2.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_green.png",
	 -- 套装宝箱背景
	iconSuitBg =  "uiTexture/uiIcons/box/bg_boxSuit_green.png",
	 -- 价格系数
	priceRate =  2,
	 -- 开出装备品质权重
	qualityRate =  {39540,19200,3840,640,80,8}
};

gBoxQuality[3] = {
	 -- 品质
	quality =  3,
	 -- 名称
	name =  "精美",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_3.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_3.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_3.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_blue.png",
	 -- 套装宝箱背景
	iconSuitBg =  "uiTexture/uiIcons/box/bg_boxSuit_blue.png",
	 -- 价格系数
	priceRate =  4,
	 -- 开出装备品质权重
	qualityRate =  {0,8982,3200,640,80,8}
};

gBoxQuality[4] = {
	 -- 品质
	quality =  4,
	 -- 名称
	name =  "珍贵",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_4.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_4.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_4.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_violet.png",
	 -- 套装宝箱背景
	iconSuitBg =  "uiTexture/uiIcons/box/bg_boxSuit_violet.png",
	 -- 价格系数
	priceRate =  8,
	 -- 开出装备品质权重
	qualityRate =  {0,0,1602,320,80,8}
};

gBoxQuality[5] = {
	 -- 品质
	quality =  5,
	 -- 名称
	name =  "豪华",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_5.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_5.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_5.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_orange.png",
	 -- 套装宝箱背景
	iconSuitBg =  "uiTexture/uiIcons/box/bg_boxSuit_orange.png",
	 -- 价格系数
	priceRate =  16,
	 -- 开出装备品质权重
	qualityRate =  {0,0,0,422,80,8}
};

gBoxQuality[103] = {
	 -- 品质
	quality =  103,
	 -- 名称
	name =  "精美",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_3.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_3.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_3.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_blue.png",
	 -- 套装宝箱背景
	iconSuitBg =  "",
	 -- 价格系数
	priceRate =  1,
	 -- 开出装备品质权重
	qualityRate =  {0,0,0,690,300,10}
};

gBoxQuality[104] = {
	 -- 品质
	quality =  104,
	 -- 名称
	name =  "珍贵",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_4.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_4.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_4.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_violet.png",
	 -- 套装宝箱背景
	iconSuitBg =  "",
	 -- 价格系数
	priceRate =  1,
	 -- 开出装备品质权重
	qualityRate =  {0,0,0,0,950,50}
};

gBoxQuality[105] = {
	 -- 品质
	quality =  105,
	 -- 名称
	name =  "豪华",
	 -- 动画
	animation =  "generated/unit/openBoxAnimation_5.prefab",
	 -- 动画
	animation2 =  "generated/unit/jarAnimation_5.prefab",
	 -- 宝箱图标
	icon =  "uiTexture/uiIcons/box/ui_box_gold_5.png",
	 -- 宝箱背景
	iconBg =  "uiTexture/uiIcons/box/bg_box_orange.png",
	 -- 套装宝箱背景
	iconSuitBg =  "",
	 -- 价格系数
	priceRate =  1,
	 -- 开出装备品质权重
	qualityRate =  {0,0,0,0,0,100}
};

return gBoxQuality
