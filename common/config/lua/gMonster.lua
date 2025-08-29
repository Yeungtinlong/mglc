
-- gMonster.xlsx 怪物表
local gMonster = {};

-- 数量
gMonster.count = 148;

-- key数组
gMonster.keys = {101,102,201,202,301,302,401,402,501,502,601,602,701,702,801,802,901,902,1001,1002,1101,1102,1201,1202,1301,1302,1401,1402,1501,1502,1601,1602,1701,1702,1801,1802,1901,1902,2001,2002,2101,2102,2201,2202,2301,2302,2401,2402,10001,10002,10003,10004,10005,10006,10007,10008,10009,10010,10011,10012,10013,10014,10015,10016,10017,10018,10019,10020,10021,10022,10023,10024,20001,20002,20003,20004,20005,20006,20007,30001,30002,30003,30004,30005,30006,30007,30008,30009,30010,30011,30012,30013,30014,30015,30016,30017,30018,30019,30020,30021,30022,30023,40001,40002,40003,40004,40005,40006,40007,40008,40009,40010,40011,40012,40013,40014,40015,40016,40017,40018,40019,40020,40021,40022,40023,50001,50002,50003,50004,50005,50006,50007,50008,60001,60002,60003,60004,60005,60006,60007,60008,60009,60010,60011,60012,60013,60014,60015};




gMonster[101] = {
	 -- 编号
	id =  101,
	 -- 名字
	name =  "森林恶狼",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_101.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_101.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1011},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.7,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.2,0.1,0,0.3,0,0.03,0.32,0.02,0.28,0.06,0.04,0,-0.4}
};

gMonster[102] = {
	 -- 编号
	id =  102,
	 -- 名字
	name =  "凶残灰狼",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_102.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_102.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1012},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0.3,0.7,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.02,0.23,0.15,0,0.25,0,0.04,0.35,0.03,0.23,0.06,0.04,0,-0.4}
};

gMonster[201] = {
	 -- 编号
	id =  201,
	 -- 名字
	name =  "鱼人战士",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_201.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_201.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1021},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0,0,0.4,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.15,0.19,0,0.3,0,0.1,0.28,0.04,0.3,0.03,0.04,0.06,0,-0.4}
};

gMonster[202] = {
	 -- 编号
	id =  202,
	 -- 名字
	name =  "鱼人猎手",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_202.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_202.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1022},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0,0,0.5,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.25,0,0.15,0,0.25,0.25,0.04,0.33,0.03,0.04,0.06,0,-0.4}
};

gMonster[301] = {
	 -- 编号
	id =  301,
	 -- 名字
	name =  "鹰身魔法师",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_301.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_301.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1031},
	 -- 主要属性比例
	mainAttributeRate =  {0.95,0.95,0,0.7,0.3,0,1},
	 -- 次要属性
	minorAttribute =  {0.3,0.22,0.3,0,0.1,0,0.23,0.22,0.05,0.15,0.07,0.03,0,-0.4}
};

gMonster[302] = {
	 -- 编号
	id =  302,
	 -- 名字
	name =  "鹰身处刑者",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_302.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_302.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1032},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.4,0.6,0,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.2,0.2,0,0.2,0,0.21,0.26,0.06,0.12,0.07,0.03,0,-0.4}
};

gMonster[401] = {
	 -- 编号
	id =  401,
	 -- 名字
	name =  "剧毒蜘蛛",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_401.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_401.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1041},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.7,0,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.28,0.18,0,0.1,0,0.3,0.25,0.08,0.04,0.28,0.08,0.02,0,-0.4}
};

gMonster[402] = {
	 -- 编号
	id =  402,
	 -- 名字
	name =  "结网蜘蛛",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_402.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_402.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1042},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.4,0,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.15,0,0.05,0,0.35,0.23,0.06,0.04,0.32,0.08,0.02,0,-0.4}
};

gMonster[501] = {
	 -- 编号
	id =  501,
	 -- 名字
	name =  "巨牙野猪",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_501.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_501.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1051},
	 -- 主要属性比例
	mainAttributeRate =  {1.08,1.08,0.7,0,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.03,0.35,0,0.3,0.1,0,0.06,0.13,0.35,0.11,0.02,0.08,0,-0.4}
};

gMonster[502] = {
	 -- 编号
	id =  502,
	 -- 名字
	name =  "厚皮野猪",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_502.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_502.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1052},
	 -- 主要属性比例
	mainAttributeRate =  {1.11,1.11,0.6,0,0,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.02,0.33,0,0.15,0.25,0,0.07,0.1,0.4,0.08,0.02,0.08,0,-0.4}
};

gMonster[601] = {
	 -- 编号
	id =  601,
	 -- 名字
	name =  "地精打手",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_601.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_601.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1061},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.3,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.2,0,0,0.3,0.1,0.14,0.19,0.1,0.22,0.04,0.06,0,-0.4}
};

gMonster[602] = {
	 -- 编号
	id =  602,
	 -- 名字
	name =  "地精强盗",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_602.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_602.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1062},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0,0.6,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.15,0.19,0,0,0.25,0.15,0.0800000000000001,0.21,0.1,0.26,0.04,0.06,0,-0.4}
};

gMonster[701] = {
	 -- 编号
	id =  701,
	 -- 名字
	name =  "深渊翼龙",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_701.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_701.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1071},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.37,0.1,0.1,0,0,0.3,0.05,0.33,0.09,0.18,0.07,0.03,0,-0.4}
};

gMonster[702] = {
	 -- 编号
	id =  702,
	 -- 名字
	name =  "近卫翼龙",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_702.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_702.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1072},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0,0.5,0,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.28,0.12,0.05,0,0,0.35,0.06,0.36,0.07,0.16,0.07,0.03,0,-0.4}
};

gMonster[801] = {
	 -- 编号
	id =  801,
	 -- 名字
	name =  "碎石战士",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_801.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_801.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1081},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0.6,0,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.01,0.3,0.3,0.1,0,0,0.0300000000000001,0.08,0.32,0.22,0.03,0.07,0,-0.4}
};

gMonster[802] = {
	 -- 编号
	id =  802,
	 -- 名字
	name =  "碎石猎人",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_802.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_802.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1082},
	 -- 主要属性比例
	mainAttributeRate =  {1.25,1.25,0.4,0,0.6,0,1},
	 -- 次要属性
	minorAttribute =  {0.02,0.18,0.2,0.2,0,0,0.0500000000000001,0.06,0.35,0.19,0.03,0.07,0,-0.4}
};

