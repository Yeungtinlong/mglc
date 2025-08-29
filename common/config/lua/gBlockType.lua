
-- gBlockType.xlsx 格子类型表
local gBlockType = {};

-- 数量
gBlockType.count = 7;

-- key数组
gBlockType.keys = {1,2,3,4,5,6,7};

gBlockType.adv=1
gBlockType.tower=2
gBlockType.abyss=3
gBlockType.explore=4
gBlockType.finish=5
gBlockType.dispatch=6
gBlockType.altar=7



gBlockType[1] = {
	 -- 品质
	id =  1,
	 -- 品质名字
	name =  "adv",
	 -- 描述
	describe =  "冒险",
	 -- 内容
	content =  ""
};

gBlockType[2] = {
	 -- 品质
	id =  2,
	 -- 品质名字
	name =  "tower",
	 -- 描述
	describe =  "信仰高塔",
	 -- 内容
	content =  ""
};

gBlockType[3] = {
	 -- 品质
	id =  3,
	 -- 品质名字
	name =  "abyss",
	 -- 描述
	describe =  "深渊试练",
	 -- 内容
	content =  ""
};

gBlockType[4] = {
	 -- 品质
	id =  4,
	 -- 品质名字
	name =  "explore",
	 -- 描述
	describe =  "探索",
	 -- 内容
	content =  ""
};

gBlockType[5] = {
	 -- 品质
	id =  5,
	 -- 品质名字
	name =  "finish",
	 -- 描述
	describe =  "钓鱼",
	 -- 内容
	content =  ""
};

gBlockType[6] = {
	 -- 品质
	id =  6,
	 -- 品质名字
	name =  "dispatch",
	 -- 描述
	describe =  "派遣",
	 -- 内容
	content =  ""
};

gBlockType[7] = {
	 -- 品质
	id =  7,
	 -- 品质名字
	name =  "altar",
	 -- 描述
	describe =  "祭坛",
	 -- 内容
	content =  ""
};

return gBlockType
