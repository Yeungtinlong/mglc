
-- gWingQuality.xlsx 翅膀品质表
local gWingQuality = {};

-- 数量
gWingQuality.count = 4;

-- key数组
gWingQuality.keys = {1,2,3,4};




gWingQuality[1] = {
	 -- 品质
	quality =  1,
	 -- 品质名
	name =  "精良",
	 -- 等级上限
	maxLevel =  200,
	 -- 星级上限
	maxStar =  30,
	 -- 基础属性比例
	levelAttributeRate =  0.5,
	 -- 升级经验比例
	levelExpRate =  0.3,
	 -- 进阶属性比例
	starAttributeRate =  0.4,
	 -- 升星经验比例
	starExpRate =  0.6
};

gWingQuality[2] = {
	 -- 品质
	quality =  2,
	 -- 品质名
	name =  "史诗",
	 -- 等级上限
	maxLevel =  250,
	 -- 星级上限
	maxStar =  30,
	 -- 基础属性比例
	levelAttributeRate =  0.6,
	 -- 升级经验比例
	levelExpRate =  0.6,
	 -- 进阶属性比例
	starAttributeRate =  0.6,
	 -- 升星经验比例
	starExpRate =  1
};

gWingQuality[3] = {
	 -- 品质
	quality =  3,
	 -- 品质名
	name =  "传说",
	 -- 等级上限
	maxLevel =  300,
	 -- 星级上限
	maxStar =  30,
	 -- 基础属性比例
	levelAttributeRate =  1,
	 -- 升级经验比例
	levelExpRate =  1,
	 -- 进阶属性比例
	starAttributeRate =  1,
	 -- 升星经验比例
	starExpRate =  1
};

gWingQuality[4] = {
	 -- 品质
	quality =  4,
	 -- 品质名
	name =  "神话",
	 -- 等级上限
	maxLevel =  300,
	 -- 星级上限
	maxStar =  30,
	 -- 基础属性比例
	levelAttributeRate =  2,
	 -- 升级经验比例
	levelExpRate =  2,
	 -- 进阶属性比例
	starAttributeRate =  2,
	 -- 升星经验比例
	starExpRate =  1
};

return gWingQuality
