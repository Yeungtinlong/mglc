
-- gGiftMonthCard.xlsx 月卡表
local gGiftMonthCard = {};

-- 数量
gGiftMonthCard.count = 2;

-- key数组
gGiftMonthCard.keys = {1,2};




gGiftMonthCard[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "普通月卡",
	 -- 价格
	price =  30,
	 -- 商品id
	product =  101,
	 -- 购买后立得
	reward =  {{1,401,300},{2,3005,1}},
	 -- 立得装备最低等级
	level =  20,
	 -- 装备根据职业决定属性
	coreAttribute =  {{1,12,13},{2,13,14},{3,14,15},{4,15,12},{5,12,14}},
	 -- 每日领取
	dayReward =  {{1,401,40},{1,501,20},{2,3005,1}},
	 -- 战斗加速倍率
	battleSpeedUp =  0.1,
	 -- 离线收益加成
	offlineUp =  0.1,
	 -- 传说概率加成
	legendUp =  0.1,
	 -- 神话概率加成
	mythUp =  0,
	 -- 英雄体力上限
	energyUp =  20,
	 -- 体力购买次数
	energyBuyUp =  1,
	 -- 宠物派遣次数
	dispatchUp =  1,
	 -- 自动钓鱼
	autoFish =  1,
	 -- 钓鱼体力上限
	fishEnergyUp =  10,
	 -- 免广告
	adFree =  0,
	 -- 持续时间（天）
	duration =  30
};

gGiftMonthCard[2] = {
	 -- 键
	key =  2,
	 -- 名称
	name =  "超级月卡",
	 -- 价格
	price =  68,
	 -- 商品id
	product =  102,
	 -- 购买后立得
	reward =  {{1,401,680}},
	 -- 立得装备最低等级
	level =  0,
	 -- 装备根据职业决定属性
	coreAttribute =  {},
	 -- 每日领取
	dayReward =  {{1,401,80},{1,901,20}},
	 -- 战斗加速倍率
	battleSpeedUp =  0.2,
	 -- 离线收益加成
	offlineUp =  0.2,
	 -- 传说概率加成
	legendUp =  0.2,
	 -- 神话概率加成
	mythUp =  0.2,
	 -- 英雄体力上限
	energyUp =  40,
	 -- 体力购买次数
	energyBuyUp =  2,
	 -- 宠物派遣次数
	dispatchUp =  2,
	 -- 自动钓鱼
	autoFish =  1,
	 -- 钓鱼体力上限
	fishEnergyUp =  30,
	 -- 免广告
	adFree =  1,
	 -- 持续时间（天）
	duration =  30
};

return gGiftMonthCard
