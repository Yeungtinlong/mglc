
-- gAdventurePlace.xlsx 冒险地点表
local gAdventurePlace = {};

-- 数量
gAdventurePlace.count = 1313;

-- key数组
gAdventurePlace.keys = {10101,10102,10103,10104,10105,10201,10202,10203,10204,10205,10206,10207,10301,10302,10303,10304,10305,10306,10307,10308,10401,10402,10403,10404,10405,10406,10407,10408,10409,10410,10501,10502,10503,10504,10505,10506,10507,10508,10509,10510,10601,10602,10603,10604,10605,10606,10607,10608,10609,10610,10701,10702,10703,10704,10705,10706,10707,10708,10709,10710,10801,10802,10803,10804,10805,10806,10807,10808,10809,10810,10901,10902,10903,10904,10905,10906,10907,10908,10909,10910,11001,11002,11003,11004,11005,11006,11007,11008,11009,11010,11101,11102,11103,11104,11105,11106,11107,11108,11109,11110,11201,11202,11203,11204,11205,11206,11207,11208,11209,11210,11301,11302,11303,11304,11305,11306,11307,11308,11309,11310,11401,11402,11403,11404,11405,11406,11407,11408,11409,11410,11501,11502,11503,11504,11505,11506,11507,11508,11509,11510,11601,11602,11603,11604,11605,11606,11607,11608,11609,11610,11701,11702,11703,11704,11705,11706,11707,11708,11709,11710,11801,11802,11803,11804,11805,11806,11807,11808,11809,11810,11901,11902,11903,11904,11905,11906,11907,11908,11909,11910,12001,12002,12003,12004,12005,12006,12007,12008,12009,12010,12101,12102,12103,12104,12105,12106,12107,12108,12109,12110,12201,12202,12203,12204,12205,12206,12207,12208,12209,12210,12301,12302,12303,12304,12305,12306,12307,12308,12309,12310,12401,12402,12403,12404,12405,12406,12407,12408,12409,12410,12501,12502,12503,12504,12505,12506,12507,12508,12509,12510,12601,12602,12603,12604,12605,12606,12607,12608,12609,12610,12701,12702,12703,12704,12705,12706,12707,12708,12709,12710,12801,12802,12803,12804,12805,12806,12807,12808,12809,12810,12901,12902,12903,12904,12905,12906,12907,12908,12909,12910,13001,13002,13003,13004,13005,13006,13007,13008,13009,13010,13101,13102,13103,13104,13105,13106,13107,13108,13109,13110,13201,13202,13203,13204,13205,13206,13207,13208,13209,13210,13301,13302,13303,13304,13305,13306,13307,13308,13309,13310,13401,13402,13403,13404,13405,13406,13407,13408,13409,13410,13501,13502,13503,13504,13505,13506,13507,13508,13509,13510,13601,13602,13603,13604,13605,13606,13607,13608,13609,13610,13701,13702,13703,13704,13705,13706,13707,13708,13709,13710,13801,13802,13803,13804,13805,13806,13807,13808,13809,13810,13901,13902,13903,13904,13905,13906,13907,13908,13909,13910,14001,14002,14003,14004,14005,14006,14007,14008,14009,14010,14101,14102,14103,14104,14105,14106,14107,14108,14109,14110,14201,14202,14203,14204,14205,14206,14207,14208,14209,14210,14301,14302,14303,14304,14305,14306,14307,14308,14309,14310,14401,14402,14403,14404,14405,14406,14407,14408,14409,14410,14501,14502,14503,14504,14505,14506,14507,14508,14509,14510,14601,14602,14603,14604,14605,14606,14607,14608,14609,14610,14701,14702,14703,14704,14705,14706,14707,14708,14709,14710,14801,14802,14803,14804,14805,14806,14807,14808,14809,14810,14901,14902,14903,14904,14905,14906,14907,14908,14909,14910,15001,15002,15003,15004,15005,15006,15007,15008,15009,15010,15101,15102,15103,15104,15105,15106,15107,15108,15109,15110,15201,15202,15203,15204,15205,15206,15207,15208,15209,15210,15301,15302,15303,15304,15305,15306,15307,15308,15309,15310,15401,15402,15403,15404,15405,15406,15407,15408,15409,15410,15501,15502,15503,15504,15505,15506,15507,15508,15509,15510,15601,15602,15603,15604,15605,15606,15607,15608,15609,15610,15701,15702,15703,15704,15705,15706,15707,15708,15709,15710,15801,15802,15803,15804,15805,15806,15807,15808,15809,15810,15901,15902,15903,15904,15905,15906,15907,15908,15909,15910,16001,16002,16003,16004,16005,16006,16007,16008,16009,16010,20101,20102,20103,20104,20105,20106,20107,20108,20109,20110,20201,20202,20203,20204,20205,20206,20207,20208,20209,20210,20301,20302,20303,20304,20305,20306,20307,20308,20309,20310,20401,20402,20403,20404,20405,20406,20407,20408,20409,20410,20501,20502,20503,20504,20505,20506,20507,20508,20509,20510,20601,20602,20603,20604,20605,20606,20607,20608,20609,20610,20701,20702,20703,20704,20705,20706,20707,20708,20709,20710,20801,20802,20803,20804,20805,20806,20807,20808,20809,20810,20901,20902,20903,20904,20905,20906,20907,20908,20909,20910,21001,21002,21003,21004,21005,21006,21007,21008,21009,21010,21101,21102,21103,21104,21105,21106,21107,21108,21109,21110,21201,21202,21203,21204,21205,21206,21207,21208,21209,21210,21301,21302,21303,21304,21305,21306,21307,21308,21309,21310,21401,21402,21403,21404,21405,21406,21407,21408,21409,21410,21501,21502,21503,21504,21505,21506,21507,21508,21509,21510,21601,21602,21603,21604,21605,21606,21607,21608,21609,21610,21701,21702,21703,21704,21705,21706,21707,21708,21709,21710,21801,21802,21803,21804,21805,21806,21807,21808,21809,21810,21901,21902,21903,21904,21905,21906,21907,21908,21909,21910,22001,22002,22003,22004,22005,22006,22007,22008,22009,22010,22101,22102,22103,22104,22105,22106,22107,22108,22109,22110,22201,22202,22203,22204,22205,22206,22207,22208,22209,22210,22301,22302,22303,22304,22305,22306,22307,22308,22309,22310,22401,22402,22403,22404,22405,22406,22407,22408,22409,22410,22501,22502,22503,22504,22505,22506,22507,22508,22509,22510,22601,22602,22603,22604,22605,22606,22607,22608,22609,22610,22701,22702,22703,22704,22705,22706,22707,22708,22709,22710,22801,22802,22803,22804,22805,22806,22807,22808,22809,22810,22901,22902,22903,22904,22905,22906,22907,22908,22909,22910,23001,23002,23003,23004,23005,23006,23007,23008,23009,23010,23101,23102,23103,23104,23105,23106,23107,23108,23109,23110,23201,23202,23203,23204,23205,23206,23207,23208,23209,23210,23301,23302,23303,23304,23305,23306,23307,23308,23309,23310,23401,23402,23403,23404,23405,23406,23407,23408,23409,23410,23501,23502,23503,23504,23505,23506,23507,23508,23509,23510,23601,23602,23603,23604,23605,23606,23607,23608,23609,23610,23701,23702,23703,23704,23705,23706,23707,23708,23709,23710,23801,23802,23803,23804,23805,23806,23807,23808,23809,23810,23901,23902,23903,23904,23905,23906,23907,23908,23909,23910,24001,24002,24003,24004,24005,24006,24007,24008,24009,24010,24101,24102,24103,24104,24105,24106,24107,24108,24109,24110,24201,24202,24203,24204,24205,24206,24207,24208,24209,24210,24301,24302,24303,24304,24305,24306,24307,24308,24309,24310,24401,24402,24403,24404,24405,24406,24407,24408,24409,24410,24501,24502,24503,24504,24505,24506,24507,24508,24509,24510,24601,24602,24603,24604,24605,24606,24607,24608,24609,24610,24701,24702,24703,24704,24705,24706,24707,24708,24709,24710,24801,24802,24803,24804,24805,24806,24807,24808,24809,24810,24901,24902,24903,24904,24905,24906,24907,24908,24909,24910,25001,25002,25003,25004,25005,25006,25007,25008,25009,25010,25101,25102,25103,25104,25105,25106,25107,25108,25109,25110,25201,25202,25203,25204,25205,25206,25207,25208,25209,25210,25301,25302,25303,25304,25305,25306,25307,25308,25309,25310,25401,25402,25403,25404,25405,25406,25407,25408,25409,25410,25501,25502,25503,25504,25505,25506,25507,25508,25509,25510,25601,25602,25603,25604,25605,25606,25607,25608,25609,25610,25701,25702,25703,25704,25705,25706,25707,25708,25709,25710,25801,25802,25803,25804,25805,25806,25807,25808,25809,25810,25901,25902,25903,25904,25905,25906,25907,25908,25909,25910,26001,26002,26003,26004,26005,26006,26007,26008,26009,26010,4001,4002,4003,4004,4005,4006,4007,4008,4009,4010,4011,4012,4013,4014,4015,4016,4017,4018,4019,4020,4021,4022,4023,5001,5002,5003,5004,5005,5006,5007,6001,6002,6003,6004,6005,6006,6007,6008,6009,6010,6011,6012,6013,6014,6015,6016,6017,6018,6019,6020,6021,6022,6023,7001,8001,8002,8003,8004,8005,8006,8007,8008,8009,8010,8011,8012,8013,8014,8015,8016,8017,8018,8019,8020,8021,8022,8023,9001,9002,9003,9004,9005,9006,9007,9008,9009,9010,9011,9012,9013,9014,9015,9016,9017,9018,9019,9020,9021,9022,9023,10001,10002,10003,10004,10005,10006,10007,10008,30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015};




gAdventurePlace[10101] = {
	 -- 键
	key =  10101,
	 -- 地点名
	name =  "1-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  1,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  2,
	 -- 怪物等级范围
	level =  {1,1},
	 -- 怪物数量
	monsterNum =  2,
	 -- 事件权重
	eventRate =  {{201,0},{301,0},{401,0},{501,10}},
	 -- 出现小怪
	monster =  {101},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3,
	 -- 在线金币（分钟）
	onlineGold =  48
};

gAdventurePlace[10102] = {
	 -- 键
	key =  10102,
	 -- 地点名
	name =  "1-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  1,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  2,
	 -- 怪物等级范围
	level =  {2,2},
	 -- 怪物数量
	monsterNum =  2,
	 -- 事件权重
	eventRate =  {{201,20},{301,0},{401,0},{501,10}},
	 -- 出现小怪
	monster =  {101},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3,
	 -- 在线金币（分钟）
	onlineGold =  48
};

