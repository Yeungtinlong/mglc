
-- gTowerRank.xlsx 爬塔段位表
local gTowerRank = {};

-- 数量
gTowerRank.count = 20;

-- key数组
gTowerRank.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20};




gTowerRank[1] = {
	 -- 键
	key =  1,
	 -- 段位名
	name =  "见习冒险者",
	 -- 达到层数下限
	floorMin =  1,
	 -- 达到层数上限
	floorMax =  29,
	 -- 称号奖励
	title =  {7,701,1},
	 -- 道具奖励
	reward =  {{1,401,10},{1,601,10}}
};

gTowerRank[2] = {
	 -- 键
	key =  2,
	 -- 段位名
	name =  "青铜冒险者",
	 -- 达到层数下限
	floorMin =  30,
	 -- 达到层数上限
	floorMax =  59,
	 -- 称号奖励
	title =  {7,702,1},
	 -- 道具奖励
	reward =  {{1,401,30},{1,601,20}}
};

gTowerRank[3] = {
	 -- 键
	key =  3,
	 -- 段位名
	name =  "白银冒险者",
	 -- 达到层数下限
	floorMin =  60,
	 -- 达到层数上限
	floorMax =  99,
	 -- 称号奖励
	title =  {7,703,1},
	 -- 道具奖励
	reward =  {{1,401,60},{1,602,5}}
};

gTowerRank[4] = {
	 -- 键
	key =  4,
	 -- 段位名
	name =  "黄金冒险者",
	 -- 达到层数下限
	floorMin =  100,
	 -- 达到层数上限
	floorMax =  149,
	 -- 称号奖励
	title =  {7,704,1},
	 -- 道具奖励
	reward =  {{1,401,100},{2,4004,1}}
};

gTowerRank[5] = {
	 -- 键
	key =  5,
	 -- 段位名
	name =  "铂金冒险者",
	 -- 达到层数下限
	floorMin =  150,
	 -- 达到层数上限
	floorMax =  199,
	 -- 称号奖励
	title =  {7,705,1},
	 -- 道具奖励
	reward =  {{1,401,150},{2,7401,1}}
};

gTowerRank[6] = {
	 -- 键
	key =  6,
	 -- 段位名
	name =  "钻石冒险者",
	 -- 达到层数下限
	floorMin =  200,
	 -- 达到层数上限
	floorMax =  249,
	 -- 称号奖励
	title =  {7,706,1},
	 -- 道具奖励
	reward =  {{1,401,200},{2,4004,1}}
};

gTowerRank[7] = {
	 -- 键
	key =  7,
	 -- 段位名
	name =  "翡翠冒险者",
	 -- 达到层数下限
	floorMin =  250,
	 -- 达到层数上限
	floorMax =  299,
	 -- 称号奖励
	title =  {7,707,1},
	 -- 道具奖励
	reward =  {{1,401,250},{2,7401,1}}
};

gTowerRank[8] = {
	 -- 键
	key =  8,
	 -- 段位名
	name =  "宗师冒险者",
	 -- 达到层数下限
	floorMin =  300,
	 -- 达到层数上限
	floorMax =  399,
	 -- 称号奖励
	title =  {7,708,1},
	 -- 道具奖励
	reward =  {{1,401,300},{2,4005,1}}
};

gTowerRank[9] = {
	 -- 键
	key =  9,
	 -- 段位名
	name =  "荣耀冒险者",
	 -- 达到层数下限
	floorMin =  400,
	 -- 达到层数上限
	floorMax =  499,
	 -- 称号奖励
	title =  {7,709,1},
	 -- 道具奖励
	reward =  {{1,401,400},{2,7401,2}}
};

gTowerRank[10] = {
	 -- 键
	key =  10,
	 -- 段位名
	name =  "璀璨冒险者",
	 -- 达到层数下限
	floorMin =  500,
	 -- 达到层数上限
	floorMax =  599,
	 -- 称号奖励
	title =  {7,710,1},
	 -- 道具奖励
	reward =  {{1,401,500},{2,7402,1}}
};

