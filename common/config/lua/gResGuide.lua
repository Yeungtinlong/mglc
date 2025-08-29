
-- gResGuide.xlsx 资源不足引导表
local gResGuide = {};

-- 数量
gResGuide.count = 90;

-- key数组
gResGuide.keys = {101,102,201,301,302,303,401,402,403,501,502,503,504,505,601,602,603,604,605,701,702,703,704,705,801,802,803,804,805,901,902,903,904,905,1001,1002,1003,1004,1101,1201,1202,1203,1301,1302,1303,1304,1401,1402,1403,1501,1502,1503,1504,1601,1602,1701,1702,1703,1704,1801,1901,1902,2001,2101,2102,2201,2202,2203,2204,2301,2302,2401,2402,2403,2404,2501,2601,2701,2801,2802,2901,2902,2903,2904,3001,3002,3101,3102,3201,3301};




gResGuide[101] = {
	 -- 键
	key =  101,
	 -- 资源名
	name =  "金币",
	 -- 资源id
	resId =  201,
	 -- 获取途径
	path =  "商店",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  1,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[102] = {
	 -- 键
	key =  102,
	 -- 资源名
	name =  "金币",
	 -- 资源id
	resId =  201,
	 -- 获取途径
	path =  "冒险",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {111,112}
};

gResGuide[201] = {
	 -- 键
	key =  201,
	 -- 资源名
	name =  "粉尘",
	 -- 资源id
	resId =  301,
	 -- 获取途径
	path =  "宝箱",
	 -- 途径描述
	pathDesc =  "分解装备",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {105,110}
};

gResGuide[301] = {
	 -- 键
	key =  301,
	 -- 资源名
	name =  "钻石",
	 -- 资源id
	resId =  401,
	 -- 获取途径
	path =  "商店",
	 -- 途径描述
	pathDesc =  "充值",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  2,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[302] = {
	 -- 键
	key =  302,
	 -- 资源名
	name =  "钻石",
	 -- 资源id
	resId =  401,
	 -- 获取途径
	path =  "信仰高塔",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,115,116}
};

gResGuide[303] = {
	 -- 键
	key =  303,
	 -- 资源名
	name =  "钻石",
	 -- 资源id
	resId =  401,
	 -- 获取途径
	path =  "竞技场",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,120,121}
};

