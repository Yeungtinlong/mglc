
-- gGiftDay.xlsx 每日礼包表
local gGiftDay = {};

-- 数量
gGiftDay.count = 20;

-- key数组
gGiftDay.keys = {101,106,107,111,112,120,113,114,115,116,117,118,119,110,121,122,123,124,125,126};




gGiftDay[101] = {
	 -- 键
	key =  101,
	 -- 名称
	name =  "5级符石",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_5.png",
	 -- 价格
	price =  198,
	 -- 商品id
	product =  901,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,1980},{2,4003,5}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {2,4005,5},
	 -- 每日限购次数
	count =  5,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  21,
	 -- 排序
	order =  3
};

gGiftDay[106] = {
	 -- 键
	key =  106,
	 -- 名称
	name =  "A级宠物蛋",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_5.png",
	 -- 价格
	price =  188,
	 -- 商品id
	product =  902,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,1880},{1,1901,250}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {2,7401,9},
	 -- 每日限购次数
	count =  8,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 排序
	order =  4
};

gGiftDay[107] = {
	 -- 键
	key =  107,
	 -- 名称
	name =  "宠物食物",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_5.png",
	 -- 价格
	price =  168,
	 -- 商品id
	product =  903,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,1680},{1,1801,35}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1901,1680},
	 -- 每日限购次数
	count =  5,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 排序
	order =  5
};

gGiftDay[111] = {
	 -- 键
	key =  111,
	 -- 名称
	name =  "竞技场挑战券",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_3.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  904,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1701,45},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  29,
	 -- 排序
	order =  15
};

gGiftDay[112] = {
	 -- 键
	key =  112,
	 -- 名称
	name =  "光环升级高级令牌",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  905,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,2001,20}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,2002,15},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  47,
	 -- 排序
	order =  6
};

gGiftDay[120] = {
	 -- 键
	key =  120,
	 -- 名称
	name =  "光环赋能高级令牌",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  906,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,2601,500}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,2602,15},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  58,
	 -- 排序
	order =  7
};

gGiftDay[113] = {
	 -- 键
	key =  113,
	 -- 名称
	name =  "训练卷轴",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_3.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  907,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,601,370},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  3,
	 -- 排序
	order =  14
};

gGiftDay[114] = {
	 -- 键
	key =  114,
	 -- 名称
	name =  "装备强化石",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_3.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  908,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,901,745},
	 -- 每日限购次数
	count =  5,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  17,
	 -- 排序
	order =  16
};

gGiftDay[115] = {
	 -- 键
	key =  115,
	 -- 名称
	name =  "皮肤徽章",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_3.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  909,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,370,701,702,703,704,705},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  27,
	 -- 排序
	order =  17
};

gGiftDay[116] = {
	 -- 键
	key =  116,
	 -- 名称
	name =  "符石洗练符",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_3.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  910,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,1101,185},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  22,
	 -- 排序
	order =  13
};

gGiftDay[117] = {
	 -- 键
	key =  117,
	 -- 名称
	name =  "高级训练卷轴",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  911,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,601,80}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,602,50},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  3,
	 -- 排序
	order =  8
};

gGiftDay[118] = {
	 -- 键
	key =  118,
	 -- 名称
	name =  "高级皮肤徽章",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  912,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{2,5001,80}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,50,711,712,713,714,715},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  27,
	 -- 排序
	order =  9
};

gGiftDay[119] = {
	 -- 键
	key =  119,
	 -- 名称
	name =  "每日综合礼包",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_1.png",
	 -- 价格
	price =  12,
	 -- 商品id
	product =  913,
	 -- 超值比例
	valueRate =  9,
	 -- 奖励
	reward1 =  {{1,401,120},{1,602,3},{1,2002,1},{1,1901,65},{1,901,40}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {1,3,711,712,713,714,715},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  0,
	 -- 排序
	order =  19
};

gGiftDay[110] = {
	 -- 键
	key =  110,
	 -- 名称
	name =  "每日福利",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_1.png",
	 -- 价格
	price =  0,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  0,
	 -- 奖励
	reward1 =  {{1,401,10}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,501,10},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  0,
	 -- 排序
	order =  20
};

gGiftDay[121] = {
	 -- 键
	key =  121,
	 -- 名称
	name =  "钓鱼体力",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_3.png",
	 -- 价格
	price =  68,
	 -- 商品id
	product =  914,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,680}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,3201,260},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  32,
	 -- 排序
	order =  18
};

gGiftDay[122] = {
	 -- 键
	key =  122,
	 -- 名称
	name =  "高级符石精炼碎片",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,3601,80}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,3602,20},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  75,
	 -- 排序
	order =  10
};

gGiftDay[123] = {
	 -- 键
	key =  123,
	 -- 名称
	name =  "羽翼寻宝券",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,3701,130}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,3801,25},
	 -- 每日限购次数
	count =  2,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  77,
	 -- 排序
	order =  11
};

gGiftDay[124] = {
	 -- 键
	key =  124,
	 -- 名称
	name =  "S级宠物蛋",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_5.png",
	 -- 价格
	price =  328,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,3280},{1,1901,330}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {2,7402,3},
	 -- 每日限购次数
	count =  3,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  30,
	 -- 排序
	order =  1
};

gGiftDay[125] = {
	 -- 键
	key =  125,
	 -- 名称
	name =  "6级符石",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_5.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,1101,40}},
	 -- 是否可选道具
	isChoose =  1,
	 -- 奖励
	reward2 =  {3,1,4006},
	 -- 每日限购次数
	count =  1,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  21,
	 -- 排序
	order =  2
};

gGiftDay[126] = {
	 -- 键
	key =  126,
	 -- 名称
	name =  "装备洗练彩玉",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftDay_4.png",
	 -- 价格
	price =  98,
	 -- 商品id
	product =  0,
	 -- 超值比例
	valueRate =  4.8,
	 -- 奖励
	reward1 =  {{1,401,980},{1,4301,520}},
	 -- 是否可选道具
	isChoose =  0,
	 -- 奖励
	reward2 =  {1,4302,30},
	 -- 每日限购次数
	count =  3,
	 -- 显示等级（绑定功能解锁等级）
	lockTypeId =  86,
	 -- 排序
	order =  12
};

return gGiftDay
