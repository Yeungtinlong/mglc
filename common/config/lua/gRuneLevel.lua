
-- gRuneLevel.xlsx 符石等级表
local gRuneLevel = {};

-- 数量
gRuneLevel.count = 456;

-- key数组
gRuneLevel.keys = {10101,10102,10103,10104,10105,10106,10107,10108,10109,10110,10111,10112,10201,10202,10203,10204,10205,10206,10207,10208,10209,10210,10211,10212,10301,10302,10303,10304,10305,10306,10307,10308,10309,10310,10311,10312,10401,10402,10403,10404,10405,10406,10407,10408,10409,10410,10411,10412,10501,10502,10503,10504,10505,10506,10507,10508,10509,10510,10511,10512,10601,10602,10603,10604,10605,10606,10607,10608,10609,10610,10611,10612,10701,10702,10703,10704,10705,10706,10707,10708,10709,10710,10711,10712,10801,10802,10803,10804,10805,10806,10807,10808,10809,10810,10811,10812,10901,10902,10903,10904,10905,10906,10907,10908,10909,10910,10911,10912,11001,11002,11003,11004,11005,11006,11007,11008,11009,11010,11011,11012,11101,11102,11103,11104,11105,11106,11107,11108,11109,11110,11111,11112,11201,11202,11203,11204,11205,11206,11207,11208,11209,11210,11211,11212,11301,11302,11303,11304,11305,11306,11307,11308,11309,11310,11311,11312,11401,11402,11403,11404,11405,11406,11407,11408,11409,11410,11411,11412,11501,11502,11503,11504,11505,11506,11507,11508,11509,11510,11511,11512,11601,11602,11603,11604,11605,11606,11607,11608,11609,11610,11611,11612,11701,11702,11703,11704,11705,11706,11707,11708,11709,11710,11711,11712,11801,11802,11803,11804,11805,11806,11807,11808,11809,11810,11811,11812,11901,11902,11903,11904,11905,11906,11907,11908,11909,11910,11911,11912,20101,20102,20103,20104,20105,20106,20107,20108,20109,20110,20111,20112,20201,20202,20203,20204,20205,20206,20207,20208,20209,20210,20211,20212,20301,20302,20303,20304,20305,20306,20307,20308,20309,20310,20311,20312,20401,20402,20403,20404,20405,20406,20407,20408,20409,20410,20411,20412,20501,20502,20503,20504,20505,20506,20507,20508,20509,20510,20511,20512,20601,20602,20603,20604,20605,20606,20607,20608,20609,20610,20611,20612,20701,20702,20703,20704,20705,20706,20707,20708,20709,20710,20711,20712,20801,20802,20803,20804,20805,20806,20807,20808,20809,20810,20811,20812,20901,20902,20903,20904,20905,20906,20907,20908,20909,20910,20911,20912,21001,21002,21003,21004,21005,21006,21007,21008,21009,21010,21011,21012,21101,21102,21103,21104,21105,21106,21107,21108,21109,21110,21111,21112,21201,21202,21203,21204,21205,21206,21207,21208,21209,21210,21211,21212,21301,21302,21303,21304,21305,21306,21307,21308,21309,21310,21311,21312,21401,21402,21403,21404,21405,21406,21407,21408,21409,21410,21411,21412,21501,21502,21503,21504,21505,21506,21507,21508,21509,21510,21511,21512,21601,21602,21603,21604,21605,21606,21607,21608,21609,21610,21611,21612,21701,21702,21703,21704,21705,21706,21707,21708,21709,21710,21711,21712,21801,21802,21803,21804,21805,21806,21807,21808,21809,21810,21811,21812,21901,21902,21903,21904,21905,21906,21907,21908,21909,21910,21911,21912};




