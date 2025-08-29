
-- gShopStoneBox.xlsx 宝石宝箱表
local gShopStoneBox = {};

-- 数量
gShopStoneBox.count = 3;

-- key数组
gShopStoneBox.keys = {1,2,3};




gShopStoneBox[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "朴实宝石箱",
	 -- 描述1
	desc1 =  "获得1个1～3级随机宝石",
	 -- 描述2
	desc2 =  "10次内必得3级宝石",
	 -- 价格（钻石）
	price =  100,
	 -- 金币数量
	gold =  0,
	 -- 宝石数量
	diamond =  1,
	 -- 宝石等级权重
	weight =  {{1,1000},{2,200},{3,50}},
	 -- 必得次数
	count =  {3,10}
};

gShopStoneBox[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "优质宝石箱",
	 -- 描述1
	desc1 =  "获得1个2～4级随机宝石",
	 -- 描述2
	desc2 =  "6次内必得4级宝石",
	 -- 价格（钻石）
	price =  400,
	 -- 金币数量
	gold =  0,
	 -- 宝石数量
	diamond =  1,
	 -- 宝石等级权重
	weight =  {{2,1000},{3,200},{4,50}},
	 -- 必得次数
	count =  {4,6}
};

gShopStoneBox[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "豪华宝石箱",
	 -- 描述1
	desc1 =  "获得2～5级随机宝石",
	 -- 描述2
	desc2 =  "至少获得1个5级宝石",
	 -- 价格（钻石）
	price =  3200,
	 -- 金币数量
	gold =  0,
	 -- 宝石数量
	diamond =  10,
	 -- 宝石等级权重
	weight =  {{2,1000},{3,300},{4,80},{5,20}},
	 -- 必得次数
	count =  {5,1}
};

return gShopStoneBox