gMonster[901] = {
	 -- 编号
	id =  901,
	 -- 名字
	name =  "草原灰熊",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_901.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_901.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1091},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.6,0.4,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.09,0.26,0.3,0,0,0.1,0.07,0.25,0.24,0.09,0.02,0.08,0,-0.4}
};

gMonster[902] = {
	 -- 编号
	id =  902,
	 -- 名字
	name =  "狂暴黑熊",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_902.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_902.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1092},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0.7,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.03,0.27,0.15,0,0,0.25,0.05,0.28,0.26,0.06,0.02,0.08,0,-0.4}
};

gMonster[1001] = {
	 -- 编号
	id =  1001,
	 -- 名字
	name =  "巨斧牛头人",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1001.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1001.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1101},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.5,0,0.5,0,1},
	 -- 次要属性
	minorAttribute =  {0.15,0.25,0,0,0.1,0.3,0.31,0.1,0.19,0.05,0.05,0.05,0,-0.4}
};

gMonster[1002] = {
	 -- 编号
	id =  1002,
	 -- 名字
	name =  "重甲牛头人",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1002.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1002.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1102},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.6,0,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.25,0,0,0.2,0.2,0.32,0.07,0.22,0.04,0.05,0.05,0,-0.4}
};

gMonster[1101] = {
	 -- 编号
	id =  1101,
	 -- 名字
	name =  "眼镜毒蛇",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1101.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1101.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1111},
	 -- 主要属性比例
	mainAttributeRate =  {0.95,0.95,0,0,0.7,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.3,0.22,0,0.1,0.3,0,0.23,0.13,0.04,0.25,0.07,0.03,0,-0.4}
};

gMonster[1102] = {
	 -- 编号
	id =  1102,
	 -- 名字
	name =  "残暴毒蛇",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1102.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1102.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1112},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0,0.3,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.21,0.24,0,0.15,0.25,0,0.25,0.09,0.04,0.27,0.07,0.03,0,-0.4}
};

gMonster[1201] = {
	 -- 编号
	id =  1201,
	 -- 名字
	name =  "蜥蜴战士",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1201.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1201.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1121},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.23,0.1,0.3,0,0,0.19,0.15,0.13,0.18,0.06,0.04,0,-0.4}
};

gMonster[1202] = {
	 -- 编号
	id =  1202,
	 -- 名字
	name =  "蜥蜴猎人",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1202.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1202.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1122},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0,0.4,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.25,0.05,0.35,0,0,0.16,0.18,0.09,0.22,0.06,0.04,0,-0.4}
};

gMonster[1301] = {
	 -- 编号
	id =  1301,
	 -- 名字
	name =  "狼人先锋",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1301.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1301.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1131},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.6,0,0,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.17,0.23,0,0.1,0,0.3,0.2,0.11,0.08,0.26,0.05,0.05,0,-0.4}
};

gMonster[1302] = {
	 -- 编号
	id =  1302,
	 -- 名字
	name =  "狼人卫士",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1302.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1302.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1132},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.7,0,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.24,0,0.05,0,0.35,0.19,0.06,0.09,0.31,0.05,0.05,0,-0.4}
};

gMonster[1401] = {
	 -- 编号
	id =  1401,
	 -- 名字
	name =  "蓝血食人魔",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1401.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1401.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1141},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0,0.6,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.12,0.17,0.3,0,0.1,0,0.16,0.15,0.21,0.13,0.03,0.07,0,-0.4}
};

gMonster[1402] = {
	 -- 编号
	id =  1402,
	 -- 名字
	name =  "绿血食人魔",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1402.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1402.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1142},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0,0.5,0.5,0,1},
	 -- 次要属性
	minorAttribute =  {0.06,0.18,0.15,0,0.25,0,0.12,0.12,0.25,0.16,0.03,0.07,0,-0.4}
};

gMonster[1501] = {
	 -- 编号
	id =  1501,
	 -- 名字
	name =  "骷髅步兵",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1501.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1501.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1151},
	 -- 主要属性比例
	mainAttributeRate =  {1.08,1.08,0,0.4,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.22,0,0.3,0,0.1,0.09,0.32,0.21,0.03,0.02,0.08,0,-0.4}
};

gMonster[1502] = {
	 -- 编号
	id =  1502,
	 -- 名字
	name =  "骷髅斥候",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1502.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1502.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1152},
	 -- 主要属性比例
	mainAttributeRate =  {1.13,1.13,0,0.3,0,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.07,0.25,0,0.2,0,0.2,0.0300000000000001,0.35,0.24,0.03,0.02,0.08,0,-0.4}
};

gMonster[1601] = {
	 -- 编号
	id =  1601,
	 -- 名字
	name =  "念力原始人",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1601.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1601.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1161},
	 -- 主要属性比例
	mainAttributeRate =  {0.9,0.9,0.5,0,0.5,0,1},
	 -- 次要属性
	minorAttribute =  {0.36,0.23,0.1,0,0.3,0,0.3,0.07,0.15,0.13,0.07,0.03,0,-0.4}
};

gMonster[1602] = {
	 -- 编号
	id =  1602,
	 -- 名字
	name =  "石矛原始人",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1602.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1602.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1162},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.7,0,0.3,0,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.2,0.15,0,0.25,0,0.37,0.05,0.12,0.11,0.07,0.03,0,-0.4}
};

gMonster[1701] = {
	 -- 编号
	id =  1701,
	 -- 名字
	name =  "剑齿虎前哨",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1701.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1701.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1171},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.5,0,0,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.11,0.23,0.3,0.1,0,0,0.08,0.35,0.16,0.06,0.06,0.04,0,-0.4}
};

gMonster[1702] = {
	 -- 编号
	id =  1702,
	 -- 名字
	name =  "剑齿虎护卫",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1702.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1702.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1172},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0.7,0,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.25,0.25,0.15,0,0,0.06,0.32,0.21,0.06,0.06,0.04,0,-0.4}
};

gMonster[1801] = {
	 -- 编号
	id =  1801,
	 -- 名字
	name =  "冰锤雪怪",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1801.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1801.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1181},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0,0.4,0.6,0,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.3,0.1,0,0.3,0,0.19,0.08,0.32,0.06,0.02,0.08,0,-0.4}
};

gMonster[1802] = {
	 -- 编号
	id =  1802,
	 -- 名字
	name =  "尖冰雪怪",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1802.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1802.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1182},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0,0.3,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.04,0.32,0.2,0,0.2,0,0.18,0.07,0.35,0.05,0.02,0.08,0,-0.4}
};