gAdventurePlace[10103] = {
	 -- 键
	key =  10103,
	 -- 地点名
	name =  "1-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  1,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  5,
	 -- 怪物等级范围
	level =  {3,3},
	 -- 怪物数量
	monsterNum =  3,
	 -- 事件权重
	eventRate =  {{201,20},{301,0},{401,0},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3,
	 -- 在线金币（分钟）
	onlineGold =  48
};

gAdventurePlace[10104] = {
	 -- 键
	key =  10104,
	 -- 地点名
	name =  "1-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  1,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  6,
	 -- 怪物等级范围
	level =  {4,4},
	 -- 怪物数量
	monsterNum =  4,
	 -- 事件权重
	eventRate =  {{201,20},{301,0},{401,0},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3,
	 -- 在线金币（分钟）
	onlineGold =  48
};

gAdventurePlace[10105] = {
	 -- 键
	key =  10105,
	 -- 地点名
	name =  "1-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  1,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  7,
	 -- 怪物等级范围
	level =  {5,5},
	 -- 怪物数量
	monsterNum =  5,
	 -- 事件权重
	eventRate =  {{201,20},{301,0},{401,0},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3,
	 -- 在线金币（分钟）
	onlineGold =  48
};

gAdventurePlace[10201] = {
	 -- 键
	key =  10201,
	 -- 地点名
	name =  "2-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  7,
	 -- 怪物等级范围
	level =  {11,11},
	 -- 怪物数量
	monsterNum =  5,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10202] = {
	 -- 键
	key =  10202,
	 -- 地点名
	name =  "2-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  7,
	 -- 怪物等级范围
	level =  {12,12},
	 -- 怪物数量
	monsterNum =  5,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10203] = {
	 -- 键
	key =  10203,
	 -- 地点名
	name =  "2-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  8,
	 -- 怪物等级范围
	level =  {13,13},
	 -- 怪物数量
	monsterNum =  6,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10204] = {
	 -- 键
	key =  10204,
	 -- 地点名
	name =  "2-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  8,
	 -- 怪物等级范围
	level =  {14,14},
	 -- 怪物数量
	monsterNum =  6,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10205] = {
	 -- 键
	key =  10205,
	 -- 地点名
	name =  "2-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  8,
	 -- 怪物等级范围
	level =  {15,15},
	 -- 怪物数量
	monsterNum =  6,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10206] = {
	 -- 键
	key =  10206,
	 -- 地点名
	name =  "2-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  8,
	 -- 怪物等级范围
	level =  {16,16},
	 -- 怪物数量
	monsterNum =  6,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10207] = {
	 -- 键
	key =  10207,
	 -- 地点名
	name =  "2-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  2,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {17,17},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,5},{401,3},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5,
	 -- 在线金币（分钟）
	onlineGold =  80
};

gAdventurePlace[10301] = {
	 -- 键
	key =  10301,
	 -- 地点名
	name =  "3-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {21,21},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10302] = {
	 -- 键
	key =  10302,
	 -- 地点名
	name =  "3-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {22,22},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10303] = {
	 -- 键
	key =  10303,
	 -- 地点名
	name =  "3-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {23,23},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10304] = {
	 -- 键
	key =  10304,
	 -- 地点名
	name =  "3-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {24,24},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10305] = {
	 -- 键
	key =  10305,
	 -- 地点名
	name =  "3-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {25,25},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10306] = {
	 -- 键
	key =  10306,
	 -- 地点名
	name =  "3-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {26,26},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10307] = {
	 -- 键
	key =  10307,
	 -- 地点名
	name =  "3-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {27,27},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10308] = {
	 -- 键
	key =  10308,
	 -- 地点名
	name =  "3-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  3,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {28,28},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10,
	 -- 在线金币（分钟）
	onlineGold =  160
};

gAdventurePlace[10401] = {
	 -- 键
	key =  10401,
	 -- 地点名
	name =  "4-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {31,31},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10402] = {
	 -- 键
	key =  10402,
	 -- 地点名
	name =  "4-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {32,32},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10403] = {
	 -- 键
	key =  10403,
	 -- 地点名
	name =  "4-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {33,33},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10404] = {
	 -- 键
	key =  10404,
	 -- 地点名
	name =  "4-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {34,34},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10405] = {
	 -- 键
	key =  10405,
	 -- 地点名
	name =  "4-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {35,35},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10406] = {
	 -- 键
	key =  10406,
	 -- 地点名
	name =  "4-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {36,36},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10407] = {
	 -- 键
	key =  10407,
	 -- 地点名
	name =  "4-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {37,37},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10408] = {
	 -- 键
	key =  10408,
	 -- 地点名
	name =  "4-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {38,38},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10409] = {
	 -- 键
	key =  10409,
	 -- 地点名
	name =  "4-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {39,39},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10410] = {
	 -- 键
	key =  10410,
	 -- 地点名
	name =  "4-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  4,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {40,40},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  21,
	 -- 在线金币（分钟）
	onlineGold =  336
};

gAdventurePlace[10501] = {
	 -- 键
	key =  10501,
	 -- 地点名
	name =  "5-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {41,41},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10502] = {
	 -- 键
	key =  10502,
	 -- 地点名
	name =  "5-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {42,42},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10503] = {
	 -- 键
	key =  10503,
	 -- 地点名
	name =  "5-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {43,43},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10504] = {
	 -- 键
	key =  10504,
	 -- 地点名
	name =  "5-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {44,44},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10505] = {
	 -- 键
	key =  10505,
	 -- 地点名
	name =  "5-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {45,45},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10506] = {
	 -- 键
	key =  10506,
	 -- 地点名
	name =  "5-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {46,46},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10507] = {
	 -- 键
	key =  10507,
	 -- 地点名
	name =  "5-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {47,47},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10508] = {
	 -- 键
	key =  10508,
	 -- 地点名
	name =  "5-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {48,48},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10509] = {
	 -- 键
	key =  10509,
	 -- 地点名
	name =  "5-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {49,49},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10510] = {
	 -- 键
	key =  10510,
	 -- 地点名
	name =  "5-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  5,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {50,50},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  31,
	 -- 在线金币（分钟）
	onlineGold =  496
};

gAdventurePlace[10601] = {
	 -- 键
	key =  10601,
	 -- 地点名
	name =  "6-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {51,51},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10602] = {
	 -- 键
	key =  10602,
	 -- 地点名
	name =  "6-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {52,52},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10603] = {
	 -- 键
	key =  10603,
	 -- 地点名
	name =  "6-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {53,53},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10604] = {
	 -- 键
	key =  10604,
	 -- 地点名
	name =  "6-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {54,54},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10605] = {
	 -- 键
	key =  10605,
	 -- 地点名
	name =  "6-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {55,55},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10606] = {
	 -- 键
	key =  10606,
	 -- 地点名
	name =  "6-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {56,56},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10607] = {
	 -- 键
	key =  10607,
	 -- 地点名
	name =  "6-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {57,57},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10608] = {
	 -- 键
	key =  10608,
	 -- 地点名
	name =  "6-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {58,58},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10609] = {
	 -- 键
	key =  10609,
	 -- 地点名
	name =  "6-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {59,59},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10610] = {
	 -- 键
	key =  10610,
	 -- 地点名
	name =  "6-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  6,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {60,60},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  47,
	 -- 在线金币（分钟）
	onlineGold =  752
};

gAdventurePlace[10701] = {
	 -- 键
	key =  10701,
	 -- 地点名
	name =  "7-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {61,61},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10702] = {
	 -- 键
	key =  10702,
	 -- 地点名
	name =  "7-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {62,62},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10703] = {
	 -- 键
	key =  10703,
	 -- 地点名
	name =  "7-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {63,63},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10704] = {
	 -- 键
	key =  10704,
	 -- 地点名
	name =  "7-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {64,64},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10705] = {
	 -- 键
	key =  10705,
	 -- 地点名
	name =  "7-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {65,65},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10706] = {
	 -- 键
	key =  10706,
	 -- 地点名
	name =  "7-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {66,66},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10707] = {
	 -- 键
	key =  10707,
	 -- 地点名
	name =  "7-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {67,67},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10708] = {
	 -- 键
	key =  10708,
	 -- 地点名
	name =  "7-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {68,68},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10709] = {
	 -- 键
	key =  10709,
	 -- 地点名
	name =  "7-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {69,69},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10710] = {
	 -- 键
	key =  10710,
	 -- 地点名
	name =  "7-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  7,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {70,70},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  70,
	 -- 在线金币（分钟）
	onlineGold =  1120
};

gAdventurePlace[10801] = {
	 -- 键
	key =  10801,
	 -- 地点名
	name =  "8-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {71,71},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10802] = {
	 -- 键
	key =  10802,
	 -- 地点名
	name =  "8-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {72,72},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10803] = {
	 -- 键
	key =  10803,
	 -- 地点名
	name =  "8-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {73,73},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10804] = {
	 -- 键
	key =  10804,
	 -- 地点名
	name =  "8-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {74,74},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10805] = {
	 -- 键
	key =  10805,
	 -- 地点名
	name =  "8-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {75,75},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10806] = {
	 -- 键
	key =  10806,
	 -- 地点名
	name =  "8-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {76,76},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10807] = {
	 -- 键
	key =  10807,
	 -- 地点名
	name =  "8-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {77,77},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10808] = {
	 -- 键
	key =  10808,
	 -- 地点名
	name =  "8-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {78,78},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10809] = {
	 -- 键
	key =  10809,
	 -- 地点名
	name =  "8-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {79,79},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10810] = {
	 -- 键
	key =  10810,
	 -- 地点名
	name =  "8-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  8,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {80,80},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  105,
	 -- 在线金币（分钟）
	onlineGold =  1680
};

gAdventurePlace[10901] = {
	 -- 键
	key =  10901,
	 -- 地点名
	name =  "9-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {81,81},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10902] = {
	 -- 键
	key =  10902,
	 -- 地点名
	name =  "9-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {82,82},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10903] = {
	 -- 键
	key =  10903,
	 -- 地点名
	name =  "9-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {83,83},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10904] = {
	 -- 键
	key =  10904,
	 -- 地点名
	name =  "9-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {84,84},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10905] = {
	 -- 键
	key =  10905,
	 -- 地点名
	name =  "9-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {85,85},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10906] = {
	 -- 键
	key =  10906,
	 -- 地点名
	name =  "9-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {86,86},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10907] = {
	 -- 键
	key =  10907,
	 -- 地点名
	name =  "9-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {87,87},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10908] = {
	 -- 键
	key =  10908,
	 -- 地点名
	name =  "9-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {88,88},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10909] = {
	 -- 键
	key =  10909,
	 -- 地点名
	name =  "9-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {89,89},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[10910] = {
	 -- 键
	key =  10910,
	 -- 地点名
	name =  "9-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  9,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {90,90},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  127,
	 -- 在线金币（分钟）
	onlineGold =  2032
};

gAdventurePlace[11001] = {
	 -- 键
	key =  11001,
	 -- 地点名
	name =  "10-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {91,91},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11002] = {
	 -- 键
	key =  11002,
	 -- 地点名
	name =  "10-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {92,92},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11003] = {
	 -- 键
	key =  11003,
	 -- 地点名
	name =  "10-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {93,93},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11004] = {
	 -- 键
	key =  11004,
	 -- 地点名
	name =  "10-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {94,94},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11005] = {
	 -- 键
	key =  11005,
	 -- 地点名
	name =  "10-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {95,95},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11006] = {
	 -- 键
	key =  11006,
	 -- 地点名
	name =  "10-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {96,96},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11007] = {
	 -- 键
	key =  11007,
	 -- 地点名
	name =  "10-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {97,97},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11008] = {
	 -- 键
	key =  11008,
	 -- 地点名
	name =  "10-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {98,98},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11009] = {
	 -- 键
	key =  11009,
	 -- 地点名
	name =  "10-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {99,99},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11010] = {
	 -- 键
	key =  11010,
	 -- 地点名
	name =  "10-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  10,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {100,100},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  152,
	 -- 在线金币（分钟）
	onlineGold =  2432
};

gAdventurePlace[11101] = {
	 -- 键
	key =  11101,
	 -- 地点名
	name =  "11-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {101,101},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11102] = {
	 -- 键
	key =  11102,
	 -- 地点名
	name =  "11-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {102,102},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11103] = {
	 -- 键
	key =  11103,
	 -- 地点名
	name =  "11-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {103,103},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11104] = {
	 -- 键
	key =  11104,
	 -- 地点名
	name =  "11-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {104,104},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11105] = {
	 -- 键
	key =  11105,
	 -- 地点名
	name =  "11-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {105,105},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11106] = {
	 -- 键
	key =  11106,
	 -- 地点名
	name =  "11-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {106,106},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11107] = {
	 -- 键
	key =  11107,
	 -- 地点名
	name =  "11-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {107,107},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11108] = {
	 -- 键
	key =  11108,
	 -- 地点名
	name =  "11-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {108,108},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11109] = {
	 -- 键
	key =  11109,
	 -- 地点名
	name =  "11-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {109,109},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11110] = {
	 -- 键
	key =  11110,
	 -- 地点名
	name =  "11-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  11,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {110,110},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  182,
	 -- 在线金币（分钟）
	onlineGold =  2912
};

gAdventurePlace[11201] = {
	 -- 键
	key =  11201,
	 -- 地点名
	name =  "12-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {111,111},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11202] = {
	 -- 键
	key =  11202,
	 -- 地点名
	name =  "12-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {112,112},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11203] = {
	 -- 键
	key =  11203,
	 -- 地点名
	name =  "12-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {113,113},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11204] = {
	 -- 键
	key =  11204,
	 -- 地点名
	name =  "12-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {114,114},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11205] = {
	 -- 键
	key =  11205,
	 -- 地点名
	name =  "12-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {115,115},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11206] = {
	 -- 键
	key =  11206,
	 -- 地点名
	name =  "12-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {116,116},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11207] = {
	 -- 键
	key =  11207,
	 -- 地点名
	name =  "12-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {117,117},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11208] = {
	 -- 键
	key =  11208,
	 -- 地点名
	name =  "12-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {118,118},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11209] = {
	 -- 键
	key =  11209,
	 -- 地点名
	name =  "12-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {119,119},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11210] = {
	 -- 键
	key =  11210,
	 -- 地点名
	name =  "12-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  12,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {120,120},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  219,
	 -- 在线金币（分钟）
	onlineGold =  3504
};

gAdventurePlace[11301] = {
	 -- 键
	key =  11301,
	 -- 地点名
	name =  "13-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {121,121},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11302] = {
	 -- 键
	key =  11302,
	 -- 地点名
	name =  "13-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {122,122},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11303] = {
	 -- 键
	key =  11303,
	 -- 地点名
	name =  "13-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {123,123},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11304] = {
	 -- 键
	key =  11304,
	 -- 地点名
	name =  "13-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {124,124},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11305] = {
	 -- 键
	key =  11305,
	 -- 地点名
	name =  "13-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {125,125},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11306] = {
	 -- 键
	key =  11306,
	 -- 地点名
	name =  "13-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {126,126},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11307] = {
	 -- 键
	key =  11307,
	 -- 地点名
	name =  "13-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {127,127},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11308] = {
	 -- 键
	key =  11308,
	 -- 地点名
	name =  "13-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {128,128},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11309] = {
	 -- 键
	key =  11309,
	 -- 地点名
	name =  "13-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {129,129},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11310] = {
	 -- 键
	key =  11310,
	 -- 地点名
	name =  "13-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  13,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {130,130},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  262,
	 -- 在线金币（分钟）
	onlineGold =  4192
};

gAdventurePlace[11401] = {
	 -- 键
	key =  11401,
	 -- 地点名
	name =  "14-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {131,131},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11402] = {
	 -- 键
	key =  11402,
	 -- 地点名
	name =  "14-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {132,132},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11403] = {
	 -- 键
	key =  11403,
	 -- 地点名
	name =  "14-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {133,133},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11404] = {
	 -- 键
	key =  11404,
	 -- 地点名
	name =  "14-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {134,134},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11405] = {
	 -- 键
	key =  11405,
	 -- 地点名
	name =  "14-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {135,135},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11406] = {
	 -- 键
	key =  11406,
	 -- 地点名
	name =  "14-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {136,136},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11407] = {
	 -- 键
	key =  11407,
	 -- 地点名
	name =  "14-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {137,137},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11408] = {
	 -- 键
	key =  11408,
	 -- 地点名
	name =  "14-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {138,138},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11409] = {
	 -- 键
	key =  11409,
	 -- 地点名
	name =  "14-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {139,139},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11410] = {
	 -- 键
	key =  11410,
	 -- 地点名
	name =  "14-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  14,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {140,140},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  315,
	 -- 在线金币（分钟）
	onlineGold =  5040
};

gAdventurePlace[11501] = {
	 -- 键
	key =  11501,
	 -- 地点名
	name =  "15-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {141,141},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11502] = {
	 -- 键
	key =  11502,
	 -- 地点名
	name =  "15-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {142,142},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11503] = {
	 -- 键
	key =  11503,
	 -- 地点名
	name =  "15-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {143,143},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11504] = {
	 -- 键
	key =  11504,
	 -- 地点名
	name =  "15-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {144,144},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11505] = {
	 -- 键
	key =  11505,
	 -- 地点名
	name =  "15-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {145,145},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11506] = {
	 -- 键
	key =  11506,
	 -- 地点名
	name =  "15-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {146,146},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11507] = {
	 -- 键
	key =  11507,
	 -- 地点名
	name =  "15-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {147,147},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11508] = {
	 -- 键
	key =  11508,
	 -- 地点名
	name =  "15-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {148,148},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11509] = {
	 -- 键
	key =  11509,
	 -- 地点名
	name =  "15-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {149,149},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11510] = {
	 -- 键
	key =  11510,
	 -- 地点名
	name =  "15-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  15,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {150,150},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  378,
	 -- 在线金币（分钟）
	onlineGold =  6048
};

gAdventurePlace[11601] = {
	 -- 键
	key =  11601,
	 -- 地点名
	name =  "16-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {151,151},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11602] = {
	 -- 键
	key =  11602,
	 -- 地点名
	name =  "16-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {152,152},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11603] = {
	 -- 键
	key =  11603,
	 -- 地点名
	name =  "16-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {153,153},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11604] = {
	 -- 键
	key =  11604,
	 -- 地点名
	name =  "16-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {154,154},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11605] = {
	 -- 键
	key =  11605,
	 -- 地点名
	name =  "16-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {155,155},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11606] = {
	 -- 键
	key =  11606,
	 -- 地点名
	name =  "16-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {156,156},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11607] = {
	 -- 键
	key =  11607,
	 -- 地点名
	name =  "16-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {157,157},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11608] = {
	 -- 键
	key =  11608,
	 -- 地点名
	name =  "16-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {158,158},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11609] = {
	 -- 键
	key =  11609,
	 -- 地点名
	name =  "16-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {159,159},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11610] = {
	 -- 键
	key =  11610,
	 -- 地点名
	name =  "16-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  16,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {160,160},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  453,
	 -- 在线金币（分钟）
	onlineGold =  7248
};

gAdventurePlace[11701] = {
	 -- 键
	key =  11701,
	 -- 地点名
	name =  "17-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {161,161},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11702] = {
	 -- 键
	key =  11702,
	 -- 地点名
	name =  "17-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {162,162},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11703] = {
	 -- 键
	key =  11703,
	 -- 地点名
	name =  "17-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {163,163},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11704] = {
	 -- 键
	key =  11704,
	 -- 地点名
	name =  "17-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {164,164},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11705] = {
	 -- 键
	key =  11705,
	 -- 地点名
	name =  "17-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {165,165},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11706] = {
	 -- 键
	key =  11706,
	 -- 地点名
	name =  "17-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {166,166},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11707] = {
	 -- 键
	key =  11707,
	 -- 地点名
	name =  "17-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {167,167},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11708] = {
	 -- 键
	key =  11708,
	 -- 地点名
	name =  "17-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {168,168},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11709] = {
	 -- 键
	key =  11709,
	 -- 地点名
	name =  "17-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {169,169},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11710] = {
	 -- 键
	key =  11710,
	 -- 地点名
	name =  "17-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  17,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {170,170},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  544,
	 -- 在线金币（分钟）
	onlineGold =  8704
};

gAdventurePlace[11801] = {
	 -- 键
	key =  11801,
	 -- 地点名
	name =  "18-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {171,171},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11802] = {
	 -- 键
	key =  11802,
	 -- 地点名
	name =  "18-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {172,172},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11803] = {
	 -- 键
	key =  11803,
	 -- 地点名
	name =  "18-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {173,173},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11804] = {
	 -- 键
	key =  11804,
	 -- 地点名
	name =  "18-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {174,174},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11805] = {
	 -- 键
	key =  11805,
	 -- 地点名
	name =  "18-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {175,175},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11806] = {
	 -- 键
	key =  11806,
	 -- 地点名
	name =  "18-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {176,176},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11807] = {
	 -- 键
	key =  11807,
	 -- 地点名
	name =  "18-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {177,177},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11808] = {
	 -- 键
	key =  11808,
	 -- 地点名
	name =  "18-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {178,178},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11809] = {
	 -- 键
	key =  11809,
	 -- 地点名
	name =  "18-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {179,179},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11810] = {
	 -- 键
	key =  11810,
	 -- 地点名
	name =  "18-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  18,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {180,180},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  653,
	 -- 在线金币（分钟）
	onlineGold =  10448
};

gAdventurePlace[11901] = {
	 -- 键
	key =  11901,
	 -- 地点名
	name =  "19-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {181,181},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11902] = {
	 -- 键
	key =  11902,
	 -- 地点名
	name =  "19-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {182,182},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11903] = {
	 -- 键
	key =  11903,
	 -- 地点名
	name =  "19-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {183,183},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11904] = {
	 -- 键
	key =  11904,
	 -- 地点名
	name =  "19-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {184,184},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11905] = {
	 -- 键
	key =  11905,
	 -- 地点名
	name =  "19-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {185,185},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11906] = {
	 -- 键
	key =  11906,
	 -- 地点名
	name =  "19-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {186,186},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11907] = {
	 -- 键
	key =  11907,
	 -- 地点名
	name =  "19-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {187,187},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11908] = {
	 -- 键
	key =  11908,
	 -- 地点名
	name =  "19-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {188,188},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11909] = {
	 -- 键
	key =  11909,
	 -- 地点名
	name =  "19-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {189,189},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[11910] = {
	 -- 键
	key =  11910,
	 -- 地点名
	name =  "19-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  19,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {190,190},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  784,
	 -- 在线金币（分钟）
	onlineGold =  12544
};

gAdventurePlace[12001] = {
	 -- 键
	key =  12001,
	 -- 地点名
	name =  "20-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {191,191},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12002] = {
	 -- 键
	key =  12002,
	 -- 地点名
	name =  "20-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {192,192},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12003] = {
	 -- 键
	key =  12003,
	 -- 地点名
	name =  "20-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {193,193},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12004] = {
	 -- 键
	key =  12004,
	 -- 地点名
	name =  "20-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {194,194},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12005] = {
	 -- 键
	key =  12005,
	 -- 地点名
	name =  "20-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {195,195},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12006] = {
	 -- 键
	key =  12006,
	 -- 地点名
	name =  "20-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {196,196},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12007] = {
	 -- 键
	key =  12007,
	 -- 地点名
	name =  "20-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {197,197},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12008] = {
	 -- 键
	key =  12008,
	 -- 地点名
	name =  "20-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {198,198},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12009] = {
	 -- 键
	key =  12009,
	 -- 地点名
	name =  "20-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {199,199},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12010] = {
	 -- 键
	key =  12010,
	 -- 地点名
	name =  "20-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  20,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {200,200},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  940,
	 -- 在线金币（分钟）
	onlineGold =  15040
};

gAdventurePlace[12101] = {
	 -- 键
	key =  12101,
	 -- 地点名
	name =  "21-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {201,201},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12102] = {
	 -- 键
	key =  12102,
	 -- 地点名
	name =  "21-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {202,202},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12103] = {
	 -- 键
	key =  12103,
	 -- 地点名
	name =  "21-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {203,203},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12104] = {
	 -- 键
	key =  12104,
	 -- 地点名
	name =  "21-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {204,204},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12105] = {
	 -- 键
	key =  12105,
	 -- 地点名
	name =  "21-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {205,205},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12106] = {
	 -- 键
	key =  12106,
	 -- 地点名
	name =  "21-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {206,206},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12107] = {
	 -- 键
	key =  12107,
	 -- 地点名
	name =  "21-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {207,207},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12108] = {
	 -- 键
	key =  12108,
	 -- 地点名
	name =  "21-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {208,208},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12109] = {
	 -- 键
	key =  12109,
	 -- 地点名
	name =  "21-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {209,209},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12110] = {
	 -- 键
	key =  12110,
	 -- 地点名
	name =  "21-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  21,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {210,210},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1128,
	 -- 在线金币（分钟）
	onlineGold =  18048
};

gAdventurePlace[12201] = {
	 -- 键
	key =  12201,
	 -- 地点名
	name =  "22-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {211,211},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12202] = {
	 -- 键
	key =  12202,
	 -- 地点名
	name =  "22-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {212,212},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12203] = {
	 -- 键
	key =  12203,
	 -- 地点名
	name =  "22-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {213,213},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12204] = {
	 -- 键
	key =  12204,
	 -- 地点名
	name =  "22-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {214,214},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12205] = {
	 -- 键
	key =  12205,
	 -- 地点名
	name =  "22-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {215,215},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12206] = {
	 -- 键
	key =  12206,
	 -- 地点名
	name =  "22-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {216,216},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12207] = {
	 -- 键
	key =  12207,
	 -- 地点名
	name =  "22-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {217,217},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12208] = {
	 -- 键
	key =  12208,
	 -- 地点名
	name =  "22-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {218,218},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12209] = {
	 -- 键
	key =  12209,
	 -- 地点名
	name =  "22-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {219,219},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12210] = {
	 -- 键
	key =  12210,
	 -- 地点名
	name =  "22-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  22,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {220,220},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1354,
	 -- 在线金币（分钟）
	onlineGold =  21664
};

gAdventurePlace[12301] = {
	 -- 键
	key =  12301,
	 -- 地点名
	name =  "23-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {221,221},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12302] = {
	 -- 键
	key =  12302,
	 -- 地点名
	name =  "23-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {222,222},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12303] = {
	 -- 键
	key =  12303,
	 -- 地点名
	name =  "23-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {223,223},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12304] = {
	 -- 键
	key =  12304,
	 -- 地点名
	name =  "23-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {224,224},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12305] = {
	 -- 键
	key =  12305,
	 -- 地点名
	name =  "23-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {225,225},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12306] = {
	 -- 键
	key =  12306,
	 -- 地点名
	name =  "23-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {226,226},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12307] = {
	 -- 键
	key =  12307,
	 -- 地点名
	name =  "23-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {227,227},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12308] = {
	 -- 键
	key =  12308,
	 -- 地点名
	name =  "23-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {228,228},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12309] = {
	 -- 键
	key =  12309,
	 -- 地点名
	name =  "23-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {229,229},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12310] = {
	 -- 键
	key =  12310,
	 -- 地点名
	name =  "23-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  23,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {230,230},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1625,
	 -- 在线金币（分钟）
	onlineGold =  26000
};

gAdventurePlace[12401] = {
	 -- 键
	key =  12401,
	 -- 地点名
	name =  "24-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {231,231},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12402] = {
	 -- 键
	key =  12402,
	 -- 地点名
	name =  "24-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {232,232},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12403] = {
	 -- 键
	key =  12403,
	 -- 地点名
	name =  "24-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {233,233},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12404] = {
	 -- 键
	key =  12404,
	 -- 地点名
	name =  "24-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {234,234},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12405] = {
	 -- 键
	key =  12405,
	 -- 地点名
	name =  "24-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {235,235},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12406] = {
	 -- 键
	key =  12406,
	 -- 地点名
	name =  "24-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {236,236},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12407] = {
	 -- 键
	key =  12407,
	 -- 地点名
	name =  "24-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {237,237},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12408] = {
	 -- 键
	key =  12408,
	 -- 地点名
	name =  "24-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {238,238},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12409] = {
	 -- 键
	key =  12409,
	 -- 地点名
	name =  "24-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {239,239},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12410] = {
	 -- 键
	key =  12410,
	 -- 地点名
	name =  "24-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  24,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这座巨大的火山之上，伫立着一座宏伟的大殿，翻滚的岩浆四处流淌，殿堂中央的王座之上，邪恶的魔王即将苏醒。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicPurgatory.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {240,240},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2401,2402},
	 -- 出现首领
	boss =  10024,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  1950,
	 -- 在线金币（分钟）
	onlineGold =  31200
};

gAdventurePlace[12501] = {
	 -- 键
	key =  12501,
	 -- 地点名
	name =  "25-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {241,241},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12502] = {
	 -- 键
	key =  12502,
	 -- 地点名
	name =  "25-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {242,242},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12503] = {
	 -- 键
	key =  12503,
	 -- 地点名
	name =  "25-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {243,243},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12504] = {
	 -- 键
	key =  12504,
	 -- 地点名
	name =  "25-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {244,244},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12505] = {
	 -- 键
	key =  12505,
	 -- 地点名
	name =  "25-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {245,245},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12506] = {
	 -- 键
	key =  12506,
	 -- 地点名
	name =  "25-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {246,246},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12507] = {
	 -- 键
	key =  12507,
	 -- 地点名
	name =  "25-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {247,247},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12508] = {
	 -- 键
	key =  12508,
	 -- 地点名
	name =  "25-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {248,248},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12509] = {
	 -- 键
	key =  12509,
	 -- 地点名
	name =  "25-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {249,249},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12510] = {
	 -- 键
	key =  12510,
	 -- 地点名
	name =  "25-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  25,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {250,250},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2340,
	 -- 在线金币（分钟）
	onlineGold =  37440
};

gAdventurePlace[12601] = {
	 -- 键
	key =  12601,
	 -- 地点名
	name =  "26-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {251,251},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12602] = {
	 -- 键
	key =  12602,
	 -- 地点名
	name =  "26-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {252,252},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12603] = {
	 -- 键
	key =  12603,
	 -- 地点名
	name =  "26-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {253,253},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12604] = {
	 -- 键
	key =  12604,
	 -- 地点名
	name =  "26-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {254,254},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12605] = {
	 -- 键
	key =  12605,
	 -- 地点名
	name =  "26-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {255,255},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12606] = {
	 -- 键
	key =  12606,
	 -- 地点名
	name =  "26-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {256,256},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12607] = {
	 -- 键
	key =  12607,
	 -- 地点名
	name =  "26-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {257,257},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12608] = {
	 -- 键
	key =  12608,
	 -- 地点名
	name =  "26-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {258,258},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12609] = {
	 -- 键
	key =  12609,
	 -- 地点名
	name =  "26-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {259,259},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12610] = {
	 -- 键
	key =  12610,
	 -- 地点名
	name =  "26-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  26,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {260,260},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  2808,
	 -- 在线金币（分钟）
	onlineGold =  44928
};

gAdventurePlace[12701] = {
	 -- 键
	key =  12701,
	 -- 地点名
	name =  "27-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {261,261},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12702] = {
	 -- 键
	key =  12702,
	 -- 地点名
	name =  "27-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {262,262},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12703] = {
	 -- 键
	key =  12703,
	 -- 地点名
	name =  "27-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {263,263},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12704] = {
	 -- 键
	key =  12704,
	 -- 地点名
	name =  "27-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {264,264},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12705] = {
	 -- 键
	key =  12705,
	 -- 地点名
	name =  "27-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {265,265},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12706] = {
	 -- 键
	key =  12706,
	 -- 地点名
	name =  "27-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {266,266},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12707] = {
	 -- 键
	key =  12707,
	 -- 地点名
	name =  "27-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {267,267},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12708] = {
	 -- 键
	key =  12708,
	 -- 地点名
	name =  "27-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {268,268},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12709] = {
	 -- 键
	key =  12709,
	 -- 地点名
	name =  "27-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {269,269},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12710] = {
	 -- 键
	key =  12710,
	 -- 地点名
	name =  "27-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  27,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {270,270},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  3370,
	 -- 在线金币（分钟）
	onlineGold =  53920
};

gAdventurePlace[12801] = {
	 -- 键
	key =  12801,
	 -- 地点名
	name =  "28-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {271,271},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12802] = {
	 -- 键
	key =  12802,
	 -- 地点名
	name =  "28-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {272,272},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12803] = {
	 -- 键
	key =  12803,
	 -- 地点名
	name =  "28-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {273,273},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12804] = {
	 -- 键
	key =  12804,
	 -- 地点名
	name =  "28-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {274,274},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12805] = {
	 -- 键
	key =  12805,
	 -- 地点名
	name =  "28-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {275,275},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12806] = {
	 -- 键
	key =  12806,
	 -- 地点名
	name =  "28-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {276,276},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12807] = {
	 -- 键
	key =  12807,
	 -- 地点名
	name =  "28-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {277,277},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12808] = {
	 -- 键
	key =  12808,
	 -- 地点名
	name =  "28-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {278,278},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12809] = {
	 -- 键
	key =  12809,
	 -- 地点名
	name =  "28-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {279,279},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12810] = {
	 -- 键
	key =  12810,
	 -- 地点名
	name =  "28-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  28,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {280,280},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4043,
	 -- 在线金币（分钟）
	onlineGold =  64688
};

gAdventurePlace[12901] = {
	 -- 键
	key =  12901,
	 -- 地点名
	name =  "29-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {281,281},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12902] = {
	 -- 键
	key =  12902,
	 -- 地点名
	name =  "29-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {282,282},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12903] = {
	 -- 键
	key =  12903,
	 -- 地点名
	name =  "29-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {283,283},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12904] = {
	 -- 键
	key =  12904,
	 -- 地点名
	name =  "29-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {284,284},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12905] = {
	 -- 键
	key =  12905,
	 -- 地点名
	name =  "29-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {285,285},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12906] = {
	 -- 键
	key =  12906,
	 -- 地点名
	name =  "29-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {286,286},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12907] = {
	 -- 键
	key =  12907,
	 -- 地点名
	name =  "29-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {287,287},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12908] = {
	 -- 键
	key =  12908,
	 -- 地点名
	name =  "29-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {288,288},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12909] = {
	 -- 键
	key =  12909,
	 -- 地点名
	name =  "29-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {289,289},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[12910] = {
	 -- 键
	key =  12910,
	 -- 地点名
	name =  "29-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  29,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {290,290},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  4852,
	 -- 在线金币（分钟）
	onlineGold =  77632
};

gAdventurePlace[13001] = {
	 -- 键
	key =  13001,
	 -- 地点名
	name =  "30-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {291,291},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13002] = {
	 -- 键
	key =  13002,
	 -- 地点名
	name =  "30-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {292,292},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13003] = {
	 -- 键
	key =  13003,
	 -- 地点名
	name =  "30-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {293,293},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13004] = {
	 -- 键
	key =  13004,
	 -- 地点名
	name =  "30-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {294,294},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13005] = {
	 -- 键
	key =  13005,
	 -- 地点名
	name =  "30-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {295,295},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13006] = {
	 -- 键
	key =  13006,
	 -- 地点名
	name =  "30-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {296,296},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13007] = {
	 -- 键
	key =  13007,
	 -- 地点名
	name =  "30-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {297,297},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13008] = {
	 -- 键
	key =  13008,
	 -- 地点名
	name =  "30-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {298,298},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13009] = {
	 -- 键
	key =  13009,
	 -- 地点名
	name =  "30-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {299,299},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13010] = {
	 -- 键
	key =  13010,
	 -- 地点名
	name =  "30-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  30,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {300,300},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  5823,
	 -- 在线金币（分钟）
	onlineGold =  93168
};

gAdventurePlace[13101] = {
	 -- 键
	key =  13101,
	 -- 地点名
	name =  "31-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {301,301},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13102] = {
	 -- 键
	key =  13102,
	 -- 地点名
	name =  "31-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {302,302},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13103] = {
	 -- 键
	key =  13103,
	 -- 地点名
	name =  "31-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {303,303},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13104] = {
	 -- 键
	key =  13104,
	 -- 地点名
	name =  "31-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {304,304},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13105] = {
	 -- 键
	key =  13105,
	 -- 地点名
	name =  "31-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {305,305},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13106] = {
	 -- 键
	key =  13106,
	 -- 地点名
	name =  "31-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {306,306},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13107] = {
	 -- 键
	key =  13107,
	 -- 地点名
	name =  "31-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {307,307},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13108] = {
	 -- 键
	key =  13108,
	 -- 地点名
	name =  "31-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {308,308},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13109] = {
	 -- 键
	key =  13109,
	 -- 地点名
	name =  "31-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {309,309},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13110] = {
	 -- 键
	key =  13110,
	 -- 地点名
	name =  "31-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  31,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {310,310},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  6987,
	 -- 在线金币（分钟）
	onlineGold =  111792
};

gAdventurePlace[13201] = {
	 -- 键
	key =  13201,
	 -- 地点名
	name =  "32-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {311,311},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13202] = {
	 -- 键
	key =  13202,
	 -- 地点名
	name =  "32-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {312,312},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13203] = {
	 -- 键
	key =  13203,
	 -- 地点名
	name =  "32-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {313,313},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13204] = {
	 -- 键
	key =  13204,
	 -- 地点名
	name =  "32-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {314,314},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13205] = {
	 -- 键
	key =  13205,
	 -- 地点名
	name =  "32-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {315,315},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13206] = {
	 -- 键
	key =  13206,
	 -- 地点名
	name =  "32-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {316,316},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13207] = {
	 -- 键
	key =  13207,
	 -- 地点名
	name =  "32-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {317,317},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13208] = {
	 -- 键
	key =  13208,
	 -- 地点名
	name =  "32-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {318,318},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13209] = {
	 -- 键
	key =  13209,
	 -- 地点名
	name =  "32-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {319,319},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13210] = {
	 -- 键
	key =  13210,
	 -- 地点名
	name =  "32-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  32,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {320,320},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  8384,
	 -- 在线金币（分钟）
	onlineGold =  134144
};

gAdventurePlace[13301] = {
	 -- 键
	key =  13301,
	 -- 地点名
	name =  "33-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {321,321},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13302] = {
	 -- 键
	key =  13302,
	 -- 地点名
	name =  "33-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {322,322},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13303] = {
	 -- 键
	key =  13303,
	 -- 地点名
	name =  "33-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {323,323},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13304] = {
	 -- 键
	key =  13304,
	 -- 地点名
	name =  "33-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {324,324},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13305] = {
	 -- 键
	key =  13305,
	 -- 地点名
	name =  "33-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {325,325},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13306] = {
	 -- 键
	key =  13306,
	 -- 地点名
	name =  "33-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {326,326},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13307] = {
	 -- 键
	key =  13307,
	 -- 地点名
	name =  "33-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {327,327},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13308] = {
	 -- 键
	key =  13308,
	 -- 地点名
	name =  "33-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {328,328},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13309] = {
	 -- 键
	key =  13309,
	 -- 地点名
	name =  "33-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {329,329},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13310] = {
	 -- 键
	key =  13310,
	 -- 地点名
	name =  "33-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  33,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {330,330},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  10061,
	 -- 在线金币（分钟）
	onlineGold =  160976
};

gAdventurePlace[13401] = {
	 -- 键
	key =  13401,
	 -- 地点名
	name =  "34-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {331,331},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13402] = {
	 -- 键
	key =  13402,
	 -- 地点名
	name =  "34-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {332,332},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13403] = {
	 -- 键
	key =  13403,
	 -- 地点名
	name =  "34-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {333,333},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13404] = {
	 -- 键
	key =  13404,
	 -- 地点名
	name =  "34-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {334,334},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13405] = {
	 -- 键
	key =  13405,
	 -- 地点名
	name =  "34-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {335,335},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13406] = {
	 -- 键
	key =  13406,
	 -- 地点名
	name =  "34-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {336,336},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13407] = {
	 -- 键
	key =  13407,
	 -- 地点名
	name =  "34-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {337,337},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13408] = {
	 -- 键
	key =  13408,
	 -- 地点名
	name =  "34-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {338,338},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13409] = {
	 -- 键
	key =  13409,
	 -- 地点名
	name =  "34-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {339,339},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13410] = {
	 -- 键
	key =  13410,
	 -- 地点名
	name =  "34-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  34,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {340,340},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  12074,
	 -- 在线金币（分钟）
	onlineGold =  193184
};

gAdventurePlace[13501] = {
	 -- 键
	key =  13501,
	 -- 地点名
	name =  "35-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {341,341},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13502] = {
	 -- 键
	key =  13502,
	 -- 地点名
	name =  "35-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {342,342},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13503] = {
	 -- 键
	key =  13503,
	 -- 地点名
	name =  "35-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {343,343},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13504] = {
	 -- 键
	key =  13504,
	 -- 地点名
	name =  "35-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {344,344},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13505] = {
	 -- 键
	key =  13505,
	 -- 地点名
	name =  "35-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {345,345},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13506] = {
	 -- 键
	key =  13506,
	 -- 地点名
	name =  "35-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {346,346},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13507] = {
	 -- 键
	key =  13507,
	 -- 地点名
	name =  "35-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {347,347},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13508] = {
	 -- 键
	key =  13508,
	 -- 地点名
	name =  "35-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {348,348},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13509] = {
	 -- 键
	key =  13509,
	 -- 地点名
	name =  "35-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {349,349},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13510] = {
	 -- 键
	key =  13510,
	 -- 地点名
	name =  "35-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  35,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {350,350},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  14488,
	 -- 在线金币（分钟）
	onlineGold =  231808
};

gAdventurePlace[13601] = {
	 -- 键
	key =  13601,
	 -- 地点名
	name =  "36-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {351,351},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13602] = {
	 -- 键
	key =  13602,
	 -- 地点名
	name =  "36-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {352,352},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13603] = {
	 -- 键
	key =  13603,
	 -- 地点名
	name =  "36-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {353,353},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13604] = {
	 -- 键
	key =  13604,
	 -- 地点名
	name =  "36-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {354,354},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13605] = {
	 -- 键
	key =  13605,
	 -- 地点名
	name =  "36-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {355,355},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13606] = {
	 -- 键
	key =  13606,
	 -- 地点名
	name =  "36-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {356,356},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13607] = {
	 -- 键
	key =  13607,
	 -- 地点名
	name =  "36-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {357,357},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13608] = {
	 -- 键
	key =  13608,
	 -- 地点名
	name =  "36-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {358,358},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13609] = {
	 -- 键
	key =  13609,
	 -- 地点名
	name =  "36-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {359,359},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13610] = {
	 -- 键
	key =  13610,
	 -- 地点名
	name =  "36-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  36,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {360,360},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  17386,
	 -- 在线金币（分钟）
	onlineGold =  278176
};

gAdventurePlace[13701] = {
	 -- 键
	key =  13701,
	 -- 地点名
	name =  "37-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {361,361},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13702] = {
	 -- 键
	key =  13702,
	 -- 地点名
	name =  "37-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {362,362},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13703] = {
	 -- 键
	key =  13703,
	 -- 地点名
	name =  "37-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {363,363},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13704] = {
	 -- 键
	key =  13704,
	 -- 地点名
	name =  "37-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {364,364},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13705] = {
	 -- 键
	key =  13705,
	 -- 地点名
	name =  "37-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {365,365},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13706] = {
	 -- 键
	key =  13706,
	 -- 地点名
	name =  "37-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {366,366},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13707] = {
	 -- 键
	key =  13707,
	 -- 地点名
	name =  "37-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {367,367},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13708] = {
	 -- 键
	key =  13708,
	 -- 地点名
	name =  "37-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {368,368},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13709] = {
	 -- 键
	key =  13709,
	 -- 地点名
	name =  "37-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {369,369},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13710] = {
	 -- 键
	key =  13710,
	 -- 地点名
	name =  "37-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  37,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {370,370},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  20863,
	 -- 在线金币（分钟）
	onlineGold =  333808
};

gAdventurePlace[13801] = {
	 -- 键
	key =  13801,
	 -- 地点名
	name =  "38-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {371,371},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13802] = {
	 -- 键
	key =  13802,
	 -- 地点名
	name =  "38-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {372,372},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13803] = {
	 -- 键
	key =  13803,
	 -- 地点名
	name =  "38-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {373,373},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13804] = {
	 -- 键
	key =  13804,
	 -- 地点名
	name =  "38-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {374,374},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13805] = {
	 -- 键
	key =  13805,
	 -- 地点名
	name =  "38-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {375,375},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13806] = {
	 -- 键
	key =  13806,
	 -- 地点名
	name =  "38-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {376,376},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13807] = {
	 -- 键
	key =  13807,
	 -- 地点名
	name =  "38-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {377,377},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13808] = {
	 -- 键
	key =  13808,
	 -- 地点名
	name =  "38-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {378,378},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13809] = {
	 -- 键
	key =  13809,
	 -- 地点名
	name =  "38-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {379,379},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13810] = {
	 -- 键
	key =  13810,
	 -- 地点名
	name =  "38-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  38,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "洞窟幽深不见天日，石壁上垂落着一些枯萎的藤蔓，幽灵般的哀嚎声从远处传来，危险的气息弥漫着整个山谷。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {380,380},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  25036,
	 -- 在线金币（分钟）
	onlineGold =  400576
};

gAdventurePlace[13901] = {
	 -- 键
	key =  13901,
	 -- 地点名
	name =  "39-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {381,381},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13902] = {
	 -- 键
	key =  13902,
	 -- 地点名
	name =  "39-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {382,382},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13903] = {
	 -- 键
	key =  13903,
	 -- 地点名
	name =  "39-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {383,383},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13904] = {
	 -- 键
	key =  13904,
	 -- 地点名
	name =  "39-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {384,384},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13905] = {
	 -- 键
	key =  13905,
	 -- 地点名
	name =  "39-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {385,385},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13906] = {
	 -- 键
	key =  13906,
	 -- 地点名
	name =  "39-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {386,386},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13907] = {
	 -- 键
	key =  13907,
	 -- 地点名
	name =  "39-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {387,387},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13908] = {
	 -- 键
	key =  13908,
	 -- 地点名
	name =  "39-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {388,388},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13909] = {
	 -- 键
	key =  13909,
	 -- 地点名
	name =  "39-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {389,389},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[13910] = {
	 -- 键
	key =  13910,
	 -- 地点名
	name =  "39-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  39,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "残破的墓园内，一个个墓碑散乱的分布着，上面的文字已经无法辨认，只有阵阵阴风吹过，彷佛是坟墓主人无尽的低语。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {390,390},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30043,
	 -- 在线金币（分钟）
	onlineGold =  480688
};

gAdventurePlace[14001] = {
	 -- 键
	key =  14001,
	 -- 地点名
	name =  "40-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {391,391},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30048,
	 -- 在线金币（分钟）
	onlineGold =  480768
};

gAdventurePlace[14002] = {
	 -- 键
	key =  14002,
	 -- 地点名
	name =  "40-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {392,392},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30053,
	 -- 在线金币（分钟）
	onlineGold =  480848
};

gAdventurePlace[14003] = {
	 -- 键
	key =  14003,
	 -- 地点名
	name =  "40-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {393,393},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30059,
	 -- 在线金币（分钟）
	onlineGold =  480944
};

gAdventurePlace[14004] = {
	 -- 键
	key =  14004,
	 -- 地点名
	name =  "40-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {394,394},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30064,
	 -- 在线金币（分钟）
	onlineGold =  481024
};

gAdventurePlace[14005] = {
	 -- 键
	key =  14005,
	 -- 地点名
	name =  "40-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {395,395},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30069,
	 -- 在线金币（分钟）
	onlineGold =  481104
};

gAdventurePlace[14006] = {
	 -- 键
	key =  14006,
	 -- 地点名
	name =  "40-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {396,396},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30074,
	 -- 在线金币（分钟）
	onlineGold =  481184
};

gAdventurePlace[14007] = {
	 -- 键
	key =  14007,
	 -- 地点名
	name =  "40-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {397,397},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30079,
	 -- 在线金币（分钟）
	onlineGold =  481264
};

gAdventurePlace[14008] = {
	 -- 键
	key =  14008,
	 -- 地点名
	name =  "40-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {398,398},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30085,
	 -- 在线金币（分钟）
	onlineGold =  481360
};

gAdventurePlace[14009] = {
	 -- 键
	key =  14009,
	 -- 地点名
	name =  "40-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {399,399},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30090,
	 -- 在线金币（分钟）
	onlineGold =  481440
};

gAdventurePlace[14010] = {
	 -- 键
	key =  14010,
	 -- 地点名
	name =  "40-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  40,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "银色的月光顺着塔顶流淌，给漆黑的塔身增加了些许光亮，然而塔内的阴暗角落里，有无数双贪婪而狡诈的眼睛在闪动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {400,400},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30095,
	 -- 在线金币（分钟）
	onlineGold =  481520
};

gAdventurePlace[14101] = {
	 -- 键
	key =  14101,
	 -- 地点名
	name =  "41-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {401,401},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30100,
	 -- 在线金币（分钟）
	onlineGold =  481600
};

gAdventurePlace[14102] = {
	 -- 键
	key =  14102,
	 -- 地点名
	name =  "41-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {402,402},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30105,
	 -- 在线金币（分钟）
	onlineGold =  481680
};

gAdventurePlace[14103] = {
	 -- 键
	key =  14103,
	 -- 地点名
	name =  "41-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {403,403},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30111,
	 -- 在线金币（分钟）
	onlineGold =  481776
};

gAdventurePlace[14104] = {
	 -- 键
	key =  14104,
	 -- 地点名
	name =  "41-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {404,404},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30116,
	 -- 在线金币（分钟）
	onlineGold =  481856
};

gAdventurePlace[14105] = {
	 -- 键
	key =  14105,
	 -- 地点名
	name =  "41-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {405,405},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30121,
	 -- 在线金币（分钟）
	onlineGold =  481936
};

gAdventurePlace[14106] = {
	 -- 键
	key =  14106,
	 -- 地点名
	name =  "41-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {406,406},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30126,
	 -- 在线金币（分钟）
	onlineGold =  482016
};

gAdventurePlace[14107] = {
	 -- 键
	key =  14107,
	 -- 地点名
	name =  "41-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {407,407},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30131,
	 -- 在线金币（分钟）
	onlineGold =  482096
};

gAdventurePlace[14108] = {
	 -- 键
	key =  14108,
	 -- 地点名
	name =  "41-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {408,408},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30137,
	 -- 在线金币（分钟）
	onlineGold =  482192
};

gAdventurePlace[14109] = {
	 -- 键
	key =  14109,
	 -- 地点名
	name =  "41-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {409,409},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30142,
	 -- 在线金币（分钟）
	onlineGold =  482272
};

gAdventurePlace[14110] = {
	 -- 键
	key =  14110,
	 -- 地点名
	name =  "41-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  41,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "魔王的前哨，剑齿虎迅捷的身躯掩藏在层层冰雪下，巨大的牙齿随时可以撕碎猎物脆弱的喉咙。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {410,410},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30147,
	 -- 在线金币（分钟）
	onlineGold =  482352
};

gAdventurePlace[14201] = {
	 -- 键
	key =  14201,
	 -- 地点名
	name =  "42-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {411,411},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30152,
	 -- 在线金币（分钟）
	onlineGold =  482432
};

gAdventurePlace[14202] = {
	 -- 键
	key =  14202,
	 -- 地点名
	name =  "42-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {412,412},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30158,
	 -- 在线金币（分钟）
	onlineGold =  482528
};

gAdventurePlace[14203] = {
	 -- 键
	key =  14203,
	 -- 地点名
	name =  "42-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {413,413},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30163,
	 -- 在线金币（分钟）
	onlineGold =  482608
};

gAdventurePlace[14204] = {
	 -- 键
	key =  14204,
	 -- 地点名
	name =  "42-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {414,414},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30168,
	 -- 在线金币（分钟）
	onlineGold =  482688
};

gAdventurePlace[14205] = {
	 -- 键
	key =  14205,
	 -- 地点名
	name =  "42-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {415,415},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30173,
	 -- 在线金币（分钟）
	onlineGold =  482768
};

gAdventurePlace[14206] = {
	 -- 键
	key =  14206,
	 -- 地点名
	name =  "42-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {416,416},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30178,
	 -- 在线金币（分钟）
	onlineGold =  482848
};

gAdventurePlace[14207] = {
	 -- 键
	key =  14207,
	 -- 地点名
	name =  "42-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {417,417},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30184,
	 -- 在线金币（分钟）
	onlineGold =  482944
};

gAdventurePlace[14208] = {
	 -- 键
	key =  14208,
	 -- 地点名
	name =  "42-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {418,418},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30189,
	 -- 在线金币（分钟）
	onlineGold =  483024
};

gAdventurePlace[14209] = {
	 -- 键
	key =  14209,
	 -- 地点名
	name =  "42-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {419,419},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30194,
	 -- 在线金币（分钟）
	onlineGold =  483104
};

gAdventurePlace[14210] = {
	 -- 键
	key =  14210,
	 -- 地点名
	name =  "42-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  42,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "冷冽的风从森林深处吹来，周围已经是一片冰雪的世界，除了生于冰雪的雪怪之外，再也见不到其他生物了。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {420,420},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30199,
	 -- 在线金币（分钟）
	onlineGold =  483184
};

gAdventurePlace[14301] = {
	 -- 键
	key =  14301,
	 -- 地点名
	name =  "43-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {421,421},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30204,
	 -- 在线金币（分钟）
	onlineGold =  483264
};

gAdventurePlace[14302] = {
	 -- 键
	key =  14302,
	 -- 地点名
	name =  "43-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {422,422},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30210,
	 -- 在线金币（分钟）
	onlineGold =  483360
};

gAdventurePlace[14303] = {
	 -- 键
	key =  14303,
	 -- 地点名
	name =  "43-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {423,423},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30215,
	 -- 在线金币（分钟）
	onlineGold =  483440
};

gAdventurePlace[14304] = {
	 -- 键
	key =  14304,
	 -- 地点名
	name =  "43-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {424,424},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30220,
	 -- 在线金币（分钟）
	onlineGold =  483520
};

gAdventurePlace[14305] = {
	 -- 键
	key =  14305,
	 -- 地点名
	name =  "43-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {425,425},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30225,
	 -- 在线金币（分钟）
	onlineGold =  483600
};

gAdventurePlace[14306] = {
	 -- 键
	key =  14306,
	 -- 地点名
	name =  "43-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {426,426},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30230,
	 -- 在线金币（分钟）
	onlineGold =  483680
};

gAdventurePlace[14307] = {
	 -- 键
	key =  14307,
	 -- 地点名
	name =  "43-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {427,427},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30236,
	 -- 在线金币（分钟）
	onlineGold =  483776
};

gAdventurePlace[14308] = {
	 -- 键
	key =  14308,
	 -- 地点名
	name =  "43-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {428,428},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30241,
	 -- 在线金币（分钟）
	onlineGold =  483856
};

gAdventurePlace[14309] = {
	 -- 键
	key =  14309,
	 -- 地点名
	name =  "43-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {429,429},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30246,
	 -- 在线金币（分钟）
	onlineGold =  483936
};

gAdventurePlace[14310] = {
	 -- 键
	key =  14310,
	 -- 地点名
	name =  "43-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  43,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "冰雪覆盖的湖面上，散布着一些破碎的冰块，一群野蛮而好战的鱼人聚集在这里，守护着通往王座的必经之路。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {430,430},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30251,
	 -- 在线金币（分钟）
	onlineGold =  484016
};

gAdventurePlace[14401] = {
	 -- 键
	key =  14401,
	 -- 地点名
	name =  "44-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {431,431},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30256,
	 -- 在线金币（分钟）
	onlineGold =  484096
};

gAdventurePlace[14402] = {
	 -- 键
	key =  14402,
	 -- 地点名
	name =  "44-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {432,432},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30262,
	 -- 在线金币（分钟）
	onlineGold =  484192
};

gAdventurePlace[14403] = {
	 -- 键
	key =  14403,
	 -- 地点名
	name =  "44-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {433,433},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30267,
	 -- 在线金币（分钟）
	onlineGold =  484272
};

gAdventurePlace[14404] = {
	 -- 键
	key =  14404,
	 -- 地点名
	name =  "44-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {434,434},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30272,
	 -- 在线金币（分钟）
	onlineGold =  484352
};

gAdventurePlace[14405] = {
	 -- 键
	key =  14405,
	 -- 地点名
	name =  "44-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {435,435},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30277,
	 -- 在线金币（分钟）
	onlineGold =  484432
};

gAdventurePlace[14406] = {
	 -- 键
	key =  14406,
	 -- 地点名
	name =  "44-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {436,436},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30283,
	 -- 在线金币（分钟）
	onlineGold =  484528
};

gAdventurePlace[14407] = {
	 -- 键
	key =  14407,
	 -- 地点名
	name =  "44-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {437,437},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30288,
	 -- 在线金币（分钟）
	onlineGold =  484608
};

gAdventurePlace[14408] = {
	 -- 键
	key =  14408,
	 -- 地点名
	name =  "44-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {438,438},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30293,
	 -- 在线金币（分钟）
	onlineGold =  484688
};

gAdventurePlace[14409] = {
	 -- 键
	key =  14409,
	 -- 地点名
	name =  "44-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {439,439},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30298,
	 -- 在线金币（分钟）
	onlineGold =  484768
};

gAdventurePlace[14410] = {
	 -- 键
	key =  14410,
	 -- 地点名
	name =  "44-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  44,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "冰龙盘踞着这片领地，冰雪覆盖着巨大的身躯，凛冽的嘶吼响彻天空，任何擅闯者都会被无情撕裂。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {440,440},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30303,
	 -- 在线金币（分钟）
	onlineGold =  484848
};

gAdventurePlace[14501] = {
	 -- 键
	key =  14501,
	 -- 地点名
	name =  "45-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {441,441},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30309,
	 -- 在线金币（分钟）
	onlineGold =  484944
};

gAdventurePlace[14502] = {
	 -- 键
	key =  14502,
	 -- 地点名
	name =  "45-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {442,442},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30314,
	 -- 在线金币（分钟）
	onlineGold =  485024
};

gAdventurePlace[14503] = {
	 -- 键
	key =  14503,
	 -- 地点名
	name =  "45-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {443,443},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30319,
	 -- 在线金币（分钟）
	onlineGold =  485104
};

gAdventurePlace[14504] = {
	 -- 键
	key =  14504,
	 -- 地点名
	name =  "45-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {444,444},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30324,
	 -- 在线金币（分钟）
	onlineGold =  485184
};

gAdventurePlace[14505] = {
	 -- 键
	key =  14505,
	 -- 地点名
	name =  "45-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {445,445},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30329,
	 -- 在线金币（分钟）
	onlineGold =  485264
};

gAdventurePlace[14506] = {
	 -- 键
	key =  14506,
	 -- 地点名
	name =  "45-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {446,446},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30335,
	 -- 在线金币（分钟）
	onlineGold =  485360
};

gAdventurePlace[14507] = {
	 -- 键
	key =  14507,
	 -- 地点名
	name =  "45-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {447,447},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30340,
	 -- 在线金币（分钟）
	onlineGold =  485440
};

gAdventurePlace[14508] = {
	 -- 键
	key =  14508,
	 -- 地点名
	name =  "45-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {448,448},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30345,
	 -- 在线金币（分钟）
	onlineGold =  485520
};

gAdventurePlace[14509] = {
	 -- 键
	key =  14509,
	 -- 地点名
	name =  "45-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {449,449},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30350,
	 -- 在线金币（分钟）
	onlineGold =  485600
};

gAdventurePlace[14510] = {
	 -- 键
	key =  14510,
	 -- 地点名
	name =  "45-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  45,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑夜里，热风夹杂着哀嚎吹过平原，夜空中一轮圆月映照着灼热的大地，无数的士兵鬼魂在此游荡着，早已忘记了曾经的荣耀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {450,450},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  30355,
	 -- 在线金币（分钟）
	onlineGold =  485680
};

gAdventurePlace[14601] = {
	 -- 键
	key =  14601,
	 -- 地点名
	name =  "46-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {451,451},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14602] = {
	 -- 键
	key =  14602,
	 -- 地点名
	name =  "46-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {452,452},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14603] = {
	 -- 键
	key =  14603,
	 -- 地点名
	name =  "46-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {453,453},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14604] = {
	 -- 键
	key =  14604,
	 -- 地点名
	name =  "46-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {454,454},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14605] = {
	 -- 键
	key =  14605,
	 -- 地点名
	name =  "46-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {455,455},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14606] = {
	 -- 键
	key =  14606,
	 -- 地点名
	name =  "46-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {456,456},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14607] = {
	 -- 键
	key =  14607,
	 -- 地点名
	name =  "46-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {457,457},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14608] = {
	 -- 键
	key =  14608,
	 -- 地点名
	name =  "46-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {458,458},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14609] = {
	 -- 键
	key =  14609,
	 -- 地点名
	name =  "46-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {459,459},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14610] = {
	 -- 键
	key =  14610,
	 -- 地点名
	name =  "46-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  46,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "狭窄幽长的通道看不到尽头，热气和火舌笼罩了整个山谷，即使是经验丰富的猎人，也会在这里寸步难行。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {460,460},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36052,
	 -- 在线金币（分钟）
	onlineGold =  576832
};

gAdventurePlace[14701] = {
	 -- 键
	key =  14701,
	 -- 地点名
	name =  "47-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {461,461},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36057,
	 -- 在线金币（分钟）
	onlineGold =  576912
};

gAdventurePlace[14702] = {
	 -- 键
	key =  14702,
	 -- 地点名
	name =  "47-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {462,462},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36062,
	 -- 在线金币（分钟）
	onlineGold =  576992
};

gAdventurePlace[14703] = {
	 -- 键
	key =  14703,
	 -- 地点名
	name =  "47-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {463,463},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36067,
	 -- 在线金币（分钟）
	onlineGold =  577072
};

gAdventurePlace[14704] = {
	 -- 键
	key =  14704,
	 -- 地点名
	name =  "47-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {464,464},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36072,
	 -- 在线金币（分钟）
	onlineGold =  577152
};

gAdventurePlace[14705] = {
	 -- 键
	key =  14705,
	 -- 地点名
	name =  "47-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {465,465},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36078,
	 -- 在线金币（分钟）
	onlineGold =  577248
};

gAdventurePlace[14706] = {
	 -- 键
	key =  14706,
	 -- 地点名
	name =  "47-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {466,466},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36083,
	 -- 在线金币（分钟）
	onlineGold =  577328
};

gAdventurePlace[14707] = {
	 -- 键
	key =  14707,
	 -- 地点名
	name =  "47-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {467,467},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36088,
	 -- 在线金币（分钟）
	onlineGold =  577408
};

gAdventurePlace[14708] = {
	 -- 键
	key =  14708,
	 -- 地点名
	name =  "47-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {468,468},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36093,
	 -- 在线金币（分钟）
	onlineGold =  577488
};

gAdventurePlace[14709] = {
	 -- 键
	key =  14709,
	 -- 地点名
	name =  "47-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {469,469},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36098,
	 -- 在线金币（分钟）
	onlineGold =  577568
};

gAdventurePlace[14710] = {
	 -- 键
	key =  14710,
	 -- 地点名
	name =  "47-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  47,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "翻腾的岩浆宛如火海看不到边际，天空上巨龙在盘旋，喷射的火焰可以熔化一切，已经到了通往王座的最后一道屏障。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {470,470},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36104,
	 -- 在线金币（分钟）
	onlineGold =  577664
};

gAdventurePlace[14801] = {
	 -- 键
	key =  14801,
	 -- 地点名
	name =  "48-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {471,471},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36109,
	 -- 在线金币（分钟）
	onlineGold =  577744
};

gAdventurePlace[14802] = {
	 -- 键
	key =  14802,
	 -- 地点名
	name =  "48-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {472,472},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36114,
	 -- 在线金币（分钟）
	onlineGold =  577824
};

gAdventurePlace[14803] = {
	 -- 键
	key =  14803,
	 -- 地点名
	name =  "48-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {473,473},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36119,
	 -- 在线金币（分钟）
	onlineGold =  577904
};

gAdventurePlace[14804] = {
	 -- 键
	key =  14804,
	 -- 地点名
	name =  "48-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {474,474},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36124,
	 -- 在线金币（分钟）
	onlineGold =  577984
};

gAdventurePlace[14805] = {
	 -- 键
	key =  14805,
	 -- 地点名
	name =  "48-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {475,475},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36130,
	 -- 在线金币（分钟）
	onlineGold =  578080
};

gAdventurePlace[14806] = {
	 -- 键
	key =  14806,
	 -- 地点名
	name =  "48-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {476,476},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36135,
	 -- 在线金币（分钟）
	onlineGold =  578160
};

gAdventurePlace[14807] = {
	 -- 键
	key =  14807,
	 -- 地点名
	name =  "48-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {477,477},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36140,
	 -- 在线金币（分钟）
	onlineGold =  578240
};

gAdventurePlace[14808] = {
	 -- 键
	key =  14808,
	 -- 地点名
	name =  "48-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {478,478},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36145,
	 -- 在线金币（分钟）
	onlineGold =  578320
};

gAdventurePlace[14809] = {
	 -- 键
	key =  14809,
	 -- 地点名
	name =  "48-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {479,479},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36150,
	 -- 在线金币（分钟）
	onlineGold =  578400
};

gAdventurePlace[14810] = {
	 -- 键
	key =  14810,
	 -- 地点名
	name =  "48-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  48,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这里是一片静谧的湖泊，在阳光的照射下闪烁着点点光亮，湖岸上一些鱼人战士不停的巡视着，试图在警告任何不善的来者。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {480,480},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36156,
	 -- 在线金币（分钟）
	onlineGold =  578496
};

gAdventurePlace[14901] = {
	 -- 键
	key =  14901,
	 -- 地点名
	name =  "49-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {481,481},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36161,
	 -- 在线金币（分钟）
	onlineGold =  578576
};

gAdventurePlace[14902] = {
	 -- 键
	key =  14902,
	 -- 地点名
	name =  "49-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {482,482},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36166,
	 -- 在线金币（分钟）
	onlineGold =  578656
};

gAdventurePlace[14903] = {
	 -- 键
	key =  14903,
	 -- 地点名
	name =  "49-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {483,483},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36171,
	 -- 在线金币（分钟）
	onlineGold =  578736
};

gAdventurePlace[14904] = {
	 -- 键
	key =  14904,
	 -- 地点名
	name =  "49-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {484,484},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36177,
	 -- 在线金币（分钟）
	onlineGold =  578832
};

gAdventurePlace[14905] = {
	 -- 键
	key =  14905,
	 -- 地点名
	name =  "49-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {485,485},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36182,
	 -- 在线金币（分钟）
	onlineGold =  578912
};

gAdventurePlace[14906] = {
	 -- 键
	key =  14906,
	 -- 地点名
	name =  "49-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {486,486},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36187,
	 -- 在线金币（分钟）
	onlineGold =  578992
};

gAdventurePlace[14907] = {
	 -- 键
	key =  14907,
	 -- 地点名
	name =  "49-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {487,487},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36192,
	 -- 在线金币（分钟）
	onlineGold =  579072
};

gAdventurePlace[14908] = {
	 -- 键
	key =  14908,
	 -- 地点名
	name =  "49-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {488,488},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36197,
	 -- 在线金币（分钟）
	onlineGold =  579152
};

gAdventurePlace[14909] = {
	 -- 键
	key =  14909,
	 -- 地点名
	name =  "49-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {489,489},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36203,
	 -- 在线金币（分钟）
	onlineGold =  579248
};

gAdventurePlace[14910] = {
	 -- 键
	key =  14910,
	 -- 地点名
	name =  "49-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  49,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "蛛网包裹着猎物，垂落在巢穴上方，森林深处的黑暗中一双双绿色的眼睛此起彼伏地闪动，狩猎者已经准备好迎接新的猎物。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {490,490},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36208,
	 -- 在线金币（分钟）
	onlineGold =  579328
};

gAdventurePlace[15001] = {
	 -- 键
	key =  15001,
	 -- 地点名
	name =  "50-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {491,491},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36213,
	 -- 在线金币（分钟）
	onlineGold =  579408
};

gAdventurePlace[15002] = {
	 -- 键
	key =  15002,
	 -- 地点名
	name =  "50-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {492,492},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36218,
	 -- 在线金币（分钟）
	onlineGold =  579488
};

gAdventurePlace[15003] = {
	 -- 键
	key =  15003,
	 -- 地点名
	name =  "50-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {493,493},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36223,
	 -- 在线金币（分钟）
	onlineGold =  579568
};

gAdventurePlace[15004] = {
	 -- 键
	key =  15004,
	 -- 地点名
	name =  "50-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {494,494},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36229,
	 -- 在线金币（分钟）
	onlineGold =  579664
};

gAdventurePlace[15005] = {
	 -- 键
	key =  15005,
	 -- 地点名
	name =  "50-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {495,495},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36234,
	 -- 在线金币（分钟）
	onlineGold =  579744
};

gAdventurePlace[15006] = {
	 -- 键
	key =  15006,
	 -- 地点名
	name =  "50-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {496,496},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36239,
	 -- 在线金币（分钟）
	onlineGold =  579824
};

gAdventurePlace[15007] = {
	 -- 键
	key =  15007,
	 -- 地点名
	name =  "50-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {497,497},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36244,
	 -- 在线金币（分钟）
	onlineGold =  579904
};

gAdventurePlace[15008] = {
	 -- 键
	key =  15008,
	 -- 地点名
	name =  "50-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {498,498},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36249,
	 -- 在线金币（分钟）
	onlineGold =  579984
};

gAdventurePlace[15009] = {
	 -- 键
	key =  15009,
	 -- 地点名
	name =  "50-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {499,499},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36255,
	 -- 在线金币（分钟）
	onlineGold =  580080
};

gAdventurePlace[15010] = {
	 -- 键
	key =  15010,
	 -- 地点名
	name =  "50-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  50,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一群神秘的石像簇拥着神坛，似乎是大型祭祀仪式的场地，至于这里隐藏着什么秘密，也随着石像埋藏于地底。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {500,500},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36260,
	 -- 在线金币（分钟）
	onlineGold =  580160
};

gAdventurePlace[15101] = {
	 -- 键
	key =  15101,
	 -- 地点名
	name =  "51-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {501,501},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36265,
	 -- 在线金币（分钟）
	onlineGold =  580240
};

gAdventurePlace[15102] = {
	 -- 键
	key =  15102,
	 -- 地点名
	name =  "51-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {502,502},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36270,
	 -- 在线金币（分钟）
	onlineGold =  580320
};

gAdventurePlace[15103] = {
	 -- 键
	key =  15103,
	 -- 地点名
	name =  "51-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {503,503},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36275,
	 -- 在线金币（分钟）
	onlineGold =  580400
};

gAdventurePlace[15104] = {
	 -- 键
	key =  15104,
	 -- 地点名
	name =  "51-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {504,504},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36281,
	 -- 在线金币（分钟）
	onlineGold =  580496
};

gAdventurePlace[15105] = {
	 -- 键
	key =  15105,
	 -- 地点名
	name =  "51-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {505,505},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36286,
	 -- 在线金币（分钟）
	onlineGold =  580576
};

gAdventurePlace[15106] = {
	 -- 键
	key =  15106,
	 -- 地点名
	name =  "51-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {506,506},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36291,
	 -- 在线金币（分钟）
	onlineGold =  580656
};

gAdventurePlace[15107] = {
	 -- 键
	key =  15107,
	 -- 地点名
	name =  "51-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {507,507},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36296,
	 -- 在线金币（分钟）
	onlineGold =  580736
};

gAdventurePlace[15108] = {
	 -- 键
	key =  15108,
	 -- 地点名
	name =  "51-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {508,508},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36302,
	 -- 在线金币（分钟）
	onlineGold =  580832
};

gAdventurePlace[15109] = {
	 -- 键
	key =  15109,
	 -- 地点名
	name =  "51-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {509,509},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36307,
	 -- 在线金币（分钟）
	onlineGold =  580912
};

gAdventurePlace[15110] = {
	 -- 键
	key =  15110,
	 -- 地点名
	name =  "51-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  51,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "望不到边界的密林之中，一条曲折的小径延伸向密林深处，阵阵狼嚎声从远处传来，危险的猎手似乎就在不远处。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {510,510},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36312,
	 -- 在线金币（分钟）
	onlineGold =  580992
};

gAdventurePlace[15201] = {
	 -- 键
	key =  15201,
	 -- 地点名
	name =  "52-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {511,511},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36317,
	 -- 在线金币（分钟）
	onlineGold =  581072
};

gAdventurePlace[15202] = {
	 -- 键
	key =  15202,
	 -- 地点名
	name =  "52-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {512,512},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36322,
	 -- 在线金币（分钟）
	onlineGold =  581152
};

gAdventurePlace[15203] = {
	 -- 键
	key =  15203,
	 -- 地点名
	name =  "52-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {513,513},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36328,
	 -- 在线金币（分钟）
	onlineGold =  581248
};

gAdventurePlace[15204] = {
	 -- 键
	key =  15204,
	 -- 地点名
	name =  "52-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {514,514},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36333,
	 -- 在线金币（分钟）
	onlineGold =  581328
};

gAdventurePlace[15205] = {
	 -- 键
	key =  15205,
	 -- 地点名
	name =  "52-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {515,515},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36338,
	 -- 在线金币（分钟）
	onlineGold =  581408
};

gAdventurePlace[15206] = {
	 -- 键
	key =  15206,
	 -- 地点名
	name =  "52-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {516,516},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36343,
	 -- 在线金币（分钟）
	onlineGold =  581488
};

gAdventurePlace[15207] = {
	 -- 键
	key =  15207,
	 -- 地点名
	name =  "52-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {517,517},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36348,
	 -- 在线金币（分钟）
	onlineGold =  581568
};

gAdventurePlace[15208] = {
	 -- 键
	key =  15208,
	 -- 地点名
	name =  "52-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {518,518},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36354,
	 -- 在线金币（分钟）
	onlineGold =  581664
};

gAdventurePlace[15209] = {
	 -- 键
	key =  15209,
	 -- 地点名
	name =  "52-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {519,519},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36359,
	 -- 在线金币（分钟）
	onlineGold =  581744
};

gAdventurePlace[15210] = {
	 -- 键
	key =  15210,
	 -- 地点名
	name =  "52-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  52,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "鹰身人聚居在峡谷中，她们精通魔法却又十分狡诈，而且极其重视自己的领土范围，任何进入的生物都会被她们抹杀。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {520,520},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36364,
	 -- 在线金币（分钟）
	onlineGold =  581824
};

gAdventurePlace[15301] = {
	 -- 键
	key =  15301,
	 -- 地点名
	name =  "53-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {521,521},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36369,
	 -- 在线金币（分钟）
	onlineGold =  581904
};

gAdventurePlace[15302] = {
	 -- 键
	key =  15302,
	 -- 地点名
	name =  "53-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {522,522},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36374,
	 -- 在线金币（分钟）
	onlineGold =  581984
};

gAdventurePlace[15303] = {
	 -- 键
	key =  15303,
	 -- 地点名
	name =  "53-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {523,523},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36380,
	 -- 在线金币（分钟）
	onlineGold =  582080
};

gAdventurePlace[15304] = {
	 -- 键
	key =  15304,
	 -- 地点名
	name =  "53-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {524,524},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36385,
	 -- 在线金币（分钟）
	onlineGold =  582160
};

gAdventurePlace[15305] = {
	 -- 键
	key =  15305,
	 -- 地点名
	name =  "53-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {525,525},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36390,
	 -- 在线金币（分钟）
	onlineGold =  582240
};

gAdventurePlace[15306] = {
	 -- 键
	key =  15306,
	 -- 地点名
	name =  "53-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {526,526},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36395,
	 -- 在线金币（分钟）
	onlineGold =  582320
};

gAdventurePlace[15307] = {
	 -- 键
	key =  15307,
	 -- 地点名
	name =  "53-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {527,527},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36400,
	 -- 在线金币（分钟）
	onlineGold =  582400
};

gAdventurePlace[15308] = {
	 -- 键
	key =  15308,
	 -- 地点名
	name =  "53-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {528,528},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36406,
	 -- 在线金币（分钟）
	onlineGold =  582496
};

gAdventurePlace[15309] = {
	 -- 键
	key =  15309,
	 -- 地点名
	name =  "53-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {529,529},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36411,
	 -- 在线金币（分钟）
	onlineGold =  582576
};

gAdventurePlace[15310] = {
	 -- 键
	key =  15310,
	 -- 地点名
	name =  "53-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  53,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这里曾是远古时期人类的家园，后来被黄沙吞没，现在已经荒无人迹，只能偶尔看到一些出来觅食的野猪。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {530,530},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36416,
	 -- 在线金币（分钟）
	onlineGold =  582656
};

gAdventurePlace[15401] = {
	 -- 键
	key =  15401,
	 -- 地点名
	name =  "54-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {531,531},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36421,
	 -- 在线金币（分钟）
	onlineGold =  582736
};

gAdventurePlace[15402] = {
	 -- 键
	key =  15402,
	 -- 地点名
	name =  "54-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {532,532},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36427,
	 -- 在线金币（分钟）
	onlineGold =  582832
};

gAdventurePlace[15403] = {
	 -- 键
	key =  15403,
	 -- 地点名
	name =  "54-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {533,533},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36432,
	 -- 在线金币（分钟）
	onlineGold =  582912
};

gAdventurePlace[15404] = {
	 -- 键
	key =  15404,
	 -- 地点名
	name =  "54-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {534,534},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36437,
	 -- 在线金币（分钟）
	onlineGold =  582992
};

gAdventurePlace[15405] = {
	 -- 键
	key =  15405,
	 -- 地点名
	name =  "54-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {535,535},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36442,
	 -- 在线金币（分钟）
	onlineGold =  583072
};

gAdventurePlace[15406] = {
	 -- 键
	key =  15406,
	 -- 地点名
	name =  "54-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {536,536},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36447,
	 -- 在线金币（分钟）
	onlineGold =  583152
};

gAdventurePlace[15407] = {
	 -- 键
	key =  15407,
	 -- 地点名
	name =  "54-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {537,537},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36453,
	 -- 在线金币（分钟）
	onlineGold =  583248
};

gAdventurePlace[15408] = {
	 -- 键
	key =  15408,
	 -- 地点名
	name =  "54-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {538,538},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36458,
	 -- 在线金币（分钟）
	onlineGold =  583328
};

gAdventurePlace[15409] = {
	 -- 键
	key =  15409,
	 -- 地点名
	name =  "54-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {539,539},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36463,
	 -- 在线金币（分钟）
	onlineGold =  583408
};

gAdventurePlace[15410] = {
	 -- 键
	key =  15410,
	 -- 地点名
	name =  "54-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  54,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "成片的森林被烧毁，烧焦的土地上冒着滚烫的浓烟，就连山体也被熔化成熔岩，没人知道这里发生过什么灾难。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {540,540},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36468,
	 -- 在线金币（分钟）
	onlineGold =  583488
};

gAdventurePlace[15501] = {
	 -- 键
	key =  15501,
	 -- 地点名
	name =  "55-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {541,541},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36473,
	 -- 在线金币（分钟）
	onlineGold =  583568
};

gAdventurePlace[15502] = {
	 -- 键
	key =  15502,
	 -- 地点名
	name =  "55-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {542,542},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36479,
	 -- 在线金币（分钟）
	onlineGold =  583664
};

gAdventurePlace[15503] = {
	 -- 键
	key =  15503,
	 -- 地点名
	name =  "55-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {543,543},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36484,
	 -- 在线金币（分钟）
	onlineGold =  583744
};

gAdventurePlace[15504] = {
	 -- 键
	key =  15504,
	 -- 地点名
	name =  "55-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {544,544},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36489,
	 -- 在线金币（分钟）
	onlineGold =  583824
};

gAdventurePlace[15505] = {
	 -- 键
	key =  15505,
	 -- 地点名
	name =  "55-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {545,545},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36494,
	 -- 在线金币（分钟）
	onlineGold =  583904
};

gAdventurePlace[15506] = {
	 -- 键
	key =  15506,
	 -- 地点名
	name =  "55-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {546,546},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36499,
	 -- 在线金币（分钟）
	onlineGold =  583984
};

gAdventurePlace[15507] = {
	 -- 键
	key =  15507,
	 -- 地点名
	name =  "55-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {547,547},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36505,
	 -- 在线金币（分钟）
	onlineGold =  584080
};

gAdventurePlace[15508] = {
	 -- 键
	key =  15508,
	 -- 地点名
	name =  "55-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {548,548},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36510,
	 -- 在线金币（分钟）
	onlineGold =  584160
};

gAdventurePlace[15509] = {
	 -- 键
	key =  15509,
	 -- 地点名
	name =  "55-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {549,549},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36515,
	 -- 在线金币（分钟）
	onlineGold =  584240
};

gAdventurePlace[15510] = {
	 -- 键
	key =  15510,
	 -- 地点名
	name =  "55-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  55,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "风带来了危险的气息，远处的骸骨和咆哮声，预示着这里有熊出没。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {550,550},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  36520,
	 -- 在线金币（分钟）
	onlineGold =  584320
};

gAdventurePlace[15601] = {
	 -- 键
	key =  15601,
	 -- 地点名
	name =  "56-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {551,551},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15602] = {
	 -- 键
	key =  15602,
	 -- 地点名
	name =  "56-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {552,552},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15603] = {
	 -- 键
	key =  15603,
	 -- 地点名
	name =  "56-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {553,553},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15604] = {
	 -- 键
	key =  15604,
	 -- 地点名
	name =  "56-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {554,554},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15605] = {
	 -- 键
	key =  15605,
	 -- 地点名
	name =  "56-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {555,555},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15606] = {
	 -- 键
	key =  15606,
	 -- 地点名
	name =  "56-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {556,556},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15607] = {
	 -- 键
	key =  15607,
	 -- 地点名
	name =  "56-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {557,557},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15608] = {
	 -- 键
	key =  15608,
	 -- 地点名
	name =  "56-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {558,558},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15609] = {
	 -- 键
	key =  15609,
	 -- 地点名
	name =  "56-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {559,559},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15610] = {
	 -- 键
	key =  15610,
	 -- 地点名
	name =  "56-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  56,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "黑色的河水深不见底，涌动的暗流散发出令人作呕的气息，似乎是由于某种毒物的活动，引起这里生态环境的剧变。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {560,560},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43262,
	 -- 在线金币（分钟）
	onlineGold =  692192
};

gAdventurePlace[15701] = {
	 -- 键
	key =  15701,
	 -- 地点名
	name =  "57-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {561,561},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43267,
	 -- 在线金币（分钟）
	onlineGold =  692272
};

gAdventurePlace[15702] = {
	 -- 键
	key =  15702,
	 -- 地点名
	name =  "57-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {562,562},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43272,
	 -- 在线金币（分钟）
	onlineGold =  692352
};

gAdventurePlace[15703] = {
	 -- 键
	key =  15703,
	 -- 地点名
	name =  "57-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {563,563},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43277,
	 -- 在线金币（分钟）
	onlineGold =  692432
};

gAdventurePlace[15704] = {
	 -- 键
	key =  15704,
	 -- 地点名
	name =  "57-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {564,564},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43283,
	 -- 在线金币（分钟）
	onlineGold =  692528
};

gAdventurePlace[15705] = {
	 -- 键
	key =  15705,
	 -- 地点名
	name =  "57-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {565,565},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43288,
	 -- 在线金币（分钟）
	onlineGold =  692608
};

gAdventurePlace[15706] = {
	 -- 键
	key =  15706,
	 -- 地点名
	name =  "57-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {566,566},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43293,
	 -- 在线金币（分钟）
	onlineGold =  692688
};

gAdventurePlace[15707] = {
	 -- 键
	key =  15707,
	 -- 地点名
	name =  "57-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {567,567},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43298,
	 -- 在线金币（分钟）
	onlineGold =  692768
};

gAdventurePlace[15708] = {
	 -- 键
	key =  15708,
	 -- 地点名
	name =  "57-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {568,568},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43303,
	 -- 在线金币（分钟）
	onlineGold =  692848
};

gAdventurePlace[15709] = {
	 -- 键
	key =  15709,
	 -- 地点名
	name =  "57-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {569,569},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43309,
	 -- 在线金币（分钟）
	onlineGold =  692944
};

gAdventurePlace[15710] = {
	 -- 键
	key =  15710,
	 -- 地点名
	name =  "57-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  57,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "这片矿场曾经非常繁忙，但是自从一场瘟疫后便再也无人前来，如今只有一些不死生物盘踞在这里，漫无目的的游荡着。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {570,570},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43314,
	 -- 在线金币（分钟）
	onlineGold =  693024
};

gAdventurePlace[15801] = {
	 -- 键
	key =  15801,
	 -- 地点名
	name =  "58-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {571,571},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43319,
	 -- 在线金币（分钟）
	onlineGold =  693104
};

gAdventurePlace[15802] = {
	 -- 键
	key =  15802,
	 -- 地点名
	name =  "58-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {572,572},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43324,
	 -- 在线金币（分钟）
	onlineGold =  693184
};

gAdventurePlace[15803] = {
	 -- 键
	key =  15803,
	 -- 地点名
	name =  "58-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {573,573},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43330,
	 -- 在线金币（分钟）
	onlineGold =  693280
};

gAdventurePlace[15804] = {
	 -- 键
	key =  15804,
	 -- 地点名
	name =  "58-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {574,574},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43335,
	 -- 在线金币（分钟）
	onlineGold =  693360
};

gAdventurePlace[15805] = {
	 -- 键
	key =  15805,
	 -- 地点名
	name =  "58-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {575,575},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43340,
	 -- 在线金币（分钟）
	onlineGold =  693440
};

gAdventurePlace[15806] = {
	 -- 键
	key =  15806,
	 -- 地点名
	name =  "58-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {576,576},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43345,
	 -- 在线金币（分钟）
	onlineGold =  693520
};

gAdventurePlace[15807] = {
	 -- 键
	key =  15807,
	 -- 地点名
	name =  "58-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {577,577},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43350,
	 -- 在线金币（分钟）
	onlineGold =  693600
};

gAdventurePlace[15808] = {
	 -- 键
	key =  15808,
	 -- 地点名
	name =  "58-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {578,578},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43356,
	 -- 在线金币（分钟）
	onlineGold =  693696
};

gAdventurePlace[15809] = {
	 -- 键
	key =  15809,
	 -- 地点名
	name =  "58-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {579,579},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43361,
	 -- 在线金币（分钟）
	onlineGold =  693776
};

gAdventurePlace[15810] = {
	 -- 键
	key =  15810,
	 -- 地点名
	name =  "58-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  58,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一座营地伫立在开阔的高地上，在粗糙的木制围墙内，强壮的牛头人正在打磨着狩猎的武器。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {580,580},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43366,
	 -- 在线金币（分钟）
	onlineGold =  693856
};

gAdventurePlace[15901] = {
	 -- 键
	key =  15901,
	 -- 地点名
	name =  "59-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {581,581},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43371,
	 -- 在线金币（分钟）
	onlineGold =  693936
};

gAdventurePlace[15902] = {
	 -- 键
	key =  15902,
	 -- 地点名
	name =  "59-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {582,582},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43376,
	 -- 在线金币（分钟）
	onlineGold =  694016
};

gAdventurePlace[15903] = {
	 -- 键
	key =  15903,
	 -- 地点名
	name =  "59-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {583,583},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43382,
	 -- 在线金币（分钟）
	onlineGold =  694112
};

gAdventurePlace[15904] = {
	 -- 键
	key =  15904,
	 -- 地点名
	name =  "59-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {584,584},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43387,
	 -- 在线金币（分钟）
	onlineGold =  694192
};

gAdventurePlace[15905] = {
	 -- 键
	key =  15905,
	 -- 地点名
	name =  "59-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {585,585},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43392,
	 -- 在线金币（分钟）
	onlineGold =  694272
};

gAdventurePlace[15906] = {
	 -- 键
	key =  15906,
	 -- 地点名
	name =  "59-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {586,586},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43397,
	 -- 在线金币（分钟）
	onlineGold =  694352
};

gAdventurePlace[15907] = {
	 -- 键
	key =  15907,
	 -- 地点名
	name =  "59-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {587,587},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43402,
	 -- 在线金币（分钟）
	onlineGold =  694432
};

gAdventurePlace[15908] = {
	 -- 键
	key =  15908,
	 -- 地点名
	name =  "59-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {588,588},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43408,
	 -- 在线金币（分钟）
	onlineGold =  694528
};

gAdventurePlace[15909] = {
	 -- 键
	key =  15909,
	 -- 地点名
	name =  "59-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {589,589},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43413,
	 -- 在线金币（分钟）
	onlineGold =  694608
};

gAdventurePlace[15910] = {
	 -- 键
	key =  15910,
	 -- 地点名
	name =  "59-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  59,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "泥泞不堪的沼泽中弥漫着腐败的气味，连天空也是乌云堆积不见阳光，这里一切都坏到了极点，却是蜥蜴人天生的乐园。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {590,590},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43418,
	 -- 在线金币（分钟）
	onlineGold =  694688
};

gAdventurePlace[16001] = {
	 -- 键
	key =  16001,
	 -- 地点名
	name =  "60-1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  1,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {591,591},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43423,
	 -- 在线金币（分钟）
	onlineGold =  694768
};

gAdventurePlace[16002] = {
	 -- 键
	key =  16002,
	 -- 地点名
	name =  "60-2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  2,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {592,592},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43428,
	 -- 在线金币（分钟）
	onlineGold =  694848
};

gAdventurePlace[16003] = {
	 -- 键
	key =  16003,
	 -- 地点名
	name =  "60-3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  3,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {593,593},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43434,
	 -- 在线金币（分钟）
	onlineGold =  694944
};

gAdventurePlace[16004] = {
	 -- 键
	key =  16004,
	 -- 地点名
	name =  "60-4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  4,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {594,594},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43439,
	 -- 在线金币（分钟）
	onlineGold =  695024
};

gAdventurePlace[16005] = {
	 -- 键
	key =  16005,
	 -- 地点名
	name =  "60-5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  5,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {595,595},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43444,
	 -- 在线金币（分钟）
	onlineGold =  695104
};

gAdventurePlace[16006] = {
	 -- 键
	key =  16006,
	 -- 地点名
	name =  "60-6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  6,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {596,596},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43449,
	 -- 在线金币（分钟）
	onlineGold =  695184
};

gAdventurePlace[16007] = {
	 -- 键
	key =  16007,
	 -- 地点名
	name =  "60-7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  7,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {597,597},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43455,
	 -- 在线金币（分钟）
	onlineGold =  695280
};

gAdventurePlace[16008] = {
	 -- 键
	key =  16008,
	 -- 地点名
	name =  "60-8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  8,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {598,598},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43460,
	 -- 在线金币（分钟）
	onlineGold =  695360
};

gAdventurePlace[16009] = {
	 -- 键
	key =  16009,
	 -- 地点名
	name =  "60-9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  9,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {599,599},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43465,
	 -- 在线金币（分钟）
	onlineGold =  695440
};

gAdventurePlace[16010] = {
	 -- 键
	key =  16010,
	 -- 地点名
	name =  "60-10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  60,
	 -- 小节
	place =  10,
	 -- 描述
	describe =  "一望无际的荒野，除了碎石和风沙看不到任何生命的迹象，散布的巨型生物遗骨，预示着危险的捕食者在附近活动。",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {600,600},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10},{501,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  1,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  43470,
	 -- 在线金币（分钟）
	onlineGold =  695520
};

gAdventurePlace[20101] = {
	 -- 键
	key =  20101,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10101,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20102] = {
	 -- 键
	key =  20102,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10102,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20103] = {
	 -- 键
	key =  20103,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10103,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20104] = {
	 -- 键
	key =  20104,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10104,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20105] = {
	 -- 键
	key =  20105,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10105,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20106] = {
	 -- 键
	key =  20106,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10106,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20107] = {
	 -- 键
	key =  20107,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10107,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20108] = {
	 -- 键
	key =  20108,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10108,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20109] = {
	 -- 键
	key =  20109,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10109,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20110] = {
	 -- 键
	key =  20110,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10110,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,50,100},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  100
};

gAdventurePlace[20201] = {
	 -- 键
	key =  20201,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10201,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20202] = {
	 -- 键
	key =  20202,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10202,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20203] = {
	 -- 键
	key =  20203,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10203,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20204] = {
	 -- 键
	key =  20204,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10204,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20205] = {
	 -- 键
	key =  20205,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10205,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20206] = {
	 -- 键
	key =  20206,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10206,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20207] = {
	 -- 键
	key =  20207,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10207,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20208] = {
	 -- 键
	key =  20208,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10208,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20209] = {
	 -- 键
	key =  20209,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10209,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20210] = {
	 -- 键
	key =  20210,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10210,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,100,200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  200
};

gAdventurePlace[20301] = {
	 -- 键
	key =  20301,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10301,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20302] = {
	 -- 键
	key =  20302,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10302,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20303] = {
	 -- 键
	key =  20303,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10303,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20304] = {
	 -- 键
	key =  20304,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10304,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20305] = {
	 -- 键
	key =  20305,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10305,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20306] = {
	 -- 键
	key =  20306,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10306,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20307] = {
	 -- 键
	key =  20307,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10307,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20308] = {
	 -- 键
	key =  20308,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10308,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20309] = {
	 -- 键
	key =  20309,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10309,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20310] = {
	 -- 键
	key =  20310,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10310,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,200,400},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  400
};

gAdventurePlace[20401] = {
	 -- 键
	key =  20401,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10401,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20402] = {
	 -- 键
	key =  20402,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10402,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20403] = {
	 -- 键
	key =  20403,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10403,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20404] = {
	 -- 键
	key =  20404,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10404,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20405] = {
	 -- 键
	key =  20405,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10405,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20406] = {
	 -- 键
	key =  20406,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10406,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20407] = {
	 -- 键
	key =  20407,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10407,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20408] = {
	 -- 键
	key =  20408,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10408,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20409] = {
	 -- 键
	key =  20409,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10409,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20410] = {
	 -- 键
	key =  20410,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10410,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400,800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  800
};

gAdventurePlace[20501] = {
	 -- 键
	key =  20501,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10501,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20502] = {
	 -- 键
	key =  20502,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10502,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20503] = {
	 -- 键
	key =  20503,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10503,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20504] = {
	 -- 键
	key =  20504,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10504,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20505] = {
	 -- 键
	key =  20505,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10505,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20506] = {
	 -- 键
	key =  20506,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10506,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20507] = {
	 -- 键
	key =  20507,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10507,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20508] = {
	 -- 键
	key =  20508,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10508,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20509] = {
	 -- 键
	key =  20509,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10509,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20510] = {
	 -- 键
	key =  20510,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10510,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,600,1200},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1200
};

