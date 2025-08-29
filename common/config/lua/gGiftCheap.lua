
-- gGiftCheap.xlsx 特惠礼包表
local gGiftCheap = {};

-- 数量
gGiftCheap.count = 23;

-- key数组
gGiftCheap.keys = {101,102,103,104,105,106,107,108,109,201,202,203,204,205,206,207,208,209,210,211,212,213,214};




gGiftCheap[101] = {
	 -- 键
	key =  101,
	 -- 类型
	type =  1,
	 -- 价格
	price =  0,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  0,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  0,
	 -- 礼包名
	name =  "体力礼包",
	 -- 奖励
	reward =  {{2,1001,1},{1,401,20}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,501,30}
};

gGiftCheap[102] = {
	 -- 键
	key =  102,
	 -- 类型
	type =  1,
	 -- 价格
	price =  6,
	 -- 商品id
	product =  401,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  3,
	 -- 礼包名
	name =  "卷轴礼包",
	 -- 奖励
	reward =  {{2,1001,1},{1,401,60}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,601,21}
};

gGiftCheap[103] = {
	 -- 键
	key =  103,
	 -- 类型
	type =  1,
	 -- 价格
	price =  6,
	 -- 商品id
	product =  402,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  32,
	 -- 礼包名
	name =  "钓鱼体力礼包",
	 -- 奖励
	reward =  {{2,1001,1},{1,401,60}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,3201,40}
};

gGiftCheap[104] = {
	 -- 键
	key =  104,
	 -- 类型
	type =  1,
	 -- 价格
	price =  12,
	 -- 商品id
	product =  403,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 礼包名
	name =  "宠物食物礼包",
	 -- 奖励
	reward =  {{2,1001,2},{1,401,120}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,1901,140}
};

gGiftCheap[105] = {
	 -- 键
	key =  105,
	 -- 类型
	type =  1,
	 -- 价格
	price =  12,
	 -- 商品id
	product =  404,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  17,
	 -- 礼包名
	name =  "强化石礼包",
	 -- 奖励
	reward =  {{2,1001,2},{1,401,120}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,901,85}
};

gGiftCheap[106] = {
	 -- 键
	key =  106,
	 -- 类型
	type =  1,
	 -- 价格
	price =  12,
	 -- 商品id
	product =  405,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  27,
	 -- 礼包名
	name =  "徽章礼包",
	 -- 奖励
	reward =  {{2,1001,2},{1,401,120}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,42,701,702,703,704,705}
};

gGiftCheap[107] = {
	 -- 键
	key =  107,
	 -- 类型
	type =  1,
	 -- 价格
	price =  18,
	 -- 商品id
	product =  406,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 礼包名
	name =  "D宠物蛋礼包",
	 -- 奖励
	reward =  {{2,1001,3},{1,401,180}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,1801,32}
};

gGiftCheap[108] = {
	 -- 键
	key =  108,
	 -- 类型
	type =  1,
	 -- 价格
	price =  18,
	 -- 商品id
	product =  407,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  21,
	 -- 礼包名
	name =  "4级符石礼包",
	 -- 奖励
	reward =  {{2,1001,3},{1,401,180}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {2,4004,1}
};

gGiftCheap[109] = {
	 -- 键
	key =  109,
	 -- 类型
	type =  1,
	 -- 价格
	price =  3,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  4.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  0,
	 -- 礼包名
	name =  "体力礼包",
	 -- 奖励
	reward =  {{2,1001,1},{1,401,30}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,501,50}
};

gGiftCheap[201] = {
	 -- 键
	key =  201,
	 -- 类型
	type =  2,
	 -- 价格
	price =  0,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  0,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  0,
	 -- 礼包名
	name =  "体力礼包",
	 -- 奖励
	reward =  {{2,1001,1},{1,401,20}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,501,30}
};

gGiftCheap[202] = {
	 -- 键
	key =  202,
	 -- 类型
	type =  2,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  451,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 礼包名
	name =  "宠物食物礼包",
	 -- 奖励
	reward =  {{2,1001,5},{1,401,300}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,1901,450}
};

gGiftCheap[203] = {
	 -- 键
	key =  203,
	 -- 类型
	type =  2,
	 -- 价格
	price =  30,
	 -- 商品id
	product =  452,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  17,
	 -- 礼包名
	name =  "强化石礼包",
	 -- 奖励
	reward =  {{2,1001,5},{1,401,300}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,901,270}
};

gGiftCheap[204] = {
	 -- 键
	key =  204,
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  453,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  3,
	 -- 礼包名
	name =  "高级卷轴礼包",
	 -- 奖励
	reward =  {{2,1001,10},{1,401,680}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,602,51}
};

gGiftCheap[205] = {
	 -- 键
	key =  205,
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  454,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  27,
	 -- 礼包名
	name =  "高级徽章礼包",
	 -- 奖励
	reward =  {{2,1001,10},{1,401,680}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,51,711,712,713,714,715}
};

gGiftCheap[206] = {
	 -- 键
	key =  206,
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  455,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 礼包名
	name =  "A级宠物礼包",
	 -- 奖励
	reward =  {{2,1001,15},{1,401,1020}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {2,7401,4}
};

gGiftCheap[207] = {
	 -- 键
	key =  207,
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  456,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  21,
	 -- 礼包名
	name =  "5级符石礼包",
	 -- 奖励
	reward =  {{2,1001,20},{1,401,1360}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {2,4005,2}
};

gGiftCheap[208] = {
	 -- 键
	key =  208,
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  457,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  47,
	 -- 礼包名
	name =  "高级令牌礼包",
	 -- 奖励
	reward =  {{2,1001,10},{1,401,680}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,2002,15}
};

gGiftCheap[209] = {
	 -- 键
	key =  209,
	 -- 类型
	type =  2,
	 -- 价格
	price =  6,
	 -- 商品id
	product =  458,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  0,
	 -- 礼包名
	name =  "体力礼包",
	 -- 奖励
	reward =  {{2,1001,1},{1,401,60}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,501,100}
};

gGiftCheap[210] = {
	 -- 键
	key =  210,
	 -- 类型
	type =  2,
	 -- 价格
	price =  68,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  58,
	 -- 礼包名
	name =  "王座令牌礼包",
	 -- 奖励
	reward =  {{2,1001,10},{1,401,680}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,2602,15}
};

gGiftCheap[211] = {
	 -- 键
	key =  211,
	 -- 类型
	type =  2,
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  21,
	 -- 礼包名
	name =  "6级符石礼包",
	 -- 奖励
	reward =  {{2,1001,30},{1,401,1960}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {2,4006,1}
};

gGiftCheap[212] = {
	 -- 键
	key =  212,
	 -- 类型
	type =  2,
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  75,
	 -- 礼包名
	name =  "符石精炼礼包",
	 -- 奖励
	reward =  {{2,1001,15},{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,3602,30}
};

gGiftCheap[213] = {
	 -- 键
	key =  213,
	 -- 类型
	type =  2,
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  77,
	 -- 礼包名
	name =  "寻宝券礼包",
	 -- 奖励
	reward =  {{2,1001,15},{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,3801,40}
};

gGiftCheap[214] = {
	 -- 键
	key =  214,
	 -- 类型
	type =  2,
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  5.5,
	 -- 限购次数
	buyCount =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  86,
	 -- 礼包名
	name =  "洗练彩玉礼包",
	 -- 奖励
	reward =  {{2,1001,15},{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 是否打开道具
	isOpen =  0,
	 -- 奖励
	reward2 =  {1,4302,45}
};

return gGiftCheap
