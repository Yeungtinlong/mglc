
-- gGiftLimit.xlsx 限时礼包表
local gGiftLimit = {};

-- 数量
gGiftLimit.count = 24;

-- key数组
gGiftLimit.keys = {201,202,203,204,301,302,303,304,401,402,403,404,501,502,503,504,601,602,603,604,701,702,703,704};




gGiftLimit[201] = {
	 -- 键
	key =  201,
	 -- 名称
	name =  "装备强化礼包",
	 -- 类型
	type =  2,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  501,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,300},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,901,240},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  10000
};

gGiftLimit[202] = {
	 -- 键
	key =  202,
	 -- 名称
	name =  "装备强化礼包",
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  502,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,680},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,901,545},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  100
};

gGiftLimit[203] = {
	 -- 键
	key =  203,
	 -- 名称
	name =  "装备强化礼包",
	 -- 类型
	type =  2,
	 -- 价格
	price =  128,
	 -- 商品id
	product =  503,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,1280},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,901,1025},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  1
};

gGiftLimit[204] = {
	 -- 键
	key =  204,
	 -- 名称
	name =  "打包出售",
	 -- 类型
	type =  0,
	 -- 价格
	price =  198,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {1,401,2260},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,901,1810},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  0
};

gGiftLimit[301] = {
	 -- 键
	key =  301,
	 -- 名称
	name =  "普通训练礼包",
	 -- 类型
	type =  3,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  511,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,300},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,601,120},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  10000
};

gGiftLimit[302] = {
	 -- 键
	key =  302,
	 -- 名称
	name =  "普通训练礼包",
	 -- 类型
	type =  3,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  512,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,680},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,601,275},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  100
};

gGiftLimit[303] = {
	 -- 键
	key =  303,
	 -- 名称
	name =  "普通训练礼包",
	 -- 类型
	type =  3,
	 -- 价格
	price =  128,
	 -- 商品id
	product =  513,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,1280},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,601,515},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  1
};

gGiftLimit[304] = {
	 -- 键
	key =  304,
	 -- 名称
	name =  "打包出售",
	 -- 类型
	type =  0,
	 -- 价格
	price =  198,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {1,401,2260},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,601,910},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  0
};

gGiftLimit[401] = {
	 -- 键
	key =  401,
	 -- 名称
	name =  "进阶训练礼包",
	 -- 类型
	type =  4,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  521,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,300},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,602,20},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  10000
};

gGiftLimit[402] = {
	 -- 键
	key =  402,
	 -- 名称
	name =  "进阶训练礼包",
	 -- 类型
	type =  4,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  522,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,680},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,602,45},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  100
};

gGiftLimit[403] = {
	 -- 键
	key =  403,
	 -- 名称
	name =  "进阶训练礼包",
	 -- 类型
	type =  4,
	 -- 价格
	price =  128,
	 -- 商品id
	product =  523,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,1280},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,602,85},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  1
};

gGiftLimit[404] = {
	 -- 键
	key =  404,
	 -- 名称
	name =  "打包出售",
	 -- 类型
	type =  0,
	 -- 价格
	price =  198,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {1,401,2260},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,602,150},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  10,
	 -- 权重
	weight =  0
};

gGiftLimit[501] = {
	 -- 键
	key =  501,
	 -- 名称
	name =  "皮肤升级礼包",
	 -- 类型
	type =  5,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  531,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,300},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,120,701,702,703,704,705},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  10000
};

gGiftLimit[502] = {
	 -- 键
	key =  502,
	 -- 名称
	name =  "皮肤升级礼包",
	 -- 类型
	type =  5,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  532,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,680},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,275,701,702,703,704,705},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  100
};

gGiftLimit[503] = {
	 -- 键
	key =  503,
	 -- 名称
	name =  "皮肤升级礼包",
	 -- 类型
	type =  5,
	 -- 价格
	price =  128,
	 -- 商品id
	product =  533,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,1280},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,515,701,702,703,704,705},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  1
};

gGiftLimit[504] = {
	 -- 键
	key =  504,
	 -- 名称
	name =  "打包出售",
	 -- 类型
	type =  0,
	 -- 价格
	price =  198,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {1,401,2260},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,910,701,702,703,704,705},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  0
};

gGiftLimit[601] = {
	 -- 键
	key =  601,
	 -- 名称
	name =  "皮肤进阶礼包",
	 -- 类型
	type =  6,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  541,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,300},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,20,711,712,713,714,715},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  10000
};

gGiftLimit[602] = {
	 -- 键
	key =  602,
	 -- 名称
	name =  "皮肤进阶礼包",
	 -- 类型
	type =  6,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  542,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,680},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,45,711,712,713,714,715},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  100
};

gGiftLimit[603] = {
	 -- 键
	key =  603,
	 -- 名称
	name =  "皮肤进阶礼包",
	 -- 类型
	type =  6,
	 -- 价格
	price =  128,
	 -- 商品id
	product =  543,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,1280},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,85,711,712,713,714,715},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  1
};

gGiftLimit[604] = {
	 -- 键
	key =  604,
	 -- 名称
	name =  "打包出售",
	 -- 类型
	type =  0,
	 -- 价格
	price =  198,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {1,401,2260},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,150,711,712,713,714,715},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  50,
	 -- 权重
	weight =  0
};

gGiftLimit[701] = {
	 -- 键
	key =  701,
	 -- 名称
	name =  "符石洗练礼包",
	 -- 类型
	type =  7,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  551,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,300},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1101,60},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  5,
	 -- 权重
	weight =  10000
};

gGiftLimit[702] = {
	 -- 键
	key =  702,
	 -- 名称
	name =  "符石洗练礼包",
	 -- 类型
	type =  7,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  552,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,680},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1101,140},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  5,
	 -- 权重
	weight =  100
};

gGiftLimit[703] = {
	 -- 键
	key =  703,
	 -- 名称
	name =  "符石洗练礼包",
	 -- 类型
	type =  7,
	 -- 价格
	price =  128,
	 -- 商品id
	product =  553,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {1,401,1280},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1101,260},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  5,
	 -- 权重
	weight =  1
};

gGiftLimit[704] = {
	 -- 键
	key =  704,
	 -- 名称
	name =  "打包出售",
	 -- 类型
	type =  0,
	 -- 价格
	price =  198,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  6,
	 -- 奖励
	reward =  {1,401,2260},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1101,460},
	 -- 限时（分钟）
	timeLimit =  90,
	 -- 最低出现等级（冒险等级）
	showLevel =  5,
	 -- 权重
	weight =  0
};

return gGiftLimit
