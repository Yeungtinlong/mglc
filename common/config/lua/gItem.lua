
-- gItem.xlsx 道具表
local gItem = {};

-- 数量
gItem.count = 69;

-- key数组
gItem.keys = {1001,1002,1003,2001,2002,2003,3003,3004,3005,3006,3401,3402,3403,3404,3405,3406,3407,3408,3409,3410,3411,3501,3502,3503,3504,3505,3506,3507,3508,3509,3510,3511,3601,3602,3603,3604,3605,3606,3607,3608,3609,3610,3611,4001,4002,4003,4004,4005,4006,5001,5002,6101,6102,6103,6201,6202,6203,6301,6302,6303,6401,6402,6403,6501,6502,6503,7401,7402,8001};




gItem[1001] = {
	 -- 键
	id =  1001,
	 -- 类型
	type =  1,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "一堆金币",
	 -- 描述
	describe =  "一小堆金币，打开可获得1小时离线金币",
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/gold_1.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[1002] = {
	 -- 键
	id =  1002,
	 -- 类型
	type =  1,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "一袋金币",
	 -- 描述
	describe =  "一大袋金币，打开可获得2小时离线金币",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/gold_2.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[1003] = {
	 -- 键
	id =  1003,
	 -- 类型
	type =  1,
	 -- 参数
	para =  {4},
	 -- 名称
	name =  "一箱金币",
	 -- 描述
	describe =  "满满一箱金币，打开可获得4小时离线金币",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/gold_3.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[2001] = {
	 -- 键
	id =  2001,
	 -- 类型
	type =  2,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "小袋粉尘",
	 -- 描述
	describe =  "一小袋粉尘，打开可获得1小时离线粉尘",
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/powder_1.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[2002] = {
	 -- 键
	id =  2002,
	 -- 类型
	type =  2,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "中袋粉尘",
	 -- 描述
	describe =  "满满一袋粉尘，打开可获得2小时离线粉尘",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/powder_2.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[2003] = {
	 -- 键
	id =  2003,
	 -- 类型
	type =  2,
	 -- 参数
	para =  {4},
	 -- 名称
	name =  "大袋粉尘",
	 -- 描述
	describe =  "超级大袋粉尘，打开可获得4小时离线粉尘",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/powder_3.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3003] = {
	 -- 键
	id =  3003,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {3},
	 -- 名称
	name =  "精良装备",
	 -- 描述
	describe =  "打开可获得一件随机精良装备",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[3004] = {
	 -- 键
	id =  3004,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4},
	 -- 名称
	name =  "史诗装备",
	 -- 描述
	describe =  "打开可获得一件随机史诗装备",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[3005] = {
	 -- 键
	id =  3005,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5},
	 -- 名称
	name =  "传说装备",
	 -- 描述
	describe =  "打开可获得一件随机传说装备",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[3006] = {
	 -- 键
	id =  3006,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6},
	 -- 名称
	name =  "神话装备",
	 -- 描述
	describe =  "打开可获得一件随机神话装备",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[3401] = {
	 -- 键
	id =  3401,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,1},
	 -- 名称
	name =  "史诗大剑",
	 -- 描述
	describe =  "打开可获得一件随机史诗大剑",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3402] = {
	 -- 键
	id =  3402,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,2},
	 -- 名称
	name =  "史诗法杖",
	 -- 描述
	describe =  "打开可获得一件随机史诗法杖",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3403] = {
	 -- 键
	id =  3403,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,3},
	 -- 名称
	name =  "史诗匕首",
	 -- 描述
	describe =  "打开可获得一件随机史诗匕首",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3404] = {
	 -- 键
	id =  3404,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,4},
	 -- 名称
	name =  "史诗盾牌",
	 -- 描述
	describe =  "打开可获得一件随机史诗盾牌",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3405] = {
	 -- 键
	id =  3405,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,5},
	 -- 名称
	name =  "史诗法器",
	 -- 描述
	describe =  "打开可获得一件随机史诗法器",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3406] = {
	 -- 键
	id =  3406,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,6},
	 -- 名称
	name =  "史诗项链",
	 -- 描述
	describe =  "打开可获得一件随机史诗项链",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3407] = {
	 -- 键
	id =  3407,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,7},
	 -- 名称
	name =  "史诗戒指",
	 -- 描述
	describe =  "打开可获得一件随机史诗戒指",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3408] = {
	 -- 键
	id =  3408,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,8},
	 -- 名称
	name =  "史诗头盔",
	 -- 描述
	describe =  "打开可获得一件随机史诗头盔",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3409] = {
	 -- 键
	id =  3409,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,9},
	 -- 名称
	name =  "史诗胸甲",
	 -- 描述
	describe =  "打开可获得一件随机史诗胸甲",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3410] = {
	 -- 键
	id =  3410,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,10},
	 -- 名称
	name =  "史诗手套",
	 -- 描述
	describe =  "打开可获得一件随机史诗手套",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3411] = {
	 -- 键
	id =  3411,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {4,11},
	 -- 名称
	name =  "史诗鞋子",
	 -- 描述
	describe =  "打开可获得一件随机史诗鞋子",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipEpic.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3501] = {
	 -- 键
	id =  3501,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,1},
	 -- 名称
	name =  "传说大剑",
	 -- 描述
	describe =  "打开可获得一件随机传说大剑",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3502] = {
	 -- 键
	id =  3502,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,2},
	 -- 名称
	name =  "传说法杖",
	 -- 描述
	describe =  "打开可获得一件随机传说法杖",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3503] = {
	 -- 键
	id =  3503,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,3},
	 -- 名称
	name =  "传说匕首",
	 -- 描述
	describe =  "打开可获得一件随机传说匕首",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3504] = {
	 -- 键
	id =  3504,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,4},
	 -- 名称
	name =  "传说盾牌",
	 -- 描述
	describe =  "打开可获得一件随机传说盾牌",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3505] = {
	 -- 键
	id =  3505,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,5},
	 -- 名称
	name =  "传说法器",
	 -- 描述
	describe =  "打开可获得一件随机传说法器",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3506] = {
	 -- 键
	id =  3506,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,6},
	 -- 名称
	name =  "传说项链",
	 -- 描述
	describe =  "打开可获得一件随机传说项链",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3507] = {
	 -- 键
	id =  3507,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,7},
	 -- 名称
	name =  "传说戒指",
	 -- 描述
	describe =  "打开可获得一件随机传说戒指",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3508] = {
	 -- 键
	id =  3508,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,8},
	 -- 名称
	name =  "传说头盔",
	 -- 描述
	describe =  "打开可获得一件随机传说头盔",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3509] = {
	 -- 键
	id =  3509,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,9},
	 -- 名称
	name =  "传说胸甲",
	 -- 描述
	describe =  "打开可获得一件随机传说胸甲",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3510] = {
	 -- 键
	id =  3510,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,10},
	 -- 名称
	name =  "传说手套",
	 -- 描述
	describe =  "打开可获得一件随机传说手套",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3511] = {
	 -- 键
	id =  3511,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {5,11},
	 -- 名称
	name =  "传说鞋子",
	 -- 描述
	describe =  "打开可获得一件随机传说鞋子",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipLegend.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3601] = {
	 -- 键
	id =  3601,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,1},
	 -- 名称
	name =  "神话大剑",
	 -- 描述
	describe =  "打开可获得一件随机神话大剑",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3602] = {
	 -- 键
	id =  3602,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,2},
	 -- 名称
	name =  "神话法杖",
	 -- 描述
	describe =  "打开可获得一件随机神话法杖",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3603] = {
	 -- 键
	id =  3603,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,3},
	 -- 名称
	name =  "神话匕首",
	 -- 描述
	describe =  "打开可获得一件随机神话匕首",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3604] = {
	 -- 键
	id =  3604,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,4},
	 -- 名称
	name =  "神话盾牌",
	 -- 描述
	describe =  "打开可获得一件随机神话盾牌",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3605] = {
	 -- 键
	id =  3605,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,5},
	 -- 名称
	name =  "神话法器",
	 -- 描述
	describe =  "打开可获得一件随机神话法器",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3606] = {
	 -- 键
	id =  3606,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,6},
	 -- 名称
	name =  "神话项链",
	 -- 描述
	describe =  "打开可获得一件随机神话项链",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3607] = {
	 -- 键
	id =  3607,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,7},
	 -- 名称
	name =  "神话戒指",
	 -- 描述
	describe =  "打开可获得一件随机神话戒指",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3608] = {
	 -- 键
	id =  3608,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,8},
	 -- 名称
	name =  "神话头盔",
	 -- 描述
	describe =  "打开可获得一件随机神话头盔",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3609] = {
	 -- 键
	id =  3609,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,9},
	 -- 名称
	name =  "神话胸甲",
	 -- 描述
	describe =  "打开可获得一件随机神话胸甲",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3610] = {
	 -- 键
	id =  3610,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,10},
	 -- 名称
	name =  "神话手套",
	 -- 描述
	describe =  "打开可获得一件随机神话手套",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[3611] = {
	 -- 键
	id =  3611,
	 -- 类型
	type =  3,
	 -- 参数
	para =  {6,11},
	 -- 名称
	name =  "神话鞋子",
	 -- 描述
	describe =  "打开可获得一件随机神话鞋子",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/equipMyth.png",
	 -- 获取途径
	getWay =  {"活动获得"}
};