gRuneLevel[10101] = {
	 -- 键
	key =  10101,
	 -- 编号
	id =  101,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000001,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10102] = {
	 -- 键
	key =  10102,
	 -- 编号
	id =  101,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000003,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10103] = {
	 -- 键
	key =  10103,
	 -- 编号
	id =  101,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000005,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10104] = {
	 -- 键
	key =  10104,
	 -- 编号
	id =  101,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000007,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10105] = {
	 -- 键
	key =  10105,
	 -- 编号
	id =  101,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000009,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10106] = {
	 -- 键
	key =  10106,
	 -- 编号
	id =  101,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000011,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10107] = {
	 -- 键
	key =  10107,
	 -- 编号
	id =  101,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000013,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10108] = {
	 -- 键
	key =  10108,
	 -- 编号
	id =  101,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000015,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10109] = {
	 -- 键
	key =  10109,
	 -- 编号
	id =  101,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000017,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10110] = {
	 -- 键
	key =  10110,
	 -- 编号
	id =  101,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000019,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10111] = {
	 -- 键
	key =  10111,
	 -- 编号
	id =  101,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000021,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10112] = {
	 -- 键
	key =  10112,
	 -- 编号
	id =  101,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000023,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_101.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10201] = {
	 -- 键
	key =  10201,
	 -- 编号
	id =  102,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000101,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10202] = {
	 -- 键
	key =  10202,
	 -- 编号
	id =  102,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000103,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10203] = {
	 -- 键
	key =  10203,
	 -- 编号
	id =  102,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000105,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10204] = {
	 -- 键
	key =  10204,
	 -- 编号
	id =  102,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000107,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10205] = {
	 -- 键
	key =  10205,
	 -- 编号
	id =  102,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000109,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10206] = {
	 -- 键
	key =  10206,
	 -- 编号
	id =  102,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000111,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10207] = {
	 -- 键
	key =  10207,
	 -- 编号
	id =  102,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000113,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10208] = {
	 -- 键
	key =  10208,
	 -- 编号
	id =  102,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000115,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10209] = {
	 -- 键
	key =  10209,
	 -- 编号
	id =  102,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000117,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10210] = {
	 -- 键
	key =  10210,
	 -- 编号
	id =  102,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000119,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10211] = {
	 -- 键
	key =  10211,
	 -- 编号
	id =  102,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000121,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10212] = {
	 -- 键
	key =  10212,
	 -- 编号
	id =  102,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000123,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_102.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10301] = {
	 -- 键
	key =  10301,
	 -- 编号
	id =  103,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000201,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10302] = {
	 -- 键
	key =  10302,
	 -- 编号
	id =  103,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000203,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10303] = {
	 -- 键
	key =  10303,
	 -- 编号
	id =  103,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000205,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10304] = {
	 -- 键
	key =  10304,
	 -- 编号
	id =  103,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000207,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10305] = {
	 -- 键
	key =  10305,
	 -- 编号
	id =  103,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000209,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10306] = {
	 -- 键
	key =  10306,
	 -- 编号
	id =  103,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000211,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10307] = {
	 -- 键
	key =  10307,
	 -- 编号
	id =  103,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000213,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10308] = {
	 -- 键
	key =  10308,
	 -- 编号
	id =  103,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000215,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10309] = {
	 -- 键
	key =  10309,
	 -- 编号
	id =  103,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000217,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10310] = {
	 -- 键
	key =  10310,
	 -- 编号
	id =  103,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000219,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10311] = {
	 -- 键
	key =  10311,
	 -- 编号
	id =  103,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000221,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10312] = {
	 -- 键
	key =  10312,
	 -- 编号
	id =  103,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000223,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_103.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10401] = {
	 -- 键
	key =  10401,
	 -- 编号
	id =  104,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000301,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10402] = {
	 -- 键
	key =  10402,
	 -- 编号
	id =  104,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000303,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10403] = {
	 -- 键
	key =  10403,
	 -- 编号
	id =  104,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000305,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10404] = {
	 -- 键
	key =  10404,
	 -- 编号
	id =  104,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000307,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10405] = {
	 -- 键
	key =  10405,
	 -- 编号
	id =  104,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000309,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10406] = {
	 -- 键
	key =  10406,
	 -- 编号
	id =  104,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000311,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10407] = {
	 -- 键
	key =  10407,
	 -- 编号
	id =  104,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000313,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10408] = {
	 -- 键
	key =  10408,
	 -- 编号
	id =  104,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000315,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10409] = {
	 -- 键
	key =  10409,
	 -- 编号
	id =  104,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000317,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10410] = {
	 -- 键
	key =  10410,
	 -- 编号
	id =  104,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000319,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10411] = {
	 -- 键
	key =  10411,
	 -- 编号
	id =  104,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000321,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10412] = {
	 -- 键
	key =  10412,
	 -- 编号
	id =  104,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000323,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_104.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10501] = {
	 -- 键
	key =  10501,
	 -- 编号
	id =  105,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000401,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10502] = {
	 -- 键
	key =  10502,
	 -- 编号
	id =  105,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000403,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10503] = {
	 -- 键
	key =  10503,
	 -- 编号
	id =  105,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000405,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10504] = {
	 -- 键
	key =  10504,
	 -- 编号
	id =  105,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000407,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10505] = {
	 -- 键
	key =  10505,
	 -- 编号
	id =  105,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000409,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10506] = {
	 -- 键
	key =  10506,
	 -- 编号
	id =  105,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000411,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10507] = {
	 -- 键
	key =  10507,
	 -- 编号
	id =  105,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000413,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10508] = {
	 -- 键
	key =  10508,
	 -- 编号
	id =  105,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000415,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10509] = {
	 -- 键
	key =  10509,
	 -- 编号
	id =  105,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000417,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10510] = {
	 -- 键
	key =  10510,
	 -- 编号
	id =  105,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000419,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10511] = {
	 -- 键
	key =  10511,
	 -- 编号
	id =  105,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000421,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10512] = {
	 -- 键
	key =  10512,
	 -- 编号
	id =  105,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000423,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_105.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10601] = {
	 -- 键
	key =  10601,
	 -- 编号
	id =  106,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000501,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10602] = {
	 -- 键
	key =  10602,
	 -- 编号
	id =  106,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000503,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10603] = {
	 -- 键
	key =  10603,
	 -- 编号
	id =  106,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000505,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10604] = {
	 -- 键
	key =  10604,
	 -- 编号
	id =  106,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000507,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10605] = {
	 -- 键
	key =  10605,
	 -- 编号
	id =  106,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000509,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10606] = {
	 -- 键
	key =  10606,
	 -- 编号
	id =  106,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000511,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10607] = {
	 -- 键
	key =  10607,
	 -- 编号
	id =  106,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000513,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10608] = {
	 -- 键
	key =  10608,
	 -- 编号
	id =  106,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000515,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10609] = {
	 -- 键
	key =  10609,
	 -- 编号
	id =  106,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000517,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10610] = {
	 -- 键
	key =  10610,
	 -- 编号
	id =  106,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000519,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10611] = {
	 -- 键
	key =  10611,
	 -- 编号
	id =  106,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000521,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10612] = {
	 -- 键
	key =  10612,
	 -- 编号
	id =  106,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000523,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_106.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10701] = {
	 -- 键
	key =  10701,
	 -- 编号
	id =  107,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000601,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10702] = {
	 -- 键
	key =  10702,
	 -- 编号
	id =  107,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000603,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10703] = {
	 -- 键
	key =  10703,
	 -- 编号
	id =  107,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000605,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10704] = {
	 -- 键
	key =  10704,
	 -- 编号
	id =  107,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000607,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10705] = {
	 -- 键
	key =  10705,
	 -- 编号
	id =  107,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000609,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10706] = {
	 -- 键
	key =  10706,
	 -- 编号
	id =  107,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000611,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10707] = {
	 -- 键
	key =  10707,
	 -- 编号
	id =  107,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000613,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10708] = {
	 -- 键
	key =  10708,
	 -- 编号
	id =  107,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000615,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10709] = {
	 -- 键
	key =  10709,
	 -- 编号
	id =  107,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000617,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10710] = {
	 -- 键
	key =  10710,
	 -- 编号
	id =  107,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000619,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10711] = {
	 -- 键
	key =  10711,
	 -- 编号
	id =  107,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000621,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10712] = {
	 -- 键
	key =  10712,
	 -- 编号
	id =  107,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000623,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_107.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10801] = {
	 -- 键
	key =  10801,
	 -- 编号
	id =  108,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000701,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10802] = {
	 -- 键
	key =  10802,
	 -- 编号
	id =  108,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000703,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10803] = {
	 -- 键
	key =  10803,
	 -- 编号
	id =  108,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000705,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10804] = {
	 -- 键
	key =  10804,
	 -- 编号
	id =  108,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000707,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10805] = {
	 -- 键
	key =  10805,
	 -- 编号
	id =  108,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000709,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10806] = {
	 -- 键
	key =  10806,
	 -- 编号
	id =  108,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000711,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10807] = {
	 -- 键
	key =  10807,
	 -- 编号
	id =  108,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000713,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10808] = {
	 -- 键
	key =  10808,
	 -- 编号
	id =  108,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000715,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10809] = {
	 -- 键
	key =  10809,
	 -- 编号
	id =  108,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000717,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10810] = {
	 -- 键
	key =  10810,
	 -- 编号
	id =  108,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000719,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10811] = {
	 -- 键
	key =  10811,
	 -- 编号
	id =  108,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000721,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10812] = {
	 -- 键
	key =  10812,
	 -- 编号
	id =  108,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000723,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_108.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10901] = {
	 -- 键
	key =  10901,
	 -- 编号
	id =  109,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000801,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10902] = {
	 -- 键
	key =  10902,
	 -- 编号
	id =  109,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000803,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10903] = {
	 -- 键
	key =  10903,
	 -- 编号
	id =  109,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000805,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10904] = {
	 -- 键
	key =  10904,
	 -- 编号
	id =  109,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000807,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10905] = {
	 -- 键
	key =  10905,
	 -- 编号
	id =  109,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000809,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[10906] = {
	 -- 键
	key =  10906,
	 -- 编号
	id =  109,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000811,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10907] = {
	 -- 键
	key =  10907,
	 -- 编号
	id =  109,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000813,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[10908] = {
	 -- 键
	key =  10908,
	 -- 编号
	id =  109,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000815,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10909] = {
	 -- 键
	key =  10909,
	 -- 编号
	id =  109,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000817,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[10910] = {
	 -- 键
	key =  10910,
	 -- 编号
	id =  109,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000819,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10911] = {
	 -- 键
	key =  10911,
	 -- 编号
	id =  109,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000821,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[10912] = {
	 -- 键
	key =  10912,
	 -- 编号
	id =  109,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000823,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_109.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11001] = {
	 -- 键
	key =  11001,
	 -- 编号
	id =  110,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000901,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11002] = {
	 -- 键
	key =  11002,
	 -- 编号
	id =  110,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000903,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11003] = {
	 -- 键
	key =  11003,
	 -- 编号
	id =  110,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000905,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11004] = {
	 -- 键
	key =  11004,
	 -- 编号
	id =  110,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000907,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11005] = {
	 -- 键
	key =  11005,
	 -- 编号
	id =  110,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000909,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11006] = {
	 -- 键
	key =  11006,
	 -- 编号
	id =  110,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000911,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11007] = {
	 -- 键
	key =  11007,
	 -- 编号
	id =  110,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000913,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11008] = {
	 -- 键
	key =  11008,
	 -- 编号
	id =  110,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000915,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11009] = {
	 -- 键
	key =  11009,
	 -- 编号
	id =  110,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000917,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11010] = {
	 -- 键
	key =  11010,
	 -- 编号
	id =  110,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000919,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11011] = {
	 -- 键
	key =  11011,
	 -- 编号
	id =  110,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000921,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11012] = {
	 -- 键
	key =  11012,
	 -- 编号
	id =  110,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4000923,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_110.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11101] = {
	 -- 键
	key =  11101,
	 -- 编号
	id =  111,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002001,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11102] = {
	 -- 键
	key =  11102,
	 -- 编号
	id =  111,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002003,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11103] = {
	 -- 键
	key =  11103,
	 -- 编号
	id =  111,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002005,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11104] = {
	 -- 键
	key =  11104,
	 -- 编号
	id =  111,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002007,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11105] = {
	 -- 键
	key =  11105,
	 -- 编号
	id =  111,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002009,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11106] = {
	 -- 键
	key =  11106,
	 -- 编号
	id =  111,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002011,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11107] = {
	 -- 键
	key =  11107,
	 -- 编号
	id =  111,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002013,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11108] = {
	 -- 键
	key =  11108,
	 -- 编号
	id =  111,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002015,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11109] = {
	 -- 键
	key =  11109,
	 -- 编号
	id =  111,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002017,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11110] = {
	 -- 键
	key =  11110,
	 -- 编号
	id =  111,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002019,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11111] = {
	 -- 键
	key =  11111,
	 -- 编号
	id =  111,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002021,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11112] = {
	 -- 键
	key =  11112,
	 -- 编号
	id =  111,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002023,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_111.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11201] = {
	 -- 键
	key =  11201,
	 -- 编号
	id =  112,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002101,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11202] = {
	 -- 键
	key =  11202,
	 -- 编号
	id =  112,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002103,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11203] = {
	 -- 键
	key =  11203,
	 -- 编号
	id =  112,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002105,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11204] = {
	 -- 键
	key =  11204,
	 -- 编号
	id =  112,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002107,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11205] = {
	 -- 键
	key =  11205,
	 -- 编号
	id =  112,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002109,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11206] = {
	 -- 键
	key =  11206,
	 -- 编号
	id =  112,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002111,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11207] = {
	 -- 键
	key =  11207,
	 -- 编号
	id =  112,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002113,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11208] = {
	 -- 键
	key =  11208,
	 -- 编号
	id =  112,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002115,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11209] = {
	 -- 键
	key =  11209,
	 -- 编号
	id =  112,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002117,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11210] = {
	 -- 键
	key =  11210,
	 -- 编号
	id =  112,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002119,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11211] = {
	 -- 键
	key =  11211,
	 -- 编号
	id =  112,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002121,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11212] = {
	 -- 键
	key =  11212,
	 -- 编号
	id =  112,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002123,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_112.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11301] = {
	 -- 键
	key =  11301,
	 -- 编号
	id =  113,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002201,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11302] = {
	 -- 键
	key =  11302,
	 -- 编号
	id =  113,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002203,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11303] = {
	 -- 键
	key =  11303,
	 -- 编号
	id =  113,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002205,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11304] = {
	 -- 键
	key =  11304,
	 -- 编号
	id =  113,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002207,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11305] = {
	 -- 键
	key =  11305,
	 -- 编号
	id =  113,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002209,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11306] = {
	 -- 键
	key =  11306,
	 -- 编号
	id =  113,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002211,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11307] = {
	 -- 键
	key =  11307,
	 -- 编号
	id =  113,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002213,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11308] = {
	 -- 键
	key =  11308,
	 -- 编号
	id =  113,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002215,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11309] = {
	 -- 键
	key =  11309,
	 -- 编号
	id =  113,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002217,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11310] = {
	 -- 键
	key =  11310,
	 -- 编号
	id =  113,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002219,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11311] = {
	 -- 键
	key =  11311,
	 -- 编号
	id =  113,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002221,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11312] = {
	 -- 键
	key =  11312,
	 -- 编号
	id =  113,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002223,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_113.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11401] = {
	 -- 键
	key =  11401,
	 -- 编号
	id =  114,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002301,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11402] = {
	 -- 键
	key =  11402,
	 -- 编号
	id =  114,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002303,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11403] = {
	 -- 键
	key =  11403,
	 -- 编号
	id =  114,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002305,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11404] = {
	 -- 键
	key =  11404,
	 -- 编号
	id =  114,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002307,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11405] = {
	 -- 键
	key =  11405,
	 -- 编号
	id =  114,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002309,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11406] = {
	 -- 键
	key =  11406,
	 -- 编号
	id =  114,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002311,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11407] = {
	 -- 键
	key =  11407,
	 -- 编号
	id =  114,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002313,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11408] = {
	 -- 键
	key =  11408,
	 -- 编号
	id =  114,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002315,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11409] = {
	 -- 键
	key =  11409,
	 -- 编号
	id =  114,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002317,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11410] = {
	 -- 键
	key =  11410,
	 -- 编号
	id =  114,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002319,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11411] = {
	 -- 键
	key =  11411,
	 -- 编号
	id =  114,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002321,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11412] = {
	 -- 键
	key =  11412,
	 -- 编号
	id =  114,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002323,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_114.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11501] = {
	 -- 键
	key =  11501,
	 -- 编号
	id =  115,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002401,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11502] = {
	 -- 键
	key =  11502,
	 -- 编号
	id =  115,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002403,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11503] = {
	 -- 键
	key =  11503,
	 -- 编号
	id =  115,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002405,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11504] = {
	 -- 键
	key =  11504,
	 -- 编号
	id =  115,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002407,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11505] = {
	 -- 键
	key =  11505,
	 -- 编号
	id =  115,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002409,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11506] = {
	 -- 键
	key =  11506,
	 -- 编号
	id =  115,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002411,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11507] = {
	 -- 键
	key =  11507,
	 -- 编号
	id =  115,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002413,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11508] = {
	 -- 键
	key =  11508,
	 -- 编号
	id =  115,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002415,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11509] = {
	 -- 键
	key =  11509,
	 -- 编号
	id =  115,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002417,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11510] = {
	 -- 键
	key =  11510,
	 -- 编号
	id =  115,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002419,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11511] = {
	 -- 键
	key =  11511,
	 -- 编号
	id =  115,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002421,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11512] = {
	 -- 键
	key =  11512,
	 -- 编号
	id =  115,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4002423,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_115.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11601] = {
	 -- 键
	key =  11601,
	 -- 编号
	id =  116,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003001,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11602] = {
	 -- 键
	key =  11602,
	 -- 编号
	id =  116,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003003,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11603] = {
	 -- 键
	key =  11603,
	 -- 编号
	id =  116,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003005,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11604] = {
	 -- 键
	key =  11604,
	 -- 编号
	id =  116,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003007,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11605] = {
	 -- 键
	key =  11605,
	 -- 编号
	id =  116,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003009,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11606] = {
	 -- 键
	key =  11606,
	 -- 编号
	id =  116,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003011,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11607] = {
	 -- 键
	key =  11607,
	 -- 编号
	id =  116,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003013,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11608] = {
	 -- 键
	key =  11608,
	 -- 编号
	id =  116,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003015,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11609] = {
	 -- 键
	key =  11609,
	 -- 编号
	id =  116,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003017,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11610] = {
	 -- 键
	key =  11610,
	 -- 编号
	id =  116,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003019,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11611] = {
	 -- 键
	key =  11611,
	 -- 编号
	id =  116,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003021,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11612] = {
	 -- 键
	key =  11612,
	 -- 编号
	id =  116,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003023,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_116.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11701] = {
	 -- 键
	key =  11701,
	 -- 编号
	id =  117,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003101,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11702] = {
	 -- 键
	key =  11702,
	 -- 编号
	id =  117,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003103,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11703] = {
	 -- 键
	key =  11703,
	 -- 编号
	id =  117,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003105,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11704] = {
	 -- 键
	key =  11704,
	 -- 编号
	id =  117,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003107,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11705] = {
	 -- 键
	key =  11705,
	 -- 编号
	id =  117,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003109,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11706] = {
	 -- 键
	key =  11706,
	 -- 编号
	id =  117,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003111,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11707] = {
	 -- 键
	key =  11707,
	 -- 编号
	id =  117,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003113,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11708] = {
	 -- 键
	key =  11708,
	 -- 编号
	id =  117,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003115,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11709] = {
	 -- 键
	key =  11709,
	 -- 编号
	id =  117,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003117,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11710] = {
	 -- 键
	key =  11710,
	 -- 编号
	id =  117,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003119,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11711] = {
	 -- 键
	key =  11711,
	 -- 编号
	id =  117,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003121,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11712] = {
	 -- 键
	key =  11712,
	 -- 编号
	id =  117,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003123,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_117.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11801] = {
	 -- 键
	key =  11801,
	 -- 编号
	id =  118,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003201,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11802] = {
	 -- 键
	key =  11802,
	 -- 编号
	id =  118,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003203,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11803] = {
	 -- 键
	key =  11803,
	 -- 编号
	id =  118,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003205,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11804] = {
	 -- 键
	key =  11804,
	 -- 编号
	id =  118,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003207,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11805] = {
	 -- 键
	key =  11805,
	 -- 编号
	id =  118,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003209,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11806] = {
	 -- 键
	key =  11806,
	 -- 编号
	id =  118,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003211,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11807] = {
	 -- 键
	key =  11807,
	 -- 编号
	id =  118,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003213,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11808] = {
	 -- 键
	key =  11808,
	 -- 编号
	id =  118,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003215,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11809] = {
	 -- 键
	key =  11809,
	 -- 编号
	id =  118,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003217,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11810] = {
	 -- 键
	key =  11810,
	 -- 编号
	id =  118,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003219,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11811] = {
	 -- 键
	key =  11811,
	 -- 编号
	id =  118,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003221,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11812] = {
	 -- 键
	key =  11812,
	 -- 编号
	id =  118,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003223,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_118.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11901] = {
	 -- 键
	key =  11901,
	 -- 编号
	id =  119,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  10,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003301,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1,1},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11902] = {
	 -- 键
	key =  11902,
	 -- 编号
	id =  119,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  25,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003303,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2,2},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11903] = {
	 -- 键
	key =  11903,
	 -- 编号
	id =  119,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  50,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003305,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4,4},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11904] = {
	 -- 键
	key =  11904,
	 -- 编号
	id =  119,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003307,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {10,10},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11905] = {
	 -- 键
	key =  11905,
	 -- 编号
	id =  119,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003309,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {20,20},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[11906] = {
	 -- 键
	key =  11906,
	 -- 编号
	id =  119,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  800,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003311,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {80,80},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11907] = {
	 -- 键
	key =  11907,
	 -- 编号
	id =  119,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  1400,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003313,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {280,280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_1.prefab"
};

gRuneLevel[11908] = {
	 -- 键
	key =  11908,
	 -- 编号
	id =  119,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  2200,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003315,
	 -- 高级能力
	buffHigh =  139007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {660,660},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11909] = {
	 -- 键
	key =  11909,
	 -- 编号
	id =  119,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  3500,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003317,
	 -- 高级能力
	buffHigh =  139008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {1280,1280},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_2.prefab"
};

gRuneLevel[11910] = {
	 -- 键
	key =  11910,
	 -- 编号
	id =  119,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  6000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003319,
	 -- 高级能力
	buffHigh =  139009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {2200,2200},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11911] = {
	 -- 键
	key =  11911,
	 -- 编号
	id =  119,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  12000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003321,
	 -- 高级能力
	buffHigh =  139022,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {3300,3300},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[11912] = {
	 -- 键
	key =  11912,
	 -- 编号
	id =  119,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  24000,
	 -- 部位生命增加
	partHpAdd =  0,
	 -- 特殊能力
	buffId =  4003323,
	 -- 高级能力
	buffHigh =  139023,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  0,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {4950,4950},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_atk.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_119.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectYellow_3.prefab"
};

gRuneLevel[20101] = {
	 -- 键
	key =  20101,
	 -- 编号
	id =  201,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001001,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20102] = {
	 -- 键
	key =  20102,
	 -- 编号
	id =  201,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001003,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20103] = {
	 -- 键
	key =  20103,
	 -- 编号
	id =  201,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001005,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20104] = {
	 -- 键
	key =  20104,
	 -- 编号
	id =  201,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001007,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20105] = {
	 -- 键
	key =  20105,
	 -- 编号
	id =  201,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001009,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20106] = {
	 -- 键
	key =  20106,
	 -- 编号
	id =  201,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001011,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20107] = {
	 -- 键
	key =  20107,
	 -- 编号
	id =  201,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001013,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20108] = {
	 -- 键
	key =  20108,
	 -- 编号
	id =  201,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001015,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20109] = {
	 -- 键
	key =  20109,
	 -- 编号
	id =  201,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001017,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20110] = {
	 -- 键
	key =  20110,
	 -- 编号
	id =  201,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001019,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20111] = {
	 -- 键
	key =  20111,
	 -- 编号
	id =  201,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001021,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20112] = {
	 -- 键
	key =  20112,
	 -- 编号
	id =  201,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001023,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_201.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20201] = {
	 -- 键
	key =  20201,
	 -- 编号
	id =  202,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001101,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20202] = {
	 -- 键
	key =  20202,
	 -- 编号
	id =  202,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001103,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20203] = {
	 -- 键
	key =  20203,
	 -- 编号
	id =  202,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001105,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20204] = {
	 -- 键
	key =  20204,
	 -- 编号
	id =  202,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001107,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20205] = {
	 -- 键
	key =  20205,
	 -- 编号
	id =  202,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001109,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20206] = {
	 -- 键
	key =  20206,
	 -- 编号
	id =  202,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001111,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20207] = {
	 -- 键
	key =  20207,
	 -- 编号
	id =  202,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001113,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20208] = {
	 -- 键
	key =  20208,
	 -- 编号
	id =  202,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001115,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20209] = {
	 -- 键
	key =  20209,
	 -- 编号
	id =  202,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001117,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20210] = {
	 -- 键
	key =  20210,
	 -- 编号
	id =  202,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001119,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20211] = {
	 -- 键
	key =  20211,
	 -- 编号
	id =  202,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001121,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20212] = {
	 -- 键
	key =  20212,
	 -- 编号
	id =  202,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001123,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_202.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20301] = {
	 -- 键
	key =  20301,
	 -- 编号
	id =  203,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001201,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20302] = {
	 -- 键
	key =  20302,
	 -- 编号
	id =  203,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001203,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20303] = {
	 -- 键
	key =  20303,
	 -- 编号
	id =  203,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001205,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20304] = {
	 -- 键
	key =  20304,
	 -- 编号
	id =  203,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001207,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20305] = {
	 -- 键
	key =  20305,
	 -- 编号
	id =  203,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001209,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20306] = {
	 -- 键
	key =  20306,
	 -- 编号
	id =  203,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001211,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20307] = {
	 -- 键
	key =  20307,
	 -- 编号
	id =  203,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001213,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20308] = {
	 -- 键
	key =  20308,
	 -- 编号
	id =  203,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001215,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20309] = {
	 -- 键
	key =  20309,
	 -- 编号
	id =  203,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001217,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20310] = {
	 -- 键
	key =  20310,
	 -- 编号
	id =  203,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001219,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20311] = {
	 -- 键
	key =  20311,
	 -- 编号
	id =  203,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001221,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20312] = {
	 -- 键
	key =  20312,
	 -- 编号
	id =  203,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001223,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_203.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20401] = {
	 -- 键
	key =  20401,
	 -- 编号
	id =  204,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001301,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20402] = {
	 -- 键
	key =  20402,
	 -- 编号
	id =  204,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001303,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20403] = {
	 -- 键
	key =  20403,
	 -- 编号
	id =  204,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001305,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20404] = {
	 -- 键
	key =  20404,
	 -- 编号
	id =  204,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001307,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20405] = {
	 -- 键
	key =  20405,
	 -- 编号
	id =  204,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001309,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20406] = {
	 -- 键
	key =  20406,
	 -- 编号
	id =  204,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001311,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20407] = {
	 -- 键
	key =  20407,
	 -- 编号
	id =  204,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001313,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20408] = {
	 -- 键
	key =  20408,
	 -- 编号
	id =  204,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001315,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20409] = {
	 -- 键
	key =  20409,
	 -- 编号
	id =  204,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001317,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20410] = {
	 -- 键
	key =  20410,
	 -- 编号
	id =  204,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001319,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20411] = {
	 -- 键
	key =  20411,
	 -- 编号
	id =  204,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001321,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20412] = {
	 -- 键
	key =  20412,
	 -- 编号
	id =  204,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001323,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_204.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20501] = {
	 -- 键
	key =  20501,
	 -- 编号
	id =  205,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001401,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20502] = {
	 -- 键
	key =  20502,
	 -- 编号
	id =  205,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001403,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20503] = {
	 -- 键
	key =  20503,
	 -- 编号
	id =  205,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001405,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20504] = {
	 -- 键
	key =  20504,
	 -- 编号
	id =  205,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001407,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20505] = {
	 -- 键
	key =  20505,
	 -- 编号
	id =  205,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001409,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20506] = {
	 -- 键
	key =  20506,
	 -- 编号
	id =  205,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001411,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20507] = {
	 -- 键
	key =  20507,
	 -- 编号
	id =  205,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001413,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20508] = {
	 -- 键
	key =  20508,
	 -- 编号
	id =  205,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001415,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20509] = {
	 -- 键
	key =  20509,
	 -- 编号
	id =  205,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001417,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20510] = {
	 -- 键
	key =  20510,
	 -- 编号
	id =  205,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001419,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20511] = {
	 -- 键
	key =  20511,
	 -- 编号
	id =  205,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001421,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20512] = {
	 -- 键
	key =  20512,
	 -- 编号
	id =  205,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001423,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_205.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20601] = {
	 -- 键
	key =  20601,
	 -- 编号
	id =  206,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001501,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20602] = {
	 -- 键
	key =  20602,
	 -- 编号
	id =  206,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001503,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20603] = {
	 -- 键
	key =  20603,
	 -- 编号
	id =  206,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001505,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20604] = {
	 -- 键
	key =  20604,
	 -- 编号
	id =  206,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001507,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20605] = {
	 -- 键
	key =  20605,
	 -- 编号
	id =  206,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001509,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20606] = {
	 -- 键
	key =  20606,
	 -- 编号
	id =  206,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001511,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20607] = {
	 -- 键
	key =  20607,
	 -- 编号
	id =  206,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001513,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20608] = {
	 -- 键
	key =  20608,
	 -- 编号
	id =  206,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001515,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20609] = {
	 -- 键
	key =  20609,
	 -- 编号
	id =  206,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001517,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20610] = {
	 -- 键
	key =  20610,
	 -- 编号
	id =  206,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001519,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20611] = {
	 -- 键
	key =  20611,
	 -- 编号
	id =  206,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001521,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20612] = {
	 -- 键
	key =  20612,
	 -- 编号
	id =  206,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001523,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_206.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20701] = {
	 -- 键
	key =  20701,
	 -- 编号
	id =  207,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001601,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20702] = {
	 -- 键
	key =  20702,
	 -- 编号
	id =  207,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001603,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20703] = {
	 -- 键
	key =  20703,
	 -- 编号
	id =  207,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001605,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20704] = {
	 -- 键
	key =  20704,
	 -- 编号
	id =  207,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001607,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20705] = {
	 -- 键
	key =  20705,
	 -- 编号
	id =  207,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001609,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20706] = {
	 -- 键
	key =  20706,
	 -- 编号
	id =  207,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001611,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20707] = {
	 -- 键
	key =  20707,
	 -- 编号
	id =  207,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001613,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20708] = {
	 -- 键
	key =  20708,
	 -- 编号
	id =  207,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001615,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20709] = {
	 -- 键
	key =  20709,
	 -- 编号
	id =  207,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001617,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20710] = {
	 -- 键
	key =  20710,
	 -- 编号
	id =  207,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001619,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20711] = {
	 -- 键
	key =  20711,
	 -- 编号
	id =  207,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001621,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20712] = {
	 -- 键
	key =  20712,
	 -- 编号
	id =  207,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001623,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_207.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20801] = {
	 -- 键
	key =  20801,
	 -- 编号
	id =  208,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001701,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20802] = {
	 -- 键
	key =  20802,
	 -- 编号
	id =  208,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001703,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20803] = {
	 -- 键
	key =  20803,
	 -- 编号
	id =  208,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001705,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20804] = {
	 -- 键
	key =  20804,
	 -- 编号
	id =  208,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001707,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20805] = {
	 -- 键
	key =  20805,
	 -- 编号
	id =  208,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001709,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20806] = {
	 -- 键
	key =  20806,
	 -- 编号
	id =  208,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001711,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20807] = {
	 -- 键
	key =  20807,
	 -- 编号
	id =  208,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001713,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20808] = {
	 -- 键
	key =  20808,
	 -- 编号
	id =  208,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001715,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20809] = {
	 -- 键
	key =  20809,
	 -- 编号
	id =  208,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001717,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20810] = {
	 -- 键
	key =  20810,
	 -- 编号
	id =  208,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001719,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20811] = {
	 -- 键
	key =  20811,
	 -- 编号
	id =  208,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001721,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20812] = {
	 -- 键
	key =  20812,
	 -- 编号
	id =  208,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001723,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_208.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20901] = {
	 -- 键
	key =  20901,
	 -- 编号
	id =  209,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001801,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20902] = {
	 -- 键
	key =  20902,
	 -- 编号
	id =  209,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001803,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20903] = {
	 -- 键
	key =  20903,
	 -- 编号
	id =  209,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001805,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20904] = {
	 -- 键
	key =  20904,
	 -- 编号
	id =  209,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001807,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20905] = {
	 -- 键
	key =  20905,
	 -- 编号
	id =  209,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001809,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[20906] = {
	 -- 键
	key =  20906,
	 -- 编号
	id =  209,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001811,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20907] = {
	 -- 键
	key =  20907,
	 -- 编号
	id =  209,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001813,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[20908] = {
	 -- 键
	key =  20908,
	 -- 编号
	id =  209,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001815,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20909] = {
	 -- 键
	key =  20909,
	 -- 编号
	id =  209,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001817,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[20910] = {
	 -- 键
	key =  20910,
	 -- 编号
	id =  209,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001819,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20911] = {
	 -- 键
	key =  20911,
	 -- 编号
	id =  209,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001821,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[20912] = {
	 -- 键
	key =  20912,
	 -- 编号
	id =  209,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001823,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_209.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21001] = {
	 -- 键
	key =  21001,
	 -- 编号
	id =  210,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4001901,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21002] = {
	 -- 键
	key =  21002,
	 -- 编号
	id =  210,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4001903,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21003] = {
	 -- 键
	key =  21003,
	 -- 编号
	id =  210,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4001905,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21004] = {
	 -- 键
	key =  21004,
	 -- 编号
	id =  210,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4001907,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21005] = {
	 -- 键
	key =  21005,
	 -- 编号
	id =  210,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4001909,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21006] = {
	 -- 键
	key =  21006,
	 -- 编号
	id =  210,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4001911,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21007] = {
	 -- 键
	key =  21007,
	 -- 编号
	id =  210,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4001913,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21008] = {
	 -- 键
	key =  21008,
	 -- 编号
	id =  210,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4001915,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21009] = {
	 -- 键
	key =  21009,
	 -- 编号
	id =  210,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4001917,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21010] = {
	 -- 键
	key =  21010,
	 -- 编号
	id =  210,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4001919,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21011] = {
	 -- 键
	key =  21011,
	 -- 编号
	id =  210,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4001921,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21012] = {
	 -- 键
	key =  21012,
	 -- 编号
	id =  210,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4001923,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_210.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21101] = {
	 -- 键
	key =  21101,
	 -- 编号
	id =  211,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4002501,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21102] = {
	 -- 键
	key =  21102,
	 -- 编号
	id =  211,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4002503,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21103] = {
	 -- 键
	key =  21103,
	 -- 编号
	id =  211,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4002505,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21104] = {
	 -- 键
	key =  21104,
	 -- 编号
	id =  211,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4002507,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21105] = {
	 -- 键
	key =  21105,
	 -- 编号
	id =  211,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4002509,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21106] = {
	 -- 键
	key =  21106,
	 -- 编号
	id =  211,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4002511,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21107] = {
	 -- 键
	key =  21107,
	 -- 编号
	id =  211,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4002513,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21108] = {
	 -- 键
	key =  21108,
	 -- 编号
	id =  211,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4002515,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21109] = {
	 -- 键
	key =  21109,
	 -- 编号
	id =  211,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4002517,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21110] = {
	 -- 键
	key =  21110,
	 -- 编号
	id =  211,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4002519,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21111] = {
	 -- 键
	key =  21111,
	 -- 编号
	id =  211,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4002521,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21112] = {
	 -- 键
	key =  21112,
	 -- 编号
	id =  211,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4002523,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_211.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21201] = {
	 -- 键
	key =  21201,
	 -- 编号
	id =  212,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4002601,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21202] = {
	 -- 键
	key =  21202,
	 -- 编号
	id =  212,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4002603,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21203] = {
	 -- 键
	key =  21203,
	 -- 编号
	id =  212,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4002605,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21204] = {
	 -- 键
	key =  21204,
	 -- 编号
	id =  212,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4002607,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21205] = {
	 -- 键
	key =  21205,
	 -- 编号
	id =  212,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4002609,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21206] = {
	 -- 键
	key =  21206,
	 -- 编号
	id =  212,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4002611,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21207] = {
	 -- 键
	key =  21207,
	 -- 编号
	id =  212,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4002613,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21208] = {
	 -- 键
	key =  21208,
	 -- 编号
	id =  212,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4002615,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21209] = {
	 -- 键
	key =  21209,
	 -- 编号
	id =  212,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4002617,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21210] = {
	 -- 键
	key =  21210,
	 -- 编号
	id =  212,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4002619,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21211] = {
	 -- 键
	key =  21211,
	 -- 编号
	id =  212,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4002621,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21212] = {
	 -- 键
	key =  21212,
	 -- 编号
	id =  212,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4002623,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_212.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21301] = {
	 -- 键
	key =  21301,
	 -- 编号
	id =  213,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4002701,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21302] = {
	 -- 键
	key =  21302,
	 -- 编号
	id =  213,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4002703,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21303] = {
	 -- 键
	key =  21303,
	 -- 编号
	id =  213,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4002705,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21304] = {
	 -- 键
	key =  21304,
	 -- 编号
	id =  213,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4002707,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21305] = {
	 -- 键
	key =  21305,
	 -- 编号
	id =  213,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4002709,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21306] = {
	 -- 键
	key =  21306,
	 -- 编号
	id =  213,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4002711,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21307] = {
	 -- 键
	key =  21307,
	 -- 编号
	id =  213,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4002713,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21308] = {
	 -- 键
	key =  21308,
	 -- 编号
	id =  213,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4002715,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21309] = {
	 -- 键
	key =  21309,
	 -- 编号
	id =  213,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4002717,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21310] = {
	 -- 键
	key =  21310,
	 -- 编号
	id =  213,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4002719,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21311] = {
	 -- 键
	key =  21311,
	 -- 编号
	id =  213,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4002721,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21312] = {
	 -- 键
	key =  21312,
	 -- 编号
	id =  213,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4002723,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_213.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21401] = {
	 -- 键
	key =  21401,
	 -- 编号
	id =  214,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4002801,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21402] = {
	 -- 键
	key =  21402,
	 -- 编号
	id =  214,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4002803,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21403] = {
	 -- 键
	key =  21403,
	 -- 编号
	id =  214,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4002805,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21404] = {
	 -- 键
	key =  21404,
	 -- 编号
	id =  214,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4002807,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21405] = {
	 -- 键
	key =  21405,
	 -- 编号
	id =  214,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4002809,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21406] = {
	 -- 键
	key =  21406,
	 -- 编号
	id =  214,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4002811,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21407] = {
	 -- 键
	key =  21407,
	 -- 编号
	id =  214,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4002813,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21408] = {
	 -- 键
	key =  21408,
	 -- 编号
	id =  214,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4002815,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21409] = {
	 -- 键
	key =  21409,
	 -- 编号
	id =  214,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4002817,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21410] = {
	 -- 键
	key =  21410,
	 -- 编号
	id =  214,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4002819,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21411] = {
	 -- 键
	key =  21411,
	 -- 编号
	id =  214,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4002821,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21412] = {
	 -- 键
	key =  21412,
	 -- 编号
	id =  214,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4002823,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_214.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21501] = {
	 -- 键
	key =  21501,
	 -- 编号
	id =  215,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4002901,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21502] = {
	 -- 键
	key =  21502,
	 -- 编号
	id =  215,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4002903,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21503] = {
	 -- 键
	key =  21503,
	 -- 编号
	id =  215,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4002905,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21504] = {
	 -- 键
	key =  21504,
	 -- 编号
	id =  215,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4002907,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21505] = {
	 -- 键
	key =  21505,
	 -- 编号
	id =  215,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4002909,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21506] = {
	 -- 键
	key =  21506,
	 -- 编号
	id =  215,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4002911,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21507] = {
	 -- 键
	key =  21507,
	 -- 编号
	id =  215,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4002913,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21508] = {
	 -- 键
	key =  21508,
	 -- 编号
	id =  215,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4002915,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21509] = {
	 -- 键
	key =  21509,
	 -- 编号
	id =  215,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4002917,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21510] = {
	 -- 键
	key =  21510,
	 -- 编号
	id =  215,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4002919,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21511] = {
	 -- 键
	key =  21511,
	 -- 编号
	id =  215,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4002921,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21512] = {
	 -- 键
	key =  21512,
	 -- 编号
	id =  215,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4002923,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_215.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21601] = {
	 -- 键
	key =  21601,
	 -- 编号
	id =  216,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4003401,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21602] = {
	 -- 键
	key =  21602,
	 -- 编号
	id =  216,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4003403,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21603] = {
	 -- 键
	key =  21603,
	 -- 编号
	id =  216,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4003405,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21604] = {
	 -- 键
	key =  21604,
	 -- 编号
	id =  216,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4003407,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21605] = {
	 -- 键
	key =  21605,
	 -- 编号
	id =  216,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4003409,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21606] = {
	 -- 键
	key =  21606,
	 -- 编号
	id =  216,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4003411,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21607] = {
	 -- 键
	key =  21607,
	 -- 编号
	id =  216,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4003413,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21608] = {
	 -- 键
	key =  21608,
	 -- 编号
	id =  216,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4003415,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21609] = {
	 -- 键
	key =  21609,
	 -- 编号
	id =  216,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4003417,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21610] = {
	 -- 键
	key =  21610,
	 -- 编号
	id =  216,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4003419,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21611] = {
	 -- 键
	key =  21611,
	 -- 编号
	id =  216,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4003421,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21612] = {
	 -- 键
	key =  21612,
	 -- 编号
	id =  216,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4003423,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_216.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21701] = {
	 -- 键
	key =  21701,
	 -- 编号
	id =  217,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4003501,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21702] = {
	 -- 键
	key =  21702,
	 -- 编号
	id =  217,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4003503,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21703] = {
	 -- 键
	key =  21703,
	 -- 编号
	id =  217,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4003505,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21704] = {
	 -- 键
	key =  21704,
	 -- 编号
	id =  217,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4003507,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21705] = {
	 -- 键
	key =  21705,
	 -- 编号
	id =  217,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4003509,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21706] = {
	 -- 键
	key =  21706,
	 -- 编号
	id =  217,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4003511,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21707] = {
	 -- 键
	key =  21707,
	 -- 编号
	id =  217,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4003513,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21708] = {
	 -- 键
	key =  21708,
	 -- 编号
	id =  217,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4003515,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21709] = {
	 -- 键
	key =  21709,
	 -- 编号
	id =  217,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4003517,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21710] = {
	 -- 键
	key =  21710,
	 -- 编号
	id =  217,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4003519,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21711] = {
	 -- 键
	key =  21711,
	 -- 编号
	id =  217,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4003521,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21712] = {
	 -- 键
	key =  21712,
	 -- 编号
	id =  217,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4003523,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_217.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21801] = {
	 -- 键
	key =  21801,
	 -- 编号
	id =  218,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4003601,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21802] = {
	 -- 键
	key =  21802,
	 -- 编号
	id =  218,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4003603,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21803] = {
	 -- 键
	key =  21803,
	 -- 编号
	id =  218,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4003605,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21804] = {
	 -- 键
	key =  21804,
	 -- 编号
	id =  218,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4003607,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21805] = {
	 -- 键
	key =  21805,
	 -- 编号
	id =  218,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4003609,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21806] = {
	 -- 键
	key =  21806,
	 -- 编号
	id =  218,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4003611,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21807] = {
	 -- 键
	key =  21807,
	 -- 编号
	id =  218,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4003613,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21808] = {
	 -- 键
	key =  21808,
	 -- 编号
	id =  218,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4003615,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21809] = {
	 -- 键
	key =  21809,
	 -- 编号
	id =  218,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4003617,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21810] = {
	 -- 键
	key =  21810,
	 -- 编号
	id =  218,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4003619,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21811] = {
	 -- 键
	key =  21811,
	 -- 编号
	id =  218,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4003621,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21812] = {
	 -- 键
	key =  21812,
	 -- 编号
	id =  218,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4003623,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_218.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21901] = {
	 -- 键
	key =  21901,
	 -- 编号
	id =  219,
	 -- 等级
	level =  1,
	 -- 吞噬经验
	runeExp =  1,
	 -- 升级经验
	exp =  4,
	 -- 总经验
	expAdd =  0,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  100,
	 -- 特殊能力
	buffId =  4003701,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  20,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gray.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_gray.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21902] = {
	 -- 键
	key =  21902,
	 -- 编号
	id =  219,
	 -- 等级
	level =  2,
	 -- 吞噬经验
	runeExp =  5,
	 -- 升级经验
	exp =  20,
	 -- 总经验
	expAdd =  4,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  250,
	 -- 特殊能力
	buffId =  4003703,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  40,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_green.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_green.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21903] = {
	 -- 键
	key =  21903,
	 -- 编号
	id =  219,
	 -- 等级
	level =  3,
	 -- 吞噬经验
	runeExp =  25,
	 -- 升级经验
	exp =  100,
	 -- 总经验
	expAdd =  24,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  500,
	 -- 特殊能力
	buffId =  4003705,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  80,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_blue.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_blue.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21904] = {
	 -- 键
	key =  21904,
	 -- 编号
	id =  219,
	 -- 等级
	level =  4,
	 -- 吞噬经验
	runeExp =  125,
	 -- 升级经验
	exp =  125,
	 -- 总经验
	expAdd =  124,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  2000,
	 -- 特殊能力
	buffId =  4003707,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_violet.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_runeBox_violet.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21905] = {
	 -- 键
	key =  21905,
	 -- 编号
	id =  219,
	 -- 等级
	level =  5,
	 -- 吞噬经验
	runeExp =  250,
	 -- 升级经验
	exp =  250,
	 -- 总经验
	expAdd =  249,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  4000,
	 -- 特殊能力
	buffId =  4003709,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  400,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  ""
};

gRuneLevel[21906] = {
	 -- 键
	key =  21906,
	 -- 编号
	id =  219,
	 -- 等级
	level =  6,
	 -- 吞噬经验
	runeExp =  500,
	 -- 升级经验
	exp =  500,
	 -- 总经验
	expAdd =  499,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  8000,
	 -- 特殊能力
	buffId =  4003711,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  1600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_orange.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21907] = {
	 -- 键
	key =  21907,
	 -- 编号
	id =  219,
	 -- 等级
	level =  7,
	 -- 吞噬经验
	runeExp =  1000,
	 -- 升级经验
	exp =  1000,
	 -- 总经验
	expAdd =  999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  14000,
	 -- 特殊能力
	buffId =  4003713,
	 -- 高级能力
	buffHigh =  0,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  5600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_1.prefab"
};

gRuneLevel[21908] = {
	 -- 键
	key =  21908,
	 -- 编号
	id =  219,
	 -- 等级
	level =  8,
	 -- 吞噬经验
	runeExp =  2000,
	 -- 升级经验
	exp =  2000,
	 -- 总经验
	expAdd =  1999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  22000,
	 -- 特殊能力
	buffId =  4003715,
	 -- 高级能力
	buffHigh =  140007,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  13200,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_red.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21909] = {
	 -- 键
	key =  21909,
	 -- 编号
	id =  219,
	 -- 等级
	level =  9,
	 -- 吞噬经验
	runeExp =  4000,
	 -- 升级经验
	exp =  4000,
	 -- 总经验
	expAdd =  3999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  35000,
	 -- 特殊能力
	buffId =  4003717,
	 -- 高级能力
	buffHigh =  140008,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  25600,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_2.prefab"
};

gRuneLevel[21910] = {
	 -- 键
	key =  21910,
	 -- 编号
	id =  219,
	 -- 等级
	level =  10,
	 -- 吞噬经验
	runeExp =  8000,
	 -- 升级经验
	exp =  8000,
	 -- 总经验
	expAdd =  7999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  60000,
	 -- 特殊能力
	buffId =  4003719,
	 -- 高级能力
	buffHigh =  140009,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  44000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_gold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21911] = {
	 -- 键
	key =  21911,
	 -- 编号
	id =  219,
	 -- 等级
	level =  11,
	 -- 吞噬经验
	runeExp =  16000,
	 -- 升级经验
	exp =  16000,
	 -- 总经验
	expAdd =  15999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  120000,
	 -- 特殊能力
	buffId =  4003721,
	 -- 高级能力
	buffHigh =  140020,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  66000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

gRuneLevel[21912] = {
	 -- 键
	key =  21912,
	 -- 编号
	id =  219,
	 -- 等级
	level =  12,
	 -- 吞噬经验
	runeExp =  32000,
	 -- 升级经验
	exp =  32000,
	 -- 总经验
	expAdd =  31999,
	 -- 部位攻击增加
	partAtkAdd =  0,
	 -- 部位生命增加
	partHpAdd =  240000,
	 -- 特殊能力
	buffId =  4003723,
	 -- 高级能力
	buffHigh =  140021,
	 -- 满级能力
	buffMax =  0,
	 -- 收集属性
	hp =  99000,
	 -- 收集属性（主属性攻击）
	collectAttributeAtk =  {},
	 -- 形状
	shape =  "uiTexture/uiIcons/runeNewOne/shape_hp.png",
	 -- 图案
	icon =  "uiTexture/uiIcons/runeNewOne/icon_219.png",
	 -- 底板
	bg =  "uiTexture/uiIcons/runeNewOne/bg_Hgold.png",
	 -- 特效
	effect =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 图标特效
	effectIcon =  "effects/Prefabs/ui_runeEffectGreen_3.prefab"
};

return gRuneLevel
