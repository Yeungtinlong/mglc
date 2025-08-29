
-- gStone.xlsx 宝石表
local gStone = {};

-- 数量
gStone.count = 5;

-- key数组
gStone.keys = {1,2,3,4,5};

gStone.hpStone=1
gStone.physicsStone=2
gStone.fireStone=3
gStone.iceStone=4
gStone.poisonStone=5



gStone[1] = {
	 -- 键
	id =  1,
	 -- 名称
	name =  "hpStone",
	 -- 描述
	describe =  "坚韧宝石",
	 -- 内容
	content =  "",
	 -- 镶嵌部位
	part =  {5,6,7,8}
};

gStone[2] = {
	 -- 键
	id =  2,
	 -- 名称
	name =  "physicsStone",
	 -- 描述
	describe =  "痛击宝石",
	 -- 内容
	content =  "",
	 -- 镶嵌部位
	part =  {1,2,3,4}
};

gStone[3] = {
	 -- 键
	id =  3,
	 -- 名称
	name =  "fireStone",
	 -- 描述
	describe =  "烈焰宝石",
	 -- 内容
	content =  "",
	 -- 镶嵌部位
	part =  {1,2,3,4}
};

gStone[4] = {
	 -- 键
	id =  4,
	 -- 名称
	name =  "iceStone",
	 -- 描述
	describe =  "寒霜宝石",
	 -- 内容
	content =  "",
	 -- 镶嵌部位
	part =  {1,2,3,4}
};

gStone[5] = {
	 -- 键
	id =  5,
	 -- 名称
	name =  "poisonStone",
	 -- 描述
	describe =  "剧毒宝石",
	 -- 内容
	content =  "",
	 -- 镶嵌部位
	part =  {1,2,3,4}
};

return gStone