gMonster[1901] = {
	 -- 编号
	id =  1901,
	 -- 名字
	name =  "鱼人守卫",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1901.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1901.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1191},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0,0.4,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.07,0.23,0,0,0.1,0.3,0.11,0.13,0.25,0.16,0.03,0.07,0,-0.4}
};

gMonster[1902] = {
	 -- 编号
	id =  1902,
	 -- 名字
	name =  "鱼人杀手",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_1902.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1902.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1192},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.02,0.24,0,0,0.25,0.15,0.06,0.09,0.28,0.22,0.03,0.07,0,-0.4}
};

gMonster[2001] = {
	 -- 编号
	id =  2001,
	 -- 名字
	name =  "冰霜巨龙",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2001.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2001.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1201},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.3,0,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.2,0,0.3,0,0.1,0.2,0.25,0.12,0.08,0.07,0.03,0,-0.4}
};

gMonster[2002] = {
	 -- 编号
	id =  2002,
	 -- 名字
	name =  "翡翠巨龙",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2002.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2002.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1202},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.2,0,0.8,0,1},
	 -- 次要属性
	minorAttribute =  {0.18,0.22,0,0.35,0,0.05,0.25,0.27,0.06,0.07,0.07,0.03,0,-0.4}
};

gMonster[2101] = {
	 -- 编号
	id =  2101,
	 -- 名字
	name =  "幽灵士兵",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2101.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2101.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1211},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0,0,0.4,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.15,0.25,0,0.3,0,0.1,0.15,0.11,0.05,0.34,0.05,0.05,0,-0.4}
};

gMonster[2102] = {
	 -- 编号
	id =  2102,
	 -- 名字
	name =  "幽灵刀斧手",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2102.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2102.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1212},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0,0,0.7,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.06,0.29,0,0.25,0,0.15,0.16,0.06,0.05,0.38,0.05,0.05,0,-0.4}
};

gMonster[2201] = {
	 -- 编号
	id =  2201,
	 -- 名字
	name =  "火焰守护者",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2201.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2201.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1221},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0.7,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.03,0.27,0.1,0,0.3,0,0.07,0.24,0.26,0.08,0.04,0.06,0,-0.4}
};

gMonster[2202] = {
	 -- 编号
	id =  2202,
	 -- 名字
	name =  "烈焰守护者",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2202.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2202.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1222},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0.3,0.7,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.02,0.23,0.25,0,0.15,0,0.05,0.28,0.26,0.06,0.04,0.06,0,-0.4}
};

gMonster[2301] = {
	 -- 编号
	id =  2301,
	 -- 名字
	name =  "邪恶飞龙",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2301.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2301.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1231},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.23,0.22,0.3,0.1,0,0,0.04,0.35,0.08,0.18,0.08,0.02,0,-0.4}
};

gMonster[2302] = {
	 -- 编号
	id =  2302,
	 -- 名字
	name =  "炽焰飞龙",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2302.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2302.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1232},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0,0.6,0,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.15,0.25,0.35,0.05,0,0,0.05,0.37,0.05,0.18,0.08,0.02,0,-0.4}
};

gMonster[2401] = {
	 -- 编号
	id =  2401,
	 -- 名字
	name =  "炼狱使魔",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2401.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2401.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1241},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.3,0.3,0.3,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.26,0.15,0.15,0.15,0.15,0.26,0.24,0.08,0.07,0.06,0.04,0,-0.4}
};

gMonster[2402] = {
	 -- 编号
	id =  2402,
	 -- 名字
	name =  "炼狱魔将",
	 -- 类型
	type =  1,
	 -- 头像
	head =  "unit/monster/monsterHead_2402.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2402.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1242},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.3,0.3,0.3,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.09,0.26,0.15,0.15,0.15,0.15,0.25,0.28,0.07,0.05,0.06,0.04,0,-0.4}
};

gMonster[10001] = {
	 -- 编号
	id =  10001,
	 -- 名字
	name =  "狼王恩佐斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1013,1014},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0.9,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.3,0.3,0,0.45,0,0.03,0.35,0.02,0.3,0.06,0.04,0,-0.4}
};

gMonster[10002] = {
	 -- 编号
	id =  10002,
	 -- 名字
	name =  "猎杀者伊顿",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1023,1024},
	 -- 主要属性比例
	mainAttributeRate =  {2.2,2,0,0,0.5,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.32,0,0.5,0,0.25,0.31,0.04,0.3,0.05,0.04,0.06,0,-0.4}
};

gMonster[10003] = {
	 -- 编号
	id =  10003,
	 -- 名字
	name =  "鹰身拉沙德",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1033,1034},
	 -- 主要属性比例
	mainAttributeRate =  {1.9,2,0.2,0.7,0.3,0,1},
	 -- 次要属性
	minorAttribute =  {0.32,0.27,0.45,0,0.3,0,0.26,0.24,0.05,0.15,0.07,0.03,0,-0.4}
};

gMonster[10004] = {
	 -- 编号
	id =  10004,
	 -- 名字
	name =  "毒后霍特西",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1043,1044},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0.4,0,0.2,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.26,0.26,0,0.35,0,0.4,0.28,0.08,0.04,0.3,0.08,0.02,0,-0.4}
};

gMonster[10005] = {
	 -- 编号
	id =  10005,
	 -- 名字
	name =  "猎头者韦斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1053,1054},
	 -- 主要属性比例
	mainAttributeRate =  {2.15,2,0.6,0,0.3,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.41,0,0.45,0.3,0,0.06,0.16,0.37,0.11,0.02,0.08,0,-0.4}
};

gMonster[10006] = {
	 -- 编号
	id =  10006,
	 -- 名字
	name =  "国王帕格利",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1063,1064},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0.2,0.5,0.5,0,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.3,0,0,0.4,0.35,0.14,0.19,0.1,0.27,0.04,0.06,0,-0.4}
};

gMonster[10007] = {
	 -- 编号
	id =  10007,
	 -- 名字
	name =  "恶龙伊斯特",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1073,1074},
	 -- 主要属性比例
	mainAttributeRate =  {1.95,2,0,0.8,0,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.24,0.32,0.3,0,0,0.45,0.05,0.36,0.09,0.2,0.07,0.03,0,-0.4}
};

gMonster[10008] = {
	 -- 编号
	id =  10008,
	 -- 名字
	name =  "撼地者拉蒙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1083,1084},
	 -- 主要属性比例
	mainAttributeRate =  {2.3,2,1,0,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.32,0.5,0.25,0,0,0.0300000000000001,0.08,0.36,0.23,0.03,0.07,0,-0.4}
};

