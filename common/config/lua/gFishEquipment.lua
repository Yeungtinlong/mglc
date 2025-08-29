
-- gFishEquipment.xlsx 钓鱼装备表
local gFishEquipment = {};

-- 数量
gFishEquipment.count = 6;

-- key数组
gFishEquipment.keys = {1,2,3,4,5,6};




gFishEquipment[1] = {
	 -- 品质
	quality =  1,
	 -- 品质掉落权重
	qualityWeight =  1,
	 -- 通用装备权重
	commonWeight =  100,
	 -- 钓鱼专属装备权重
	specialWeight =  0,
	 -- 钓鱼专属装备id
	equipment =  {},
	 -- 食物数量
	foodNum =  0,
	 -- 详情描述
	describe =  "无需描述",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1"
};

gFishEquipment[2] = {
	 -- 品质
	quality =  2,
	 -- 品质掉落权重
	qualityWeight =  1,
	 -- 通用装备权重
	commonWeight =  100,
	 -- 钓鱼专属装备权重
	specialWeight =  0,
	 -- 钓鱼专属装备id
	equipment =  {},
	 -- 食物数量
	foodNum =  0,
	 -- 详情描述
	describe =  "无需描述",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_1"
};

gFishEquipment[3] = {
	 -- 品质
	quality =  3,
	 -- 品质掉落权重
	qualityWeight =  1,
	 -- 通用装备权重
	commonWeight =  100,
	 -- 钓鱼专属装备权重
	specialWeight =  0,
	 -- 钓鱼专属装备id
	equipment =  {},
	 -- 食物数量
	foodNum =  0,
	 -- 详情描述
	describe =  "无需描述",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_2"
};

gFishEquipment[4] = {
	 -- 品质
	quality =  4,
	 -- 品质掉落权重
	qualityWeight =  200,
	 -- 通用装备权重
	commonWeight =  100,
	 -- 钓鱼专属装备权重
	specialWeight =  0,
	 -- 钓鱼专属装备id
	equipment =  {},
	 -- 食物数量
	foodNum =  0,
	 -- 详情描述
	describe =  "无需描述",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_2"
};

gFishEquipment[5] = {
	 -- 品质
	quality =  5,
	 -- 品质掉落权重
	qualityWeight =  80,
	 -- 通用装备权重
	commonWeight =  60,
	 -- 钓鱼专属装备权重
	specialWeight =  40,
	 -- 钓鱼专属装备id
	equipment =  {10205029,10805044,10905045,10505026,10105026},
	 -- 食物数量
	foodNum =  0,
	 -- 详情描述
	describe =  "无需描述",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_3"
};

gFishEquipment[6] = {
	 -- 品质
	quality =  6,
	 -- 品质掉落权重
	qualityWeight =  20,
	 -- 通用装备权重
	commonWeight =  60,
	 -- 钓鱼专属装备权重
	specialWeight =  40,
	 -- 钓鱼专属装备id
	equipment =  {10106006,10106007,10106008,10506007},
	 -- 食物数量
	foodNum =  0,
	 -- 详情描述
	describe =  "无需描述",
	 -- 钓鱼动画
	animationName =  "fishPoleAnimation_3"
};

return gFishEquipment