gAdventurePlace[20601] = {
	 -- 键
	key =  20601,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10601,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20602] = {
	 -- 键
	key =  20602,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10602,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20603] = {
	 -- 键
	key =  20603,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10603,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20604] = {
	 -- 键
	key =  20604,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10604,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20605] = {
	 -- 键
	key =  20605,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10605,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20606] = {
	 -- 键
	key =  20606,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10606,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20607] = {
	 -- 键
	key =  20607,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10607,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20608] = {
	 -- 键
	key =  20608,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10608,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20609] = {
	 -- 键
	key =  20609,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10609,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20610] = {
	 -- 键
	key =  20610,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10610,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,900,1800},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  1800
};

gAdventurePlace[20701] = {
	 -- 键
	key =  20701,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10701,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20702] = {
	 -- 键
	key =  20702,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10702,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20703] = {
	 -- 键
	key =  20703,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10703,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20704] = {
	 -- 键
	key =  20704,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10704,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20705] = {
	 -- 键
	key =  20705,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10705,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20706] = {
	 -- 键
	key =  20706,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10706,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20707] = {
	 -- 键
	key =  20707,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10707,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20708] = {
	 -- 键
	key =  20708,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10708,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20709] = {
	 -- 键
	key =  20709,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10709,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20710] = {
	 -- 键
	key =  20710,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10710,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,1350,2700},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  2700
};

