
-- gGiftNewPlayer.xlsx 新手礼包表
local gGiftNewPlayer = {};

-- 数量
gGiftNewPlayer.count = 4;

-- key数组
gGiftNewPlayer.keys = {1,2,3,4};




gGiftNewPlayer[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "新手福利",
	 -- 价格
	price =  6,
	 -- 商品id
	product =  201,
	 -- 超值比例
	valueRate =  5,
	 -- 奖励
	reward =  {{1,201,4000},{1,401,120}},
	 -- 装备
	equipmentReward =  {10105001,40},
	 -- 适应等级
	adaptLevel =  30,
	 -- 装备根据职业决定属性
	coreAttribute =  {{1,12,13},{2,13,14},{3,14,15},{4,15,12},{5,12,14}},
	 -- 文字
	word =  "uiTexture/shop/bg_word_giftNew_1.png",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftNew_1.png",
	 -- 标题底板
	titleBg =  "uiTexture/shop/bg_title_giftNew_1.png"
};

gGiftNewPlayer[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "新手福利",
	 -- 价格
	price =  18,
	 -- 商品id
	product =  202,
	 -- 超值比例
	valueRate =  10,
	 -- 奖励
	reward =  {{1,401,360},{3,11605,1}},
	 -- 装备
	equipmentReward =  {10705008,50},
	 -- 适应等级
	adaptLevel =  30,
	 -- 装备根据职业决定属性
	coreAttribute =  {{1,12,13},{2,13,14},{3,14,15},{4,15,12},{5,12,14}},
	 -- 文字
	word =  "uiTexture/shop/bg_word_giftNew_2.png",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftNew_2.png",
	 -- 标题底板
	titleBg =  "uiTexture/shop/bg_title_giftNew_2.png"
};

gGiftNewPlayer[3] = {
	 -- 键
	key =  3,
	 -- 名称
	name =  "新手福利",
	 -- 价格
	price =  30,
	 -- 商品id
	product =  203,
	 -- 超值比例
	valueRate =  20,
	 -- 奖励
	reward =  {{1,401,600},{1,1901,200},{2,7402,1}},
	 -- 装备
	equipmentReward =  {10605009,60},
	 -- 适应等级
	adaptLevel =  30,
	 -- 装备根据职业决定属性
	coreAttribute =  {{1,12,13},{2,13,14},{3,14,15},{4,15,12},{5,12,14}},
	 -- 文字
	word =  "uiTexture/shop/bg_word_giftNew_3.png",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftNew_3.png",
	 -- 标题底板
	titleBg =  "uiTexture/shop/bg_title_giftNew_3.png"
};

gGiftNewPlayer[4] = {
	 -- 键
	key =  4,
	 -- 名称
	name =  "新手福利",
	 -- 价格
	price =  68,
	 -- 商品id
	product =  204,
	 -- 超值比例
	valueRate =  50,
	 -- 奖励
	reward =  {{1,401,1360},{1,3701,200},{1,10305,50}},
	 -- 装备
	equipmentReward =  {10806003,60},
	 -- 适应等级
	adaptLevel =  30,
	 -- 装备根据职业决定属性
	coreAttribute =  {{1,1},{2,1},{3,1},{4,1},{5,1}},
	 -- 文字
	word =  "uiTexture/shop/bg_word_giftNew_4.png",
	 -- 底板
	bg =  "uiTexture/shop/bg_giftNew_4.png",
	 -- 标题底板
	titleBg =  "uiTexture/shop/bg_title_giftNew_4.png"
};

return gGiftNewPlayer
