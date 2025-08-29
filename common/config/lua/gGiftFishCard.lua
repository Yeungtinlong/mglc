
-- gGiftFishCard.xlsx 钓鱼特权表
local gGiftFishCard = {};

-- 数量
gGiftFishCard.count = 1;

-- key数组
gGiftFishCard.keys = {1};




gGiftFishCard[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "钓鱼特权卡",
	 -- 价格
	priceNew =  18,
	 -- 原价
	price =  68,
	 -- 超值比例
	valueRate =  4,
	 -- 自动钓鱼
	autoFish =  1,
	 -- 钓鱼体力上限
	fishEnergyUp =  40,
	 -- 持续时间（天）
	duration =  30
};

return gGiftFishCard