gMonster[10009] = {
	 -- 编号
	id =  10009,
	 -- 名字
	name =  "熊王卡尔斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1093,1094},
	 -- 主要属性比例
	mainAttributeRate =  {2.2,2,0.7,0.5,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.11,0.3,0.45,0,0,0.3,0.07,0.27,0.27,0.09,0.02,0.08,0,-0.4}
};

gMonster[10010] = {
	 -- 编号
	id =  10010,
	 -- 名字
	name =  "酋长斯帕克",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1103,1104},
	 -- 主要属性比例
	mainAttributeRate =  {2.1,2,0.6,0,0.4,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.38,0,0,0.3,0.45,0.34,0.1,0.21,0.05,0.05,0.05,0,-0.4}
};

gMonster[10011] = {
	 -- 编号
	id =  10011,
	 -- 名字
	name =  "毒妖美杜莎",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1113,1114},
	 -- 主要属性比例
	mainAttributeRate =  {1.95,2,0,0,0.5,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.31,0.24,0,0.25,0.5,0,0.25,0.13,0.04,0.28,0.07,0.03,0,-0.4}
};

gMonster[10012] = {
	 -- 编号
	id =  10012,
	 -- 名字
	name =  "长牙达迪安",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1123,1124},
	 -- 主要属性比例
	mainAttributeRate =  {2.1,2,0,0.4,0.2,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.33,0.35,0.4,0,0,0.19,0.17,0.13,0.21,0.06,0.04,0,-0.4}
};

gMonster[10013] = {
	 -- 编号
	id =  10013,
	 -- 名字
	name =  "啸月首领",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1133,1134},
	 -- 主要属性比例
	mainAttributeRate =  {2.05,2,0.4,0,0.2,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.18,0.31,0,0.25,0,0.5,0.25,0.11,0.08,0.26,0.05,0.05,0,-0.4}
};

gMonster[10014] = {
	 -- 编号
	id =  10014,
	 -- 名字
	name =  "刀疤爆裂魔",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1143,1144},
	 -- 主要属性比例
	mainAttributeRate =  {2.08,2,0,0.4,0.6,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.25,0.4,0,0.35,0,0.16,0.15,0.26,0.13,0.03,0.07,0,-0.4}
};

gMonster[10015] = {
	 -- 编号
	id =  10015,
	 -- 名字
	name =  "骷髅百夫长",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1153,1154},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0,0.5,0,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.44,0,0.45,0,0.3,0.09,0.35,0.23,0.03,0.02,0.08,0,-0.4}
};

gMonster[10016] = {
	 -- 编号
	id =  10016,
	 -- 名字
	name =  "赤角巫王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1163,1164},
	 -- 主要属性比例
	mainAttributeRate =  {2.1,2,0.8,0.2,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.16,0.3,0.3,0,0.45,0,0.33,0.07,0.17,0.13,0.07,0.03,0,-0.4}
};

gMonster[10017] = {
	 -- 编号
	id =  10017,
	 -- 名字
	name =  "蓝齿撕裂者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1173,1174},
	 -- 主要属性比例
	mainAttributeRate =  {2.14,2,0.6,0,0.2,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.16,0.28,0.45,0.3,0,0,0.08,0.38,0.18,0.06,0.06,0.04,0,-0.4}
};

gMonster[10018] = {
	 -- 编号
	id =  10018,
	 -- 名字
	name =  "零度狂战士",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1183,1184},
	 -- 主要属性比例
	mainAttributeRate =  {2.18,2,0.2,0.3,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.07,0.36,0.3,0,0.45,0,0.22,0.08,0.34,0.06,0.02,0.08,0,-0.4}
};

gMonster[10019] = {
	 -- 编号
	id =  10019,
	 -- 名字
	name =  "水域主宰",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1193,1194},
	 -- 主要属性比例
	mainAttributeRate =  {2.32,2,0,0.7,0.2,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.3,0,0,0.25,0.5,0.11,0.13,0.29,0.17,0.03,0.07,0,-0.4}
};

gMonster[10020] = {
	 -- 编号
	id =  10020,
	 -- 名字
	name =  "冰霜支配者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1203,1204},
	 -- 主要属性比例
	mainAttributeRate =  {2.05,2,0.2,0,0.8,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.27,0,0.4,0,0.35,0.23,0.27,0.12,0.08,0.07,0.03,0,-0.4}
};

gMonster[10021] = {
	 -- 编号
	id =  10021,
	 -- 名字
	name =  "亡灵君主",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1213,1214},
	 -- 主要属性比例
	mainAttributeRate =  {2.15,2,0.2,0,0.4,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.18,0.25,0,0.45,0,0.3,0.15,0.12,0.05,0.38,0.05,0.05,0,-0.4}
};

gMonster[10022] = {
	 -- 编号
	id =  10022,
	 -- 名字
	name =  "刺甲火晶王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1223,1224},
	 -- 主要属性比例
	mainAttributeRate =  {2.2,2,0.3,0.7,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.07,0.35,0.3,0,0.45,0,0.07,0.28,0.27,0.08,0.04,0.06,0,-0.4}
};

gMonster[10023] = {
	 -- 编号
	id =  10023,
	 -- 名字
	name =  "焚天巨龙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1233,1234},
	 -- 主要属性比例
	mainAttributeRate =  {2.05,2,0,0.9,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.24,0.4,0.35,0,0,0.04,0.37,0.08,0.21,0.08,0.02,0,-0.4}
};

gMonster[10024] = {
	 -- 编号
	id =  10024,
	 -- 名字
	name =  "炼狱之主",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1243,1244},
	 -- 主要属性比例
	mainAttributeRate =  {2.03,2,0.4,0.4,0.4,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.2,0.3,0.25,0.25,0.25,0.25,0.28,0.27,0.08,0.07,0.06,0.04,0,-0.4}
};

gMonster[20001] = {
	 -- 编号
	id =  20001,
	 -- 名字
	name =  "[猎]鹰身拉沙德",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2011,2012,2013},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.2,0.6,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.3,0.3,0.5,0,0.35,0.15,0.26,0.24,0.05,0.15,0.07,0.03,0,-0.4}
};

gMonster[20002] = {
	 -- 编号
	id =  20002,
	 -- 名字
	name =  "[猎]国王帕格利",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2021,2022,2023},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.2,0.4,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.27,0.33,0,0.15,0.5,0.35,0.14,0.19,0.1,0.27,0.04,0.06,0,-0.4}
};

gMonster[20003] = {
	 -- 编号
	id =  20003,
	 -- 名字
	name =  "[猎]酋长斯帕克",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2031,2032,2033},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.5,0,0.3,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.19,0.42,0.15,0,0.35,0.5,0.34,0.1,0.21,0.05,0.05,0.05,0,-0.4}
};

