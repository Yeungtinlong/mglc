
-- gFishQuality.xlsx 鱼类品质表
local gFishQuality = {};

-- 数量
gFishQuality.count = 6;

-- key数组
gFishQuality.keys = {1,2,3,4,5,6};




gFishQuality[1] = {
	 -- 品质
	quality =  1,
	 -- 品质名
	name =  "普通",
	 -- 属性加成系数
	attributeAddRate =  0.2,
	 -- 食物数量
	foodNum =  1,
	 -- 每日品质数量上限
	fishLimit =  99999,
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_1.png"
};

gFishQuality[2] = {
	 -- 品质
	quality =  2,
	 -- 品质名
	name =  "优秀",
	 -- 属性加成系数
	attributeAddRate =  0.4,
	 -- 食物数量
	foodNum =  1,
	 -- 每日品质数量上限
	fishLimit =  99999,
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_2.png"
};

gFishQuality[3] = {
	 -- 品质
	quality =  3,
	 -- 品质名
	name =  "精良",
	 -- 属性加成系数
	attributeAddRate =  0.6,
	 -- 食物数量
	foodNum =  2,
	 -- 每日品质数量上限
	fishLimit =  99999,
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_2",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_3.png"
};

gFishQuality[4] = {
	 -- 品质
	quality =  4,
	 -- 品质名
	name =  "史诗",
	 -- 属性加成系数
	attributeAddRate =  1,
	 -- 食物数量
	foodNum =  3,
	 -- 每日品质数量上限
	fishLimit =  99999,
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_2",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_4.png"
};

gFishQuality[5] = {
	 -- 品质
	quality =  5,
	 -- 品质名
	name =  "传说",
	 -- 属性加成系数
	attributeAddRate =  2,
	 -- 食物数量
	foodNum =  6,
	 -- 每日品质数量上限
	fishLimit =  99999,
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_3",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_5.png"
};

gFishQuality[6] = {
	 -- 品质
	quality =  6,
	 -- 品质名
	name =  "神话",
	 -- 属性加成系数
	attributeAddRate =  4,
	 -- 食物数量
	foodNum =  10,
	 -- 每日品质数量上限
	fishLimit =  10,
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_3",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_6.png"
};

return gFishQuality
