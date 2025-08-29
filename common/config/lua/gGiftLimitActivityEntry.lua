
-- gGiftLimitActivityEntry.xlsx 限时活动入口表
local gGiftLimitActivityEntry = {};

-- 数量
gGiftLimitActivityEntry.count = 4;

-- key数组
gGiftLimitActivityEntry.keys = {1,2,3,4};

gGiftLimitActivityEntry.flashSale=1
gGiftLimitActivityEntry.totalRecharge=2
gGiftLimitActivityEntry.dayRecharge=3
gGiftLimitActivityEntry.totalNewYear=4



gGiftLimitActivityEntry[1] = {
	 -- 键
	id =  1,
	 -- 名称
	name =  "flashSale",
	 -- 描述
	describe =  "购物狂欢",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_giftFlashSale.png",
	 -- 排序
	order =  1
};

gGiftLimitActivityEntry[2] = {
	 -- 键
	id =  2,
	 -- 名称
	name =  "totalRecharge",
	 -- 描述
	describe =  "累计充值",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_giftTotalRecharge.png",
	 -- 排序
	order =  2
};

gGiftLimitActivityEntry[3] = {
	 -- 键
	id =  3,
	 -- 名称
	name =  "dayRecharge",
	 -- 描述
	describe =  "累天返利",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_giftDayRecharge.png",
	 -- 排序
	order =  3
};

gGiftLimitActivityEntry[4] = {
	 -- 键
	id =  4,
	 -- 名称
	name =  "totalNewYear",
	 -- 描述
	describe =  "端午累充",
	 -- 内容
	content =  "",
	 -- 入口图标
	entryIcon =  "uiTexture/fund/entry_giftTotalNewYear.png",
	 -- 排序
	order =  4
};

return gGiftLimitActivityEntry
