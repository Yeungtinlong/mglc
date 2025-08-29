
-- gShopRuneBox.xlsx 符石宝箱表
local gShopRuneBox = {};

-- 数量
gShopRuneBox.count = 3;

-- key数组
gShopRuneBox.keys = {1,2,3};




gShopRuneBox[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "普通符石箱",
	 -- 描述
	desc1 =  "获得1—2级随机符石",
	 -- 符石数量
	runeNum =  1,
	 -- 符石等级权重
	weight =  {{1,760},{2,240}},
	 -- 必得次数
	count =  {2,8},
	 -- 消耗符石抽奖券
	runeTicketNum =  0,
	 -- 价格（钻石）
	price =  45,
	 -- 连抽价格
	priceContinue =  40,
	 -- 金币数量
	gold =  0
};

gShopRuneBox[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "优质符石箱",
	 -- 描述
	desc1 =  "获得2—4级随机符石",
	 -- 符石数量
	runeNum =  1,
	 -- 符石等级权重
	weight =  {{2,550},{3,300},{4,150}},
	 -- 必得次数
	count =  {4,10},
	 -- 消耗符石抽奖券
	runeTicketNum =  1,
	 -- 价格（钻石）
	price =  250,
	 -- 连抽价格
	priceContinue =  230,
	 -- 金币数量
	gold =  0
};

gShopRuneBox[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "豪华符石箱",
	 -- 描述
	desc1 =  "获得2—4级随机符石",
	 -- 符石数量
	runeNum =  10,
	 -- 符石等级权重
	weight =  {{2,550},{3,300},{4,150}},
	 -- 必得次数
	count =  {4,1},
	 -- 消耗符石抽奖券
	runeTicketNum =  10,
	 -- 价格（钻石）
	price =  2200,
	 -- 连抽价格
	priceContinue =  0,
	 -- 金币数量
	gold =  0
};

return gShopRuneBox