gMonster[20004] = {
	 -- 编号
	id =  20004,
	 -- 名字
	name =  "[猎]骷髅百夫长",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2041,2042,2043},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.4,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.16,0.45,0.35,0.5,0,0.15,0.09,0.35,0.23,0.03,0.02,0.08,0,-0.4}
};

gMonster[20005] = {
	 -- 编号
	id =  20005,
	 -- 名字
	name =  "[猎]水域主宰",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2051,2052,2053},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.6,0.2,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.35,0.35,0.5,0.15,0,0.11,0.13,0.29,0.17,0.03,0.07,0,-0.4}
};

gMonster[20006] = {
	 -- 编号
	id =  20006,
	 -- 名字
	name =  "[猎]焚天巨龙",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_2303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2061,2062,2063},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.8,0,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.3,0.3,0.5,0.35,0,0.15,0.04,0.37,0.08,0.21,0.08,0.02,0,-0.4}
};

gMonster[20007] = {
	 -- 编号
	id =  20007,
	 -- 名字
	name =  "[猎]蓝齿撕裂者",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {2071,2072,2073},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.5,0,0.2,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.24,0.36,0,0.15,0.35,0.5,0.08,0.38,0.18,0.06,0.06,0.04,0,-0.4}
};

gMonster[30001] = {
	 -- 编号
	id =  30001,
	 -- 名字
	name =  "[魔]狼王恩佐斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1013,1014,1015},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.8,0.2,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.3,0.3,0,0.45,0,0.03,0.35,0.02,0.3,0.06,0.04,0,-0.4}
};

gMonster[30002] = {
	 -- 编号
	id =  30002,
	 -- 名字
	name =  "[魔]猎杀者伊顿",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1023,1024,1025},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0,0,0.4,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.32,0,0.5,0,0.25,0.31,0.04,0.3,0.05,0.04,0.06,0,-0.4}
};

gMonster[30003] = {
	 -- 编号
	id =  30003,
	 -- 名字
	name =  "[魔]鹰身拉沙德",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1033,1034,1035},
	 -- 主要属性比例
	mainAttributeRate =  {0.9,0.9,0.2,0.6,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.32,0.27,0.45,0,0.3,0,0.26,0.24,0.05,0.15,0.07,0.03,0,-0.4}
};

gMonster[30004] = {
	 -- 编号
	id =  30004,
	 -- 名字
	name =  "[魔]毒后霍特西",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1043,1044,1045},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.3,0,0.2,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.26,0.26,0,0.35,0,0.4,0.28,0.08,0.04,0.3,0.08,0.02,0,-0.4}
};

gMonster[30005] = {
	 -- 编号
	id =  30005,
	 -- 名字
	name =  "[魔]猎头者韦斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1053,1054,1055},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0.5,0,0.2,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.41,0,0.45,0.3,0,0.06,0.16,0.37,0.11,0.02,0.08,0,-0.4}
};

gMonster[30006] = {
	 -- 编号
	id =  30006,
	 -- 名字
	name =  "[魔]国王帕格利",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1063,1064,1065},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.2,0.4,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.3,0,0,0.4,0.35,0.14,0.19,0.1,0.27,0.04,0.06,0,-0.4}
};

gMonster[30007] = {
	 -- 编号
	id =  30007,
	 -- 名字
	name =  "[魔]恶龙伊斯特",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1073,1074,1075},
	 -- 主要属性比例
	mainAttributeRate =  {0.95,0.95,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.24,0.32,0.3,0,0,0.45,0.05,0.36,0.09,0.2,0.07,0.03,0,-0.4}
};

gMonster[30008] = {
	 -- 编号
	id =  30008,
	 -- 名字
	name =  "[魔]撼地者拉蒙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1083,1084,1085},
	 -- 主要属性比例
	mainAttributeRate =  {1.3,1.3,0.9,0,0.1,0,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.32,0.5,0.25,0,0,0.0300000000000001,0.08,0.36,0.23,0.03,0.07,0,-0.4}
};

gMonster[30009] = {
	 -- 编号
	id =  30009,
	 -- 名字
	name =  "[魔]熊王卡尔斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1093,1094,1095},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0.6,0.4,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.11,0.3,0.45,0,0,0.3,0.07,0.27,0.27,0.09,0.02,0.08,0,-0.4}
};

gMonster[30010] = {
	 -- 编号
	id =  30010,
	 -- 名字
	name =  "[魔]酋长斯帕克",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1103,1104,1105},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.5,0,0.4,0.1,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.38,0,0,0.3,0.45,0.34,0.1,0.21,0.05,0.05,0.05,0,-0.4}
};

gMonster[30011] = {
	 -- 编号
	id =  30011,
	 -- 名字
	name =  "[魔]毒妖美杜莎",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1113,1114,1115},
	 -- 主要属性比例
	mainAttributeRate =  {0.95,0.95,0,0,0.4,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.31,0.24,0,0.25,0.5,0,0.25,0.13,0.04,0.28,0.07,0.03,0,-0.4}
};

gMonster[30012] = {
	 -- 编号
	id =  30012,
	 -- 名字
	name =  "[魔]长牙达迪安",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1123,1124,1125},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0,0.3,0.2,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.33,0.35,0.4,0,0,0.19,0.17,0.13,0.21,0.06,0.04,0,-0.4}
};

gMonster[30013] = {
	 -- 编号
	id =  30013,
	 -- 名字
	name =  "[魔]啸月首领",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1133,1134,1135},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.3,0,0.2,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.18,0.31,0,0.25,0,0.5,0.25,0.11,0.08,0.26,0.05,0.05,0,-0.4}
};

gMonster[30014] = {
	 -- 编号
	id =  30014,
	 -- 名字
	name =  "[魔]刀疤爆裂魔",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1143,1144,1145},
	 -- 主要属性比例
	mainAttributeRate =  {1.08,1.08,0,0.4,0.5,0.1,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.25,0.4,0,0.35,0,0.16,0.15,0.26,0.13,0.03,0.07,0,-0.4}
};

gMonster[30015] = {
	 -- 编号
	id =  30015,
	 -- 名字
	name =  "[魔]骷髅百夫长",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1153,1154,1155},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.4,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.44,0,0.45,0,0.3,0.09,0.35,0.23,0.03,0.02,0.08,0,-0.4}
};

gMonster[30016] = {
	 -- 编号
	id =  30016,
	 -- 名字
	name =  "[魔]赤角巫王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1163,1164,1165},
	 -- 主要属性比例
	mainAttributeRate =  {1.1,1.1,0.7,0.2,0.1,0,1},
	 -- 次要属性
	minorAttribute =  {0.16,0.3,0.3,0,0.45,0,0.33,0.07,0.17,0.13,0.07,0.03,0,-0.4}
};

