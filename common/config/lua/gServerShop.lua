
-- gServerShop.xlsx 跨服竞技场商店
local gServerShop = {};

-- 数量
gServerShop.count = 8;

-- key数组
gServerShop.keys = {1,2,3,4,5,6,7,8};




gServerShop[1] = {
	 -- 键
	key =  1,
	 -- 物品
	items =  {1,601,10},
	 -- 是否可选
	isChoose =  0,
	 -- 争霸勋章消耗
	cost =  80,
	 -- 物品排序
	priority =  1,
	 -- 限购类型
	quotaType =  0,
	 -- 限购次数
	quotaNum =  10,
	 -- 道具名称
	content =  "卷轴"
};

gServerShop[2] = {
	 -- 键
	key =  2,
	 -- 物品
	items =  {1,2001,1},
	 -- 是否可选
	isChoose =  0,
	 -- 争霸勋章消耗
	cost =  65,
	 -- 物品排序
	priority =  2,
	 -- 限购类型
	quotaType =  0,
	 -- 限购次数
	quotaNum =  10,
	 -- 道具名称
	content =  "令牌"
};

gServerShop[3] = {
	 -- 键
	key =  3,
	 -- 物品
	items =  {1,901,10},
	 -- 是否可选
	isChoose =  0,
	 -- 争霸勋章消耗
	cost =  80,
	 -- 物品排序
	priority =  3,
	 -- 限购类型
	quotaType =  0,
	 -- 限购次数
	quotaNum =  10,
	 -- 道具名称
	content =  "强化石"
};

gServerShop[4] = {
	 -- 键
	key =  4,
	 -- 物品
	items =  {1,10,701,702,703,704,705},
	 -- 是否可选
	isChoose =  1,
	 -- 争霸勋章消耗
	cost =  80,
	 -- 物品排序
	priority =  4,
	 -- 限购类型
	quotaType =  0,
	 -- 限购次数
	quotaNum =  10,
	 -- 道具名称
	content =  "徽章（自选）"
};

gServerShop[5] = {
	 -- 键
	key =  5,
	 -- 物品
	items =  {2,4004,1},
	 -- 是否可选
	isChoose =  0,
	 -- 争霸勋章消耗
	cost =  1000,
	 -- 物品排序
	priority =  5,
	 -- 限购类型
	quotaType =  1,
	 -- 限购次数
	quotaNum =  2,
	 -- 道具名称
	content =  "4级符石"
};

gServerShop[6] = {
	 -- 键
	key =  6,
	 -- 物品
	items =  {2,7401,1},
	 -- 是否可选
	isChoose =  0,
	 -- 争霸勋章消耗
	cost =  1100,
	 -- 物品排序
	priority =  6,
	 -- 限购类型
	quotaType =  1,
	 -- 限购次数
	quotaNum =  1,
	 -- 道具名称
	content =  "A级宠物蛋"
};

gServerShop[7] = {
	 -- 键
	key =  7,
	 -- 物品
	items =  {2,3006,1},
	 -- 是否可选
	isChoose =  0,
	 -- 争霸勋章消耗
	cost =  850,
	 -- 物品排序
	priority =  7,
	 -- 限购类型
	quotaType =  1,
	 -- 限购次数
	quotaNum =  3,
	 -- 道具名称
	content =  "顶级神话装备"
};

gServerShop[8] = {
	 -- 键
	key =  8,
	 -- 物品
	items =  {5,1,6},
	 -- 是否可选
	isChoose =  1,
	 -- 争霸勋章消耗
	cost =  108000,
	 -- 物品排序
	priority =  8,
	 -- 限购类型
	quotaType =  2,
	 -- 限购次数
	quotaNum =  1,
	 -- 道具名称
	content =  "自选SS级宠物"
};

return gServerShop