gAdventurePlace[20801] = {
	 -- 键
	key =  20801,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10801,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20802] = {
	 -- 键
	key =  20802,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10802,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20803] = {
	 -- 键
	key =  20803,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10803,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20804] = {
	 -- 键
	key =  20804,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10804,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20805] = {
	 -- 键
	key =  20805,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10805,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20806] = {
	 -- 键
	key =  20806,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10806,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20807] = {
	 -- 键
	key =  20807,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10807,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20808] = {
	 -- 键
	key =  20808,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10808,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20809] = {
	 -- 键
	key =  20809,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10809,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20810] = {
	 -- 键
	key =  20810,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10810,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2025,4050},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4050
};

gAdventurePlace[20901] = {
	 -- 键
	key =  20901,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10901,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20902] = {
	 -- 键
	key =  20902,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10902,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20903] = {
	 -- 键
	key =  20903,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10903,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20904] = {
	 -- 键
	key =  20904,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10904,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20905] = {
	 -- 键
	key =  20905,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10905,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20906] = {
	 -- 键
	key =  20906,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10906,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20907] = {
	 -- 键
	key =  20907,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10907,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20908] = {
	 -- 键
	key =  20908,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10908,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20909] = {
	 -- 键
	key =  20909,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10909,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[20910] = {
	 -- 键
	key =  20910,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  10910,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2430,4860},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  4860
};

