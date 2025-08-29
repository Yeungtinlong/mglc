
-- gBoxFree.xlsx 免费宝箱表
local gBoxFree = {};

-- 数量
gBoxFree.count = 3;

-- key数组
gBoxFree.keys = {1,2,3};




gBoxFree[1] = {
	 -- 键
	key =  1,
	 -- 首次开启倒计时（秒）
	firstTime =  300,
	 -- 开启倒计时（秒）
	time =  14400,
	 -- 出现部位权重
	partRate =  {{1,100},{2,100},{3,100},{4,100},{5,100},{6,100},{7,100},{8,100}},
	 -- 宝箱品质
	qualityId =  103,
	 -- 背景光效
	bgProUrl =  "uiTexture/uiIcons/box/ui_freebox_pro_1.png"
};

gBoxFree[2] = {
	 -- 键
	key =  2,
	 -- 首次开启倒计时（秒）
	firstTime =  1200,
	 -- 开启倒计时（秒）
	time =  43200,
	 -- 出现部位权重
	partRate =  {{1,100},{2,100},{3,100},{4,100},{5,100},{6,100},{7,100},{8,100}},
	 -- 宝箱品质
	qualityId =  104,
	 -- 背景光效
	bgProUrl =  "uiTexture/uiIcons/box/ui_freebox_pro_2.png"
};

gBoxFree[3] = {
	 -- 键
	key =  3,
	 -- 首次开启倒计时（秒）
	firstTime =  3600,
	 -- 开启倒计时（秒）
	time =  172800,
	 -- 出现部位权重
	partRate =  {{1,100},{2,100},{3,100},{4,100},{5,100},{6,100},{7,100},{8,100}},
	 -- 宝箱品质
	qualityId =  105,
	 -- 背景光效
	bgProUrl =  "uiTexture/uiIcons/box/ui_freebox_pro_3.png"
};

return gBoxFree