gItem[4001] = {
	 -- 键
	id =  4001,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "1级符石",
	 -- 描述
	describe =  "打开可获得一颗随机1级符石",
	 -- 品质底图
	quality =  1,
	 -- 图标
	icon =  "uiTexture/common/rune_1.png",
	 -- 获取途径
	getWay =  {"冒险获得","公会狩猎获得","商店购买"}
};

gItem[4002] = {
	 -- 键
	id =  4002,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "2级符石",
	 -- 描述
	describe =  "打开可获得一颗随机2级符石",
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/rune_2.png",
	 -- 获取途径
	getWay =  {"公会狩猎获得","商店购买"}
};

gItem[4003] = {
	 -- 键
	id =  4003,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {3},
	 -- 名称
	name =  "3级符石",
	 -- 描述
	describe =  "打开可获得一颗随机3级符石",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/rune_3.png",
	 -- 获取途径
	getWay =  {"玩法获得","商店购买"}
};

gItem[4004] = {
	 -- 键
	id =  4004,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {4},
	 -- 名称
	name =  "4级符石",
	 -- 描述
	describe =  "打开可获得一颗随机4级符石",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/rune_4.png",
	 -- 获取途径
	getWay =  {"玩法获得","商店购买"}
};

gItem[4005] = {
	 -- 键
	id =  4005,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {5},
	 -- 名称
	name =  "5级符石",
	 -- 描述
	describe =  "打开可获得一颗随机5级符石",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/rune_5.png",
	 -- 获取途径
	getWay =  {"商店购买"}
};