gAdventurePlace[21001] = {
	 -- 键
	key =  21001,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21002] = {
	 -- 键
	key =  21002,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21003] = {
	 -- 键
	key =  21003,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21004] = {
	 -- 键
	key =  21004,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21005] = {
	 -- 键
	key =  21005,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21006] = {
	 -- 键
	key =  21006,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21007] = {
	 -- 键
	key =  21007,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21008] = {
	 -- 键
	key =  21008,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21009] = {
	 -- 键
	key =  21009,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21010] = {
	 -- 键
	key =  21010,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,2916,5832},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  5832
};

gAdventurePlace[21101] = {
	 -- 键
	key =  21101,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11101,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21102] = {
	 -- 键
	key =  21102,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11102,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21103] = {
	 -- 键
	key =  21103,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11103,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21104] = {
	 -- 键
	key =  21104,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11104,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21105] = {
	 -- 键
	key =  21105,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11105,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21106] = {
	 -- 键
	key =  21106,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11106,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21107] = {
	 -- 键
	key =  21107,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11107,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21108] = {
	 -- 键
	key =  21108,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11108,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21109] = {
	 -- 键
	key =  21109,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11109,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21110] = {
	 -- 键
	key =  21110,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11110,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,3499,6998},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  6998.4
};

gAdventurePlace[21201] = {
	 -- 键
	key =  21201,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11201,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21202] = {
	 -- 键
	key =  21202,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11202,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21203] = {
	 -- 键
	key =  21203,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11203,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21204] = {
	 -- 键
	key =  21204,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11204,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21205] = {
	 -- 键
	key =  21205,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11205,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21206] = {
	 -- 键
	key =  21206,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11206,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21207] = {
	 -- 键
	key =  21207,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11207,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21208] = {
	 -- 键
	key =  21208,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11208,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21209] = {
	 -- 键
	key =  21209,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11209,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21210] = {
	 -- 键
	key =  21210,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11210,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,4199,8398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  8398.08
};

