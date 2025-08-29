
-- gBoxDrop.xlsx 宝箱掉落材料表
local gBoxDrop = {};

-- 数量
gBoxDrop.count = 8;

-- key数组
gBoxDrop.keys = {1,2,3,4,5,6,7,8};




gBoxDrop[1] = {
	 -- 键
	key =  1,
	 -- 材料
	res =  {2,4001},
	 -- 材料权重
	weight =  100,
	 -- 掉落数量范围
	num =  {1,1},
	 -- 材料每日掉落数量上限
	count =  9999
};

gBoxDrop[2] = {
	 -- 键
	key =  2,
	 -- 材料
	res =  {1,3701},
	 -- 材料权重
	weight =  100,
	 -- 掉落数量范围
	num =  {1,3},
	 -- 材料每日掉落数量上限
	count =  9999
};

gBoxDrop[3] = {
	 -- 键
	key =  3,
	 -- 材料
	res =  {1,1901},
	 -- 材料权重
	weight =  100,
	 -- 掉落数量范围
	num =  {2,6},
	 -- 材料每日掉落数量上限
	count =  9999
};

gBoxDrop[4] = {
	 -- 键
	key =  4,
	 -- 材料
	res =  {1,901},
	 -- 材料权重
	weight =  100,
	 -- 掉落数量范围
	num =  {1,4},
	 -- 材料每日掉落数量上限
	count =  9999
};

gBoxDrop[5] = {
	 -- 键
	key =  5,
	 -- 材料
	res =  {1,4301},
	 -- 材料权重
	weight =  1000,
	 -- 掉落数量范围
	num =  {30,90},
	 -- 材料每日掉落数量上限
	count =  9999
};

gBoxDrop[6] = {
	 -- 键
	key =  6,
	 -- 材料
	res =  {1,4201},
	 -- 材料权重
	weight =  50,
	 -- 掉落数量范围
	num =  {1,1},
	 -- 材料每日掉落数量上限
	count =  2
};

gBoxDrop[7] = {
	 -- 键
	key =  7,
	 -- 材料
	res =  {1,3801},
	 -- 材料权重
	weight =  50,
	 -- 掉落数量范围
	num =  {1,1},
	 -- 材料每日掉落数量上限
	count =  2
};

gBoxDrop[8] = {
	 -- 键
	key =  8,
	 -- 材料
	res =  {1,4302},
	 -- 材料权重
	weight =  50,
	 -- 掉落数量范围
	num =  {1,1},
	 -- 材料每日掉落数量上限
	count =  5
};

return gBoxDrop