gResGuide[401] = {
	 -- 键
	key =  401,
	 -- 资源名
	name =  "体力",
	 -- 资源id
	resId =  501,
	 -- 获取途径
	path =  "商店",
	 -- 途径描述
	pathDesc =  "领取",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[402] = {
	 -- 键
	key =  402,
	 -- 资源名
	name =  "体力",
	 -- 资源id
	resId =  501,
	 -- 获取途径
	path =  "月卡",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  3,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[403] = {
	 -- 键
	key =  403,
	 -- 资源名
	name =  "体力",
	 -- 资源id
	resId =  501,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "领取",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  9,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[501] = {
	 -- 键
	key =  501,
	 -- 资源名
	name =  "卷轴",
	 -- 资源id
	resId =  601,
	 -- 获取途径
	path =  "信仰高塔",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,115,116}
};

gResGuide[502] = {
	 -- 键
	key =  502,
	 -- 资源名
	name =  "卷轴",
	 -- 资源id
	resId =  601,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[503] = {
	 -- 键
	key =  503,
	 -- 资源名
	name =  "卷轴",
	 -- 资源id
	resId =  601,
	 -- 获取途径
	path =  "新手补给",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  6,
	 -- 购买后隐藏跳转
	hide =  1,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[504] = {
	 -- 键
	key =  504,
	 -- 资源名
	name =  "卷轴",
	 -- 资源id
	resId =  601,
	 -- 获取途径
	path =  "爬塔基金",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  7,
	 -- 购买后隐藏跳转
	hide =  1,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[505] = {
	 -- 键
	key =  505,
	 -- 资源名
	name =  "卷轴",
	 -- 资源id
	resId =  601,
	 -- 获取途径
	path =  "公会商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  5,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,145}
};

gResGuide[601] = {
	 -- 键
	key =  601,
	 -- 资源名
	name =  "高级卷轴",
	 -- 资源id
	resId =  602,
	 -- 获取途径
	path =  "宠物派遣",
	 -- 途径描述
	pathDesc =  "前往",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,124}
};

gResGuide[602] = {
	 -- 键
	key =  602,
	 -- 资源名
	name =  "高级卷轴",
	 -- 资源id
	resId =  602,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[603] = {
	 -- 键
	key =  603,
	 -- 资源名
	name =  "高级卷轴",
	 -- 资源id
	resId =  602,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[604] = {
	 -- 键
	key =  604,
	 -- 资源名
	name =  "高级卷轴",
	 -- 资源id
	resId =  602,
	 -- 获取途径
	path =  "爬塔基金",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  7,
	 -- 购买后隐藏跳转
	hide =  1,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[605] = {
	 -- 键
	key =  605,
	 -- 资源名
	name =  "高级卷轴",
	 -- 资源id
	resId =  602,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  5,
	 -- 跳转类型
	jumpType =  10,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[701] = {
	 -- 键
	key =  701,
	 -- 资源名
	name =  "英勇徽章",
	 -- 资源id
	resId =  701,
	 -- 获取途径
	path =  "深渊",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,126}
};

gResGuide[702] = {
	 -- 键
	key =  702,
	 -- 资源名
	name =  "英勇徽章",
	 -- 资源id
	resId =  701,
	 -- 获取途径
	path =  "公会商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,145}
};

gResGuide[703] = {
	 -- 键
	key =  703,
	 -- 资源名
	name =  "英勇徽章",
	 -- 资源id
	resId =  701,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[704] = {
	 -- 键
	key =  704,
	 -- 资源名
	name =  "英勇徽章",
	 -- 资源id
	resId =  701,
	 -- 获取途径
	path =  "皮肤升级基金",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  8,
	 -- 购买后隐藏跳转
	hide =  1,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[705] = {
	 -- 键
	key =  705,
	 -- 资源名
	name =  "英勇徽章",
	 -- 资源id
	resId =  701,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  5,
	 -- 跳转类型
	jumpType =  9,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[801] = {
	 -- 键
	key =  801,
	 -- 资源名
	name =  "高级英勇徽章",
	 -- 资源id
	resId =  711,
	 -- 获取途径
	path =  "竞技场",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,120,121}
};

gResGuide[802] = {
	 -- 键
	key =  802,
	 -- 资源名
	name =  "高级英勇徽章",
	 -- 资源id
	resId =  711,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[803] = {
	 -- 键
	key =  803,
	 -- 资源名
	name =  "高级英勇徽章",
	 -- 资源id
	resId =  711,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[804] = {
	 -- 键
	key =  804,
	 -- 资源名
	name =  "高级英勇徽章",
	 -- 资源id
	resId =  711,
	 -- 获取途径
	path =  "皮肤升级基金",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  8,
	 -- 购买后隐藏跳转
	hide =  1,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[805] = {
	 -- 键
	key =  805,
	 -- 资源名
	name =  "高级英勇徽章",
	 -- 资源id
	resId =  711,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  5,
	 -- 跳转类型
	jumpType =  10,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[901] = {
	 -- 键
	key =  901,
	 -- 资源名
	name =  "强化石",
	 -- 资源id
	resId =  901,
	 -- 获取途径
	path =  "冒险",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {111,112}
};

gResGuide[902] = {
	 -- 键
	key =  902,
	 -- 资源名
	name =  "强化石",
	 -- 资源id
	resId =  901,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  1,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[903] = {
	 -- 键
	key =  903,
	 -- 资源名
	name =  "强化石",
	 -- 资源id
	resId =  901,
	 -- 获取途径
	path =  "公会商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,145}
};

gResGuide[904] = {
	 -- 键
	key =  904,
	 -- 资源名
	name =  "强化石",
	 -- 资源id
	resId =  901,
	 -- 获取途径
	path =  "冒险基金",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  4,
	 -- 购买后隐藏跳转
	hide =  1,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[905] = {
	 -- 键
	key =  905,
	 -- 资源名
	name =  "强化石",
	 -- 资源id
	resId =  901,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  5,
	 -- 跳转类型
	jumpType =  9,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1001] = {
	 -- 键
	key =  1001,
	 -- 资源名
	name =  "洗练符",
	 -- 资源id
	resId =  1101,
	 -- 获取途径
	path =  "公会狩猎",
	 -- 途径描述
	pathDesc =  "挑战",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,148}
};

gResGuide[1002] = {
	 -- 键
	key =  1002,
	 -- 资源名
	name =  "洗练符",
	 -- 资源id
	resId =  1101,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[1003] = {
	 -- 键
	key =  1003,
	 -- 资源名
	name =  "洗练符",
	 -- 资源id
	resId =  1101,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1004] = {
	 -- 键
	key =  1004,
	 -- 资源名
	name =  "洗练符",
	 -- 资源id
	resId =  1101,
	 -- 获取途径
	path =  "公会商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,145}
};

gResGuide[1101] = {
	 -- 键
	key =  1101,
	 -- 资源名
	name =  "玩家经验",
	 -- 资源id
	resId =  1301,
	 -- 获取途径
	path =  "冒险",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {111,112}
};

gResGuide[1201] = {
	 -- 键
	key =  1201,
	 -- 资源名
	name =  "狩猎币",
	 -- 资源id
	resId =  1401,
	 -- 获取途径
	path =  "公会狩猎",
	 -- 途径描述
	pathDesc =  "挑战",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,148}
};

gResGuide[1202] = {
	 -- 键
	key =  1202,
	 -- 资源名
	name =  "狩猎币",
	 -- 资源id
	resId =  1401,
	 -- 获取途径
	path =  "公会任务",
	 -- 途径描述
	pathDesc =  "获取",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,147}
};

gResGuide[1203] = {
	 -- 键
	key =  1203,
	 -- 资源名
	name =  "狩猎币",
	 -- 资源id
	resId =  1401,
	 -- 获取途径
	path =  "公会祈福",
	 -- 途径描述
	pathDesc =  "获取",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,146}
};

gResGuide[1301] = {
	 -- 键
	key =  1301,
	 -- 资源名
	name =  "挑战券",
	 -- 资源id
	resId =  1701,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  11,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1302] = {
	 -- 键
	key =  1302,
	 -- 资源名
	name =  "挑战券",
	 -- 资源id
	resId =  1701,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[1303] = {
	 -- 键
	key =  1303,
	 -- 资源名
	name =  "挑战券",
	 -- 资源id
	resId =  1701,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1304] = {
	 -- 键
	key =  1304,
	 -- 资源名
	name =  "挑战券",
	 -- 资源id
	resId =  1701,
	 -- 获取途径
	path =  "公会商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,145}
};

gResGuide[1401] = {
	 -- 键
	key =  1401,
	 -- 资源名
	name =  "D级宠物蛋",
	 -- 资源id
	resId =  1801,
	 -- 获取途径
	path =  "宠物派遣",
	 -- 途径描述
	pathDesc =  "前往",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,124}
};

gResGuide[1402] = {
	 -- 键
	key =  1402,
	 -- 资源名
	name =  "D级宠物蛋",
	 -- 资源id
	resId =  1801,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[1403] = {
	 -- 键
	key =  1403,
	 -- 资源名
	name =  "D级宠物蛋",
	 -- 资源id
	resId =  1801,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  9,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1501] = {
	 -- 键
	key =  1501,
	 -- 资源名
	name =  "宠物食物",
	 -- 资源id
	resId =  1901,
	 -- 获取途径
	path =  "钓鱼",
	 -- 途径描述
	pathDesc =  "前往",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {111,125}
};

gResGuide[1502] = {
	 -- 键
	key =  1502,
	 -- 资源名
	name =  "宠物食物",
	 -- 资源id
	resId =  1901,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  12,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1503] = {
	 -- 键
	key =  1503,
	 -- 资源名
	name =  "宠物食物",
	 -- 资源id
	resId =  1901,
	 -- 获取途径
	path =  "公会商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,145}
};

gResGuide[1504] = {
	 -- 键
	key =  1504,
	 -- 资源名
	name =  "宠物食物",
	 -- 资源id
	resId =  1901,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1601] = {
	 -- 键
	key =  1601,
	 -- 资源名
	name =  "令牌",
	 -- 资源id
	resId =  2001,
	 -- 获取途径
	path =  "竞技场",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,120,121}
};

gResGuide[1602] = {
	 -- 键
	key =  1602,
	 -- 资源名
	name =  "令牌",
	 -- 资源id
	resId =  2001,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[1701] = {
	 -- 键
	key =  1701,
	 -- 资源名
	name =  "高级令牌",
	 -- 资源id
	resId =  2002,
	 -- 获取途径
	path =  "竞技场",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,120,121}
};

gResGuide[1702] = {
	 -- 键
	key =  1702,
	 -- 资源名
	name =  "高级令牌",
	 -- 资源id
	resId =  2002,
	 -- 获取途径
	path =  "每日商店",
	 -- 途径描述
	pathDesc =  "刷新",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {101,102}
};

gResGuide[1703] = {
	 -- 键
	key =  1703,
	 -- 资源名
	name =  "高级令牌",
	 -- 资源id
	resId =  2002,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1704] = {
	 -- 键
	key =  1704,
	 -- 资源名
	name =  "高级令牌",
	 -- 资源id
	resId =  2002,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  10,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1801] = {
	 -- 键
	key =  1801,
	 -- 资源名
	name =  "聚灵珠",
	 -- 资源id
	resId =  2101,
	 -- 获取途径
	path =  "信仰高塔",
	 -- 途径描述
	pathDesc =  "领取",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,115,117,118}
};

gResGuide[1901] = {
	 -- 键
	key =  1901,
	 -- 资源名
	name =  "王座挑战券",
	 -- 资源id
	resId =  2401,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  13,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[1902] = {
	 -- 键
	key =  1902,
	 -- 资源名
	name =  "王座挑战券",
	 -- 资源id
	resId =  2401,
	 -- 获取途径
	path =  "神秘首领",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,133,134}
};

gResGuide[2001] = {
	 -- 键
	key =  2001,
	 -- 资源名
	name =  "王座积分",
	 -- 资源id
	resId =  2501,
	 -- 获取途径
	path =  "王座之巅",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,128,129}
};

gResGuide[2101] = {
	 -- 键
	key =  2101,
	 -- 资源名
	name =  "王座令牌",
	 -- 资源id
	resId =  2501,
	 -- 获取途径
	path =  "王座之巅",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,128,129}
};

gResGuide[2102] = {
	 -- 键
	key =  2102,
	 -- 资源名
	name =  "王座令牌",
	 -- 资源id
	resId =  2501,
	 -- 获取途径
	path =  "神秘首领",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,133,134}
};

gResGuide[2201] = {
	 -- 键
	key =  2201,
	 -- 资源名
	name =  "进阶王座令牌",
	 -- 资源id
	resId =  2602,
	 -- 获取途径
	path =  "王座之巅",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,128,129,131,132}
};

gResGuide[2202] = {
	 -- 键
	key =  2202,
	 -- 资源名
	name =  "进阶王座令牌",
	 -- 资源id
	resId =  2602,
	 -- 获取途径
	path =  "公会战商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,153,154}
};

gResGuide[2203] = {
	 -- 键
	key =  2203,
	 -- 资源名
	name =  "进阶王座令牌",
	 -- 资源id
	resId =  2602,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2204] = {
	 -- 键
	key =  2204,
	 -- 资源名
	name =  "进阶王座令牌",
	 -- 资源id
	resId =  2602,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  10,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2301] = {
	 -- 键
	key =  2301,
	 -- 资源名
	name =  "传奇挑战券",
	 -- 资源id
	resId =  3101,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  14,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2302] = {
	 -- 键
	key =  2302,
	 -- 资源名
	name =  "传奇挑战券",
	 -- 资源id
	resId =  3101,
	 -- 获取途径
	path =  "神秘首领",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,133,134}
};

gResGuide[2401] = {
	 -- 键
	key =  2401,
	 -- 资源名
	name =  "钓鱼体力",
	 -- 资源id
	resId =  3201,
	 -- 获取途径
	path =  "神秘首领",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,133,134}
};

gResGuide[2402] = {
	 -- 键
	key =  2402,
	 -- 资源名
	name =  "钓鱼体力",
	 -- 资源id
	resId =  3201,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  1,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2403] = {
	 -- 键
	key =  2403,
	 -- 资源名
	name =  "钓鱼体力",
	 -- 资源id
	resId =  3201,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  9,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2404] = {
	 -- 键
	key =  2404,
	 -- 资源名
	name =  "钓鱼体力",
	 -- 资源id
	resId =  3201,
	 -- 获取途径
	path =  "公会战商店",
	 -- 途径描述
	pathDesc =  "兑换",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,153,154}
};

gResGuide[2501] = {
	 -- 键
	key =  2501,
	 -- 资源名
	name =  "远征币",
	 -- 资源id
	resId =  2801,
	 -- 获取途径
	path =  "公会远征",
	 -- 途径描述
	pathDesc =  "挑战",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,150}
};

gResGuide[2601] = {
	 -- 键
	key =  2601,
	 -- 资源名
	name =  "挑战币",
	 -- 资源id
	resId =  3301,
	 -- 获取途径
	path =  "公会战活动",
	 -- 途径描述
	pathDesc =  "参与",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {139,144,153}
};

gResGuide[2701] = {
	 -- 键
	key =  2701,
	 -- 资源名
	name =  "古神挑战券",
	 -- 资源id
	resId =  3101,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  15,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2801] = {
	 -- 键
	key =  2801,
	 -- 资源名
	name =  "精炼碎片",
	 -- 资源id
	resId =  3601,
	 -- 获取途径
	path =  "传奇角斗场",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,135,136}
};

gResGuide[2802] = {
	 -- 键
	key =  2802,
	 -- 资源名
	name =  "精炼碎片",
	 -- 资源id
	resId =  3601,
	 -- 获取途径
	path =  "神秘首领",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,133,134}
};

gResGuide[2901] = {
	 -- 键
	key =  2901,
	 -- 资源名
	name =  "高级精炼碎片",
	 -- 资源id
	resId =  3602,
	 -- 获取途径
	path =  "传奇角斗场",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,135,136}
};