gAdventurePlace[21301] = {
	 -- 键
	key =  21301,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11301,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21302] = {
	 -- 键
	key =  21302,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11302,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21303] = {
	 -- 键
	key =  21303,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11303,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21304] = {
	 -- 键
	key =  21304,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11304,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21305] = {
	 -- 键
	key =  21305,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11305,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21306] = {
	 -- 键
	key =  21306,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11306,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21307] = {
	 -- 键
	key =  21307,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11307,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21308] = {
	 -- 键
	key =  21308,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11308,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21309] = {
	 -- 键
	key =  21309,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11309,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21310] = {
	 -- 键
	key =  21310,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11310,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,5039,10078},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  10077.696
};

gAdventurePlace[21401] = {
	 -- 键
	key =  21401,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11401,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21402] = {
	 -- 键
	key =  21402,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11402,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21403] = {
	 -- 键
	key =  21403,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11403,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21404] = {
	 -- 键
	key =  21404,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11404,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21405] = {
	 -- 键
	key =  21405,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11405,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21406] = {
	 -- 键
	key =  21406,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11406,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21407] = {
	 -- 键
	key =  21407,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11407,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21408] = {
	 -- 键
	key =  21408,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11408,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21409] = {
	 -- 键
	key =  21409,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11409,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21410] = {
	 -- 键
	key =  21410,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11410,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,6047,12093},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  12093.2352
};

gAdventurePlace[21501] = {
	 -- 键
	key =  21501,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11501,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21502] = {
	 -- 键
	key =  21502,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11502,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21503] = {
	 -- 键
	key =  21503,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11503,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21504] = {
	 -- 键
	key =  21504,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11504,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21505] = {
	 -- 键
	key =  21505,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11505,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21506] = {
	 -- 键
	key =  21506,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11506,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21507] = {
	 -- 键
	key =  21507,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11507,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21508] = {
	 -- 键
	key =  21508,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11508,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21509] = {
	 -- 键
	key =  21509,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11509,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21510] = {
	 -- 键
	key =  21510,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11510,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,7256,14512},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  14511.882239999999
};

gAdventurePlace[21601] = {
	 -- 键
	key =  21601,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11601,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21602] = {
	 -- 键
	key =  21602,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11602,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21603] = {
	 -- 键
	key =  21603,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11603,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21604] = {
	 -- 键
	key =  21604,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11604,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21605] = {
	 -- 键
	key =  21605,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11605,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21606] = {
	 -- 键
	key =  21606,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11606,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21607] = {
	 -- 键
	key =  21607,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11607,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21608] = {
	 -- 键
	key =  21608,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11608,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21609] = {
	 -- 键
	key =  21609,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11609,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21610] = {
	 -- 键
	key =  21610,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11610,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,8707,17414},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  17414.258687999998
};

gAdventurePlace[21701] = {
	 -- 键
	key =  21701,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11701,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21702] = {
	 -- 键
	key =  21702,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11702,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21703] = {
	 -- 键
	key =  21703,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11703,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21704] = {
	 -- 键
	key =  21704,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11704,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21705] = {
	 -- 键
	key =  21705,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11705,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21706] = {
	 -- 键
	key =  21706,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11706,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21707] = {
	 -- 键
	key =  21707,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11707,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21708] = {
	 -- 键
	key =  21708,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11708,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21709] = {
	 -- 键
	key =  21709,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11709,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21710] = {
	 -- 键
	key =  21710,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11710,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,10449,20897},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  20897.110425599996
};

gAdventurePlace[21801] = {
	 -- 键
	key =  21801,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11801,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21802] = {
	 -- 键
	key =  21802,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11802,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21803] = {
	 -- 键
	key =  21803,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11803,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21804] = {
	 -- 键
	key =  21804,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11804,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21805] = {
	 -- 键
	key =  21805,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11805,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21806] = {
	 -- 键
	key =  21806,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11806,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21807] = {
	 -- 键
	key =  21807,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11807,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21808] = {
	 -- 键
	key =  21808,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11808,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21809] = {
	 -- 键
	key =  21809,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11809,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21810] = {
	 -- 键
	key =  21810,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11810,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,12538,25077},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  25076.532510719993
};

