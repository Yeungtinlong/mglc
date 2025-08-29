
-- gRes.xlsx 资源表
local gRes = {};

-- 数量
gRes.count = 81;

-- key数组
gRes.keys = {101,201,301,302,401,501,601,602,701,702,703,704,705,711,712,713,714,715,801,901,1101,1301,1401,1701,1801,1901,2001,2002,2101,2201,2301,2401,2501,2601,2602,2701,2702,2703,2704,2705,2801,2901,3001,3101,3201,3301,3401,3501,3601,3602,3701,3801,3901,4001,4101,4201,4301,4302,4401,4501,10101,10102,10103,10104,10105,10201,10202,10203,10204,10205,10301,10302,10303,10304,10305,10306,10307,10308,10401,10402,10403};

gRes.exp=101
gRes.gold=201
gRes.powder=301
gRes.powderHigh=302
gRes.diamond=401
gRes.energy=501
gRes.scroll=601
gRes.scrollHigh=602
gRes.badgeBrave=701
gRes.badgeWisdom=702
gRes.badgeFast=703
gRes.badgeNature=704
gRes.badgeArcher=705
gRes.badgeBraveHigh=711
gRes.badgeWisdomHigh=712
gRes.badgeFastHigh=713
gRes.badgeNatureHigh=714
gRes.badgeArcherHigh=715
gRes.stoneRecast=801
gRes.stoneEnhance=901
gRes.paperRefresh=1101
gRes.advExp=1301
gRes.guildGold=1401
gRes.arenaTicket=1701
gRes.dEgg=1801
gRes.petFood=1901
gRes.glory=2001
gRes.gloryHigh=2002
gRes.ball=2101
gRes.nationalDayScore=2201
gRes.rouletteScore=2301
gRes.serverTicket=2401
gRes.serverMedal=2501
gRes.serverGlory=2601
gRes.serverGloryHigh=2602
gRes.keyBrave=2701
gRes.keyWisdom=2702
gRes.keyFast=2703
gRes.keyNature=2704
gRes.keyArcher=2705
gRes.guildExpeditionGold=2801
gRes.guildActive=2901
gRes.guildExp=3001
gRes.legendArenaTicket=3101
gRes.fishEnergy=3201
gRes.guildBattleGold=3301
gRes.dice=3401
gRes.rankContestTicket=3501
gRes.runeRefinePiece=3601
gRes.runeRefinePieceHigh=3602
gRes.wingEssence=3701
gRes.wingTicket=3801
gRes.blessTicket=3901
gRes.professionArenaTicket=4001
gRes.tarotKey=4101
gRes.runeTicket=4201
gRes.equipClearJade=4301
gRes.equipClearJadeHigh=4302
gRes.voucher=4401
gRes.scuffleTicket=4501
gRes.wing101=10101
gRes.wing102=10102
gRes.wing103=10103
gRes.wing104=10104
gRes.wing105=10105
gRes.wing201=10201
gRes.wing202=10202
gRes.wing203=10203
gRes.wing204=10204
gRes.wing205=10205
gRes.wing301=10301
gRes.wing302=10302
gRes.wing303=10303
gRes.wing304=10304
gRes.wing305=10305
gRes.wing306=10306
gRes.wing307=10307
gRes.wing308=10308
gRes.wing401=10401
gRes.wing402=10402
gRes.wing403=10403