gMonster[30017] = {
	 -- 编号
	id =  30017,
	 -- 名字
	name =  "[魔]蓝齿撕裂者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1173,1174,1175},
	 -- 主要属性比例
	mainAttributeRate =  {1.14,1.14,0.5,0,0.2,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.16,0.28,0.45,0.3,0,0,0.08,0.38,0.18,0.06,0.06,0.04,0,-0.4}
};

gMonster[30018] = {
	 -- 编号
	id =  30018,
	 -- 名字
	name =  "[魔]零度狂战士",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1183,1184,1185},
	 -- 主要属性比例
	mainAttributeRate =  {1.18,1.18,0.2,0.2,0.6,0,1},
	 -- 次要属性
	minorAttribute =  {0.07,0.36,0.3,0,0.45,0,0.22,0.08,0.34,0.06,0.02,0.08,0,-0.4}
};

gMonster[30019] = {
	 -- 编号
	id =  30019,
	 -- 名字
	name =  "[魔]水域主宰",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1193,1194,1195},
	 -- 主要属性比例
	mainAttributeRate =  {1.32,1.32,0,0.6,0.1,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.05,0.3,0,0,0.25,0.5,0.11,0.13,0.29,0.17,0.03,0.07,0,-0.4}
};

gMonster[30020] = {
	 -- 编号
	id =  30020,
	 -- 名字
	name =  "[魔]冰霜支配者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1203,1204,1205},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0.2,0,0.7,0.1,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.27,0,0.4,0,0.35,0.23,0.27,0.12,0.08,0.07,0.03,0,-0.4}
};

gMonster[30021] = {
	 -- 编号
	id =  30021,
	 -- 名字
	name =  "[魔]亡灵君主",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1213,1214,1215},
	 -- 主要属性比例
	mainAttributeRate =  {1.15,1.15,0.2,0,0.3,0.5,1},
	 -- 次要属性
	minorAttribute =  {0.18,0.25,0,0.45,0,0.3,0.15,0.12,0.05,0.38,0.05,0.05,0,-0.4}
};

gMonster[30022] = {
	 -- 编号
	id =  30022,
	 -- 名字
	name =  "[魔]刺甲火晶王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1223,1224,1225},
	 -- 主要属性比例
	mainAttributeRate =  {1.2,1.2,0.3,0.6,0.1,0,1},
	 -- 次要属性
	minorAttribute =  {0.07,0.35,0.3,0,0.45,0,0.07,0.28,0.27,0.08,0.04,0.06,0,-0.4}
};

gMonster[30023] = {
	 -- 编号
	id =  30023,
	 -- 名字
	name =  "[魔]焚天巨龙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1233,1234,1235},
	 -- 主要属性比例
	mainAttributeRate =  {1.05,1.05,0,0.8,0,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.25,0.24,0.4,0.35,0,0,0.04,0.37,0.08,0.21,0.08,0.02,0,-0.4}
};

gMonster[40001] = {
	 -- 编号
	id =  40001,
	 -- 名字
	name =  "[征]狼王恩佐斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1013,1014,1015},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.8,0.2,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.35,0.99,0.9,0.6,0,0,0.05,0.3,0.05,0.3,0.16,0.14,0,-0.4}
};

gMonster[40002] = {
	 -- 编号
	id =  40002,
	 -- 名字
	name =  "[征]猎杀者伊顿",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1023,1024,1025},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0,0.7,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.25,1.09,0,0,1,0.5,0.31,0.04,0.3,0.05,0.14,0.16,0,-0.4}
};

gMonster[40003] = {
	 -- 编号
	id =  40003,
	 -- 名字
	name =  "[征]鹰身拉沙德",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1033,1034,1035},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.6,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.5,0.82,0,0.9,0.6,0,0.26,0.24,0.05,0.15,0.17,0.13,0,-0.4}
};

gMonster[40004] = {
	 -- 编号
	id =  40004,
	 -- 名字
	name =  "[征]毒后霍特西",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1043,1044,1045},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.3,0,0,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.41,0.86,0.7,0,0,0.8,0.28,0.08,0.04,0.3,0.18,0.12,0,-0.4}
};

gMonster[40005] = {
	 -- 编号
	id =  40005,
	 -- 名字
	name =  "[征]猎头者韦斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1053,1054,1055},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.7,0,0.3,0,1},
	 -- 次要属性
	minorAttribute =  {0.2,1.3,0.9,0,0.6,0,0.06,0.16,0.37,0.11,0.12,0.18,0,-0.4}
};

gMonster[40006] = {
	 -- 编号
	id =  40006,
	 -- 名字
	name =  "[征]国王帕格利",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1063,1064,1065},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0,0.6,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.36,0.99,0,0,0.8,0.7,0.14,0.19,0.1,0.27,0.14,0.16,0,-0.4}
};

gMonster[40007] = {
	 -- 编号
	id =  40007,
	 -- 名字
	name =  "[征]恶龙伊斯特",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1073,1074,1075},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.36,1.03,0,0.9,0,0.6,0.05,0.36,0.09,0.2,0.17,0.13,0,-0.4}
};

gMonster[40008] = {
	 -- 编号
	id =  40008,
	 -- 名字
	name =  "[征]撼地者拉蒙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1083,1084,1085},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.9,0.1,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.21,1.2,1,0.5,0,0,0.0300000000000001,0.08,0.36,0.23,0.13,0.17,0,-0.4}
};

gMonster[40009] = {
	 -- 编号
	id =  40009,
	 -- 名字
	name =  "[征]熊王卡尔斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1093,1094,1095},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.6,0.4,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.26,1.1,0.9,0.6,0,0,0.07,0.27,0.27,0.09,0.12,0.18,0,-0.4}
};

gMonster[40010] = {
	 -- 编号
	id =  40010,
	 -- 名字
	name =  "[征]酋长斯帕克",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1103,1104,1105},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.3,0,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.29,1.15,0.6,0,0.9,0,0.34,0.1,0.21,0.05,0.15,0.15,0,-0.4}
};

gMonster[40011] = {
	 -- 编号
	id =  40011,
	 -- 名字
	name =  "[征]毒妖美杜莎",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1113,1114,1115},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0,0.1,0.9,1},
	 -- 次要属性
	minorAttribute =  {0.48,0.79,0,0,0.5,1,0.25,0.13,0.04,0.28,0.17,0.13,0,-0.4}
};

