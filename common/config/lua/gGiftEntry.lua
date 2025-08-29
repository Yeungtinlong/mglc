
-- gGiftEntry.xlsx 礼包入口表
local gGiftEntry = {};

-- 数量
gGiftEntry.count = 9;

-- key数组
gGiftEntry.keys = {3,4,5,6,7,8,9,10,11};

gGiftEntry.token=3
gGiftEntry.playerLevelFund=4
gGiftEntry.adventureFund=5
gGiftEntry.towerFund=6
gGiftEntry.petFund=7
gGiftEntry.skinFund=8
gGiftEntry.masterAdventureFund=9
gGiftEntry.masterTowerFund=10
gGiftEntry.wingFund=11



gGiftEntry[3] = {
	 -- 键
	id =  3,
	 -- 名称
	name =  "token",
	 -- 描述
	describe =  "招募令",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_token.png",
	 -- 排序
	order =  3,
	 -- 功能解锁
	lockTypeId =  44
};

gGiftEntry[4] = {
	 -- 键
	id =  4,
	 -- 名称
	name =  "playerLevelFund",
	 -- 描述
	describe =  "等级基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_level.png",
	 -- 排序
	order =  4,
	 -- 功能解锁
	lockTypeId =  101
};

gGiftEntry[5] = {
	 -- 键
	id =  5,
	 -- 名称
	name =  "adventureFund",
	 -- 描述
	describe =  "冒险基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_adv.png",
	 -- 排序
	order =  5,
	 -- 功能解锁
	lockTypeId =  102
};

gGiftEntry[6] = {
	 -- 键
	id =  6,
	 -- 名称
	name =  "towerFund",
	 -- 描述
	describe =  "爬塔基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_tower.png",
	 -- 排序
	order =  6,
	 -- 功能解锁
	lockTypeId =  103
};

gGiftEntry[7] = {
	 -- 键
	id =  7,
	 -- 名称
	name =  "petFund",
	 -- 描述
	describe =  "宠物基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_pet.png",
	 -- 排序
	order =  7,
	 -- 功能解锁
	lockTypeId =  104
};

gGiftEntry[8] = {
	 -- 键
	id =  8,
	 -- 名称
	name =  "skinFund",
	 -- 描述
	describe =  "皮肤升级基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_skin.png",
	 -- 排序
	order =  8,
	 -- 功能解锁
	lockTypeId =  105
};

gGiftEntry[9] = {
	 -- 键
	id =  9,
	 -- 名称
	name =  "masterAdventureFund",
	 -- 描述
	describe =  "大师冒险基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_adv.png",
	 -- 排序
	order =  9,
	 -- 功能解锁
	lockTypeId =  106
};

gGiftEntry[10] = {
	 -- 键
	id =  10,
	 -- 名称
	name =  "masterTowerFund",
	 -- 描述
	describe =  "大师爬塔基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_tower.png",
	 -- 排序
	order =  10,
	 -- 功能解锁
	lockTypeId =  107
};

gGiftEntry[11] = {
	 -- 键
	id =  11,
	 -- 名称
	name =  "wingFund",
	 -- 描述
	describe =  "羽翼基金",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_wing.png",
	 -- 排序
	order =  11,
	 -- 功能解锁
	lockTypeId =  108
};

return gGiftEntry