gRes[101] = {
	 -- 键
	id =  101,
	 -- 名称
	name =  "exp",
	 -- 描述
	describe =  "英雄经验",
	 -- 内容
	content =  "冒险获得的珍贵资源，可以提升英雄等级",
	 -- 类型
	type =  1,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/exp.png",
	 -- 获取途径
	getWay =  {"冒险获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[201] = {
	 -- 键
	id =  201,
	 -- 名称
	name =  "gold",
	 -- 描述
	describe =  "金币",
	 -- 内容
	content =  "大陆上流通最广泛的货币，主要用来购买宝箱",
	 -- 类型
	type =  2,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/gold.png",
	 -- 获取途径
	getWay =  {"冒险获得","玩法奖励","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {101,102}
};

gRes[301] = {
	 -- 键
	id =  301,
	 -- 名称
	name =  "powder",
	 -- 描述
	describe =  "粉尘",
	 -- 内容
	content =  "分解装备获得的金属粉末，用途非常广泛",
	 -- 类型
	type =  3,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  1,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/powder.png",
	 -- 获取途径
	getWay =  {"分解装备获得"},
	 -- 获取途径跳转
	getWayJump =  {201}
};

gRes[302] = {
	 -- 键
	id =  302,
	 -- 名称
	name =  "powderHigh",
	 -- 描述
	describe =  "晶尘",
	 -- 内容
	content =  "分解装备获得的结晶，非常珍稀的资源",
	 -- 类型
	type =  3,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  2,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/powderHigh.png",
	 -- 获取途径
	getWay =  {"分解传说及以上品质装备"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[401] = {
	 -- 键
	id =  401,
	 -- 名称
	name =  "diamond",
	 -- 描述
	describe =  "钻石",
	 -- 内容
	content =  "非常珍贵的资源，可以购买多种商品",
	 -- 类型
	type =  4,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/diamond.png",
	 -- 获取途径
	getWay =  {"玩法奖励","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {301,302,303}
};

gRes[501] = {
	 -- 键
	id =  501,
	 -- 名称
	name =  "energy",
	 -- 描述
	describe =  "体力",
	 -- 内容
	content =  "英雄体力，冒险时消耗，会随时间慢慢恢复",
	 -- 类型
	type =  5,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/energy.png",
	 -- 获取途径
	getWay =  {"随时间恢复","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {401,402,403}
};

gRes[601] = {
	 -- 键
	id =  601,
	 -- 名称
	name =  "scroll",
	 -- 描述
	describe =  "卷轴",
	 -- 内容
	content =  "写满符文的卷轴，是普通训练的关键材料",
	 -- 类型
	type =  6,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  5,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/scroll.png",
	 -- 获取途径
	getWay =  {"信仰高塔获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {501,502,503,504,505}
};

gRes[602] = {
	 -- 键
	id =  602,
	 -- 名称
	name =  "scrollHigh",
	 -- 描述
	describe =  "高级卷轴",
	 -- 内容
	content =  "写满神秘符文的卷轴，是进阶训练的关键材料",
	 -- 类型
	type =  6,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  6,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/scroll_1.png",
	 -- 获取途径
	getWay =  {"宠物派遣获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {601,602,603,604,605}
};

gRes[701] = {
	 -- 键
	id =  701,
	 -- 名称
	name =  "badgeBrave",
	 -- 描述
	describe =  "英勇徽章",
	 -- 内容
	content =  "深渊试练的见证，是[圣骑士]皮肤升级的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  1,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  7,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/badge_1.png",
	 -- 获取途径
	getWay =  {"深渊试练获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {701,702,703,704,705}
};

gRes[702] = {
	 -- 键
	id =  702,
	 -- 名称
	name =  "badgeWisdom",
	 -- 描述
	describe =  "智慧徽章",
	 -- 内容
	content =  "深渊试练的见证，是[魔法师]皮肤升级的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  2,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  8,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/badge_2.png",
	 -- 获取途径
	getWay =  {"深渊试练获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {701,702,703,704,705}
};

gRes[703] = {
	 -- 键
	id =  703,
	 -- 名称
	name =  "badgeFast",
	 -- 描述
	describe =  "迅捷徽章",
	 -- 内容
	content =  "深渊试练的见证，是[暗猎者]皮肤升级的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  3,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  9,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/badge_3.png",
	 -- 获取途径
	getWay =  {"深渊试练获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {701,702,703,704,705}
};

gRes[704] = {
	 -- 键
	id =  704,
	 -- 名称
	name =  "badgeNature",
	 -- 描述
	describe =  "自然徽章",
	 -- 内容
	content =  "深渊试练的见证，是[德鲁伊]皮肤升级的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  4,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  10,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/badge_4.png",
	 -- 获取途径
	getWay =  {"深渊试练获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {701,702,703,704,705}
};

gRes[705] = {
	 -- 键
	id =  705,
	 -- 名称
	name =  "badgeArcher",
	 -- 描述
	describe =  "暗夜徽章",
	 -- 内容
	content =  "深渊试练的见证，是[弓箭手]皮肤升级的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  5,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  11,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/badge_5.png",
	 -- 获取途径
	getWay =  {"深渊试练获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {701,702,703,704,705}
};

gRes[711] = {
	 -- 键
	id =  711,
	 -- 名称
	name =  "badgeBraveHigh",
	 -- 描述
	describe =  "高级英勇徽章",
	 -- 内容
	content =  "竞技的荣耀之证，是[圣骑士]皮肤进阶的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  1,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  12,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/badge_1_1.png",
	 -- 获取途径
	getWay =  {"竞技场获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {801,802,803,804,805}
};

gRes[712] = {
	 -- 键
	id =  712,
	 -- 名称
	name =  "badgeWisdomHigh",
	 -- 描述
	describe =  "高级智慧徽章",
	 -- 内容
	content =  "竞技的荣耀之证，是[魔法师]皮肤进阶的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  2,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  13,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/badge_2_1.png",
	 -- 获取途径
	getWay =  {"竞技场获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {801,802,803,804,805}
};

gRes[713] = {
	 -- 键
	id =  713,
	 -- 名称
	name =  "badgeFastHigh",
	 -- 描述
	describe =  "高级迅捷徽章",
	 -- 内容
	content =  "竞技的荣耀之证，是[暗猎者]皮肤进阶的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  3,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  14,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/badge_3_1.png",
	 -- 获取途径
	getWay =  {"竞技场获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {801,802,803,804,805}
};

gRes[714] = {
	 -- 键
	id =  714,
	 -- 名称
	name =  "badgeNatureHigh",
	 -- 描述
	describe =  "高级自然徽章",
	 -- 内容
	content =  "竞技的荣耀之证，是[德鲁伊]皮肤进阶的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  4,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  15,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/badge_4_1.png",
	 -- 获取途径
	getWay =  {"竞技场获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {801,802,803,804,805}
};

gRes[715] = {
	 -- 键
	id =  715,
	 -- 名称
	name =  "badgeArcherHigh",
	 -- 描述
	describe =  "高级暗夜徽章",
	 -- 内容
	content =  "竞技的荣耀之证，是[弓箭手]皮肤进阶的关键材料",
	 -- 类型
	type =  7,
	 -- 参数
	para =  5,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  16,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/badge_5_1.png",
	 -- 获取途径
	getWay =  {"竞技场获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {801,802,803,804,805}
};

gRes[801] = {
	 -- 键
	id =  801,
	 -- 名称
	name =  "stoneRecast",
	 -- 描述
	describe =  "重铸石",
	 -- 内容
	content =  "珍贵的石头，用来重新随机装备属性",
	 -- 类型
	type =  8,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  3,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/stoneRecast.png",
	 -- 获取途径
	getWay =  {},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[901] = {
	 -- 键
	id =  901,
	 -- 名称
	name =  "stoneEnhance",
	 -- 描述
	describe =  "强化石",
	 -- 内容
	content =  "珍贵的石头，可以大幅提高装备属性",
	 -- 类型
	type =  9,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  4,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/stoneEnhance.png",
	 -- 获取途径
	getWay =  {"冒险获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {901,902,903,904,905}
};

gRes[1101] = {
	 -- 键
	id =  1101,
	 -- 名称
	name =  "paperRefresh",
	 -- 描述
	describe =  "洗练符",
	 -- 内容
	content =  "罕见的材料，用来重新随机符石共鸣效果",
	 -- 类型
	type =  11,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  17,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/paperRefresh.png",
	 -- 获取途径
	getWay =  {"公会狩猎获得","商店购买","限时礼包"},
	 -- 获取途径跳转
	getWayJump =  {1001,1002,1003,1004}
};

gRes[1301] = {
	 -- 键
	id =  1301,
	 -- 名称
	name =  "advExp",
	 -- 描述
	describe =  "玩家经验",
	 -- 内容
	content =  "可以提升玩家等级",
	 -- 类型
	type =  13,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/expAdv.png",
	 -- 获取途径
	getWay =  {"冒险获得"},
	 -- 获取途径跳转
	getWayJump =  {1101}
};

gRes[1401] = {
	 -- 键
	id =  1401,
	 -- 名称
	name =  "guildGold",
	 -- 描述
	describe =  "狩猎币",
	 -- 内容
	content =  "公会狩猎获得的货币，可以在狩猎商店购买珍贵道具",
	 -- 类型
	type =  14,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/goldGuild.png",
	 -- 获取途径
	getWay =  {"公会狩猎获得"},
	 -- 获取途径跳转
	getWayJump =  {1201,1202,1203}
};

gRes[1701] = {
	 -- 键
	id =  1701,
	 -- 名称
	name =  "arenaTicket",
	 -- 描述
	describe =  "竞技挑战券",
	 -- 内容
	content =  "竞技场的挑战券，可以增加挑战次数",
	 -- 类型
	type =  17,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  18,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/arenaTicket.png",
	 -- 获取途径
	getWay =  {"钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {1301,1302,1303,1304}
};

gRes[1801] = {
	 -- 键
	id =  1801,
	 -- 名称
	name =  "dEgg",
	 -- 描述
	describe =  "D级宠物蛋",
	 -- 内容
	content =  "打开可获得一个随机D级宠物",
	 -- 类型
	type =  18,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/egg_d.png",
	 -- 获取途径
	getWay =  {"宠物派遣获得","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {1401,1402,1403}
};

gRes[1901] = {
	 -- 键
	id =  1901,
	 -- 名称
	name =  "petFood",
	 -- 描述
	describe =  "宠物食物",
	 -- 内容
	content =  "喂食宠物的食物，可以提升宠物等级",
	 -- 类型
	type =  19,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/petFood.png",
	 -- 获取途径
	getWay =  {"钓鱼获得","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {1501,1502,1503,1504}
};

gRes[2001] = {
	 -- 键
	id =  2001,
	 -- 名称
	name =  "glory",
	 -- 描述
	describe =  "令牌",
	 -- 内容
	content =  "珍贵的令牌，是升级英雄光环的重要道具",
	 -- 类型
	type =  20,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  19,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/glory.png",
	 -- 获取途径
	getWay =  {"竞技场获得"},
	 -- 获取途径跳转
	getWayJump =  {1601,1602}
};

gRes[2002] = {
	 -- 键
	id =  2002,
	 -- 名称
	name =  "gloryHigh",
	 -- 描述
	describe =  "高级令牌",
	 -- 内容
	content =  "极其罕见的令牌，是进阶英雄光环的重要道具",
	 -- 类型
	type =  20,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  20,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/glory_1.png",
	 -- 获取途径
	getWay =  {"竞技场获得","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {1701,1702,1703,1704}
};

gRes[2101] = {
	 -- 键
	id =  2101,
	 -- 名称
	name =  "ball",
	 -- 描述
	describe =  "聚灵珠",
	 -- 内容
	content =  "充满灵气的宝珠，是升级星座的重要道具",
	 -- 类型
	type =  21,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  21,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/ball.png",
	 -- 获取途径
	getWay =  {"信仰高塔挂机收益"},
	 -- 获取途径跳转
	getWayJump =  {1801}
};

gRes[2201] = {
	 -- 键
	id =  2201,
	 -- 名称
	name =  "nationalDayScore",
	 -- 描述
	describe =  "春节积分",
	 -- 内容
	content =  "可以根据积分值领取欢度春节活动奖励",
	 -- 类型
	type =  22,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/nationalDayScore_1.png",
	 -- 获取途径
	getWay =  {"欢度春节限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2301] = {
	 -- 键
	id =  2301,
	 -- 名称
	name =  "rouletteScore",
	 -- 描述
	describe =  "轮盘积分",
	 -- 内容
	content =  "消耗1积分可以转动一次轮盘",
	 -- 类型
	type =  23,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/rouletteScore.png",
	 -- 获取途径
	getWay =  {"幸运轮盘任务获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2401] = {
	 -- 键
	id =  2401,
	 -- 名称
	name =  "serverTicket",
	 -- 描述
	describe =  "王座挑战券",
	 -- 内容
	content =  "王座之巅的挑战券，可以增加挑战次数",
	 -- 类型
	type =  24,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  22,
	 -- 品质底图
	quality =  2,
	 -- 图标
	icon =  "uiTexture/common/serverTicket.png",
	 -- 获取途径
	getWay =  {"钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {1901,1902}
};

gRes[2501] = {
	 -- 键
	id =  2501,
	 -- 名称
	name =  "serverMedal",
	 -- 描述
	describe =  "王座积分",
	 -- 内容
	content =  "王座之巅获得的积分，可以在王座商店兑换珍贵道具",
	 -- 类型
	type =  25,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  23,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/serverMedal.png",
	 -- 获取途径
	getWay =  {"王座之巅获得"},
	 -- 获取途径跳转
	getWayJump =  {2001}
};

gRes[2601] = {
	 -- 键
	id =  2601,
	 -- 名称
	name =  "serverGlory",
	 -- 描述
	describe =  "王座令牌",
	 -- 内容
	content =  "见证荣耀的令牌，是光环赋能的重要材料",
	 -- 类型
	type =  26,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  24,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/serverGlory.png",
	 -- 获取途径
	getWay =  {"王座之巅获得"},
	 -- 获取途径跳转
	getWayJump =  {2101,2102}
};

gRes[2602] = {
	 -- 键
	id =  2602,
	 -- 名称
	name =  "serverGloryHigh",
	 -- 描述
	describe =  "进阶王座令牌",
	 -- 内容
	content =  "见证荣耀的高级令牌，是赋能进阶的重要材料",
	 -- 类型
	type =  26,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  25,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/serverGlory_1.png",
	 -- 获取途径
	getWay =  {"王座之巅获得","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {2201,2202,2203,2204}
};

gRes[2701] = {
	 -- 键
	id =  2701,
	 -- 名称
	name =  "keyBrave",
	 -- 描述
	describe =  "圣骑士钥匙",
	 -- 内容
	content =  "用来打开[圣骑士]职业套装宝箱",
	 -- 类型
	type =  27,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  26,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/key_1.png",
	 -- 获取途径
	getWay =  {"魔物之地获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2702] = {
	 -- 键
	id =  2702,
	 -- 名称
	name =  "keyWisdom",
	 -- 描述
	describe =  "魔法师钥匙",
	 -- 内容
	content =  "用来打开[魔法师]职业套装宝箱",
	 -- 类型
	type =  27,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  27,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/key_2.png",
	 -- 获取途径
	getWay =  {"魔物之地获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2703] = {
	 -- 键
	id =  2703,
	 -- 名称
	name =  "keyFast",
	 -- 描述
	describe =  "暗猎者钥匙",
	 -- 内容
	content =  "用来打开[暗猎者]职业套装宝箱",
	 -- 类型
	type =  27,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  28,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/key_3.png",
	 -- 获取途径
	getWay =  {"魔物之地获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2704] = {
	 -- 键
	id =  2704,
	 -- 名称
	name =  "keyNature",
	 -- 描述
	describe =  "德鲁伊钥匙",
	 -- 内容
	content =  "用来打开[德鲁伊]职业套装宝箱",
	 -- 类型
	type =  27,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  29,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/key_4.png",
	 -- 获取途径
	getWay =  {"魔物之地获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2705] = {
	 -- 键
	id =  2705,
	 -- 名称
	name =  "keyArcher",
	 -- 描述
	describe =  "弓箭手钥匙",
	 -- 内容
	content =  "用来打开[弓箭手]职业套装宝箱",
	 -- 类型
	type =  27,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  30,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/key_5.png",
	 -- 获取途径
	getWay =  {"魔物之地获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[2801] = {
	 -- 键
	id =  2801,
	 -- 名称
	name =  "guildExpeditionGold",
	 -- 描述
	describe =  "远征币",
	 -- 内容
	content =  "公会远征获得的货币，可以在远征商店购买珍贵道具",
	 -- 类型
	type =  28,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/goldGuildExpedition.png",
	 -- 获取途径
	getWay =  {"公会远征获得"},
	 -- 获取途径跳转
	getWayJump =  {2501}
};

gRes[2901] = {
	 -- 键
	id =  2901,
	 -- 名称
	name =  "guildActive",
	 -- 描述
	describe =  "公会活跃",
	 -- 内容
	content =  "可用于领取公会活跃宝箱",
	 -- 类型
	type =  29,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/guildActive.png",
	 -- 获取途径
	getWay =  {"公会任务获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[3001] = {
	 -- 键
	id =  3001,
	 -- 名称
	name =  "guildExp",
	 -- 描述
	describe =  "公会经验",
	 -- 内容
	content =  "可以提升公会等级",
	 -- 类型
	type =  30,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/guildExp.png",
	 -- 获取途径
	getWay =  {"公会任务获得","公会祈福获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[3101] = {
	 -- 键
	id =  3101,
	 -- 名称
	name =  "legendArenaTicket",
	 -- 描述
	describe =  "传奇挑战券",
	 -- 内容
	content =  "传奇角斗场的挑战券，可以增加挑战次数",
	 -- 类型
	type =  31,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  31,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/arenaTicket_1.png",
	 -- 获取途径
	getWay =  {"钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {2301,2302}
};

gRes[3201] = {
	 -- 键
	id =  3201,
	 -- 名称
	name =  "fishEnergy",
	 -- 描述
	describe =  "钓鱼体力",
	 -- 内容
	content =  "钓鱼消耗的体力，每日0点回满，平时不会恢复",
	 -- 类型
	type =  32,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/fishEnergy.png",
	 -- 获取途径
	getWay =  {"自动恢复","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {2401,2402,2403,2404}
};

gRes[3301] = {
	 -- 键
	id =  3301,
	 -- 名称
	name =  "guildBattleGold",
	 -- 描述
	describe =  "挑战币",
	 -- 内容
	content =  "公会战获得的货币，可以在挑战商店购买珍贵道具",
	 -- 类型
	type =  33,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/goldGuildBattle.png",
	 -- 获取途径
	getWay =  {"公会战获得"},
	 -- 获取途径跳转
	getWayJump =  {2601}
};

gRes[3401] = {
	 -- 键
	id =  3401,
	 -- 名称
	name =  "dice",
	 -- 描述
	describe =  "浇水桶",
	 -- 内容
	content =  "春光露营节活动道具，消耗1个浇水桶可以浇树并前进一次",
	 -- 类型
	type =  34,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/monopolyDice_1.png",
	 -- 获取途径
	getWay =  {"露营节限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[3501] = {
	 -- 键
	id =  3501,
	 -- 名称
	name =  "rankContestTicket",
	 -- 描述
	describe =  "古神挑战券",
	 -- 内容
	content =  "古神战场的挑战券，可以增加挑战次数",
	 -- 类型
	type =  35,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/rankContestTicket.png",
	 -- 获取途径
	getWay =  {"钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {2701}
};

gRes[3601] = {
	 -- 键
	id =  3601,
	 -- 名称
	name =  "runeRefinePiece",
	 -- 描述
	describe =  "精炼碎片",
	 -- 内容
	content =  "符石精炼材料",
	 -- 类型
	type =  36,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  32,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/runeRefinePiece.png",
	 -- 获取途径
	getWay =  {"传奇角斗场获得"},
	 -- 获取途径跳转
	getWayJump =  {2801,2802}
};

gRes[3602] = {
	 -- 键
	id =  3602,
	 -- 名称
	name =  "runeRefinePieceHigh",
	 -- 描述
	describe =  "高级精炼碎片",
	 -- 内容
	content =  "符石精炼进阶材料",
	 -- 类型
	type =  36,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  33,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/runeRefinePieceHigh.png",
	 -- 获取途径
	getWay =  {"传奇角斗场获得","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {2901,2902,2903,2904}
};

gRes[3701] = {
	 -- 键
	id =  3701,
	 -- 名称
	name =  "wingEssence",
	 -- 描述
	describe =  "羽翼精华",
	 -- 内容
	content =  "羽翼通用升级材料，可用于提升所有羽翼等级",
	 -- 类型
	type =  37,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  34,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/wingEssence.png",
	 -- 获取途径
	getWay =  {"职业乱斗获得","羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3001,3002}
};

gRes[3801] = {
	 -- 键
	id =  3801,
	 -- 名称
	name =  "wingTicket",
	 -- 描述
	describe =  "羽翼券",
	 -- 内容
	content =  "可以在羽翼寻宝中抽取羽翼精华和羽翼碎片",
	 -- 类型
	type =  39,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  35,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wingTicket.png",
	 -- 获取途径
	getWay =  {"职业乱斗获得","钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {3101,3102}
};

gRes[3901] = {
	 -- 键
	id =  3901,
	 -- 名称
	name =  "blessTicket",
	 -- 描述
	describe =  "祝福之叶",
	 -- 内容
	content =  "神宠祈福活动道具，消耗1个祝福之叶可以祈福一次",
	 -- 类型
	type =  40,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/blessTicket.png",
	 -- 获取途径
	getWay =  {"神宠祈福限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[4001] = {
	 -- 键
	id =  4001,
	 -- 名称
	name =  "professionArenaTicket",
	 -- 描述
	describe =  "乱斗挑战券",
	 -- 内容
	content =  "职业乱斗的挑战券，可以增加挑战次数",
	 -- 类型
	type =  41,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  36,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/arenaTicket_2.png",
	 -- 获取途径
	getWay =  {"钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {3201}
};

gRes[4101] = {
	 -- 键
	id =  4101,
	 -- 名称
	name =  "tarotKey",
	 -- 描述
	describe =  "香粽",
	 -- 内容
	content =  "龙舟祈愿活动道具，每次翻牌需要消耗一定数量香粽",
	 -- 类型
	type =  42,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/tarotKey_1.png",
	 -- 获取途径
	getWay =  {"龙舟祈愿限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[4201] = {
	 -- 键
	id =  4201,
	 -- 名称
	name =  "runeTicket",
	 -- 描述
	describe =  "符石券",
	 -- 内容
	content =  "可以在符石抽奖中抽取符石",
	 -- 类型
	type =  43,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  37,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/runeTicket.png",
	 -- 获取途径
	getWay =  {"玩法奖励","钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[4301] = {
	 -- 键
	id =  4301,
	 -- 名称
	name =  "equipClearJade",
	 -- 描述
	describe =  "白晶",
	 -- 内容
	content =  "洁白无瑕的水晶，装备洗练的通用材料",
	 -- 类型
	type =  44,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  38,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/equipClearJade_1.png",
	 -- 获取途径
	getWay =  {"玩法奖励"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[4302] = {
	 -- 键
	id =  4302,
	 -- 名称
	name =  "equipClearJadeHigh",
	 -- 描述
	describe =  "彩晶",
	 -- 内容
	content =  "五彩斑斓的水晶，装备洗练时用来锁定词条的高级材料",
	 -- 类型
	type =  44,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  39,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/equipClearJade_2.png",
	 -- 获取途径
	getWay =  {"玩法奖励","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[4401] = {
	 -- 键
	id =  4401,
	 -- 名称
	name =  "voucher",
	 -- 描述
	describe =  "点券",
	 -- 内容
	content =  "可以进行快捷支付，购买付费商品，100点券=1元",
	 -- 类型
	type =  45,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/voucher.png",
	 -- 获取途径
	getWay =  {"活跃奖励","商店购买"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[4501] = {
	 -- 键
	id =  4501,
	 -- 名称
	name =  "scuffleTicket",
	 -- 描述
	describe =  "恶魔城入场券",
	 -- 内容
	content =  "决战恶魔城的入场券，可以增加挑战次数",
	 -- 类型
	type =  46,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  1,
	 -- 背包排序
	order =  40,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/arenaTicket_3.png",
	 -- 获取途径
	getWay =  {"钻石直购"},
	 -- 获取途径跳转
	getWayJump =  {3201}
};

gRes[10101] = {
	 -- 键
	id =  10101,
	 -- 名称
	name =  "wing101",
	 -- 描述
	describe =  "残破之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【残破之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/wing_10101.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10102] = {
	 -- 键
	id =  10102,
	 -- 名称
	name =  "wing102",
	 -- 描述
	describe =  "暗黑火翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【暗黑火翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/wing_20101.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10103] = {
	 -- 键
	id =  10103,
	 -- 名称
	name =  "wing103",
	 -- 描述
	describe =  "冰龙蓝翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【冰龙蓝翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/wing_30101.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10104] = {
	 -- 键
	id =  10104,
	 -- 名称
	name =  "wing104",
	 -- 描述
	describe =  "剧毒蝶翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【剧毒蝶翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/wing_40101.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10105] = {
	 -- 键
	id =  10105,
	 -- 名称
	name =  "wing105",
	 -- 描述
	describe =  "流云之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【流云之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  3,
	 -- 图标
	icon =  "uiTexture/common/wing_50101.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10201] = {
	 -- 键
	id =  10201,
	 -- 名称
	name =  "wing201",
	 -- 描述
	describe =  "邪恶之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【邪恶之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/wing_10201.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10202] = {
	 -- 键
	id =  10202,
	 -- 名称
	name =  "wing202",
	 -- 描述
	describe =  "流火之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【流火之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/wing_20201.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10203] = {
	 -- 键
	id =  10203,
	 -- 名称
	name =  "wing203",
	 -- 描述
	describe =  "碎冰之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【碎冰之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/wing_30201.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10204] = {
	 -- 键
	id =  10204,
	 -- 名称
	name =  "wing204",
	 -- 描述
	describe =  "新生之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【新生之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/wing_40201.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10205] = {
	 -- 键
	id =  10205,
	 -- 名称
	name =  "wing205",
	 -- 描述
	describe =  "虹光之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【虹光之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  4,
	 -- 图标
	icon =  "uiTexture/common/wing_50201.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10301] = {
	 -- 键
	id =  10301,
	 -- 名称
	name =  "wing301",
	 -- 描述
	describe =  "嗜血骨翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【嗜血骨翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_10301.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10302] = {
	 -- 键
	id =  10302,
	 -- 名称
	name =  "wing302",
	 -- 描述
	describe =  "赤焰之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【赤焰之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_20301.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10303] = {
	 -- 键
	id =  10303,
	 -- 名称
	name =  "wing303",
	 -- 描述
	describe =  "凛冬蝶翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【凛冬蝶翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_30301.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10304] = {
	 -- 键
	id =  10304,
	 -- 名称
	name =  "wing304",
	 -- 描述
	describe =  "古神之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【古神之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_40301.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10305] = {
	 -- 键
	id =  10305,
	 -- 名称
	name =  "wing305",
	 -- 描述
	describe =  "致幻之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【致幻之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_50301.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10306] = {
	 -- 键
	id =  10306,
	 -- 名称
	name =  "wing306",
	 -- 描述
	describe =  "熔岩骨翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【熔岩骨翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_20302.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10307] = {
	 -- 键
	id =  10307,
	 -- 名称
	name =  "wing307",
	 -- 描述
	describe =  "冰锋之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【冰锋之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_30302.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10308] = {
	 -- 键
	id =  10308,
	 -- 名称
	name =  "wing308",
	 -- 描述
	describe =  "毒心之翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【毒心之翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  5,
	 -- 图标
	icon =  "uiTexture/common/wing_40302.png",
	 -- 获取途径
	getWay =  {"羽翼寻宝获得"},
	 -- 获取途径跳转
	getWayJump =  {3301}
};

gRes[10401] = {
	 -- 键
	id =  10401,
	 -- 名称
	name =  "wing401",
	 -- 描述
	describe =  "星河玄翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【星河玄翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/wing_50401.png",
	 -- 获取途径
	getWay =  {"限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[10402] = {
	 -- 键
	id =  10402,
	 -- 名称
	name =  "wing402",
	 -- 描述
	describe =  "神树古翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【神树古翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/wing_50402.png",
	 -- 获取途径
	getWay =  {"限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

gRes[10403] = {
	 -- 键
	id =  10403,
	 -- 名称
	name =  "wing403",
	 -- 描述
	describe =  "洪荒神翼碎片",
	 -- 内容
	content =  "集齐一定数量碎片后，可以对羽翼【洪荒神翼】进行升星",
	 -- 类型
	type =  38,
	 -- 参数
	para =  0,
	 -- 是否在背包显示
	isShow =  0,
	 -- 背包排序
	order =  0,
	 -- 品质底图
	quality =  6,
	 -- 图标
	icon =  "uiTexture/common/wing_50403.png",
	 -- 获取途径
	getWay =  {"限时活动获得"},
	 -- 获取途径跳转
	getWayJump =  {}
};

return gRes
