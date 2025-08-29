
-- gAdventureArea.xlsx 冒险区域表
local gAdventureArea = {};

-- 数量
gAdventureArea.count = 68;

-- key数组
gAdventureArea.keys = {101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,401,501,601,701,801,901,1001,1101};




gAdventureArea[101] = {
	 -- 键
	key =  101,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  1,
	 -- 章节名
	name =  "艾尔文森林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10101,10102,10103,10104,10105},
	 -- 首通奖励
	firstReward =  {{1,201,1000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_101.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap"
};

gAdventureArea[102] = {
	 -- 键
	key =  102,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  2,
	 -- 章节名
	name =  "月神湖泊",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10201,10202,10203,10204,10205,10206,10207},
	 -- 首通奖励
	firstReward =  {{1,201,2000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_102.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style1"
};

gAdventureArea[103] = {
	 -- 键
	key =  103,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  3,
	 -- 章节名
	name =  "荆棘谷",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10301,10302,10303,10304,10305,10306,10307,10308},
	 -- 首通奖励
	firstReward =  {{1,201,4000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_103.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style2"
};

gAdventureArea[104] = {
	 -- 键
	key =  104,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  4,
	 -- 章节名
	name =  "暮色森林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10401,10402,10403,10404,10405,10406,10407,10408,10409,10410},
	 -- 首通奖励
	firstReward =  {{1,201,8000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_104.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[105] = {
	 -- 键
	key =  105,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  5,
	 -- 章节名
	name =  "荒芜之地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10501,10502,10503,10504,10505,10506,10507,10508,10509,10510},
	 -- 首通奖励
	firstReward =  {{1,201,12000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_105.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[106] = {
	 -- 键
	key =  106,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  6,
	 -- 章节名
	name =  "诅咒之地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10601,10602,10603,10604,10605,10606,10607,10608,10609,10610},
	 -- 首通奖励
	firstReward =  {{1,201,18000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_106.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[107] = {
	 -- 键
	key =  107,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  7,
	 -- 章节名
	name =  "赤瘠山",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10701,10702,10703,10704,10705,10706,10707,10708,10709,10710},
	 -- 首通奖励
	firstReward =  {{1,201,27000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_107.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[108] = {
	 -- 键
	key =  108,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  8,
	 -- 章节名
	name =  "死亡矿井",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10801,10802,10803,10804,10805,10806,10807,10808,10809,10810},
	 -- 首通奖励
	firstReward =  {{1,201,40500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_108.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[109] = {
	 -- 键
	key =  109,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  9,
	 -- 章节名
	name =  "逆风小径",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {10901,10902,10903,10904,10905,10906,10907,10908,10909,10910},
	 -- 首通奖励
	firstReward =  {{1,201,48600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_109.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[110] = {
	 -- 键
	key =  110,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  10,
	 -- 章节名
	name =  "阿拉希高地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11001,11002,11003,11004,11005,11006,11007,11008,11009,11010},
	 -- 首通奖励
	firstReward =  {{1,201,58400},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_110.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[111] = {
	 -- 键
	key =  111,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  11,
	 -- 章节名
	name =  "黑水湿地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11101,11102,11103,11104,11105,11106,11107,11108,11109,11110},
	 -- 首通奖励
	firstReward =  {{1,201,70000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_111.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[112] = {
	 -- 键
	key =  112,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  12,
	 -- 章节名
	name =  "悲伤沼泽",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11201,11202,11203,11204,11205,11206,11207,11208,11209,11210},
	 -- 首通奖励
	firstReward =  {{1,201,84000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_112.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[113] = {
	 -- 键
	key =  113,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  13,
	 -- 章节名
	name =  "西部荒野",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11301,11302,11303,11304,11305,11306,11307,11308,11309,11310},
	 -- 首通奖励
	firstReward =  {{1,201,100800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_113.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[114] = {
	 -- 键
	key =  114,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  14,
	 -- 章节名
	name =  "幽暗洞窟",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11401,11402,11403,11404,11405,11406,11407,11408,11409,11410},
	 -- 首通奖励
	firstReward =  {{1,201,121000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_114.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[115] = {
	 -- 键
	key =  115,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  15,
	 -- 章节名
	name =  "影月墓地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11501,11502,11503,11504,11505,11506,11507,11508,11509,11510},
	 -- 首通奖励
	firstReward =  {{1,201,145200},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_115.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[116] = {
	 -- 键
	key =  116,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  16,
	 -- 章节名
	name =  "黑石塔",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11601,11602,11603,11604,11605,11606,11607,11608,11609,11610},
	 -- 首通奖励
	firstReward =  {{1,201,174200},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_116.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[117] = {
	 -- 键
	key =  117,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  17,
	 -- 章节名
	name =  "极寒冰川",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11701,11702,11703,11704,11705,11706,11707,11708,11709,11710},
	 -- 首通奖励
	firstReward =  {{1,201,209000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_117.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[118] = {
	 -- 键
	key =  118,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  18,
	 -- 章节名
	name =  "幽深雪林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11801,11802,11803,11804,11805,11806,11807,11808,11809,11810},
	 -- 首通奖励
	firstReward =  {{1,201,250800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_118.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[119] = {
	 -- 键
	key =  119,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  19,
	 -- 章节名
	name =  "结冰之湖",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {11901,11902,11903,11904,11905,11906,11907,11908,11909,11910},
	 -- 首通奖励
	firstReward =  {{1,201,301000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_119.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[120] = {
	 -- 键
	key =  120,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  20,
	 -- 章节名
	name =  "雪山之巅",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12001,12002,12003,12004,12005,12006,12007,12008,12009,12010},
	 -- 首通奖励
	firstReward =  {{1,201,361200},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_120.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[121] = {
	 -- 键
	key =  121,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  21,
	 -- 章节名
	name =  "燃烧平原",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12101,12102,12103,12104,12105,12106,12107,12108,12109,12110},
	 -- 首通奖励
	firstReward =  {{1,201,433400},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_121.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[122] = {
	 -- 键
	key =  122,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  22,
	 -- 章节名
	name =  "灼热峡谷",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12201,12202,12203,12204,12205,12206,12207,12208,12209,12210},
	 -- 首通奖励
	firstReward =  {{1,201,520000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_122.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[123] = {
	 -- 键
	key =  123,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  23,
	 -- 章节名
	name =  "火山口",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12301,12302,12303,12304,12305,12306,12307,12308,12309,12310},
	 -- 首通奖励
	firstReward =  {{1,201,624000},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_123.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[124] = {
	 -- 键
	key =  124,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  24,
	 -- 章节名
	name =  "熔岩炼狱",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12401,12402,12403,12404,12405,12406,12407,12408,12409,12410},
	 -- 首通奖励
	firstReward =  {{1,201,748800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_124.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[125] = {
	 -- 键
	key =  125,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  25,
	 -- 章节名
	name =  "黑光河谷",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12501,12502,12503,12504,12505,12506,12507,12508,12509,12510},
	 -- 首通奖励
	firstReward =  {{1,201,898600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_102.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[126] = {
	 -- 键
	key =  126,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  26,
	 -- 章节名
	name =  "空旷林场",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12601,12602,12603,12604,12605,12606,12607,12608,12609,12610},
	 -- 首通奖励
	firstReward =  {{1,201,1078300},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_104.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[127] = {
	 -- 键
	key =  127,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  27,
	 -- 章节名
	name =  "神秘洞穴",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12701,12702,12703,12704,12705,12706,12707,12708,12709,12710},
	 -- 首通奖励
	firstReward =  {{1,201,1293900},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_106.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[128] = {
	 -- 键
	key =  128,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  28,
	 -- 章节名
	name =  "古老密林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12801,12802,12803,12804,12805,12806,12807,12808,12809,12810},
	 -- 首通奖励
	firstReward =  {{1,201,1552700},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_101.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[129] = {
	 -- 键
	key =  129,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  29,
	 -- 章节名
	name =  "呼啸峡谷",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {12901,12902,12903,12904,12905,12906,12907,12908,12909,12910},
	 -- 首通奖励
	firstReward =  {{1,201,1863300},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_103.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[130] = {
	 -- 键
	key =  130,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  30,
	 -- 章节名
	name =  "幽夜暗河",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13001,13002,13003,13004,13005,13006,13007,13008,13009,13010},
	 -- 首通奖励
	firstReward =  {{1,201,2235900},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_105.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[131] = {
	 -- 键
	key =  131,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  31,
	 -- 章节名
	name =  "凄冷山崖",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13101,13102,13103,13104,13105,13106,13107,13108,13109,13110},
	 -- 首通奖励
	firstReward =  {{1,201,2683100},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_107.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[132] = {
	 -- 键
	key =  132,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  32,
	 -- 章节名
	name =  "碎石草地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13201,13202,13203,13204,13205,13206,13207,13208,13209,13210},
	 -- 首通奖励
	firstReward =  {{1,201,3219700},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_109.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[133] = {
	 -- 键
	key =  133,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  33,
	 -- 章节名
	name =  "黑水河流",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13301,13302,13303,13304,13305,13306,13307,13308,13309,13310},
	 -- 首通奖励
	firstReward =  {{1,201,3863600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_111.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[134] = {
	 -- 键
	key =  134,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  34,
	 -- 章节名
	name =  "黄金矿场",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13401,13402,13403,13404,13405,13406,13407,13408,13409,13410},
	 -- 首通奖励
	firstReward =  {{1,201,4636300},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_108.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[135] = {
	 -- 键
	key =  135,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  35,
	 -- 章节名
	name =  "巨魔营地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13501,13502,13503,13504,13505,13506,13507,13508,13509,13510},
	 -- 首通奖励
	firstReward =  {{1,201,5563600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_110.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[136] = {
	 -- 键
	key =  136,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  36,
	 -- 章节名
	name =  "瘴气沼泽",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13601,13602,13603,13604,13605,13606,13607,13608,13609,13610},
	 -- 首通奖励
	firstReward =  {{1,201,6676300},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_112.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[137] = {
	 -- 键
	key =  137,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  37,
	 -- 章节名
	name =  "暮色荒野",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13701,13702,13703,13704,13705,13706,13707,13708,13709,13710},
	 -- 首通奖励
	firstReward =  {{1,201,8011500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_113.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[138] = {
	 -- 键
	key =  138,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  38,
	 -- 章节名
	name =  "幽暗洞窟",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13801,13802,13803,13804,13805,13806,13807,13808,13809,13810},
	 -- 首通奖励
	firstReward =  {{1,201,9613800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_114.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[139] = {
	 -- 键
	key =  139,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  39,
	 -- 章节名
	name =  "诡秘墓园",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {13901,13902,13903,13904,13905,13906,13907,13908,13909,13910},
	 -- 首通奖励
	firstReward =  {{1,201,11536500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_115.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[140] = {
	 -- 键
	key =  140,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  40,
	 -- 章节名
	name =  "远古遗迹",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14001,14002,14003,14004,14005,14006,14007,14008,14009,14010},
	 -- 首通奖励
	firstReward =  {{1,201,11537500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_116.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[141] = {
	 -- 键
	key =  141,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  41,
	 -- 章节名
	name =  "极寒冰川",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14101,14102,14103,14104,14105,14106,14107,14108,14109,14110},
	 -- 首通奖励
	firstReward =  {{1,201,11538500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_117.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[142] = {
	 -- 键
	key =  142,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  42,
	 -- 章节名
	name =  "幽深雪林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14201,14202,14203,14204,14205,14206,14207,14208,14209,14210},
	 -- 首通奖励
	firstReward =  {{1,201,11539500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_118.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[143] = {
	 -- 键
	key =  143,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  43,
	 -- 章节名
	name =  "结冰之湖",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14301,14302,14303,14304,14305,14306,14307,14308,14309,14310},
	 -- 首通奖励
	firstReward =  {{1,201,11540500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_119.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[144] = {
	 -- 键
	key =  144,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  44,
	 -- 章节名
	name =  "雪山之巅",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14401,14402,14403,14404,14405,14406,14407,14408,14409,14410},
	 -- 首通奖励
	firstReward =  {{1,201,11541500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_120.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[145] = {
	 -- 键
	key =  145,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  45,
	 -- 章节名
	name =  "焦土森林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14501,14502,14503,14504,14505,14506,14507,14508,14509,14510},
	 -- 首通奖励
	firstReward =  {{1,201,11542500},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_121.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[146] = {
	 -- 键
	key =  146,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  46,
	 -- 章节名
	name =  "岩浆河",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14601,14602,14603,14604,14605,14606,14607,14608,14609,14610},
	 -- 首通奖励
	firstReward =  {{1,201,13843800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_122.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[147] = {
	 -- 键
	key =  147,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  47,
	 -- 章节名
	name =  "火山口",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14701,14702,14703,14704,14705,14706,14707,14708,14709,14710},
	 -- 首通奖励
	firstReward =  {{1,201,13844800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_123.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[148] = {
	 -- 键
	key =  148,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  48,
	 -- 章节名
	name =  "流光湖泊",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14801,14802,14803,14804,14805,14806,14807,14808,14809,14810},
	 -- 首通奖励
	firstReward =  {{1,201,13845800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_102.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[149] = {
	 -- 键
	key =  149,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  49,
	 -- 章节名
	name =  "空旷林场",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {14901,14902,14903,14904,14905,14906,14907,14908,14909,14910},
	 -- 首通奖励
	firstReward =  {{1,201,13846800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_104.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[150] = {
	 -- 键
	key =  150,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  50,
	 -- 章节名
	name =  "神秘洞穴",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15001,15002,15003,15004,15005,15006,15007,15008,15009,15010},
	 -- 首通奖励
	firstReward =  {{1,201,13847800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_106.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[151] = {
	 -- 键
	key =  151,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  51,
	 -- 章节名
	name =  "古老密林",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15101,15102,15103,15104,15105,15106,15107,15108,15109,15110},
	 -- 首通奖励
	firstReward =  {{1,201,13848800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_101.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[152] = {
	 -- 键
	key =  152,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  52,
	 -- 章节名
	name =  "呼啸峡谷",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15201,15202,15203,15204,15205,15206,15207,15208,15209,15210},
	 -- 首通奖励
	firstReward =  {{1,201,13849800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_103.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[153] = {
	 -- 键
	key =  153,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  53,
	 -- 章节名
	name =  "荒芜谷地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15301,15302,15303,15304,15305,15306,15307,15308,15309,15310},
	 -- 首通奖励
	firstReward =  {{1,201,13850800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_105.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[154] = {
	 -- 键
	key =  154,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  54,
	 -- 章节名
	name =  "凄冷山崖",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15401,15402,15403,15404,15405,15406,15407,15408,15409,15410},
	 -- 首通奖励
	firstReward =  {{1,201,13851800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_107.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[155] = {
	 -- 键
	key =  155,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  55,
	 -- 章节名
	name =  "碎石草地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15501,15502,15503,15504,15505,15506,15507,15508,15509,15510},
	 -- 首通奖励
	firstReward =  {{1,201,13852800},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_109.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[156] = {
	 -- 键
	key =  156,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  56,
	 -- 章节名
	name =  "黑水河流",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15601,15602,15603,15604,15605,15606,15607,15608,15609,15610},
	 -- 首通奖励
	firstReward =  {{1,201,16612600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_111.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[157] = {
	 -- 键
	key =  157,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  57,
	 -- 章节名
	name =  "黄金矿场",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15701,15702,15703,15704,15705,15706,15707,15708,15709,15710},
	 -- 首通奖励
	firstReward =  {{1,201,16613600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_108.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[158] = {
	 -- 键
	key =  158,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  58,
	 -- 章节名
	name =  "巨魔营地",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15801,15802,15803,15804,15805,15806,15807,15808,15809,15810},
	 -- 首通奖励
	firstReward =  {{1,201,16614600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_110.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style3"
};

gAdventureArea[159] = {
	 -- 键
	key =  159,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  59,
	 -- 章节名
	name =  "瘴气沼泽",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {15901,15902,15903,15904,15905,15906,15907,15908,15909,15910},
	 -- 首通奖励
	firstReward =  {{1,201,16615600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_112.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style4"
};

gAdventureArea[160] = {
	 -- 键
	key =  160,
	 -- 区域类型
	type =  1,
	 -- 章节id
	chapter =  60,
	 -- 章节名
	name =  "暮色荒野",
	 -- 等级范围
	level =  {},
	 -- 包含地点
	placeId =  {16001,16002,16003,16004,16005,16006,16007,16008,16009,16010},
	 -- 首通奖励
	firstReward =  {{1,201,16616600},{1,401,50},{2,4001,3}},
	 -- 图标
	icon =  "uiTexture/battle/scene/adv_113.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  "BoardWordMap/ItemWorldMap@style5"
};

gAdventureArea[401] = {
	 -- 键
	key =  401,
	 -- 区域类型
	type =  4,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "信仰高塔",
	 -- 等级范围
	level =  {15},
	 -- 包含地点
	placeId =  {4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4013,4014,4015,4016,4017,4018,4019,4020,4021,4022,4023},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "uiTexture/battle/scene/scene_tower.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[501] = {
	 -- 键
	key =  501,
	 -- 区域类型
	type =  5,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "公会狩猎",
	 -- 等级范围
	level =  {25},
	 -- 包含地点
	placeId =  {5001,5002,5003,5004,5005,5006,5007},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "uiTexture/battle/scene/scene_hunting.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[601] = {
	 -- 键
	key =  601,
	 -- 区域类型
	type =  6,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "深渊试练",
	 -- 等级范围
	level =  {55},
	 -- 包含地点
	placeId =  {6001,6002,6003,6004,6005,6006,6007,6008,6009,6010,6011,6012,6013,6014,6015,6016,6017,6018,6019,6020,6021,6022,6023},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "uiTexture/battle/scene/scene_abyss.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[701] = {
	 -- 键
	key =  701,
	 -- 区域类型
	type =  7,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "竞技场",
	 -- 等级范围
	level =  {30},
	 -- 包含地点
	placeId =  {7001},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "uiTexture/battle/scene/scene_arena.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[801] = {
	 -- 键
	key =  801,
	 -- 区域类型
	type =  8,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "魔物之地",
	 -- 等级范围
	level =  {40},
	 -- 包含地点
	placeId =  {8001,8002,8003,8004,8005,8006,8007,8008,8009,8010,8011,8012,8013,8014,8015,8016,8017,8018,8019,8020,8021,8022,8023},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[901] = {
	 -- 键
	key =  901,
	 -- 区域类型
	type =  9,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "公会远征",
	 -- 等级范围
	level =  {35},
	 -- 包含地点
	placeId =  {9001,9002,9003,9004,9005,9006,9007,9008,9009,9010,9011,9012,9013,9014,9015,9016,9017,9018,9019,9020,9021,9022,9023},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "uiTexture/battle/scene/scene_guildExpedition.png",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[1001] = {
	 -- 键
	key =  1001,
	 -- 区域类型
	type =  10,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "每日挑战",
	 -- 等级范围
	level =  {80},
	 -- 包含地点
	placeId =  {10001,10002,10003,10004,10005,10006,10007,10008},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

gAdventureArea[1101] = {
	 -- 键
	key =  1101,
	 -- 区域类型
	type =  11,
	 -- 章节id
	chapter =  0,
	 -- 章节名
	name =  "突破boss",
	 -- 等级范围
	level =  {80},
	 -- 包含地点
	placeId =  {30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015},
	 -- 首通奖励
	firstReward =  {},
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "",
	 -- 地图
	map =  ""
};

return gAdventureArea