gMonster[40012] = {
	 -- 编号
	id =  40012,
	 -- 名字
	name =  "[征]长牙达迪安",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1123,1124,1125},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.26,1.09,0,0.8,0,0.7,0.19,0.17,0.13,0.21,0.16,0.14,0,-0.4}
};

gMonster[40013] = {
	 -- 编号
	id =  40013,
	 -- 名字
	name =  "[征]啸月首领",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1133,1134,1135},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.8,0,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.29,1.02,1,0,0.5,0,0.25,0.11,0.08,0.26,0.15,0.15,0,-0.4}
};

gMonster[40014] = {
	 -- 编号
	id =  40014,
	 -- 名字
	name =  "[征]刀疤爆裂魔",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1143,1144,1145},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.4,0,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.42,0.85,0,0.7,0,0.8,0.16,0.15,0.26,0.13,0.13,0.17,0,-0.4}
};

gMonster[40015] = {
	 -- 编号
	id =  40015,
	 -- 名字
	name =  "[征]骷髅百夫长",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1153,1154,1155},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.3,0,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.21,1.25,0.6,0,0.9,0,0.09,0.35,0.23,0.03,0.12,0.18,0,-0.4}
};

gMonster[40016] = {
	 -- 编号
	id =  40016,
	 -- 名字
	name =  "[征]赤角巫王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1163,1164,1165},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.33,0.99,0,0.9,0,0.6,0.33,0.07,0.17,0.13,0.17,0.13,0,-0.4}
};

gMonster[40017] = {
	 -- 编号
	id =  40017,
	 -- 名字
	name =  "[征]蓝齿撕裂者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1173,1174,1175},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0,0.3,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.3,1.1,0,0,0.6,0.9,0.08,0.38,0.18,0.06,0.16,0.14,0,-0.4}
};

gMonster[40018] = {
	 -- 编号
	id =  40018,
	 -- 名字
	name =  "[征]零度狂战士",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1183,1184,1185},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.3,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.24,1.19,0,0.6,0.9,0,0.22,0.08,0.34,0.06,0.12,0.18,0,-0.4}
};

gMonster[40019] = {
	 -- 编号
	id =  40019,
	 -- 名字
	name =  "[征]水域主宰",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1193,1194,1195},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.6,0,0.4,0,1},
	 -- 次要属性
	minorAttribute =  {0.23,1.13,1,0,0.5,0,0.11,0.13,0.29,0.17,0.13,0.17,0,-0.4}
};

gMonster[40020] = {
	 -- 编号
	id =  40020,
	 -- 名字
	name =  "[征]冰霜支配者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1203,1204,1205},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.1,0,0.9,0,1},
	 -- 次要属性
	minorAttribute =  {0.36,0.92,0.7,0,0.8,0,0.23,0.27,0.12,0.08,0.17,0.13,0,-0.4}
};

gMonster[40021] = {
	 -- 编号
	id =  40021,
	 -- 名字
	name =  "[征]亡灵君主",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1213,1214,1215},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.7,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.3,1,0.9,0.6,0,0,0.15,0.12,0.05,0.38,0.15,0.15,0,-0.4}
};

gMonster[40022] = {
	 -- 编号
	id =  40022,
	 -- 名字
	name =  "[征]刺甲火晶王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1223,1224,1225},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.8,0,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.28,1.06,0,0.9,0,0.6,0.07,0.28,0.27,0.08,0.14,0.16,0,-0.4}
};

gMonster[40023] = {
	 -- 编号
	id =  40023,
	 -- 名字
	name =  "[征]焚天巨龙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1233,1234,1235},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.1,0.9,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.42,0.85,0.7,0.8,0,0,0.04,0.37,0.08,0.21,0.18,0.12,0,-0.4}
};

gMonster[50001] = {
	 -- 编号
	id =  50001,
	 -- 名字
	name =  "[秘]恶龙伊斯特",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3011,3012,3013},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.7,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.36,1.03,0.4,0.5,0.25,0.35,0.05,0.36,0.09,0.2,0.17,0.13,0,-0.4}
};

gMonster[50002] = {
	 -- 编号
	id =  50002,
	 -- 名字
	name =  "[秘]啸月首领",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3021,3022,3023},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.8,0,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.29,1.02,0.4,0,0.5,0.6,0.25,0.11,0.08,0.26,0.15,0.15,0,-0.4}
};

gMonster[50003] = {
	 -- 编号
	id =  50003,
	 -- 名字
	name =  "[秘]熊王卡尔斯",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3031,3032,3033},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.6,0.4,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.26,1.1,0.5,0.65,0.35,0,0.07,0.27,0.27,0.09,0.12,0.18,0,-0.4}
};

gMonster[50004] = {
	 -- 编号
	id =  50004,
	 -- 名字
	name =  "[秘]零度狂战士",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3041,3042,3043},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.3,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.24,1.19,0.8,0.1,0.6,0,0.22,0.08,0.34,0.06,0.12,0.18,0,-0.4}
};

gMonster[50005] = {
	 -- 编号
	id =  50005,
	 -- 名字
	name =  "[秘]刺甲火晶王",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_2203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3051,3052,3053},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0.8,0,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.28,1.06,0,0.9,0,0.6,0.07,0.28,0.27,0.08,0.14,0.16,0,-0.4}
};

gMonster[50006] = {
	 -- 编号
	id =  50006,
	 -- 名字
	name =  "[秘]冰霜支配者",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_2003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3061,3062,3063},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.1,0,0.9,0,1},
	 -- 次要属性
	minorAttribute =  {0.36,0.92,0,0,0.8,0.7,0.23,0.27,0.12,0.08,0.17,0.13,0,-0.4}
};

gMonster[50007] = {
	 -- 编号
	id =  50007,
	 -- 名字
	name =  "[秘]毒妖美杜莎",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_1103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3071,3072,3073},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0,0,0.1,0.9,1},
	 -- 次要属性
	minorAttribute =  {0.48,0.79,0,0.25,0.5,0.75,0.25,0.13,0.04,0.28,0.17,0.13,0,-0.4}
};

gMonster[50008] = {
	 -- 编号
	id =  50008,
	 -- 名字
	name =  "[秘]亡灵君主",
	 -- 类型
	type =  3,
	 -- 头像
	head =  "unit/monster/monsterHead_2103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {3081,3082,3083},
	 -- 主要属性比例
	mainAttributeRate =  {1,1,0.7,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.3,1,0.9,0.6,0,0,0.15,0.12,0.05,0.38,0.15,0.15,0,-0.4}
};