gAdventurePlace[21901] = {
	 -- 键
	key =  21901,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11901,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21902] = {
	 -- 键
	key =  21902,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11902,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21903] = {
	 -- 键
	key =  21903,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11903,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21904] = {
	 -- 键
	key =  21904,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11904,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21905] = {
	 -- 键
	key =  21905,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11905,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21906] = {
	 -- 键
	key =  21906,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11906,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21907] = {
	 -- 键
	key =  21907,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11907,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21908] = {
	 -- 键
	key =  21908,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11908,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21909] = {
	 -- 键
	key =  21909,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11909,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[21910] = {
	 -- 键
	key =  21910,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  11910,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,15046,30092},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  30091.83901286399
};

gAdventurePlace[22001] = {
	 -- 键
	key =  22001,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22002] = {
	 -- 键
	key =  22002,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22003] = {
	 -- 键
	key =  22003,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22004] = {
	 -- 键
	key =  22004,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22005] = {
	 -- 键
	key =  22005,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22006] = {
	 -- 键
	key =  22006,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22007] = {
	 -- 键
	key =  22007,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22008] = {
	 -- 键
	key =  22008,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22009] = {
	 -- 键
	key =  22009,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22010] = {
	 -- 键
	key =  22010,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,18055,36110},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  36110.20681543679
};

gAdventurePlace[22101] = {
	 -- 键
	key =  22101,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12101,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22102] = {
	 -- 键
	key =  22102,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12102,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22103] = {
	 -- 键
	key =  22103,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12103,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22104] = {
	 -- 键
	key =  22104,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12104,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22105] = {
	 -- 键
	key =  22105,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12105,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22106] = {
	 -- 键
	key =  22106,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12106,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22107] = {
	 -- 键
	key =  22107,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12107,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22108] = {
	 -- 键
	key =  22108,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12108,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22109] = {
	 -- 键
	key =  22109,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12109,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22110] = {
	 -- 键
	key =  22110,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12110,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,21666,43332},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  43332.24817852415
};

gAdventurePlace[22201] = {
	 -- 键
	key =  22201,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12201,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22202] = {
	 -- 键
	key =  22202,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12202,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22203] = {
	 -- 键
	key =  22203,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12203,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22204] = {
	 -- 键
	key =  22204,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12204,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22205] = {
	 -- 键
	key =  22205,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12205,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22206] = {
	 -- 键
	key =  22206,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12206,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22207] = {
	 -- 键
	key =  22207,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12207,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22208] = {
	 -- 键
	key =  22208,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12208,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22209] = {
	 -- 键
	key =  22209,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12209,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22210] = {
	 -- 键
	key =  22210,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12210,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,25999,51999},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  51998.69781422897
};

gAdventurePlace[22301] = {
	 -- 键
	key =  22301,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12301,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22302] = {
	 -- 键
	key =  22302,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12302,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22303] = {
	 -- 键
	key =  22303,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12303,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22304] = {
	 -- 键
	key =  22304,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12304,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22305] = {
	 -- 键
	key =  22305,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12305,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22306] = {
	 -- 键
	key =  22306,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12306,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22307] = {
	 -- 键
	key =  22307,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12307,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22308] = {
	 -- 键
	key =  22308,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12308,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22309] = {
	 -- 键
	key =  22309,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12309,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22310] = {
	 -- 键
	key =  22310,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12310,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,31199,62398},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  62398.43737707476
};

gAdventurePlace[22401] = {
	 -- 键
	key =  22401,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12401,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22402] = {
	 -- 键
	key =  22402,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12402,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22403] = {
	 -- 键
	key =  22403,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12403,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22404] = {
	 -- 键
	key =  22404,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12404,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22405] = {
	 -- 键
	key =  22405,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12405,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22406] = {
	 -- 键
	key =  22406,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12406,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22407] = {
	 -- 键
	key =  22407,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12407,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22408] = {
	 -- 键
	key =  22408,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12408,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22409] = {
	 -- 键
	key =  22409,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12409,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22410] = {
	 -- 键
	key =  22410,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12410,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,37439,74878},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  74878.12485248971
};

gAdventurePlace[22501] = {
	 -- 键
	key =  22501,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12501,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22502] = {
	 -- 键
	key =  22502,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12502,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22503] = {
	 -- 键
	key =  22503,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12503,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22504] = {
	 -- 键
	key =  22504,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12504,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22505] = {
	 -- 键
	key =  22505,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12505,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22506] = {
	 -- 键
	key =  22506,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12506,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22507] = {
	 -- 键
	key =  22507,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12507,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22508] = {
	 -- 键
	key =  22508,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12508,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22509] = {
	 -- 键
	key =  22509,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12509,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22510] = {
	 -- 键
	key =  22510,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12510,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,44927,89854},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  89853.74982298765
};

gAdventurePlace[22601] = {
	 -- 键
	key =  22601,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12601,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22602] = {
	 -- 键
	key =  22602,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12602,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22603] = {
	 -- 键
	key =  22603,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12603,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22604] = {
	 -- 键
	key =  22604,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12604,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22605] = {
	 -- 键
	key =  22605,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12605,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22606] = {
	 -- 键
	key =  22606,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12606,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22607] = {
	 -- 键
	key =  22607,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12607,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22608] = {
	 -- 键
	key =  22608,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12608,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22609] = {
	 -- 键
	key =  22609,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12609,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22610] = {
	 -- 键
	key =  22610,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12610,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,53912,107824},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  107824.49978758518
};

gAdventurePlace[22701] = {
	 -- 键
	key =  22701,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12701,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22702] = {
	 -- 键
	key =  22702,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12702,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22703] = {
	 -- 键
	key =  22703,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12703,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22704] = {
	 -- 键
	key =  22704,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12704,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22705] = {
	 -- 键
	key =  22705,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12705,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22706] = {
	 -- 键
	key =  22706,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12706,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22707] = {
	 -- 键
	key =  22707,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12707,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22708] = {
	 -- 键
	key =  22708,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12708,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22709] = {
	 -- 键
	key =  22709,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12709,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22710] = {
	 -- 键
	key =  22710,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12710,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,64695,129389},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  129389.39974510222
};

gAdventurePlace[22801] = {
	 -- 键
	key =  22801,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12801,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22802] = {
	 -- 键
	key =  22802,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12802,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22803] = {
	 -- 键
	key =  22803,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12803,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22804] = {
	 -- 键
	key =  22804,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12804,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22805] = {
	 -- 键
	key =  22805,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12805,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22806] = {
	 -- 键
	key =  22806,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12806,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22807] = {
	 -- 键
	key =  22807,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12807,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22808] = {
	 -- 键
	key =  22808,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12808,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22809] = {
	 -- 键
	key =  22809,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12809,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22810] = {
	 -- 键
	key =  22810,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12810,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,77634,155267},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  155267.27969412264
};

gAdventurePlace[22901] = {
	 -- 键
	key =  22901,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12901,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22902] = {
	 -- 键
	key =  22902,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12902,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22903] = {
	 -- 键
	key =  22903,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12903,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22904] = {
	 -- 键
	key =  22904,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12904,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22905] = {
	 -- 键
	key =  22905,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12905,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22906] = {
	 -- 键
	key =  22906,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12906,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22907] = {
	 -- 键
	key =  22907,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12907,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22908] = {
	 -- 键
	key =  22908,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12908,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22909] = {
	 -- 键
	key =  22909,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12909,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[22910] = {
	 -- 键
	key =  22910,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  12910,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,93160,186321},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  186320.73563294715
};

gAdventurePlace[23001] = {
	 -- 键
	key =  23001,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23002] = {
	 -- 键
	key =  23002,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23003] = {
	 -- 键
	key =  23003,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23004] = {
	 -- 键
	key =  23004,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23005] = {
	 -- 键
	key =  23005,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23006] = {
	 -- 键
	key =  23006,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23007] = {
	 -- 键
	key =  23007,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23008] = {
	 -- 键
	key =  23008,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23009] = {
	 -- 键
	key =  23009,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23010] = {
	 -- 键
	key =  23010,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,111792,223585},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  223584.8827595366
};

gAdventurePlace[23101] = {
	 -- 键
	key =  23101,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13101,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23102] = {
	 -- 键
	key =  23102,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13102,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23103] = {
	 -- 键
	key =  23103,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13103,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23104] = {
	 -- 键
	key =  23104,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13104,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23105] = {
	 -- 键
	key =  23105,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13105,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23106] = {
	 -- 键
	key =  23106,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13106,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23107] = {
	 -- 键
	key =  23107,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13107,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23108] = {
	 -- 键
	key =  23108,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13108,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23109] = {
	 -- 键
	key =  23109,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13109,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23110] = {
	 -- 键
	key =  23110,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13110,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,134151,268302},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  268301.85931144387
};

gAdventurePlace[23201] = {
	 -- 键
	key =  23201,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13201,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23202] = {
	 -- 键
	key =  23202,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13202,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23203] = {
	 -- 键
	key =  23203,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13203,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23204] = {
	 -- 键
	key =  23204,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13204,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23205] = {
	 -- 键
	key =  23205,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13205,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23206] = {
	 -- 键
	key =  23206,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13206,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23207] = {
	 -- 键
	key =  23207,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13207,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23208] = {
	 -- 键
	key =  23208,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13208,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23209] = {
	 -- 键
	key =  23209,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13209,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23210] = {
	 -- 键
	key =  23210,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13210,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,160981,321962},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  321962.2311737326
};

gAdventurePlace[23301] = {
	 -- 键
	key =  23301,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13301,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23302] = {
	 -- 键
	key =  23302,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13302,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23303] = {
	 -- 键
	key =  23303,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13303,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23304] = {
	 -- 键
	key =  23304,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13304,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23305] = {
	 -- 键
	key =  23305,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13305,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23306] = {
	 -- 键
	key =  23306,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13306,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23307] = {
	 -- 键
	key =  23307,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13307,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23308] = {
	 -- 键
	key =  23308,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13308,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23309] = {
	 -- 键
	key =  23309,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13309,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23310] = {
	 -- 键
	key =  23310,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13310,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,193177,386355},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  386354.6774084791
};

gAdventurePlace[23401] = {
	 -- 键
	key =  23401,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13401,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23402] = {
	 -- 键
	key =  23402,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13402,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23403] = {
	 -- 键
	key =  23403,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13403,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23404] = {
	 -- 键
	key =  23404,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13404,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23405] = {
	 -- 键
	key =  23405,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13405,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23406] = {
	 -- 键
	key =  23406,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13406,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23407] = {
	 -- 键
	key =  23407,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13407,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23408] = {
	 -- 键
	key =  23408,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13408,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23409] = {
	 -- 键
	key =  23409,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13409,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23410] = {
	 -- 键
	key =  23410,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13410,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,231813,463626},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  463625.6128901749
};

gAdventurePlace[23501] = {
	 -- 键
	key =  23501,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13501,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23502] = {
	 -- 键
	key =  23502,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13502,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23503] = {
	 -- 键
	key =  23503,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13503,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23504] = {
	 -- 键
	key =  23504,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13504,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23505] = {
	 -- 键
	key =  23505,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13505,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23506] = {
	 -- 键
	key =  23506,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13506,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23507] = {
	 -- 键
	key =  23507,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13507,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23508] = {
	 -- 键
	key =  23508,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13508,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23509] = {
	 -- 键
	key =  23509,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13509,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23510] = {
	 -- 键
	key =  23510,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13510,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,278175,556351},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  556350.7354682098
};

gAdventurePlace[23601] = {
	 -- 键
	key =  23601,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13601,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23602] = {
	 -- 键
	key =  23602,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13602,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23603] = {
	 -- 键
	key =  23603,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13603,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23604] = {
	 -- 键
	key =  23604,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13604,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23605] = {
	 -- 键
	key =  23605,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13605,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23606] = {
	 -- 键
	key =  23606,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13606,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23607] = {
	 -- 键
	key =  23607,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13607,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23608] = {
	 -- 键
	key =  23608,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13608,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23609] = {
	 -- 键
	key =  23609,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13609,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23610] = {
	 -- 键
	key =  23610,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13610,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,333810,667621},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  667620.8825618518
};

gAdventurePlace[23701] = {
	 -- 键
	key =  23701,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13701,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23702] = {
	 -- 键
	key =  23702,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13702,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23703] = {
	 -- 键
	key =  23703,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13703,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23704] = {
	 -- 键
	key =  23704,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13704,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23705] = {
	 -- 键
	key =  23705,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13705,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23706] = {
	 -- 键
	key =  23706,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13706,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23707] = {
	 -- 键
	key =  23707,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13707,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23708] = {
	 -- 键
	key =  23708,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13708,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23709] = {
	 -- 键
	key =  23709,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13709,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23710] = {
	 -- 键
	key =  23710,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13710,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,400573,801145},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  801145.0590742221
};

