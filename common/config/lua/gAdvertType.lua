
-- gAdvertType.xlsx 广告点位表
local gAdvertType = {};

-- 数量
gAdvertType.count = 15;

-- key数组
gAdvertType.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15};

gAdvertType.resetTalent=1
gAdvertType.refreshBox=2
gAdvertType.expandStore=3
gAdvertType.refreshMonster=4
gAdvertType.refreshEquipment=5
gAdvertType.offlineReward=6
gAdvertType.storeFreeEnergy=7
gAdvertType.cheapDayFreeReward=8
gAdvertType.cheapWeekFreeReward=9
gAdvertType.towerQuickWait=10
gAdvertType.roulette=11
gAdvertType.kfArena=12
gAdvertType.specialDayFreeReward=13
gAdvertType.freeWingBox=14
gAdvertType.scuffleBattleCardRefresh=15



gAdvertType[1] = {
	 -- 键
	id =  1,
	 -- 名称
	name =  "resetTalent",
	 -- 描述
	describe =  "重置天赋",
	 -- 内容
	content =  "重置天赋，并返还所有天赋点数",
	 -- 每日次数
	dayCount =  5,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  20,
	 -- 继续购买价格
	continuePrice =  {20},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "重置",
	 -- 免广告内容
	noAdContent =  "重置天赋，并返还所有天赋点",
	 -- 免广告确认文字
	noAdWord =  "重置",
	 -- 参数
	param =  0
};

gAdvertType[2] = {
	 -- 键
	id =  2,
	 -- 名称
	name =  "refreshBox",
	 -- 描述
	describe =  "免费$1",
	 -- 内容
	content =  "下次开$1免费，并且出现极品装备概率大大提高！",
	 -- 每日次数
	dayCount =  5,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  30,
	 -- 继续购买价格
	continuePrice =  {},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "刷新宝箱",
	 -- 免广告内容
	noAdContent =  "刷新更高品质宝箱并免费",
	 -- 免广告确认文字
	noAdWord =  "刷新",
	 -- 参数
	param =  0
};

gAdvertType[3] = {
	 -- 键
	id =  3,
	 -- 名称
	name =  "expandStore",
	 -- 描述
	describe =  "扩展仓库",
	 -- 内容
	content =  "解锁6格仓库空间",
	 -- 每日次数
	dayCount =  3,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  60,
	 -- 继续购买价格
	continuePrice =  {60},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[4] = {
	 -- 键
	id =  4,
	 -- 名称
	name =  "refreshMonster",
	 -- 描述
	describe =  "刷新怪物",
	 -- 内容
	content =  "重新随机怪物和区域效果",
	 -- 每日次数
	dayCount =  3,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  20,
	 -- 继续购买价格
	continuePrice =  {},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[5] = {
	 -- 键
	id =  5,
	 -- 名称
	name =  "refreshEquipment",
	 -- 描述
	describe =  "重新随机",
	 -- 内容
	content =  "重新随机一件同品质装备，不会重复",
	 -- 每日次数
	dayCount =  9999,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  30,
	 -- 继续购买价格
	continuePrice =  {},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[6] = {
	 -- 键
	id =  6,
	 -- 名称
	name =  "offlineReward",
	 -- 描述
	describe =  "离线收益",
	 -- 内容
	content =  "",
	 -- 每日次数
	dayCount =  0,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  0,
	 -- 继续购买价格
	continuePrice =  {},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[7] = {
	 -- 键
	id =  7,
	 -- 名称
	name =  "storeFreeEnergy",
	 -- 描述
	describe =  "免费体力",
	 -- 内容
	content =  "观看一段视频，领取体力",
	 -- 每日次数
	dayCount =  1,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  20,
	 -- 继续购买价格
	continuePrice =  {20},
	 -- 提示
	tip =  "商店免费体力",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[8] = {
	 -- 键
	id =  8,
	 -- 名称
	name =  "cheapDayFreeReward",
	 -- 描述
	describe =  "免费奖励",
	 -- 内容
	content =  "观看一段视频，领取奖励",
	 -- 每日次数
	dayCount =  1,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  20,
	 -- 继续购买价格
	continuePrice =  {20},
	 -- 提示
	tip =  "特惠每日免费奖励",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[9] = {
	 -- 键
	id =  9,
	 -- 名称
	name =  "cheapWeekFreeReward",
	 -- 描述
	describe =  "免费奖励",
	 -- 内容
	content =  "观看一段视频，领取奖励",
	 -- 每日次数
	dayCount =  1,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  20,
	 -- 继续购买价格
	continuePrice =  {20},
	 -- 提示
	tip =  "特惠每周免费奖励",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[10] = {
	 -- 键
	id =  10,
	 -- 名称
	name =  "towerQuickWait",
	 -- 描述
	describe =  "快速挂机",
	 -- 内容
	content =  "立即获得2小时挂机收益",
	 -- 每日次数
	dayCount =  5,
	 -- 广告次数
	adCount =  1,
	 -- 类型
	type =  2,
	 -- 钻石价格
	price =  30,
	 -- 继续购买价格
	continuePrice =  {50,80,120,150},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[11] = {
	 -- 键
	id =  11,
	 -- 名称
	name =  "roulette",
	 -- 描述
	describe =  "转盘",
	 -- 内容
	content =  "",
	 -- 每日次数
	dayCount =  0,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  0,
	 -- 继续购买价格
	continuePrice =  {},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[12] = {
	 -- 键
	id =  12,
	 -- 名称
	name =  "kfArena",
	 -- 描述
	describe =  "跨服竞技场",
	 -- 内容
	content =  "重新匹配挑战对手",
	 -- 每日次数
	dayCount =  9999,
	 -- 广告次数
	adCount =  1,
	 -- 类型
	type =  2,
	 -- 钻石价格
	price =  30,
	 -- 继续购买价格
	continuePrice =  {50,80,120,150},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[13] = {
	 -- 键
	id =  13,
	 -- 名称
	name =  "specialDayFreeReward",
	 -- 描述
	describe =  "免费奖励",
	 -- 内容
	content =  "观看一段视频，领取奖励",
	 -- 每日次数
	dayCount =  1,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  50,
	 -- 继续购买价格
	continuePrice =  {50},
	 -- 提示
	tip =  "每日特价免费奖励",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[14] = {
	 -- 键
	id =  14,
	 -- 名称
	name =  "freeWingBox",
	 -- 描述
	describe =  "免费寻宝",
	 -- 内容
	content =  "免费寻宝一次",
	 -- 每日次数
	dayCount =  2,
	 -- 广告次数
	adCount =  0,
	 -- 类型
	type =  1,
	 -- 钻石价格
	price =  50,
	 -- 继续购买价格
	continuePrice =  {},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

gAdvertType[15] = {
	 -- 键
	id =  15,
	 -- 名称
	name =  "scuffleBattleCardRefresh",
	 -- 描述
	describe =  "刷新",
	 -- 内容
	content =  "地下城乱斗战斗效果卡刷新",
	 -- 每日次数
	dayCount =  999,
	 -- 广告次数
	adCount =  999,
	 -- 类型
	type =  2,
	 -- 钻石价格
	price =  30,
	 -- 继续购买价格
	continuePrice =  {50,80,100,200,300},
	 -- 提示
	tip =  "",
	 -- 确认文字
	word =  "",
	 -- 免广告内容
	noAdContent =  "",
	 -- 免广告确认文字
	noAdWord =  "",
	 -- 参数
	param =  0
};

return gAdvertType
