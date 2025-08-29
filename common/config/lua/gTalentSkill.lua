
-- gTalentSkill.xlsx 天赋技能表
local gTalentSkill = {};

-- 数量
gTalentSkill.count = 245;

-- key数组
gTalentSkill.keys = {1010,1011,1012,1013,1020,1021,1022,1023,1030,1031,1032,1033,1040,1041,1042,1043,1050,1051,1052,1053,1060,1061,1062,1063,1070,1071,1072,1073,1080,1081,1082,1083,1090,1091,1092,1093,1100,1110,1120,1130,1140,1150,1160,1190,1200,1210,1220,1230,1240,2010,2011,2012,2013,2020,2021,2022,2023,2030,2031,2032,2033,2040,2041,2042,2043,2050,2051,2052,2053,2060,2061,2062,2063,2070,2071,2072,2073,2080,2081,2082,2083,2090,2091,2092,2093,2100,2110,2120,2130,2140,2150,2160,2190,2200,2210,2220,2230,2240,3010,3011,3012,3013,3020,3021,3022,3023,3030,3031,3032,3033,3040,3041,3042,3043,3050,3051,3052,3053,3060,3061,3062,3063,3070,3071,3072,3073,3080,3081,3082,3083,3090,3091,3092,3093,3100,3110,3120,3130,3140,3150,3160,3190,3200,3210,3220,3230,3240,4010,4011,4012,4013,4020,4021,4022,4023,4030,4031,4032,4033,4040,4041,4042,4043,4050,4051,4052,4053,4060,4061,4062,4063,4070,4071,4072,4073,4080,4081,4082,4083,4090,4091,4092,4093,4100,4110,4120,4130,4140,4150,4160,4190,4200,4210,4220,4230,4240,5010,5011,5012,5013,5020,5021,5022,5023,5030,5031,5032,5033,5040,5041,5042,5043,5050,5051,5052,5053,5060,5061,5062,5063,5070,5071,5072,5073,5080,5081,5082,5083,5090,5091,5092,5093,5100,5110,5120,5130,5140,5150,5160,5190,5200,5210,5220,5230,5240};




gTalentSkill[1010] = {
	 -- 编号
	id =  1010,
	 -- 天赋编号
	talentId =  101,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,2,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1011] = {
	 -- 编号
	id =  1011,
	 -- 天赋编号
	talentId =  101,
	 -- 名称
	name =  "威猛",
	 -- 技能标签
	label =  {1,2,5,12},
	 -- 解锁等级
	unlockLevel =  40,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【削弱】效果。"
};

gTalentSkill[1012] = {
	 -- 编号
	id =  1012,
	 -- 天赋编号
	talentId =  101,
	 -- 名称
	name =  "神罚",
	 -- 技能标签
	label =  {2,5,9,12},
	 -- 解锁等级
	unlockLevel =  43,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害提升，移除物理伤害。"
};

gTalentSkill[1013] = {
	 -- 编号
	id =  1013,
	 -- 天赋编号
	talentId =  101,
	 -- 名称
	name =  "暴虐",
	 -- 技能标签
	label =  {1,5,9,12},
	 -- 解锁等级
	unlockLevel =  46,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能暴击提升，移除火焰伤害。"
};

