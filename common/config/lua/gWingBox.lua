
-- gWingBox.xlsx 翅膀抽奖表
local gWingBox = {};

-- 数量
gWingBox.count = 2;

-- key数组
gWingBox.keys = {1,2};




gWingBox[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "寻一次",
	 -- 价格（抽奖券）
	price =  1,
	 -- 抽奖次数
	num =  1,
	 -- 品质权重（99=升级材料）
	qualityWeight =  {{1,370},{2,180},{3,50},{99,400}},
	 -- 数量权重
	numWeight =  {{5,230},{10,60},{50,10}},
	 -- 数量权重2（升级材料数量）
	numWeight2 =  {{15,100},{35,100}}
};

gWingBox[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "寻十次",
	 -- 价格（抽奖券）
	price =  10,
	 -- 抽奖次数
	num =  10,
	 -- 品质权重（99=升级材料）
	qualityWeight =  {{1,370},{2,180},{3,50},{99,400}},
	 -- 数量权重
	numWeight =  {{5,230},{10,60},{50,10}},
	 -- 数量权重2（升级材料数量）
	numWeight2 =  {{15,100},{35,100}}
};

return gWingBox
