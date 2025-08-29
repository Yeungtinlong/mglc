
-- gEquipClearQuality.xlsx 装备洗练品质表
local gEquipClearQuality = {};

-- 数量
gEquipClearQuality.count = 6;

-- key数组
gEquipClearQuality.keys = {1,2,3,4,5,6};




gEquipClearQuality[1] = {
	 -- 品质
	quality =  1,
	 -- 出现权重
	weight =  650,
	 -- 属性比例下限
	lowRate =  0.01,
	 -- 属性比例上限
	upRate =  0.05
};

gEquipClearQuality[2] = {
	 -- 品质
	quality =  2,
	 -- 出现权重
	weight =  200,
	 -- 属性比例下限
	lowRate =  0.060000000000000005,
	 -- 属性比例上限
	upRate =  0.1
};

gEquipClearQuality[3] = {
	 -- 品质
	quality =  3,
	 -- 出现权重
	weight =  110,
	 -- 属性比例下限
	lowRate =  0.11,
	 -- 属性比例上限
	upRate =  0.2
};

gEquipClearQuality[4] = {
	 -- 品质
	quality =  4,
	 -- 出现权重
	weight =  24,
	 -- 属性比例下限
	lowRate =  0.21000000000000002,
	 -- 属性比例上限
	upRate =  0.5
};

gEquipClearQuality[5] = {
	 -- 品质
	quality =  5,
	 -- 出现权重
	weight =  12,
	 -- 属性比例下限
	lowRate =  0.51,
	 -- 属性比例上限
	upRate =  0.8
};

gEquipClearQuality[6] = {
	 -- 品质
	quality =  6,
	 -- 出现权重
	weight =  4,
	 -- 属性比例下限
	lowRate =  0.81,
	 -- 属性比例上限
	upRate =  1
};

return gEquipClearQuality
