
-- gGiftLifeCard.xlsx 终身卡表
local gGiftLifeCard = {};

-- 数量
gGiftLifeCard.count = 1;

-- key数组
gGiftLifeCard.keys = {1};




gGiftLifeCard[1] = {
	 -- 键
	key =  1,
	 -- 名称
	name =  "终身卡",
	 -- 价格
	price =  168,
	 -- 购买立得奖励
	rewardBuy =  {{1,401,1680},{1,501,100},{2,3006,1}},
	 -- 每日领取奖励
	rewardDay =  {{1,4401,100},{1,4201,2},{1,3801,2},{2,8001,30}},
	 -- 属性加成
	attribute =  {{12,500},{13,500},{14,500},{15,500},{1,5000}},
	 -- 冒险强化石产出提升
	stoneUp =  0.5,
	 -- 冒险符石产出提升
	runeUp =  0.5,
	 -- 公会狩猎每日次数增加
	huntCount =  0,
	 -- 深渊每日次数增加
	abyssCount =  1,
	 -- 羽翼寻宝传说保底次数
	wingCount =  120
};

return gGiftLifeCard