gItem[4006] = {
	 -- 键
	id =  4006,
	 -- 类型
	type =  4,
	 -- 参数
	para =  {6},
	 -- 名称
	name =  "6级符石",
	 -- 描述
	describe =  "打开可获得一颗随机6级符石",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/rune_6.png",
	 -- 获取途径
	getWay =  {"商店购买"}
};

gItem[5001] = {
	 -- 键
	id =  5001,
	 -- 类型
	type =  5,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "随机徽章",
	 -- 描述
	describe =  "打开可获得一个随机职业徽章",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/badge_random.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[5002] = {
	 -- 键
	id =  5002,
	 -- 类型
	type =  5,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "随机高级徽章",
	 -- 描述
	describe =  "打开可获得一个随机职业高级徽章",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/badge_random_1.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[6101] = {
	 -- 键
	id =  6101,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "白鱼1",
	 -- 描述
	describe =  "普通的鱼类，获得后转化为1个宠物食物",
	 -- 品质底图
	quality =  1,
	 -- 图标
	icon =  "uiTexture/common/fish_1.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6102] = {
	 -- 键
	id =  6102,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "白鱼2",
	 -- 描述
	describe =  "普通的鱼类，获得后转化为1个宠物食物",
	 -- 品质底图
	quality =  1,
	 -- 图标
	icon =  "uiTexture/common/fish_1.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6103] = {
	 -- 键
	id =  6103,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {1},
	 -- 名称
	name =  "白鱼3",
	 -- 描述
	describe =  "普通的鱼类，获得后转化为1个宠物食物",
	 -- 品质底图
	quality =  1,
	 -- 图标
	icon =  "uiTexture/common/fish_1.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6201] = {
	 -- 键
	id =  6201,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "绿鱼1",
	 -- 描述
	describe =  "稀有的鱼类，获得后转化为2个宠物食物",
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/fish_2.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6202] = {
	 -- 键
	id =  6202,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "绿鱼2",
	 -- 描述
	describe =  "稀有的鱼类，获得后转化为2个宠物食物",
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/fish_2.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6203] = {
	 -- 键
	id =  6203,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {2},
	 -- 名称
	name =  "绿鱼3",
	 -- 描述
	describe =  "稀有的鱼类，获得后转化为2个宠物食物",
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/fish_2.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6301] = {
	 -- 键
	id =  6301,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {3},
	 -- 名称
	name =  "蓝鱼1",
	 -- 描述
	describe =  "珍贵的鱼类，获得后转化为3个宠物食物",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/fish_3.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6302] = {
	 -- 键
	id =  6302,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {3},
	 -- 名称
	name =  "蓝鱼2",
	 -- 描述
	describe =  "珍贵的鱼类，获得后转化为3个宠物食物",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/fish_3.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6303] = {
	 -- 键
	id =  6303,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {3},
	 -- 名称
	name =  "蓝鱼3",
	 -- 描述
	describe =  "珍贵的鱼类，获得后转化为3个宠物食物",
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/fish_3.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6401] = {
	 -- 键
	id =  6401,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {5},
	 -- 名称
	name =  "紫鱼1",
	 -- 描述
	describe =  "罕见的鱼类，获得后转化为5个宠物食物",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/fish_4.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6402] = {
	 -- 键
	id =  6402,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {5},
	 -- 名称
	name =  "紫鱼2",
	 -- 描述
	describe =  "罕见的鱼类，获得后转化为5个宠物食物",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/fish_4.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6403] = {
	 -- 键
	id =  6403,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {5},
	 -- 名称
	name =  "紫鱼3",
	 -- 描述
	describe =  "罕见的鱼类，获得后转化为5个宠物食物",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/fish_4.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6501] = {
	 -- 键
	id =  6501,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {8},
	 -- 名称
	name =  "橙鱼1",
	 -- 描述
	describe =  "极其罕见的鱼类，获得后转化为8个宠物食物",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/fish_5.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6502] = {
	 -- 键
	id =  6502,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {8},
	 -- 名称
	name =  "橙鱼2",
	 -- 描述
	describe =  "极其罕见的鱼类，获得后转化为8个宠物食物",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/fish_5.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[6503] = {
	 -- 键
	id =  6503,
	 -- 类型
	type =  6,
	 -- 参数
	para =  {8},
	 -- 名称
	name =  "橙鱼3",
	 -- 描述
	describe =  "极其罕见的鱼类，获得后转化为8个宠物食物",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/fish_5.png",
	 -- 获取途径
	getWay =  {"钓鱼获得"}
};

gItem[7401] = {
	 -- 键
	id =  7401,
	 -- 类型
	type =  7,
	 -- 参数
	para =  {4},
	 -- 名称
	name =  "A级宠物蛋",
	 -- 描述
	describe =  "打开可获得一个随机A级宠物",
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/egg_a.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[7402] = {
	 -- 键
	id =  7402,
	 -- 类型
	type =  7,
	 -- 参数
	para =  {5},
	 -- 名称
	name =  "S级宠物蛋",
	 -- 描述
	describe =  "打开可获得一个随机S级宠物",
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/egg_s.png",
	 -- 获取途径
	getWay =  {"活动获得","商店购买"}
};

gItem[8001] = {
	 -- 键
	id =  8001,
	 -- 类型
	type =  8,
	 -- 参数
	para =  {6},
	 -- 名称
	name =  "随机神话鱼饵",
	 -- 描述
	describe =  "打开可获得一个随机神话鱼饵",
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/fishBait_6.png",
	 -- 获取途径
	getWay =  {"终身卡获得"}
};

return gItem
