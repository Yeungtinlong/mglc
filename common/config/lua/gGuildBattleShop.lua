
-- gGuildBattleShop.xlsx 公会战商店表
local gGuildBattleShop = {};

-- 数量
gGuildBattleShop.count = 10;

-- key数组
gGuildBattleShop.keys = {101,102,103,104,105,106,107,108,109,110};




gGuildBattleShop[101] = {
	 -- 键
	key =  101,
	 -- 商品
	goods =  {1,901,20},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  500,
	 -- 位置
	place =  1,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  20,
	 -- 道具名称
	name =  "强化石",
	 -- 需要公会达到评级
	condition =  1,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[102] = {
	 -- 键
	key =  102,
	 -- 商品
	goods =  {1,2001,5},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  1000,
	 -- 位置
	place =  2,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  5,
	 -- 道具名称
	name =  "令牌",
	 -- 需要公会达到评级
	condition =  1,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[103] = {
	 -- 键
	key =  103,
	 -- 商品
	goods =  {1,3201,20},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  800,
	 -- 位置
	place =  3,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  5,
	 -- 道具名称
	name =  "钓鱼体力",
	 -- 需要公会达到评级
	condition =  1,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[104] = {
	 -- 键
	key =  104,
	 -- 商品
	goods =  {2,4004,1},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  3000,
	 -- 位置
	place =  4,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  1,
	 -- 道具名称
	name =  "4级符石",
	 -- 需要公会达到评级
	condition =  1,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[105] = {
	 -- 键
	key =  105,
	 -- 商品
	goods =  {2,7401,1},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  3250,
	 -- 位置
	place =  5,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  1,
	 -- 道具名称
	name =  "A级宠物蛋",
	 -- 需要公会达到评级
	condition =  1,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[106] = {
	 -- 键
	key =  106,
	 -- 商品
	goods =  {1,602,3},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  900,
	 -- 位置
	place =  6,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  5,
	 -- 道具名称
	name =  "高级卷轴",
	 -- 需要公会达到评级
	condition =  2,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[107] = {
	 -- 键
	key =  107,
	 -- 商品
	goods =  {1,3,711,712,713,714,715},
	 -- 是否可选
	isChoose =  1,
	 -- 价格（挑战币）
	price =  900,
	 -- 位置
	place =  7,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  5,
	 -- 道具名称
	name =  "高级徽章",
	 -- 需要公会达到评级
	condition =  2,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[108] = {
	 -- 键
	key =  108,
	 -- 商品
	goods =  {1,2002,2},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  2000,
	 -- 位置
	place =  8,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  3,
	 -- 道具名称
	name =  "高级令牌",
	 -- 需要公会达到评级
	condition =  2,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[109] = {
	 -- 键
	key =  109,
	 -- 商品
	goods =  {1,2602,2},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  2000,
	 -- 位置
	place =  9,
	 -- 限购类型
	buyType =  0,
	 -- 限购数量
	buyCount =  3,
	 -- 道具名称
	name =  "进阶王座令牌",
	 -- 需要公会达到评级
	condition =  2,
	 -- 可购买时亮红点
	redDot =  0
};

gGuildBattleShop[110] = {
	 -- 键
	key =  110,
	 -- 商品
	goods =  {2,4006,1},
	 -- 是否可选
	isChoose =  0,
	 -- 价格（挑战币）
	price =  15000,
	 -- 位置
	place =  10,
	 -- 限购类型
	buyType =  1,
	 -- 限购数量
	buyCount =  1,
	 -- 道具名称
	name =  "6级符石",
	 -- 需要公会达到评级
	condition =  3,
	 -- 可购买时亮红点
	redDot =  0
};

return gGuildBattleShop