gMonster[60001] = {
	 -- 编号
	id =  60001,
	 -- 名字
	name =  "[魔王1]水域主宰",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1193,1194},
	 -- 主要属性比例
	mainAttributeRate =  {2.32,2,0,0.7,0.2,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.1,0.3,0,0,0.25,0.5,0.11,0.13,0.29,0.17,0.03,0.07,0,-0.4}
};

gMonster[60002] = {
	 -- 编号
	id =  60002,
	 -- 名字
	name =  "[魔王2]零度狂战士",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1803.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1803.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1183,1184},
	 -- 主要属性比例
	mainAttributeRate =  {2.18,2,0.2,0.3,0.7,0,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.36,0.3,0,0.45,0,0.22,0.08,0.34,0.06,0.02,0.08,0,-0.4}
};

gMonster[60003] = {
	 -- 编号
	id =  60003,
	 -- 名字
	name =  "[魔王3]刺甲火晶王",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2203.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2203.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1223,1224},
	 -- 主要属性比例
	mainAttributeRate =  {2.2,2,0.3,0.7,0.2,0,1},
	 -- 次要属性
	minorAttribute =  {0.14,0.35,0.3,0,0.45,0,0.07,0.28,0.27,0.08,0.04,0.06,0,-0.4}
};

gMonster[60004] = {
	 -- 编号
	id =  60004,
	 -- 名字
	name =  "[魔王4]骷髅百夫长",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1503.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1503.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1153,1154},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0,0.5,0,0.7,1},
	 -- 次要属性
	minorAttribute =  {0.2,0.44,0,0.45,0,0.3,0.09,0.35,0.23,0.03,0.02,0.08,0,-0.4}
};

gMonster[60005] = {
	 -- 编号
	id =  60005,
	 -- 名字
	name =  "[魔王5]熊王卡尔斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_903.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_903.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1093,1094},
	 -- 主要属性比例
	mainAttributeRate =  {2.2,2,0.7,0.5,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.22,0.3,0.45,0,0,0.3,0.07,0.27,0.27,0.09,0.02,0.08,0,-0.4}
};

gMonster[60006] = {
	 -- 编号
	id =  60006,
	 -- 名字
	name =  "[魔王6]国王帕格利",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_603.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_603.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1063,1064},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0.2,0.5,0.5,0,1},
	 -- 次要属性
	minorAttribute =  {0.44,0.3,0,0,0.4,0.35,0.14,0.19,0.1,0.27,0.04,0.06,0,-0.4}
};

gMonster[60007] = {
	 -- 编号
	id =  60007,
	 -- 名字
	name =  "[魔王7]亡灵君主",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1213,1214},
	 -- 主要属性比例
	mainAttributeRate =  {2.15,2,0.2,0,0.4,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.36,0.25,0,0.45,0,0.3,0.15,0.12,0.05,0.38,0.05,0.05,0,-0.4}
};

gMonster[60008] = {
	 -- 编号
	id =  60008,
	 -- 名字
	name =  "[魔王8]毒后霍特西",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1043,1044},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0.4,0,0.2,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.52,0.26,0,0.35,0,0.4,0.28,0.08,0.04,0.3,0.08,0.02,0,-0.4}
};

gMonster[60009] = {
	 -- 编号
	id =  60009,
	 -- 名字
	name =  "[魔王9]狼王恩佐斯",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_103.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_103.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1013,1014},
	 -- 主要属性比例
	mainAttributeRate =  {2,2,0.9,0.3,0,0,1},
	 -- 次要属性
	minorAttribute =  {0.44,0.3,0.3,0,0.45,0,0.03,0.35,0.02,0.3,0.06,0.04,0,-0.4}
};

gMonster[60010] = {
	 -- 编号
	id =  60010,
	 -- 名字
	name =  "[魔王10]啸月首领",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1133,1134},
	 -- 主要属性比例
	mainAttributeRate =  {2.05,2,0.4,0,0.2,0.6,1},
	 -- 次要属性
	minorAttribute =  {0.36,0.31,0,0.25,0,0.5,0.25,0.11,0.08,0.26,0.05,0.05,0,-0.4}
};

gMonster[60011] = {
	 -- 编号
	id =  60011,
	 -- 名字
	name =  "[魔王11]刀疤爆裂魔",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1403.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1403.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1143,1144},
	 -- 主要属性比例
	mainAttributeRate =  {2.08,2,0,0.4,0.6,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.44,0.25,0.4,0,0.35,0,0.16,0.15,0.26,0.13,0.03,0.07,0,-0.4}
};

gMonster[60012] = {
	 -- 编号
	id =  60012,
	 -- 名字
	name =  "[魔王12]蓝齿撕裂者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_1703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_1703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1173,1174},
	 -- 主要属性比例
	mainAttributeRate =  {2.14,2,0.6,0,0.2,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.32,0.28,0.45,0.3,0,0,0.08,0.38,0.18,0.06,0.06,0.04,0,-0.4}
};

gMonster[60013] = {
	 -- 编号
	id =  60013,
	 -- 名字
	name =  "[魔王13]冰霜支配者",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2003.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2003.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1203,1204},
	 -- 主要属性比例
	mainAttributeRate =  {2.05,2,0.2,0,0.8,0.2,1},
	 -- 次要属性
	minorAttribute =  {0.44,0.27,0,0.4,0,0.35,0.23,0.27,0.12,0.08,0.07,0.03,0,-0.4}
};

gMonster[60014] = {
	 -- 编号
	id =  60014,
	 -- 名字
	name =  "[魔王14]恶龙伊斯特",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_703.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_703.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1073,1074},
	 -- 主要属性比例
	mainAttributeRate =  {1.95,2,0,0.8,0,0.4,1},
	 -- 次要属性
	minorAttribute =  {0.48,0.32,0.3,0,0,0.45,0.05,0.36,0.09,0.2,0.07,0.03,0,-0.4}
};

gMonster[60015] = {
	 -- 编号
	id =  60015,
	 -- 名字
	name =  "[魔王15]焚天巨龙",
	 -- 类型
	type =  2,
	 -- 头像
	head =  "unit/monster/monsterHead_2303.png",
	 -- 动画
	animation =  "generated/unit/monsterAnimation_2303.prefab",
	 -- 动画缩放
	scale =  1,
	 -- 技能ID
	skillId =  {1233,1234},
	 -- 主要属性比例
	mainAttributeRate =  {2.05,2,0,0.9,0,0.3,1},
	 -- 次要属性
	minorAttribute =  {0.5,0.24,0.4,0.35,0,0,0.04,0.37,0.08,0.21,0.08,0.02,0,-0.4}
};

return gMonster