gAdventurePlace[23801] = {
	 -- 键
	key =  23801,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13801,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23802] = {
	 -- 键
	key =  23802,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13802,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23803] = {
	 -- 键
	key =  23803,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13803,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23804] = {
	 -- 键
	key =  23804,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13804,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23805] = {
	 -- 键
	key =  23805,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13805,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23806] = {
	 -- 键
	key =  23806,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13806,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23807] = {
	 -- 键
	key =  23807,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13807,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23808] = {
	 -- 键
	key =  23808,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13808,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23809] = {
	 -- 键
	key =  23809,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13809,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23810] = {
	 -- 键
	key =  23810,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13810,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23901] = {
	 -- 键
	key =  23901,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13901,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23902] = {
	 -- 键
	key =  23902,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13902,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23903] = {
	 -- 键
	key =  23903,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13903,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23904] = {
	 -- 键
	key =  23904,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13904,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23905] = {
	 -- 键
	key =  23905,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13905,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23906] = {
	 -- 键
	key =  23906,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13906,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23907] = {
	 -- 键
	key =  23907,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13907,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23908] = {
	 -- 键
	key =  23908,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13908,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23909] = {
	 -- 键
	key =  23909,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13909,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[23910] = {
	 -- 键
	key =  23910,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  13910,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24001] = {
	 -- 键
	key =  24001,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24002] = {
	 -- 键
	key =  24002,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24003] = {
	 -- 键
	key =  24003,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24004] = {
	 -- 键
	key =  24004,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24005] = {
	 -- 键
	key =  24005,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24006] = {
	 -- 键
	key =  24006,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24007] = {
	 -- 键
	key =  24007,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24008] = {
	 -- 键
	key =  24008,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24009] = {
	 -- 键
	key =  24009,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24010] = {
	 -- 键
	key =  24010,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24101] = {
	 -- 键
	key =  24101,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14101,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24102] = {
	 -- 键
	key =  24102,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14102,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24103] = {
	 -- 键
	key =  24103,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14103,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24104] = {
	 -- 键
	key =  24104,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14104,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24105] = {
	 -- 键
	key =  24105,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14105,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24106] = {
	 -- 键
	key =  24106,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14106,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24107] = {
	 -- 键
	key =  24107,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14107,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24108] = {
	 -- 键
	key =  24108,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14108,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24109] = {
	 -- 键
	key =  24109,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14109,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24110] = {
	 -- 键
	key =  24110,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14110,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24201] = {
	 -- 键
	key =  24201,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14201,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24202] = {
	 -- 键
	key =  24202,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14202,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24203] = {
	 -- 键
	key =  24203,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14203,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24204] = {
	 -- 键
	key =  24204,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14204,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24205] = {
	 -- 键
	key =  24205,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14205,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24206] = {
	 -- 键
	key =  24206,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14206,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24207] = {
	 -- 键
	key =  24207,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14207,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24208] = {
	 -- 键
	key =  24208,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14208,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24209] = {
	 -- 键
	key =  24209,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14209,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24210] = {
	 -- 键
	key =  24210,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14210,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24301] = {
	 -- 键
	key =  24301,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14301,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24302] = {
	 -- 键
	key =  24302,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14302,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24303] = {
	 -- 键
	key =  24303,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14303,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24304] = {
	 -- 键
	key =  24304,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14304,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24305] = {
	 -- 键
	key =  24305,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14305,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24306] = {
	 -- 键
	key =  24306,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14306,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24307] = {
	 -- 键
	key =  24307,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14307,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24308] = {
	 -- 键
	key =  24308,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14308,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24309] = {
	 -- 键
	key =  24309,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14309,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24310] = {
	 -- 键
	key =  24310,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14310,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24401] = {
	 -- 键
	key =  24401,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14401,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24402] = {
	 -- 键
	key =  24402,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14402,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24403] = {
	 -- 键
	key =  24403,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14403,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24404] = {
	 -- 键
	key =  24404,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14404,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24405] = {
	 -- 键
	key =  24405,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14405,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24406] = {
	 -- 键
	key =  24406,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14406,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24407] = {
	 -- 键
	key =  24407,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14407,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24408] = {
	 -- 键
	key =  24408,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14408,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24409] = {
	 -- 键
	key =  24409,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14409,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24410] = {
	 -- 键
	key =  24410,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14410,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24501] = {
	 -- 键
	key =  24501,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14501,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24502] = {
	 -- 键
	key =  24502,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14502,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24503] = {
	 -- 键
	key =  24503,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14503,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24504] = {
	 -- 键
	key =  24504,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14504,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24505] = {
	 -- 键
	key =  24505,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14505,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24506] = {
	 -- 键
	key =  24506,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14506,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24507] = {
	 -- 键
	key =  24507,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14507,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24508] = {
	 -- 键
	key =  24508,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14508,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24509] = {
	 -- 键
	key =  24509,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14509,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24510] = {
	 -- 键
	key =  24510,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14510,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24601] = {
	 -- 键
	key =  24601,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14601,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24602] = {
	 -- 键
	key =  24602,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14602,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24603] = {
	 -- 键
	key =  24603,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14603,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24604] = {
	 -- 键
	key =  24604,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14604,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24605] = {
	 -- 键
	key =  24605,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14605,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24606] = {
	 -- 键
	key =  24606,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14606,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24607] = {
	 -- 键
	key =  24607,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14607,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24608] = {
	 -- 键
	key =  24608,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14608,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24609] = {
	 -- 键
	key =  24609,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14609,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24610] = {
	 -- 键
	key =  24610,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14610,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24701] = {
	 -- 键
	key =  24701,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14701,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24702] = {
	 -- 键
	key =  24702,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14702,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24703] = {
	 -- 键
	key =  24703,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14703,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24704] = {
	 -- 键
	key =  24704,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14704,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24705] = {
	 -- 键
	key =  24705,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14705,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24706] = {
	 -- 键
	key =  24706,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14706,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24707] = {
	 -- 键
	key =  24707,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14707,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24708] = {
	 -- 键
	key =  24708,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14708,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24709] = {
	 -- 键
	key =  24709,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14709,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24710] = {
	 -- 键
	key =  24710,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14710,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24801] = {
	 -- 键
	key =  24801,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14801,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24802] = {
	 -- 键
	key =  24802,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14802,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24803] = {
	 -- 键
	key =  24803,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14803,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24804] = {
	 -- 键
	key =  24804,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14804,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24805] = {
	 -- 键
	key =  24805,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14805,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24806] = {
	 -- 键
	key =  24806,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14806,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24807] = {
	 -- 键
	key =  24807,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14807,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24808] = {
	 -- 键
	key =  24808,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14808,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24809] = {
	 -- 键
	key =  24809,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14809,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24810] = {
	 -- 键
	key =  24810,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14810,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24901] = {
	 -- 键
	key =  24901,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14901,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24902] = {
	 -- 键
	key =  24902,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14902,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24903] = {
	 -- 键
	key =  24903,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14903,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24904] = {
	 -- 键
	key =  24904,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14904,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24905] = {
	 -- 键
	key =  24905,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14905,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24906] = {
	 -- 键
	key =  24906,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14906,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24907] = {
	 -- 键
	key =  24907,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14907,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24908] = {
	 -- 键
	key =  24908,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14908,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24909] = {
	 -- 键
	key =  24909,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14909,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[24910] = {
	 -- 键
	key =  24910,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  14910,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25001] = {
	 -- 键
	key =  25001,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25002] = {
	 -- 键
	key =  25002,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25003] = {
	 -- 键
	key =  25003,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25004] = {
	 -- 键
	key =  25004,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25005] = {
	 -- 键
	key =  25005,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25006] = {
	 -- 键
	key =  25006,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25007] = {
	 -- 键
	key =  25007,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25008] = {
	 -- 键
	key =  25008,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25009] = {
	 -- 键
	key =  25009,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25010] = {
	 -- 键
	key =  25010,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25101] = {
	 -- 键
	key =  25101,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15101,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25102] = {
	 -- 键
	key =  25102,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15102,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25103] = {
	 -- 键
	key =  25103,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15103,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25104] = {
	 -- 键
	key =  25104,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15104,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25105] = {
	 -- 键
	key =  25105,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15105,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25106] = {
	 -- 键
	key =  25106,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15106,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25107] = {
	 -- 键
	key =  25107,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15107,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25108] = {
	 -- 键
	key =  25108,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15108,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25109] = {
	 -- 键
	key =  25109,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15109,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25110] = {
	 -- 键
	key =  25110,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15110,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25201] = {
	 -- 键
	key =  25201,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15201,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25202] = {
	 -- 键
	key =  25202,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15202,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25203] = {
	 -- 键
	key =  25203,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15203,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25204] = {
	 -- 键
	key =  25204,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15204,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25205] = {
	 -- 键
	key =  25205,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15205,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25206] = {
	 -- 键
	key =  25206,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15206,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25207] = {
	 -- 键
	key =  25207,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15207,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25208] = {
	 -- 键
	key =  25208,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15208,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25209] = {
	 -- 键
	key =  25209,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15209,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25210] = {
	 -- 键
	key =  25210,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15210,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25301] = {
	 -- 键
	key =  25301,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15301,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25302] = {
	 -- 键
	key =  25302,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15302,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25303] = {
	 -- 键
	key =  25303,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15303,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25304] = {
	 -- 键
	key =  25304,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15304,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25305] = {
	 -- 键
	key =  25305,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15305,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25306] = {
	 -- 键
	key =  25306,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15306,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25307] = {
	 -- 键
	key =  25307,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15307,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25308] = {
	 -- 键
	key =  25308,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15308,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25309] = {
	 -- 键
	key =  25309,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15309,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25310] = {
	 -- 键
	key =  25310,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15310,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25401] = {
	 -- 键
	key =  25401,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15401,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25402] = {
	 -- 键
	key =  25402,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15402,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25403] = {
	 -- 键
	key =  25403,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15403,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25404] = {
	 -- 键
	key =  25404,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15404,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25405] = {
	 -- 键
	key =  25405,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15405,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25406] = {
	 -- 键
	key =  25406,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15406,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25407] = {
	 -- 键
	key =  25407,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15407,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25408] = {
	 -- 键
	key =  25408,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15408,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25409] = {
	 -- 键
	key =  25409,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15409,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25410] = {
	 -- 键
	key =  25410,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15410,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25501] = {
	 -- 键
	key =  25501,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15501,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25502] = {
	 -- 键
	key =  25502,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15502,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25503] = {
	 -- 键
	key =  25503,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15503,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25504] = {
	 -- 键
	key =  25504,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15504,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25505] = {
	 -- 键
	key =  25505,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15505,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25506] = {
	 -- 键
	key =  25506,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15506,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25507] = {
	 -- 键
	key =  25507,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15507,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25508] = {
	 -- 键
	key =  25508,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15508,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25509] = {
	 -- 键
	key =  25509,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15509,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25510] = {
	 -- 键
	key =  25510,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15510,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25601] = {
	 -- 键
	key =  25601,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15601,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25602] = {
	 -- 键
	key =  25602,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15602,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25603] = {
	 -- 键
	key =  25603,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15603,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25604] = {
	 -- 键
	key =  25604,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15604,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25605] = {
	 -- 键
	key =  25605,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15605,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25606] = {
	 -- 键
	key =  25606,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15606,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25607] = {
	 -- 键
	key =  25607,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15607,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25608] = {
	 -- 键
	key =  25608,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15608,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25609] = {
	 -- 键
	key =  25609,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15609,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25610] = {
	 -- 键
	key =  25610,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15610,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25701] = {
	 -- 键
	key =  25701,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15701,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25702] = {
	 -- 键
	key =  25702,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15702,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25703] = {
	 -- 键
	key =  25703,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15703,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25704] = {
	 -- 键
	key =  25704,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15704,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25705] = {
	 -- 键
	key =  25705,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15705,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25706] = {
	 -- 键
	key =  25706,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15706,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25707] = {
	 -- 键
	key =  25707,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15707,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25708] = {
	 -- 键
	key =  25708,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15708,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25709] = {
	 -- 键
	key =  25709,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15709,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25710] = {
	 -- 键
	key =  25710,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15710,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25801] = {
	 -- 键
	key =  25801,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15801,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25802] = {
	 -- 键
	key =  25802,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15802,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25803] = {
	 -- 键
	key =  25803,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15803,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25804] = {
	 -- 键
	key =  25804,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15804,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25805] = {
	 -- 键
	key =  25805,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15805,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25806] = {
	 -- 键
	key =  25806,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15806,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25807] = {
	 -- 键
	key =  25807,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15807,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25808] = {
	 -- 键
	key =  25808,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15808,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25809] = {
	 -- 键
	key =  25809,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15809,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25810] = {
	 -- 键
	key =  25810,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15810,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25901] = {
	 -- 键
	key =  25901,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15901,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25902] = {
	 -- 键
	key =  25902,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15902,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25903] = {
	 -- 键
	key =  25903,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15903,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25904] = {
	 -- 键
	key =  25904,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15904,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25905] = {
	 -- 键
	key =  25905,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15905,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25906] = {
	 -- 键
	key =  25906,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15906,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25907] = {
	 -- 键
	key =  25907,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15907,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25908] = {
	 -- 键
	key =  25908,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15908,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25909] = {
	 -- 键
	key =  25909,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15909,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[25910] = {
	 -- 键
	key =  25910,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  15910,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26001] = {
	 -- 键
	key =  26001,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26002] = {
	 -- 键
	key =  26002,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26003] = {
	 -- 键
	key =  26003,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26004] = {
	 -- 键
	key =  26004,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26005] = {
	 -- 键
	key =  26005,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26006] = {
	 -- 键
	key =  26006,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26007] = {
	 -- 键
	key =  26007,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26008] = {
	 -- 键
	key =  26008,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26009] = {
	 -- 键
	key =  26009,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[26010] = {
	 -- 键
	key =  26010,
	 -- 地点名
	name =  "探索",
	 -- 前置区域
	frontAreaId =  16010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  4,
	 -- 探索进度
	exploreExp =  10,
	 -- 探索次数（一次性）
	exploreCount =  3,
	 -- 探索奖励
	exploreReward =  {{1,201,480687,961374},{1,401,2,8},{1,1301,1,5}},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  961374.0708890664
};

gAdventurePlace[4001] = {
	 -- 键
	key =  4001,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4002] = {
	 -- 键
	key =  4002,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4003] = {
	 -- 键
	key =  4003,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4004] = {
	 -- 键
	key =  4004,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4005] = {
	 -- 键
	key =  4005,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4006] = {
	 -- 键
	key =  4006,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4007] = {
	 -- 键
	key =  4007,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4008] = {
	 -- 键
	key =  4008,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4009] = {
	 -- 键
	key =  4009,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4010] = {
	 -- 键
	key =  4010,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4011] = {
	 -- 键
	key =  4011,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1011,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4012] = {
	 -- 键
	key =  4012,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1012,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4013] = {
	 -- 键
	key =  4013,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1013,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4014] = {
	 -- 键
	key =  4014,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1014,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4015] = {
	 -- 键
	key =  4015,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1015,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4016] = {
	 -- 键
	key =  4016,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1016,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4017] = {
	 -- 键
	key =  4017,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1017,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4018] = {
	 -- 键
	key =  4018,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1018,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4019] = {
	 -- 键
	key =  4019,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1019,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4020] = {
	 -- 键
	key =  4020,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1020,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4021] = {
	 -- 键
	key =  4021,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1021,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4022] = {
	 -- 键
	key =  4022,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1022,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[4023] = {
	 -- 键
	key =  4023,
	 -- 地点名
	name =  "信仰高塔",
	 -- 前置区域
	frontAreaId =  1023,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  10,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  7,
	 -- 事件权重
	eventRate =  {{201,10},{301,10},{401,10}},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5001] = {
	 -- 键
	key =  5001,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5002] = {
	 -- 键
	key =  5002,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5003] = {
	 -- 键
	key =  5003,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5004] = {
	 -- 键
	key =  5004,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5005] = {
	 -- 键
	key =  5005,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5006] = {
	 -- 键
	key =  5006,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[5007] = {
	 -- 键
	key =  5007,
	 -- 地点名
	name =  "公会秘境",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  20007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6001] = {
	 -- 键
	key =  6001,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1001,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6002] = {
	 -- 键
	key =  6002,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1002,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6003] = {
	 -- 键
	key =  6003,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1003,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6004] = {
	 -- 键
	key =  6004,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1004,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6005] = {
	 -- 键
	key =  6005,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1005,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6006] = {
	 -- 键
	key =  6006,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1006,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6007] = {
	 -- 键
	key =  6007,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1007,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6008] = {
	 -- 键
	key =  6008,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1008,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6009] = {
	 -- 键
	key =  6009,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1009,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6010] = {
	 -- 键
	key =  6010,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1010,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6011] = {
	 -- 键
	key =  6011,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1011,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6012] = {
	 -- 键
	key =  6012,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1012,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6013] = {
	 -- 键
	key =  6013,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1013,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6014] = {
	 -- 键
	key =  6014,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1014,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6015] = {
	 -- 键
	key =  6015,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1015,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6016] = {
	 -- 键
	key =  6016,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1016,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6017] = {
	 -- 键
	key =  6017,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1017,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6018] = {
	 -- 键
	key =  6018,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1018,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6019] = {
	 -- 键
	key =  6019,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1019,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6020] = {
	 -- 键
	key =  6020,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1020,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6021] = {
	 -- 键
	key =  6021,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1021,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6022] = {
	 -- 键
	key =  6022,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1022,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[6023] = {
	 -- 键
	key =  6023,
	 -- 地点名
	name =  "深渊试练",
	 -- 前置区域
	frontAreaId =  1023,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  10023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[7001] = {
	 -- 键
	key =  7001,
	 -- 地点名
	name =  "竞技场",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_604.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  0,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  0,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  0,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8001] = {
	 -- 键
	key =  8001,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {101,102},
	 -- 出现首领
	boss =  30001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8002] = {
	 -- 键
	key =  8002,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {201,202},
	 -- 出现首领
	boss =  30002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8003] = {
	 -- 键
	key =  8003,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {301,302},
	 -- 出现首领
	boss =  30003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8004] = {
	 -- 键
	key =  8004,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {401,402},
	 -- 出现首领
	boss =  30004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8005] = {
	 -- 键
	key =  8005,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {501,502},
	 -- 出现首领
	boss =  30005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8006] = {
	 -- 键
	key =  8006,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {601,602},
	 -- 出现首领
	boss =  30006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8007] = {
	 -- 键
	key =  8007,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {701,702},
	 -- 出现首领
	boss =  30007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8008] = {
	 -- 键
	key =  8008,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {801,802},
	 -- 出现首领
	boss =  30008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8009] = {
	 -- 键
	key =  8009,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {901,902},
	 -- 出现首领
	boss =  30009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8010] = {
	 -- 键
	key =  8010,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1001,1002},
	 -- 出现首领
	boss =  30010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8011] = {
	 -- 键
	key =  8011,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1101,1102},
	 -- 出现首领
	boss =  30011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8012] = {
	 -- 键
	key =  8012,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1201,1202},
	 -- 出现首领
	boss =  30012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8013] = {
	 -- 键
	key =  8013,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1301,1302},
	 -- 出现首领
	boss =  30013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8014] = {
	 -- 键
	key =  8014,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1401,1402},
	 -- 出现首领
	boss =  30014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8015] = {
	 -- 键
	key =  8015,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1501,1502},
	 -- 出现首领
	boss =  30015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8016] = {
	 -- 键
	key =  8016,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1601,1602},
	 -- 出现首领
	boss =  30016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8017] = {
	 -- 键
	key =  8017,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1701,1702},
	 -- 出现首领
	boss =  30017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8018] = {
	 -- 键
	key =  8018,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1801,1802},
	 -- 出现首领
	boss =  30018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8019] = {
	 -- 键
	key =  8019,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {1901,1902},
	 -- 出现首领
	boss =  30019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8020] = {
	 -- 键
	key =  8020,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {2001,2002},
	 -- 出现首领
	boss =  30020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8021] = {
	 -- 键
	key =  8021,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {2101,2102},
	 -- 出现首领
	boss =  30021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8022] = {
	 -- 键
	key =  8022,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {2201,2202},
	 -- 出现首领
	boss =  30022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[8023] = {
	 -- 键
	key =  8023,
	 -- 地点名
	name =  "魔物之地",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {2301,2302},
	 -- 出现首领
	boss =  30023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9001] = {
	 -- 键
	key =  9001,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9002] = {
	 -- 键
	key =  9002,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_102.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9003] = {
	 -- 键
	key =  9003,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_103.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_canyon.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9004] = {
	 -- 键
	key =  9004,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9005] = {
	 -- 键
	key =  9005,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_201.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9006] = {
	 -- 键
	key =  9006,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9007] = {
	 -- 键
	key =  9007,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9008] = {
	 -- 键
	key =  9008,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_204.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9009] = {
	 -- 键
	key =  9009,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9010] = {
	 -- 键
	key =  9010,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_302.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9011] = {
	 -- 键
	key =  9011,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9012] = {
	 -- 键
	key =  9012,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_304.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_swamp.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9013] = {
	 -- 键
	key =  9013,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9014] = {
	 -- 键
	key =  9014,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9015] = {
	 -- 键
	key =  9015,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9016] = {
	 -- 键
	key =  9016,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_404.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40016,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9017] = {
	 -- 键
	key =  9017,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40017,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9018] = {
	 -- 键
	key =  9018,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40018,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9019] = {
	 -- 键
	key =  9019,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40019,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9020] = {
	 -- 键
	key =  9020,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40020,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9021] = {
	 -- 键
	key =  9021,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40021,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9022] = {
	 -- 键
	key =  9022,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40022,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[9023] = {
	 -- 键
	key =  9023,
	 -- 地点名
	name =  "公会远征",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  40023,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10001] = {
	 -- 键
	key =  10001,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10002] = {
	 -- 键
	key =  10002,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10003] = {
	 -- 键
	key =  10003,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10004] = {
	 -- 键
	key =  10004,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10005] = {
	 -- 键
	key =  10005,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10006] = {
	 -- 键
	key =  10006,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10007] = {
	 -- 键
	key =  10007,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_303.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_lakes.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[10008] = {
	 -- 键
	key =  10008,
	 -- 地点名
	name =  "每日挑战",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  50008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30001] = {
	 -- 键
	key =  30001,
	 -- 地点名
	name =  "突破boss1",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_503.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_iceLake.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60001,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30002] = {
	 -- 键
	key =  30002,
	 -- 地点名
	name =  "突破boss2",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_502.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_snow.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60002,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30003] = {
	 -- 键
	key =  30003,
	 -- 地点名
	name =  "突破boss3",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_602.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicRiver.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60003,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30004] = {
	 -- 键
	key =  30004,
	 -- 地点名
	name =  "突破boss4",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_403.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_cemetery.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60004,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30005] = {
	 -- 键
	key =  30005,
	 -- 地点名
	name =  "突破boss5",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_301.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_grassland.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60005,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30006] = {
	 -- 键
	key =  30006,
	 -- 地点名
	name =  "突破boss6",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_202.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60006,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30007] = {
	 -- 键
	key =  30007,
	 -- 地点名
	name =  "突破boss7",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_601.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_volcanicForest.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60007,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30008] = {
	 -- 键
	key =  30008,
	 -- 地点名
	name =  "突破boss8",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_104.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60008,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30009] = {
	 -- 键
	key =  30009,
	 -- 地点名
	name =  "突破boss9",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_101.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60009,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30010] = {
	 -- 键
	key =  30010,
	 -- 地点名
	name =  "突破boss10",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_401.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_wilderness.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60010,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30011] = {
	 -- 键
	key =  30011,
	 -- 地点名
	name =  "突破boss11",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_402.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60011,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30012] = {
	 -- 键
	key =  30012,
	 -- 地点名
	name =  "突破boss12",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_501.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60012,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30013] = {
	 -- 键
	key =  30013,
	 -- 地点名
	name =  "突破boss13",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_504.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60013,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30014] = {
	 -- 键
	key =  30014,
	 -- 地点名
	name =  "突破boss14",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_203.png",
	 -- 场景特效
	effect =  "effects/Prefabs/battle_scene_desert.prefab",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60014,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

gAdventurePlace[30015] = {
	 -- 键
	key =  30015,
	 -- 地点名
	name =  "突破boss15",
	 -- 前置区域
	frontAreaId =  0,
	 -- 章节
	chapter =  0,
	 -- 小节
	place =  0,
	 -- 描述
	describe =  "",
	 -- 场景图
	scene =  "uiNew/battleScene/scene_603.png",
	 -- 场景特效
	effect =  "",
	 -- 探索长度
	length =  1,
	 -- 怪物等级范围
	level =  {},
	 -- 怪物数量
	monsterNum =  1,
	 -- 事件权重
	eventRate =  {},
	 -- 出现小怪
	monster =  {},
	 -- 出现首领
	boss =  60015,
	 -- 解锁装备
	equipmentUnlock =  {},
	 -- 格子类型
	blockType =  0,
	 -- 探索进度
	exploreExp =  0,
	 -- 探索次数（一次性）
	exploreCount =  0,
	 -- 探索奖励
	exploreReward =  {},
	 -- 离线金币（分钟）
	offlineGold =  0,
	 -- 在线金币（分钟）
	onlineGold =  0
};

return gAdventurePlace