gTowerRank[11] = {
	 -- 键
	key =  11,
	 -- 段位名
	name =  "屠龙冒险者",
	 -- 达到层数下限
	floorMin =  600,
	 -- 达到层数上限
	floorMax =  699,
	 -- 称号奖励
	title =  {7,711,1},
	 -- 道具奖励
	reward =  {{1,401,600},{2,7402,1}}
};

gTowerRank[12] = {
	 -- 键
	key =  12,
	 -- 段位名
	name =  "传奇冒险者",
	 -- 达到层数下限
	floorMin =  700,
	 -- 达到层数上限
	floorMax =  799,
	 -- 称号奖励
	title =  {7,712,1},
	 -- 道具奖励
	reward =  {{1,401,700},{2,7402,1}}
};

gTowerRank[13] = {
	 -- 键
	key =  13,
	 -- 段位名
	name =  "超凡入圣",
	 -- 达到层数下限
	floorMin =  800,
	 -- 达到层数上限
	floorMax =  899,
	 -- 称号奖励
	title =  {7,713,1},
	 -- 道具奖励
	reward =  {{1,401,800},{2,7402,1}}
};

gTowerRank[14] = {
	 -- 键
	key =  14,
	 -- 段位名
	name =  "不灭神王",
	 -- 达到层数下限
	floorMin =  900,
	 -- 达到层数上限
	floorMax =  999,
	 -- 称号奖励
	title =  {7,714,1},
	 -- 道具奖励
	reward =  {{1,401,900},{2,7402,1}}
};

gTowerRank[15] = {
	 -- 键
	key =  15,
	 -- 段位名
	name =  "永恒征服者",
	 -- 达到层数下限
	floorMin =  1000,
	 -- 达到层数上限
	floorMax =  1099,
	 -- 称号奖励
	title =  {7,715,1},
	 -- 道具奖励
	reward =  {{1,401,1000},{2,7402,1}}
};

gTowerRank[16] = {
	 -- 键
	key =  16,
	 -- 段位名
	name =  "苍穹拯救者",
	 -- 达到层数下限
	floorMin =  1100,
	 -- 达到层数上限
	floorMax =  1199,
	 -- 称号奖励
	title =  {7,716,1},
	 -- 道具奖励
	reward =  {{1,401,1000},{2,7402,1}}
};

gTowerRank[17] = {
	 -- 键
	key =  17,
	 -- 段位名
	name =  "星辰裁定者",
	 -- 达到层数下限
	floorMin =  1200,
	 -- 达到层数上限
	floorMax =  1299,
	 -- 称号奖励
	title =  {7,717,1},
	 -- 道具奖励
	reward =  {{1,401,1000},{2,7402,1}}
};

gTowerRank[18] = {
	 -- 键
	key =  18,
	 -- 段位名
	name =  "深渊霸主",
	 -- 达到层数下限
	floorMin =  1300,
	 -- 达到层数上限
	floorMax =  1399,
	 -- 称号奖励
	title =  {7,718,1},
	 -- 道具奖励
	reward =  {{1,401,1000},{2,7402,1}}
};

gTowerRank[19] = {
	 -- 键
	key =  19,
	 -- 段位名
	name =  "炎狱战神",
	 -- 达到层数下限
	floorMin =  1400,
	 -- 达到层数上限
	floorMax =  1499,
	 -- 称号奖励
	title =  {7,719,1},
	 -- 道具奖励
	reward =  {{1,401,1000},{2,7402,1}}
};

gTowerRank[20] = {
	 -- 键
	key =  20,
	 -- 段位名
	name =  "独尊九霄",
	 -- 达到层数下限
	floorMin =  1500,
	 -- 达到层数上限
	floorMax =  1599,
	 -- 称号奖励
	title =  {7,720,1},
	 -- 道具奖励
	reward =  {{1,401,1000},{2,7402,1}}
};

return gTowerRank