gTalentSkill[1020] = {
	 -- 编号
	id =  1020,
	 -- 天赋编号
	talentId =  102,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {7,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1021] = {
	 -- 编号
	id =  1021,
	 -- 天赋编号
	talentId =  102,
	 -- 名称
	name =  "虔诚",
	 -- 技能标签
	label =  {7,12},
	 -- 解锁等级
	unlockLevel =  44,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，移除【增益】效果。"
};

gTalentSkill[1022] = {
	 -- 编号
	id =  1022,
	 -- 天赋编号
	talentId =  102,
	 -- 名称
	name =  "抵抗",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  47,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，移除护盾。"
};

gTalentSkill[1023] = {
	 -- 编号
	id =  1023,
	 -- 天赋编号
	talentId =  102,
	 -- 名称
	name =  "圣光",
	 -- 技能标签
	label =  {7,14,12},
	 -- 解锁等级
	unlockLevel =  50,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能护盾变为持续效果，移除【增益】效果。"
};

gTalentSkill[1030] = {
	 -- 编号
	id =  1030,
	 -- 天赋编号
	talentId =  103,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1031] = {
	 -- 编号
	id =  1031,
	 -- 天赋编号
	talentId =  103,
	 -- 名称
	name =  "招架",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  52,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能命中替换为格挡。"
};

gTalentSkill[1032] = {
	 -- 编号
	id =  1032,
	 -- 天赋编号
	talentId =  103,
	 -- 名称
	name =  "强效",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  55,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，法力消耗增加。"
};

gTalentSkill[1033] = {
	 -- 编号
	id =  1033,
	 -- 天赋编号
	talentId =  103,
	 -- 名称
	name =  "预知",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  58,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，【增益】效果降低。"
};

gTalentSkill[1040] = {
	 -- 编号
	id =  1040,
	 -- 天赋编号
	talentId =  104,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1041] = {
	 -- 编号
	id =  1041,
	 -- 天赋编号
	talentId =  104,
	 -- 名称
	name =  "神圣",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  60,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值增加，法力消耗增加。"
};

gTalentSkill[1042] = {
	 -- 编号
	id =  1042,
	 -- 天赋编号
	talentId =  104,
	 -- 名称
	name =  "吟唱",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  63,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命变为持续效果。"
};

gTalentSkill[1043] = {
	 -- 编号
	id =  1043,
	 -- 天赋编号
	talentId =  104,
	 -- 名称
	name =  "坚韧",
	 -- 技能标签
	label =  {6,8,12},
	 -- 解锁等级
	unlockLevel =  66,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【净化】效果替换为增加格挡。"
};

gTalentSkill[1050] = {
	 -- 编号
	id =  1050,
	 -- 天赋编号
	talentId =  105,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1051] = {
	 -- 编号
	id =  1051,
	 -- 天赋编号
	talentId =  105,
	 -- 名称
	name =  "暴怒",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  56,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【昏迷】效果。"
};

gTalentSkill[1052] = {
	 -- 编号
	id =  1052,
	 -- 天赋编号
	talentId =  105,
	 -- 名称
	name =  "制裁",
	 -- 技能标签
	label =  {1,5,10,8,12},
	 -- 解锁等级
	unlockLevel =  59,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能增加暴击，冷却时间增加。"
};

gTalentSkill[1053] = {
	 -- 编号
	id =  1053,
	 -- 天赋编号
	talentId =  105,
	 -- 名称
	name =  "超度",
	 -- 技能标签
	label =  {2,5,10,12},
	 -- 解锁等级
	unlockLevel =  62,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能物理伤害转化为火焰伤害。"
};

gTalentSkill[1060] = {
	 -- 编号
	id =  1060,
	 -- 天赋编号
	talentId =  106,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,5,8,14,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1061] = {
	 -- 编号
	id =  1061,
	 -- 天赋编号
	talentId =  106,
	 -- 名称
	name =  "迅猛",
	 -- 技能标签
	label =  {2,5,8,14,12},
	 -- 解锁等级
	unlockLevel =  48,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】目标变为自身，伤害降低。"
};

gTalentSkill[1062] = {
	 -- 编号
	id =  1062,
	 -- 天赋编号
	talentId =  106,
	 -- 名称
	name =  "纯净",
	 -- 技能标签
	label =  {1,5,9,14,12},
	 -- 解锁等级
	unlockLevel =  51,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害转化为物理伤害。"
};

gTalentSkill[1063] = {
	 -- 编号
	id =  1063,
	 -- 天赋编号
	talentId =  106,
	 -- 名称
	name =  "易伤",
	 -- 技能标签
	label =  {2,5,9,14,12},
	 -- 解锁等级
	unlockLevel =  54,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标受伤增加，移除【增益】效果。"
};

gTalentSkill[1070] = {
	 -- 编号
	id =  1070,
	 -- 天赋编号
	talentId =  107,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1071] = {
	 -- 编号
	id =  1071,
	 -- 天赋编号
	talentId =  107,
	 -- 名称
	name =  "迁怒",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  64,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害转化为物理伤害。"
};

gTalentSkill[1072] = {
	 -- 编号
	id =  1072,
	 -- 天赋编号
	talentId =  107,
	 -- 名称
	name =  "惩罚",
	 -- 技能标签
	label =  {2,5,9,12},
	 -- 解锁等级
	unlockLevel =  67,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标暴击降低，技能伤害降低。"
};

gTalentSkill[1073] = {
	 -- 编号
	id =  1073,
	 -- 天赋编号
	talentId =  107,
	 -- 名称
	name =  "正义",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  70,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能触发时机变为攻击命中时。"
};

gTalentSkill[1080] = {
	 -- 编号
	id =  1080,
	 -- 天赋编号
	talentId =  108,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1081] = {
	 -- 编号
	id =  1081,
	 -- 天赋编号
	talentId =  108,
	 -- 名称
	name =  "击穿",
	 -- 技能标签
	label =  {1,5,9,12},
	 -- 解锁等级
	unlockLevel =  68,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能额外使目标防御降低，技能伤害降低。"
};

gTalentSkill[1082] = {
	 -- 编号
	id =  1082,
	 -- 天赋编号
	talentId =  108,
	 -- 名称
	name =  "威慑",
	 -- 技能标签
	label =  {1,5,9,12},
	 -- 解锁等级
	unlockLevel =  71,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【削弱】效果提升，伤害降低。"
};

gTalentSkill[1083] = {
	 -- 编号
	id =  1083,
	 -- 天赋编号
	talentId =  108,
	 -- 名称
	name =  "专注",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  74,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【削弱】效果。"
};

gTalentSkill[1090] = {
	 -- 编号
	id =  1090,
	 -- 天赋编号
	talentId =  109,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,2,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1091] = {
	 -- 编号
	id =  1091,
	 -- 天赋编号
	talentId =  109,
	 -- 名称
	name =  "干涉",
	 -- 技能标签
	label =  {1,2,5,10,12},
	 -- 解锁等级
	unlockLevel =  72,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，伤害降低。"
};

gTalentSkill[1092] = {
	 -- 编号
	id =  1092,
	 -- 天赋编号
	talentId =  109,
	 -- 名称
	name =  "光明",
	 -- 技能标签
	label =  {2,5,10,12},
	 -- 解锁等级
	unlockLevel =  75,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害提升，移除物理伤害。"
};

gTalentSkill[1093] = {
	 -- 编号
	id =  1093,
	 -- 天赋编号
	talentId =  109,
	 -- 名称
	name =  "救赎",
	 -- 技能标签
	label =  {1,2,5,10,12},
	 -- 解锁等级
	unlockLevel =  78,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，【沉默】目标变为自身。"
};

gTalentSkill[1100] = {
	 -- 编号
	id =  1100,
	 -- 天赋编号
	talentId =  110,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1110] = {
	 -- 编号
	id =  1110,
	 -- 天赋编号
	talentId =  111,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1120] = {
	 -- 编号
	id =  1120,
	 -- 天赋编号
	talentId =  112,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1130] = {
	 -- 编号
	id =  1130,
	 -- 天赋编号
	talentId =  113,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1140] = {
	 -- 编号
	id =  1140,
	 -- 天赋编号
	talentId =  114,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1150] = {
	 -- 编号
	id =  1150,
	 -- 天赋编号
	talentId =  115,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1160] = {
	 -- 编号
	id =  1160,
	 -- 天赋编号
	talentId =  116,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1190] = {
	 -- 编号
	id =  1190,
	 -- 天赋编号
	talentId =  119,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1200] = {
	 -- 编号
	id =  1200,
	 -- 天赋编号
	talentId =  120,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1210] = {
	 -- 编号
	id =  1210,
	 -- 天赋编号
	talentId =  121,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1220] = {
	 -- 编号
	id =  1220,
	 -- 天赋编号
	talentId =  122,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1230] = {
	 -- 编号
	id =  1230,
	 -- 天赋编号
	talentId =  123,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[1240] = {
	 -- 编号
	id =  1240,
	 -- 天赋编号
	talentId =  124,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2010] = {
	 -- 编号
	id =  2010,
	 -- 天赋编号
	talentId =  201,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,3,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2011] = {
	 -- 编号
	id =  2011,
	 -- 天赋编号
	talentId =  201,
	 -- 名称
	name =  "魔爆",
	 -- 技能标签
	label =  {2,3,5,12},
	 -- 解锁等级
	unlockLevel =  52,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【抑制】效果。"
};

gTalentSkill[2012] = {
	 -- 编号
	id =  2012,
	 -- 天赋编号
	talentId =  201,
	 -- 名称
	name =  "冰雪",
	 -- 技能标签
	label =  {3,5,10,12},
	 -- 解锁等级
	unlockLevel =  55,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能消耗降低，移除火焰伤害。"
};

gTalentSkill[2013] = {
	 -- 编号
	id =  2013,
	 -- 天赋编号
	talentId =  201,
	 -- 名称
	name =  "炎爆",
	 -- 技能标签
	label =  {2,5,10,12},
	 -- 解锁等级
	unlockLevel =  58,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害提升，移除冰霜伤害。"
};

gTalentSkill[2020] = {
	 -- 编号
	id =  2020,
	 -- 天赋编号
	talentId =  202,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,7,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2021] = {
	 -- 编号
	id =  2021,
	 -- 天赋编号
	talentId =  202,
	 -- 名称
	name =  "炎盾",
	 -- 技能标签
	label =  {2,7,8,12},
	 -- 解锁等级
	unlockLevel =  56,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能护盾提升，移除【增益】效果。"
};

gTalentSkill[2022] = {
	 -- 编号
	id =  2022,
	 -- 天赋编号
	talentId =  202,
	 -- 名称
	name =  "集中",
	 -- 技能标签
	label =  {2,7,8,12},
	 -- 解锁等级
	unlockLevel =  59,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能韧性替换为命中。"
};

gTalentSkill[2023] = {
	 -- 编号
	id =  2023,
	 -- 天赋编号
	talentId =  202,
	 -- 名称
	name =  "冰盾",
	 -- 技能标签
	label =  {3,7,8,12},
	 -- 解锁等级
	unlockLevel =  62,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰护盾替换为冰霜护盾。"
};

gTalentSkill[2030] = {
	 -- 编号
	id =  2030,
	 -- 天赋编号
	talentId =  203,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2031] = {
	 -- 编号
	id =  2031,
	 -- 天赋编号
	talentId =  203,
	 -- 名称
	name =  "超燃",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  68,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜攻击替换为火焰攻击。"
};

gTalentSkill[2032] = {
	 -- 编号
	id =  2032,
	 -- 天赋编号
	talentId =  203,
	 -- 名称
	name =  "激进",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  71,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，法力消耗增加。"
};

gTalentSkill[2033] = {
	 -- 编号
	id =  2033,
	 -- 天赋编号
	talentId =  203,
	 -- 名称
	name =  "霜爆",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  74,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能急速替换为暴击。"
};

gTalentSkill[2040] = {
	 -- 编号
	id =  2040,
	 -- 天赋编号
	talentId =  204,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2041] = {
	 -- 编号
	id =  2041,
	 -- 天赋编号
	talentId =  204,
	 -- 名称
	name =  "魔盾",
	 -- 技能标签
	label =  {7,14,12},
	 -- 解锁等级
	unlockLevel =  48,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值替换为恢复护盾。"
};

gTalentSkill[2042] = {
	 -- 编号
	id =  2042,
	 -- 天赋编号
	talentId =  204,
	 -- 名称
	name =  "缓和",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  51,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能持续时间增加，每秒恢复生命值降低。"
};

gTalentSkill[2043] = {
	 -- 编号
	id =  2043,
	 -- 天赋编号
	talentId =  204,
	 -- 名称
	name =  "坚定",
	 -- 技能标签
	label =  {6,8,14,12},
	 -- 解锁等级
	unlockLevel =  54,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使自身防御增加，法力消耗增加。"
};

gTalentSkill[2050] = {
	 -- 编号
	id =  2050,
	 -- 天赋编号
	talentId =  205,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2051] = {
	 -- 编号
	id =  2051,
	 -- 天赋编号
	talentId =  205,
	 -- 名称
	name =  "刷新",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  44,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，法力消耗增加。"
};

gTalentSkill[2052] = {
	 -- 编号
	id =  2052,
	 -- 天赋编号
	talentId =  205,
	 -- 名称
	name =  "烈焰",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  47,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜伤害转化为火焰伤害。"
};

gTalentSkill[2053] = {
	 -- 编号
	id =  2053,
	 -- 天赋编号
	talentId =  205,
	 -- 名称
	name =  "深寒",
	 -- 技能标签
	label =  {3,5,9,12},
	 -- 解锁等级
	unlockLevel =  50,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标闪避降低，技能伤害降低。"
};

gTalentSkill[2060] = {
	 -- 编号
	id =  2060,
	 -- 天赋编号
	talentId =  206,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2061] = {
	 -- 编号
	id =  2061,
	 -- 天赋编号
	talentId =  206,
	 -- 名称
	name =  "烈焰",
	 -- 技能标签
	label =  {2,5,9,12},
	 -- 解锁等级
	unlockLevel =  40,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能法力消耗增加，伤害增加。"
};

gTalentSkill[2062] = {
	 -- 编号
	id =  2062,
	 -- 天赋编号
	talentId =  206,
	 -- 名称
	name =  "爆裂",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  43,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能暴击提升，移除【削弱】效果。"
};

gTalentSkill[2063] = {
	 -- 编号
	id =  2063,
	 -- 天赋编号
	talentId =  206,
	 -- 名称
	name =  "灼伤",
	 -- 技能标签
	label =  {2,5,10,12},
	 -- 解锁等级
	unlockLevel =  46,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标【重伤】，移除【削弱】效果。"
};

gTalentSkill[2070] = {
	 -- 编号
	id =  2070,
	 -- 天赋编号
	talentId =  207,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,14,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2071] = {
	 -- 编号
	id =  2071,
	 -- 天赋编号
	talentId =  207,
	 -- 名称
	name =  "碎冰",
	 -- 技能标签
	label =  {3,5,14,12},
	 -- 解锁等级
	unlockLevel =  64,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，伤害降低。"
};

gTalentSkill[2072] = {
	 -- 编号
	id =  2072,
	 -- 天赋编号
	talentId =  207,
	 -- 名称
	name =  "冻僵",
	 -- 技能标签
	label =  {3,5,9,14,12},
	 -- 解锁等级
	unlockLevel =  67,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标急速降低，技能伤害降低。"
};

gTalentSkill[2073] = {
	 -- 编号
	id =  2073,
	 -- 天赋编号
	talentId =  207,
	 -- 名称
	name =  "精妙",
	 -- 技能标签
	label =  {3,5,8,14,12},
	 -- 解锁等级
	unlockLevel =  70,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使自身持续恢复法力，伤害降低。"
};

gTalentSkill[2080] = {
	 -- 编号
	id =  2080,
	 -- 天赋编号
	talentId =  208,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2081] = {
	 -- 编号
	id =  2081,
	 -- 天赋编号
	talentId =  208,
	 -- 名称
	name =  "熔毁",
	 -- 技能标签
	label =  {2,5,9,12},
	 -- 解锁等级
	unlockLevel =  60,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标韧性降低，移除【驱散】效果。"
};

gTalentSkill[2082] = {
	 -- 编号
	id =  2082,
	 -- 天赋编号
	talentId =  208,
	 -- 名称
	name =  "冰暴",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  63,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害转化为冰霜伤害。"
};

gTalentSkill[2083] = {
	 -- 编号
	id =  2083,
	 -- 天赋编号
	talentId =  208,
	 -- 名称
	name =  "聚火",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  66,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能法力消耗减少，移除【驱散】效果。"
};

gTalentSkill[2090] = {
	 -- 编号
	id =  2090,
	 -- 天赋编号
	talentId =  209,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,3,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2091] = {
	 -- 编号
	id =  2091,
	 -- 天赋编号
	talentId =  209,
	 -- 名称
	name =  "智慧",
	 -- 技能标签
	label =  {2,3,5,12},
	 -- 解锁等级
	unlockLevel =  72,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能额外消耗法力替换为消耗生命。"
};

gTalentSkill[2092] = {
	 -- 编号
	id =  2092,
	 -- 天赋编号
	talentId =  209,
	 -- 名称
	name =  "飞弹",
	 -- 技能标签
	label =  {2,3,5,12},
	 -- 解锁等级
	unlockLevel =  75,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能施放时有几率重置冷却，移除额外法力消耗。"
};

gTalentSkill[2093] = {
	 -- 编号
	id =  2093,
	 -- 天赋编号
	talentId =  209,
	 -- 名称
	name =  "风暴",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  78,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能火焰伤害提升，移除冰霜伤害。"
};

gTalentSkill[2100] = {
	 -- 编号
	id =  2100,
	 -- 天赋编号
	talentId =  210,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2110] = {
	 -- 编号
	id =  2110,
	 -- 天赋编号
	talentId =  211,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2120] = {
	 -- 编号
	id =  2120,
	 -- 天赋编号
	talentId =  212,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2130] = {
	 -- 编号
	id =  2130,
	 -- 天赋编号
	talentId =  213,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2140] = {
	 -- 编号
	id =  2140,
	 -- 天赋编号
	talentId =  214,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2150] = {
	 -- 编号
	id =  2150,
	 -- 天赋编号
	talentId =  215,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2160] = {
	 -- 编号
	id =  2160,
	 -- 天赋编号
	talentId =  216,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2190] = {
	 -- 编号
	id =  2190,
	 -- 天赋编号
	talentId =  219,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2200] = {
	 -- 编号
	id =  2200,
	 -- 天赋编号
	talentId =  220,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2210] = {
	 -- 编号
	id =  2210,
	 -- 天赋编号
	talentId =  221,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {2,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2220] = {
	 -- 编号
	id =  2220,
	 -- 天赋编号
	talentId =  222,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2230] = {
	 -- 编号
	id =  2230,
	 -- 天赋编号
	talentId =  223,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[2240] = {
	 -- 编号
	id =  2240,
	 -- 天赋编号
	talentId =  224,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3010] = {
	 -- 编号
	id =  3010,
	 -- 天赋编号
	talentId =  301,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,4,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3011] = {
	 -- 编号
	id =  3011,
	 -- 天赋编号
	talentId =  301,
	 -- 名称
	name =  "刺伤",
	 -- 技能标签
	label =  {3,4,5,12},
	 -- 解锁等级
	unlockLevel =  40,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，移除【重伤】效果。"
};

gTalentSkill[3012] = {
	 -- 编号
	id =  3012,
	 -- 天赋编号
	talentId =  301,
	 -- 名称
	name =  "毒刃",
	 -- 技能标签
	label =  {4,5,10,12},
	 -- 解锁等级
	unlockLevel =  43,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能命中提升，移除冰霜伤害。"
};

gTalentSkill[3013] = {
	 -- 编号
	id =  3013,
	 -- 天赋编号
	talentId =  301,
	 -- 名称
	name =  "冰刃",
	 -- 技能标签
	label =  {3,5,10,12},
	 -- 解锁等级
	unlockLevel =  46,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜伤害提升，移除毒素伤害。"
};

gTalentSkill[3020] = {
	 -- 编号
	id =  3020,
	 -- 天赋编号
	talentId =  302,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {7,11,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3021] = {
	 -- 编号
	id =  3021,
	 -- 天赋编号
	talentId =  302,
	 -- 名称
	name =  "坚盾",
	 -- 技能标签
	label =  {7,12},
	 -- 解锁等级
	unlockLevel =  56,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能护盾提升，移除【免疫昏迷】效果。"
};

gTalentSkill[3022] = {
	 -- 编号
	id =  3022,
	 -- 天赋编号
	talentId =  302,
	 -- 名称
	name =  "灵活",
	 -- 技能标签
	label =  {7,8,12},
	 -- 解锁等级
	unlockLevel =  59,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使自身闪避增加，移除【免疫昏迷】效果。"
};

gTalentSkill[3023] = {
	 -- 编号
	id =  3023,
	 -- 天赋编号
	talentId =  302,
	 -- 名称
	name =  "复生",
	 -- 技能标签
	label =  {6,11,14,12},
	 -- 解锁等级
	unlockLevel =  62,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能护盾替换为每秒恢复生命值。"
};

gTalentSkill[3030] = {
	 -- 编号
	id =  3030,
	 -- 天赋编号
	talentId =  303,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3031] = {
	 -- 编号
	id =  3031,
	 -- 天赋编号
	talentId =  303,
	 -- 名称
	name =  "连刺",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  72,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能连击提升，移除命中。"
};

gTalentSkill[3032] = {
	 -- 编号
	id =  3032,
	 -- 天赋编号
	talentId =  303,
	 -- 名称
	name =  "持久",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  75,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果持续时间增加，效果降低。"
};

gTalentSkill[3033] = {
	 -- 编号
	id =  3033,
	 -- 天赋编号
	talentId =  303,
	 -- 名称
	name =  "迅捷",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  78,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能命中替换为急速。"
};

gTalentSkill[3040] = {
	 -- 编号
	id =  3040,
	 -- 天赋编号
	talentId =  304,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3041] = {
	 -- 编号
	id =  3041,
	 -- 天赋编号
	talentId =  304,
	 -- 名称
	name =  "清洁",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  44,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【净化】自身，法力消耗增加。"
};

gTalentSkill[3042] = {
	 -- 编号
	id =  3042,
	 -- 天赋编号
	talentId =  304,
	 -- 名称
	name =  "恢复",
	 -- 技能标签
	label =  {6,8,12},
	 -- 解锁等级
	unlockLevel =  47,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复自身生命值，【增益】效果降低。"
};

gTalentSkill[3043] = {
	 -- 编号
	id =  3043,
	 -- 天赋编号
	talentId =  304,
	 -- 名称
	name =  "抗暴",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  50,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使自身韧性增加，【增益】效果降低。"
};

gTalentSkill[3050] = {
	 -- 编号
	id =  3050,
	 -- 天赋编号
	talentId =  305,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3051] = {
	 -- 编号
	id =  3051,
	 -- 天赋编号
	talentId =  305,
	 -- 名称
	name =  "严寒",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  52,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【削弱】效果。"
};

gTalentSkill[3052] = {
	 -- 编号
	id =  3052,
	 -- 天赋编号
	talentId =  305,
	 -- 名称
	name =  "致盲",
	 -- 技能标签
	label =  {3,5,9,12},
	 -- 解锁等级
	unlockLevel =  55,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【削弱】效果提升，伤害降低。"
};

gTalentSkill[3053] = {
	 -- 编号
	id =  3053,
	 -- 天赋编号
	talentId =  305,
	 -- 名称
	name =  "冰暴",
	 -- 技能标签
	label =  {3,5,9,12},
	 -- 解锁等级
	unlockLevel =  58,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能命中替换为暴击。"
};

gTalentSkill[3060] = {
	 -- 编号
	id =  3060,
	 -- 天赋编号
	talentId =  306,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3061] = {
	 -- 编号
	id =  3061,
	 -- 天赋编号
	talentId =  306,
	 -- 名称
	name =  "速冻",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  64,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能毒素伤害转化为冰霜伤害。"
};

gTalentSkill[3062] = {
	 -- 编号
	id =  3062,
	 -- 天赋编号
	talentId =  306,
	 -- 名称
	name =  "减甲",
	 -- 技能标签
	label =  {4,5,9,12},
	 -- 解锁等级
	unlockLevel =  67,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标防御降低，技能伤害降低。"
};

gTalentSkill[3063] = {
	 -- 编号
	id =  3063,
	 -- 天赋编号
	talentId =  306,
	 -- 名称
	name =  "穿刺",
	 -- 技能标签
	label =  {4,5,8,12},
	 -- 解锁等级
	unlockLevel =  70,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使自身连击伤害增加，技能伤害降低。"
};

gTalentSkill[3070] = {
	 -- 编号
	id =  3070,
	 -- 天赋编号
	talentId =  307,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3071] = {
	 -- 编号
	id =  3071,
	 -- 天赋编号
	talentId =  307,
	 -- 名称
	name =  "连爆",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  68,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，移除【禁锢】效果。"
};

gTalentSkill[3072] = {
	 -- 编号
	id =  3072,
	 -- 天赋编号
	talentId =  307,
	 -- 名称
	name =  "毒爆",
	 -- 技能标签
	label =  {4,5,10,12},
	 -- 解锁等级
	unlockLevel =  71,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜伤害转化为毒素伤害。"
};

gTalentSkill[3073] = {
	 -- 编号
	id =  3073,
	 -- 天赋编号
	talentId =  307,
	 -- 名称
	name =  "充能",
	 -- 技能标签
	label =  {3,5,8,12},
	 -- 解锁等级
	unlockLevel =  74,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使自身恢复法力值，移除【禁锢】效果。"
};

gTalentSkill[3080] = {
	 -- 编号
	id =  3080,
	 -- 天赋编号
	talentId =  308,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {4,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3081] = {
	 -- 编号
	id =  3081,
	 -- 天赋编号
	talentId =  308,
	 -- 名称
	name =  "超载",
	 -- 技能标签
	label =  {4,5,8,12},
	 -- 解锁等级
	unlockLevel =  48,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，【削弱】效果目标变为自身。"
};

gTalentSkill[3082] = {
	 -- 编号
	id =  3082,
	 -- 天赋编号
	talentId =  308,
	 -- 名称
	name =  "超暴",
	 -- 技能标签
	label =  {4,5,9,12},
	 -- 解锁等级
	unlockLevel =  51,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【削弱】效果提升，伤害降低。"
};

gTalentSkill[3083] = {
	 -- 编号
	id =  3083,
	 -- 天赋编号
	talentId =  308,
	 -- 名称
	name =  "绝杀",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  54,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能增加斩杀效果，移除【削弱】效果。"
};

gTalentSkill[3090] = {
	 -- 编号
	id =  3090,
	 -- 天赋编号
	talentId =  309,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,4,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3091] = {
	 -- 编号
	id =  3091,
	 -- 天赋编号
	talentId =  309,
	 -- 名称
	name =  "剑道",
	 -- 技能标签
	label =  {3,4,5,12},
	 -- 解锁等级
	unlockLevel =  60,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能法力消耗增加，伤害增加。"
};

gTalentSkill[3092] = {
	 -- 编号
	id =  3092,
	 -- 天赋编号
	talentId =  309,
	 -- 名称
	name =  "转换",
	 -- 技能标签
	label =  {3,4,5,12},
	 -- 解锁等级
	unlockLevel =  63,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能额外消耗生命替换为消耗法力。"
};

gTalentSkill[3093] = {
	 -- 编号
	id =  3093,
	 -- 天赋编号
	talentId =  309,
	 -- 名称
	name =  "毒剑",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  66,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能毒素伤害提升，移除冰霜伤害。"
};

gTalentSkill[3100] = {
	 -- 编号
	id =  3100,
	 -- 天赋编号
	talentId =  310,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3110] = {
	 -- 编号
	id =  3110,
	 -- 天赋编号
	talentId =  311,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3120] = {
	 -- 编号
	id =  3120,
	 -- 天赋编号
	talentId =  312,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3130] = {
	 -- 编号
	id =  3130,
	 -- 天赋编号
	talentId =  313,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3140] = {
	 -- 编号
	id =  3140,
	 -- 天赋编号
	talentId =  314,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3150] = {
	 -- 编号
	id =  3150,
	 -- 天赋编号
	talentId =  315,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3160] = {
	 -- 编号
	id =  3160,
	 -- 天赋编号
	talentId =  316,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3190] = {
	 -- 编号
	id =  3190,
	 -- 天赋编号
	talentId =  319,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3200] = {
	 -- 编号
	id =  3200,
	 -- 天赋编号
	talentId =  320,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3210] = {
	 -- 编号
	id =  3210,
	 -- 天赋编号
	talentId =  321,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {4,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3220] = {
	 -- 编号
	id =  3220,
	 -- 天赋编号
	talentId =  322,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {7,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3230] = {
	 -- 编号
	id =  3230,
	 -- 天赋编号
	talentId =  323,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[3240] = {
	 -- 编号
	id =  3240,
	 -- 天赋编号
	talentId =  324,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4010] = {
	 -- 编号
	id =  4010,
	 -- 天赋编号
	talentId =  401,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,4,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4011] = {
	 -- 编号
	id =  4011,
	 -- 天赋编号
	talentId =  401,
	 -- 名称
	name =  "缠绕",
	 -- 技能标签
	label =  {1,4,5,12},
	 -- 解锁等级
	unlockLevel =  52,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【重伤】效果。"
};

gTalentSkill[4012] = {
	 -- 编号
	id =  4012,
	 -- 天赋编号
	talentId =  401,
	 -- 名称
	name =  "鞭打",
	 -- 技能标签
	label =  {1,5,10,12},
	 -- 解锁等级
	unlockLevel =  55,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能物理伤害提升，移除毒素伤害。"
};

gTalentSkill[4013] = {
	 -- 编号
	id =  4013,
	 -- 天赋编号
	talentId =  401,
	 -- 名称
	name =  "倒刺",
	 -- 技能标签
	label =  {4,5,10,12},
	 -- 解锁等级
	unlockLevel =  58,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能毒素伤害提升，移除物理伤害。"
};

gTalentSkill[4020] = {
	 -- 编号
	id =  4020,
	 -- 天赋编号
	talentId =  402,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4021] = {
	 -- 编号
	id =  4021,
	 -- 天赋编号
	talentId =  402,
	 -- 名称
	name =  "厚实",
	 -- 技能标签
	label =  {7,8,12},
	 -- 解锁等级
	unlockLevel =  48,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值替换为恢复护盾。"
};

gTalentSkill[4022] = {
	 -- 编号
	id =  4022,
	 -- 天赋编号
	talentId =  402,
	 -- 名称
	name =  "治愈",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  51,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值增加，移除【增益】效果。"
};

gTalentSkill[4023] = {
	 -- 编号
	id =  4023,
	 -- 天赋编号
	talentId =  402,
	 -- 名称
	name =  "格挡",
	 -- 技能标签
	label =  {6,8,12},
	 -- 解锁等级
	unlockLevel =  54,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果替换为增加格挡。"
};

gTalentSkill[4030] = {
	 -- 编号
	id =  4030,
	 -- 天赋编号
	talentId =  403,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4031] = {
	 -- 编号
	id =  4031,
	 -- 天赋编号
	talentId =  403,
	 -- 名称
	name =  "怒吼",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  56,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能命中替换为连击。"
};

gTalentSkill[4032] = {
	 -- 编号
	id =  4032,
	 -- 天赋编号
	talentId =  403,
	 -- 名称
	name =  "抗打",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  59,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能所有攻击替换为格挡。"
};

gTalentSkill[4033] = {
	 -- 编号
	id =  4033,
	 -- 天赋编号
	talentId =  403,
	 -- 名称
	name =  "激发",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  62,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，法力消耗增加。"
};

gTalentSkill[4040] = {
	 -- 编号
	id =  4040,
	 -- 天赋编号
	talentId =  404,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4041] = {
	 -- 编号
	id =  4041,
	 -- 天赋编号
	talentId =  404,
	 -- 名称
	name =  "绽放",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  60,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能持续时间增加，法力消耗增加。"
};

gTalentSkill[4042] = {
	 -- 编号
	id =  4042,
	 -- 天赋编号
	talentId =  404,
	 -- 名称
	name =  "生长",
	 -- 技能标签
	label =  {7,14,12},
	 -- 解锁等级
	unlockLevel =  63,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值替换为恢复护盾。"
};

gTalentSkill[4043] = {
	 -- 编号
	id =  4043,
	 -- 天赋编号
	talentId =  404,
	 -- 名称
	name =  "充盈",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  66,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值替换为恢复法力值。"
};

gTalentSkill[4050] = {
	 -- 编号
	id =  4050,
	 -- 天赋编号
	talentId =  405,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4051] = {
	 -- 编号
	id =  4051,
	 -- 天赋编号
	talentId =  405,
	 -- 名称
	name =  "挥击",
	 -- 技能标签
	label =  {1,5,8,12},
	 -- 解锁等级
	unlockLevel =  40,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，伤害降低。"
};

gTalentSkill[4052] = {
	 -- 编号
	id =  4052,
	 -- 天赋编号
	talentId =  405,
	 -- 名称
	name =  "瞬影",
	 -- 技能标签
	label =  {1,5,8,12},
	 -- 解锁等级
	unlockLevel =  43,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，伤害降低。"
};

gTalentSkill[4053] = {
	 -- 编号
	id =  4053,
	 -- 天赋编号
	talentId =  405,
	 -- 名称
	name =  "蛮力",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  46,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【增益】效果。"
};

gTalentSkill[4060] = {
	 -- 编号
	id =  4060,
	 -- 天赋编号
	talentId =  406,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4061] = {
	 -- 编号
	id =  4061,
	 -- 天赋编号
	talentId =  406,
	 -- 名称
	name =  "反弹",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  64,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能毒素伤害转换为物理伤害。"
};

gTalentSkill[4062] = {
	 -- 编号
	id =  4062,
	 -- 天赋编号
	talentId =  406,
	 -- 名称
	name =  "韧皮",
	 -- 技能标签
	label =  {4,5,9,12},
	 -- 解锁等级
	unlockLevel =  67,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能使目标暴击降低，技能伤害降低。"
};

gTalentSkill[4063] = {
	 -- 编号
	id =  4063,
	 -- 天赋编号
	talentId =  406,
	 -- 名称
	name =  "弹射",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  70,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，法力消耗增加。"
};

gTalentSkill[4070] = {
	 -- 编号
	id =  4070,
	 -- 天赋编号
	talentId =  407,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4071] = {
	 -- 编号
	id =  4071,
	 -- 天赋编号
	talentId =  407,
	 -- 名称
	name =  "地裂",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  68,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害增加，移除【昏迷】效果。"
};

gTalentSkill[4072] = {
	 -- 编号
	id =  4072,
	 -- 天赋编号
	talentId =  407,
	 -- 名称
	name =  "毒打",
	 -- 技能标签
	label =  {4,5,10,12},
	 -- 解锁等级
	unlockLevel =  71,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能物理伤害转换为毒素伤害。"
};

gTalentSkill[4073] = {
	 -- 编号
	id =  4073,
	 -- 天赋编号
	talentId =  407,
	 -- 名称
	name =  "狂击",
	 -- 技能标签
	label =  {4,5,10,8,12},
	 -- 解锁等级
	unlockLevel =  74,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能增加连击，冷却时间增加。"
};

gTalentSkill[4080] = {
	 -- 编号
	id =  4080,
	 -- 天赋编号
	talentId =  408,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {4,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4081] = {
	 -- 编号
	id =  4081,
	 -- 天赋编号
	talentId =  408,
	 -- 名称
	name =  "利齿",
	 -- 技能标签
	label =  {4,5,8,12},
	 -- 解锁等级
	unlockLevel =  44,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果目标变为自身，技能伤害降低。"
};

gTalentSkill[4082] = {
	 -- 编号
	id =  4082,
	 -- 天赋编号
	talentId =  408,
	 -- 名称
	name =  "诱敌",
	 -- 技能标签
	label =  {4,5,9,12},
	 -- 解锁等级
	unlockLevel =  47,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，伤害提升。"
};

gTalentSkill[4083] = {
	 -- 编号
	id =  4083,
	 -- 天赋编号
	talentId =  408,
	 -- 名称
	name =  "防守",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  50,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害降低，移除【增益】效果。"
};

gTalentSkill[4090] = {
	 -- 编号
	id =  4090,
	 -- 天赋编号
	talentId =  409,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,4,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4091] = {
	 -- 编号
	id =  4091,
	 -- 天赋编号
	talentId =  409,
	 -- 名称
	name =  "觉醒",
	 -- 技能标签
	label =  {1,4,5,12},
	 -- 解锁等级
	unlockLevel =  72,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害降低，移除施放限制。"
};

gTalentSkill[4092] = {
	 -- 编号
	id =  4092,
	 -- 天赋编号
	talentId =  409,
	 -- 名称
	name =  "爆发",
	 -- 技能标签
	label =  {1,4,5,12},
	 -- 解锁等级
	unlockLevel =  75,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能法力消耗增加，伤害增加。"
};

gTalentSkill[4093] = {
	 -- 编号
	id =  4093,
	 -- 天赋编号
	talentId =  409,
	 -- 名称
	name =  "斩杀",
	 -- 技能标签
	label =  {1,4,5,12},
	 -- 解锁等级
	unlockLevel =  78,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能增加斩杀效果，移除施放限制。"
};

gTalentSkill[4100] = {
	 -- 编号
	id =  4100,
	 -- 天赋编号
	talentId =  410,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4110] = {
	 -- 编号
	id =  4110,
	 -- 天赋编号
	talentId =  411,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4120] = {
	 -- 编号
	id =  4120,
	 -- 天赋编号
	talentId =  412,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4130] = {
	 -- 编号
	id =  4130,
	 -- 天赋编号
	talentId =  413,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4140] = {
	 -- 编号
	id =  4140,
	 -- 天赋编号
	talentId =  414,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4150] = {
	 -- 编号
	id =  4150,
	 -- 天赋编号
	talentId =  415,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4160] = {
	 -- 编号
	id =  4160,
	 -- 天赋编号
	talentId =  416,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4190] = {
	 -- 编号
	id =  4190,
	 -- 天赋编号
	talentId =  419,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {4,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4200] = {
	 -- 编号
	id =  4200,
	 -- 天赋编号
	talentId =  420,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4210] = {
	 -- 编号
	id =  4210,
	 -- 天赋编号
	talentId =  421,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4220] = {
	 -- 编号
	id =  4220,
	 -- 天赋编号
	talentId =  422,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4230] = {
	 -- 编号
	id =  4230,
	 -- 天赋编号
	talentId =  423,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[4240] = {
	 -- 编号
	id =  4240,
	 -- 天赋编号
	talentId =  424,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5010] = {
	 -- 编号
	id =  5010,
	 -- 天赋编号
	talentId =  501,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5011] = {
	 -- 编号
	id =  5011,
	 -- 天赋编号
	talentId =  501,
	 -- 名称
	name =  "强力",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  40,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【沉默】效果。"
};

gTalentSkill[5012] = {
	 -- 编号
	id =  5012,
	 -- 天赋编号
	talentId =  501,
	 -- 名称
	name =  "游击",
	 -- 技能标签
	label =  {1,5,10,12},
	 -- 解锁等级
	unlockLevel =  43,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，伤害降低。"
};

gTalentSkill[5013] = {
	 -- 编号
	id =  5013,
	 -- 天赋编号
	talentId =  501,
	 -- 名称
	name =  "冰箭",
	 -- 技能标签
	label =  {3,5,10,12},
	 -- 解锁等级
	unlockLevel =  46,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能物理伤害转化为冰霜伤害。"
};

gTalentSkill[5020] = {
	 -- 编号
	id =  5020,
	 -- 天赋编号
	talentId =  502,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5021] = {
	 -- 编号
	id =  5021,
	 -- 天赋编号
	talentId =  502,
	 -- 名称
	name =  "重箭",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  56,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【增益】效果。"
};

gTalentSkill[5022] = {
	 -- 编号
	id =  5022,
	 -- 天赋编号
	talentId =  502,
	 -- 名称
	name =  "灵巧",
	 -- 技能标签
	label =  {1,5,8,12},
	 -- 解锁等级
	unlockLevel =  59,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，冷却增加。"
};

gTalentSkill[5023] = {
	 -- 编号
	id =  5023,
	 -- 天赋编号
	talentId =  502,
	 -- 名称
	name =  "专注",
	 -- 技能标签
	label =  {1,5,8,12},
	 -- 解锁等级
	unlockLevel =  62,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能闪避替换为命中。"
};

gTalentSkill[5030] = {
	 -- 编号
	id =  5030,
	 -- 天赋编号
	talentId =  503,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5031] = {
	 -- 编号
	id =  5031,
	 -- 天赋编号
	talentId =  503,
	 -- 名称
	name =  "稳健",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  72,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【增益】效果。"
};

gTalentSkill[5032] = {
	 -- 编号
	id =  5032,
	 -- 天赋编号
	talentId =  503,
	 -- 名称
	name =  "冰暴",
	 -- 技能标签
	label =  {3,5,8,12},
	 -- 解锁等级
	unlockLevel =  75,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，伤害降低。"
};

gTalentSkill[5033] = {
	 -- 编号
	id =  5033,
	 -- 天赋编号
	talentId =  503,
	 -- 名称
	name =  "刚猛",
	 -- 技能标签
	label =  {3,5,8,12},
	 -- 解锁等级
	unlockLevel =  78,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，冷却增加。"
};

gTalentSkill[5040] = {
	 -- 编号
	id =  5040,
	 -- 天赋编号
	talentId =  504,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,10,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5041] = {
	 -- 编号
	id =  5041,
	 -- 天赋编号
	talentId =  504,
	 -- 名称
	name =  "追魂",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  44,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【抑制】效果。"
};

gTalentSkill[5042] = {
	 -- 编号
	id =  5042,
	 -- 天赋编号
	talentId =  504,
	 -- 名称
	name =  "破甲",
	 -- 技能标签
	label =  {3,5,10,12},
	 -- 解锁等级
	unlockLevel =  47,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【抑制】效果替换为【重伤】。"
};

gTalentSkill[5043] = {
	 -- 编号
	id =  5043,
	 -- 天赋编号
	talentId =  504,
	 -- 名称
	name =  "利刺",
	 -- 技能标签
	label =  {1,5,10,12},
	 -- 解锁等级
	unlockLevel =  50,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜伤害转化为物理伤害。"
};

gTalentSkill[5050] = {
	 -- 编号
	id =  5050,
	 -- 天赋编号
	talentId =  505,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,3,5,9,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5051] = {
	 -- 编号
	id =  5051,
	 -- 天赋编号
	talentId =  505,
	 -- 名称
	name =  "猛射",
	 -- 技能标签
	label =  {1,3,5,12},
	 -- 解锁等级
	unlockLevel =  52,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能伤害提升，移除【削弱】效果。"
};

gTalentSkill[5052] = {
	 -- 编号
	id =  5052,
	 -- 天赋编号
	talentId =  505,
	 -- 名称
	name =  "蓄力",
	 -- 技能标签
	label =  {1,3,5,9,12},
	 -- 解锁等级
	unlockLevel =  55,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【削弱】效果提升，法力消耗增加。"
};

gTalentSkill[5053] = {
	 -- 编号
	id =  5053,
	 -- 天赋编号
	talentId =  505,
	 -- 名称
	name =  "极寒",
	 -- 技能标签
	label =  {3,5,9,12},
	 -- 解锁等级
	unlockLevel =  58,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜伤害提升，移除物理伤害。"
};

gTalentSkill[5060] = {
	 -- 编号
	id =  5060,
	 -- 天赋编号
	talentId =  506,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,3,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5061] = {
	 -- 编号
	id =  5061,
	 -- 天赋编号
	talentId =  506,
	 -- 名称
	name =  "利齿",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  64,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能物理伤害提升，移除冰霜伤害。"
};

gTalentSkill[5062] = {
	 -- 编号
	id =  5062,
	 -- 天赋编号
	talentId =  506,
	 -- 名称
	name =  "寒流",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  67,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冰霜伤害提升，移除物理伤害。"
};

gTalentSkill[5063] = {
	 -- 编号
	id =  5063,
	 -- 天赋编号
	talentId =  506,
	 -- 名称
	name =  "处决",
	 -- 技能标签
	label =  {1,3,5,12},
	 -- 解锁等级
	unlockLevel =  70,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "条件变为生命值低于50%的目标。"
};

gTalentSkill[5070] = {
	 -- 编号
	id =  5070,
	 -- 天赋编号
	talentId =  507,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {7,13,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5071] = {
	 -- 编号
	id =  5071,
	 -- 天赋编号
	talentId =  507,
	 -- 名称
	name =  "坚盾",
	 -- 技能标签
	label =  {7,12},
	 -- 解锁等级
	unlockLevel =  68,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能护盾提升，移除【净化】效果。"
};

gTalentSkill[5072] = {
	 -- 编号
	id =  5072,
	 -- 天赋编号
	talentId =  507,
	 -- 名称
	name =  "轻盾",
	 -- 技能标签
	label =  {7,13,12},
	 -- 解锁等级
	unlockLevel =  71,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能冷却减少，护盾减少。"
};

gTalentSkill[5073] = {
	 -- 编号
	id =  5073,
	 -- 天赋编号
	talentId =  507,
	 -- 名称
	name =  "治愈",
	 -- 技能标签
	label =  {6,13,12},
	 -- 解锁等级
	unlockLevel =  74,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能护盾替换为恢复生命值。"
};

gTalentSkill[5080] = {
	 -- 编号
	id =  5080,
	 -- 天赋编号
	talentId =  508,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5081] = {
	 -- 编号
	id =  5081,
	 -- 天赋编号
	talentId =  508,
	 -- 名称
	name =  "生机",
	 -- 技能标签
	label =  {6,14,12},
	 -- 解锁等级
	unlockLevel =  48,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能持续时间增加，法力消耗增加。"
};

gTalentSkill[5082] = {
	 -- 编号
	id =  5082,
	 -- 天赋编号
	talentId =  508,
	 -- 名称
	name =  "守护",
	 -- 技能标签
	label =  {7,14,12},
	 -- 解锁等级
	unlockLevel =  51,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值替换为恢复护盾。"
};

gTalentSkill[5083] = {
	 -- 编号
	id =  5083,
	 -- 天赋编号
	talentId =  508,
	 -- 名称
	name =  "盈能",
	 -- 技能标签
	label =  {13,12},
	 -- 解锁等级
	unlockLevel =  54,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能恢复生命值替换为恢复法力值。"
};

gTalentSkill[5090] = {
	 -- 编号
	id =  5090,
	 -- 天赋编号
	talentId =  509,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,14,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5091] = {
	 -- 编号
	id =  5091,
	 -- 天赋编号
	talentId =  509,
	 -- 名称
	name =  "敏捷",
	 -- 技能标签
	label =  {8,14,12},
	 -- 解锁等级
	unlockLevel =  60,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能闪避提升，移除暴击。"
};

gTalentSkill[5092] = {
	 -- 编号
	id =  5092,
	 -- 天赋编号
	talentId =  509,
	 -- 名称
	name =  "瞄准",
	 -- 技能标签
	label =  {8,14,12},
	 -- 解锁等级
	unlockLevel =  63,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能闪避替换为命中。"
};

gTalentSkill[5093] = {
	 -- 编号
	id =  5093,
	 -- 天赋编号
	talentId =  509,
	 -- 名称
	name =  "激发",
	 -- 技能标签
	label =  {8,14,12},
	 -- 解锁等级
	unlockLevel =  66,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  "技能【增益】效果提升，持续时间减少。"
};

gTalentSkill[5100] = {
	 -- 编号
	id =  5100,
	 -- 天赋编号
	talentId =  510,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5110] = {
	 -- 编号
	id =  5110,
	 -- 天赋编号
	talentId =  511,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5120] = {
	 -- 编号
	id =  5120,
	 -- 天赋编号
	talentId =  512,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5130] = {
	 -- 编号
	id =  5130,
	 -- 天赋编号
	talentId =  513,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5140] = {
	 -- 编号
	id =  5140,
	 -- 天赋编号
	talentId =  514,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5150] = {
	 -- 编号
	id =  5150,
	 -- 天赋编号
	talentId =  515,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5160] = {
	 -- 编号
	id =  5160,
	 -- 天赋编号
	talentId =  516,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5190] = {
	 -- 编号
	id =  5190,
	 -- 天赋编号
	talentId =  519,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {1,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5200] = {
	 -- 编号
	id =  5200,
	 -- 天赋编号
	talentId =  520,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {6,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5210] = {
	 -- 编号
	id =  5210,
	 -- 天赋编号
	talentId =  521,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {3,5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5220] = {
	 -- 编号
	id =  5220,
	 -- 天赋编号
	talentId =  522,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {7,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5230] = {
	 -- 编号
	id =  5230,
	 -- 天赋编号
	talentId =  523,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {8,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

gTalentSkill[5240] = {
	 -- 编号
	id =  5240,
	 -- 天赋编号
	talentId =  524,
	 -- 名称
	name =  "",
	 -- 技能标签
	label =  {5,12},
	 -- 解锁等级
	unlockLevel =  0,
	 -- 图标
	icon =  "",
	 -- 描述
	describe =  ""
};

return gTalentSkill