gResGuide[2902] = {
	 -- 键
	key =  2902,
	 -- 资源名
	name =  "高级精炼碎片",
	 -- 资源id
	resId =  3602,
	 -- 获取途径
	path =  "神秘首领",
	 -- 途径描述
	pathDesc =  "战斗",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,133,134}
};

gResGuide[2903] = {
	 -- 键
	key =  2903,
	 -- 资源名
	name =  "高级精炼碎片",
	 -- 资源id
	resId =  3602,
	 -- 获取途径
	path =  "每日礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  3,
	 -- 跳转类型
	jumpType =  5,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[2904] = {
	 -- 键
	key =  2904,
	 -- 资源名
	name =  "高级精炼碎片",
	 -- 资源id
	resId =  3602,
	 -- 获取途径
	path =  "特惠礼包",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  4,
	 -- 跳转类型
	jumpType =  10,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[3001] = {
	 -- 键
	key =  3001,
	 -- 资源名
	name =  "羽翼精华",
	 -- 资源id
	resId =  3701,
	 -- 获取途径
	path =  "羽翼寻宝",
	 -- 途径描述
	pathDesc =  "寻宝",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {105,106,107}
};

gResGuide[3002] = {
	 -- 键
	key =  3002,
	 -- 资源名
	name =  "羽翼精华",
	 -- 资源id
	resId =  3701,
	 -- 获取途径
	path =  "职业乱斗",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,122,123}
};

gResGuide[3101] = {
	 -- 键
	key =  3101,
	 -- 资源名
	name =  "寻宝券",
	 -- 资源id
	resId =  3801,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  17,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[3102] = {
	 -- 键
	key =  3102,
	 -- 资源名
	name =  "寻宝券",
	 -- 资源id
	resId =  3801,
	 -- 获取途径
	path =  "职业乱斗",
	 -- 途径描述
	pathDesc =  "竞技",
	 -- 显示顺序
	order =  2,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {114,122,123}
};

gResGuide[3201] = {
	 -- 键
	key =  3201,
	 -- 资源名
	name =  "职业乱斗券",
	 -- 资源id
	resId =  4001,
	 -- 获取途径
	path =  "商店购买",
	 -- 途径描述
	pathDesc =  "购买",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  16,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {}
};

gResGuide[3301] = {
	 -- 键
	key =  3301,
	 -- 资源名
	name =  "残破之翼碎片",
	 -- 资源id
	resId =  10101,
	 -- 获取途径
	path =  "羽翼寻宝",
	 -- 途径描述
	pathDesc =  "寻宝",
	 -- 显示顺序
	order =  1,
	 -- 跳转类型
	jumpType =  0,
	 -- 购买后隐藏跳转
	hide =  0,
	 -- 引导步骤
	stepGroup =  {105,106,107}
};

return gResGuide
