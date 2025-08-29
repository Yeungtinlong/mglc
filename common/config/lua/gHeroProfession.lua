
-- gHeroProfession.xlsx 职业表
local gHeroProfession = {};

-- 数量
gHeroProfession.count = 5;

-- key数组
gHeroProfession.keys = {1,2,3,4,5};




gHeroProfession[1] = {
	 -- 键
	key =  1,
	 -- 职业
	profession =  "圣骑士",
	 -- 职业图标
	icon =  "uiTexture/profession/profession_1.png",
	 -- 魔物之地背景
	professionTowerBg =  "singleUI/professionTowerBg/phy_fire.jpg",
	 -- 职业背景
	bgIcon =  "uiTexture/profession/profession_bg_1.png",
	 -- 竞技场职业图标
	arenaIcon =  "uiTexture/profession/profession_1_3.png",
	 -- 工会科技职业图标
	guildScienceActiveIcon =  "uiTexture/profession/profession_1_1.png",
	 -- 工会科技职业图标
	guildScienceInactiveIcon =  "uiTexture/profession/profession_1_2.png",
	 -- 初始英雄
	hero =  101,
	 -- 出现栏位编号
	showFieldId =  1,
	 -- 幻化起始id
	changeSkinId =  10101,
	 -- 职业描述
	describe =  "坚韧骑士，兼具物理和火焰输出，能抗能打还能控。",
	 -- 推荐星级
	star =  {{1,8},{2,8},{3,4}},
	 -- 推荐描述
	starDesc =  {"强","强","简单"},
	 -- 属性类型
	attribute =  {12,13},
	 -- 属性描述
	attributeDesc =  {"物理","火焰"},
	 -- 徽章
	badge =  701,
	 -- 高级徽章
	badgeHigh =  711,
	 -- 职业塔钥匙
	professionKey =  2701,
	 -- 天赋推荐
	talentRecommend =  {{1,1},{2,101,5},{1,5},{2,112,5},{1,10},{2,103,5},{1,18},{2,104,5},{1,26},{2,116,5},{1,30},{2,113,5},{1,34},{2,109,5},{2,102,5},{2,123,5}},
	 -- 英雄特色
	describe2 =  "物理与火焰攻击并存，坚强的护盾，持续输出能力强，生存与输出的完美结合，传说中的六边形战士",
	 -- 流派推荐
	talentRecommendId =  {101,102,103},
	 -- 养成攻略
	describe3 =  "前期物理和火焰装备都可以，优先需要攻击符石，比如：泉水，急速，锋利/火焰，轻盈符石，锋利火焰选择一个就可以了，生存符石：防御，嗜血，活力，无畏。\r\n天赋选择优先生存技能，比如神圣庇护，圣光闪现，然后是输出和控制技能：圣火之盾，神圣震击，集中，愤怒之锤，神圣风暴，BUFF技能可以不着急。\r\n宠物根据物理和火焰，可以选择：岩化龙和火灵等火焰和物理系宠物。\r\n光环可激活急速光环、暴击光环或防御光环。皮肤选择根据玩的方向选择。"
};

gHeroProfession[2] = {
	 -- 键
	key =  2,
	 -- 职业
	profession =  "魔法师",
	 -- 职业图标
	icon =  "uiTexture/profession/profession_2.png",
	 -- 魔物之地背景
	professionTowerBg =  "singleUI/professionTowerBg/fire_ice.jpg",
	 -- 职业背景
	bgIcon =  "uiTexture/profession/profession_bg_2.png",
	 -- 竞技场职业图标
	arenaIcon =  "uiTexture/profession/profession_2_3.png",
	 -- 工会科技职业图标
	guildScienceActiveIcon =  "uiTexture/profession/profession_2_1.png",
	 -- 工会科技职业图标
	guildScienceInactiveIcon =  "uiTexture/profession/profession_2_2.png",
	 -- 初始英雄
	hero =  201,
	 -- 出现栏位编号
	showFieldId =  2,
	 -- 幻化起始id
	changeSkinId =  10201,
	 -- 职业描述
	describe =  "暴力法师，善于操控火焰和冰霜，高速施法，爆发伤害。",
	 -- 推荐星级
	star =  {{1,4},{2,10},{3,10}},
	 -- 推荐描述
	starDesc =  {"弱","爆炸","困难"},
	 -- 属性类型
	attribute =  {13,14},
	 -- 属性描述
	attributeDesc =  {"火焰","冰霜"},
	 -- 徽章
	badge =  702,
	 -- 高级徽章
	badgeHigh =  712,
	 -- 职业塔钥匙
	professionKey =  2702,
	 -- 天赋推荐
	talentRecommend =  {{1,1},{2,206,5},{1,5},{2,204,5},{1,10},{2,201,5},{2,216,5},{1,18},{2,208,5},{1,26},{2,214,5},{1,30},{1,34},{2,209,5},{2,212,5},{2,223,5}},
	 -- 英雄特色
	describe2 =  "双重施法，技能可以施放两次，冰霜和火焰的掌控者，法术输出的极致",
	 -- 流派推荐
	talentRecommendId =  {201,202,203},
	 -- 养成攻略
	describe3 =  "前期冰霜和火焰装备都可以，优先需要攻击符石，比如：泉水，急速，冰霜/火焰，轻盈符石，冰霜/火焰选择一个就可以了，生存符石：防御，嗜血，活力，庇护。\r\n天赋选择优先生存技能：火焰护体、法术缓和，输出技能：奥术冲击、奥数弹幕双属性伤害。BUFF技能冷却思维，冰霜和火焰攻击，还有急速的增幅。恢复法力值天赋技能：精妙。\r\n宠物可选择：融冰雪人和熔岩三宝等冰霜和火焰系宠物。\r\n光环可激活暴击光环或防御光环，BUFF加了急速，很容易100%急速，所以可以不选择急速光环，皮肤选择根据玩的方向选择。"
};

gHeroProfession[3] = {
	 -- 键
	key =  3,
	 -- 职业
	profession =  "暗猎者",
	 -- 职业图标
	icon =  "uiTexture/profession/profession_3.png",
	 -- 魔物之地背景
	professionTowerBg =  "singleUI/professionTowerBg/ice_pos.jpg",
	 -- 职业背景
	bgIcon =  "uiTexture/profession/profession_bg_3.png",
	 -- 竞技场职业图标
	arenaIcon =  "uiTexture/profession/profession_3_3.png",
	 -- 工会科技职业图标
	guildScienceActiveIcon =  "uiTexture/profession/profession_3_1.png",
	 -- 工会科技职业图标
	guildScienceInactiveIcon =  "uiTexture/profession/profession_3_2.png",
	 -- 初始英雄
	hero =  301,
	 -- 出现栏位编号
	showFieldId =  2,
	 -- 幻化起始id
	changeSkinId =  10301,
	 -- 职业描述
	describe =  "极限刺客，挥动冰霜与毒素的兵刃，暗中出击，致命输出。",
	 -- 推荐星级
	star =  {{1,5},{2,8},{3,9}},
	 -- 推荐描述
	starDesc =  {"中等","强","困难"},
	 -- 属性类型
	attribute =  {14,15},
	 -- 属性描述
	attributeDesc =  {"冰霜","毒素"},
	 -- 徽章
	badge =  703,
	 -- 高级徽章
	badgeHigh =  713,
	 -- 职业塔钥匙
	professionKey =  2703,
	 -- 天赋推荐
	talentRecommend =  {{1,1},{2,301,5},{1,5},{2,308,5},{1,10},{2,315,5},{1,18},{2,302,5},{2,309,5},{1,26},{2,323,5},{1,30},{1,34},{2,303,5},{2,314,5},{2,322,5}},
	 -- 英雄特色
	describe2 =  "刺客类英雄，连击，暴击，急速，极致输出与极致身法兼有",
	 -- 流派推荐
	talentRecommendId =  {301,302,303},
	 -- 养成攻略
	describe3 =  "前期冰霜和毒素装备都可以，优先需要攻击符石，比如：泉水，撕裂，冰霜/毒素，轻盈符石，冰霜/毒素选择一个就可以了，生存符石：防御，嗜血，活力，强壮。\r\n天赋选择优先生存技能：绝境之舞、迷惑之雾，输出技能：速效毒药，持续输出技能。\r\n宠物可选择：融冰雪人长绒风狼，等冰霜和毒素系宠物。\r\n光环可激活暴击光环或防御光环，皮肤选择根据玩的方向选择。"
};

gHeroProfession[4] = {
	 -- 键
	key =  4,
	 -- 职业
	profession =  "德鲁伊",
	 -- 职业图标
	icon =  "uiTexture/profession/profession_4.png",
	 -- 魔物之地背景
	professionTowerBg =  "singleUI/professionTowerBg/pos_phy.jpg",
	 -- 职业背景
	bgIcon =  "uiTexture/profession/profession_bg_4.png",
	 -- 竞技场职业图标
	arenaIcon =  "uiTexture/profession/profession_4_3.png",
	 -- 工会科技职业图标
	guildScienceActiveIcon =  "uiTexture/profession/profession_4_1.png",
	 -- 工会科技职业图标
	guildScienceInactiveIcon =  "uiTexture/profession/profession_4_2.png",
	 -- 初始英雄
	hero =  401,
	 -- 出现栏位编号
	showFieldId =  2,
	 -- 幻化起始id
	changeSkinId =  10401,
	 -- 职业描述
	describe =  "坦克小德，生存和回复能力超强，伤害也十分强力。",
	 -- 推荐星级
	star =  {{1,10},{2,5},{3,8}},
	 -- 推荐描述
	starDesc =  {"强","中等","适中"},
	 -- 属性类型
	attribute =  {15,12},
	 -- 属性描述
	attributeDesc =  {"毒素","物理"},
	 -- 徽章
	badge =  704,
	 -- 高级徽章
	badgeHigh =  714,
	 -- 职业塔钥匙
	professionKey =  2704,
	 -- 天赋推荐
	talentRecommend =  {{1,1},{2,405,5},{1,5},{2,402,5},{1,10},{2,401,5},{2,414,5},{1,18},{2,416,5},{1,26},{1,30},{2,407,5},{1,34},{2,409,5},{2,423,5},{2,422,5}},
	 -- 英雄特色
	describe2 =  "生存能力极强，有控制类技能，治疗很强，同时被攻击时候还有降低对方攻击效果",
	 -- 流派推荐
	talentRecommendId =  {401,402,403},
	 -- 养成攻略
	describe3 =  "前期物理和毒素装备都可以，可以优先需要攻击符石，比如：急速，撕裂，物理/毒素，轻盈符石，物理/毒素选择一个就可以了，生存符石：防御，嗜血，活力，无畏。\r\n天赋选择优先生存技能。\r\n宠物可选择：岩化龙、绿茵和猴子等冰霜和毒素系宠物。\r\n光环可激活急速光环或者防御光环，前期用防御，后期可用急速光环，皮肤选择根据玩的方向选择。"
};

gHeroProfession[5] = {
	 -- 键
	key =  5,
	 -- 职业
	profession =  "弓箭手",
	 -- 职业图标
	icon =  "uiTexture/profession/profession_5.png",
	 -- 魔物之地背景
	professionTowerBg =  "singleUI/professionTowerBg/phy_ice.jpg",
	 -- 职业背景
	bgIcon =  "uiTexture/profession/profession_bg_4.png",
	 -- 竞技场职业图标
	arenaIcon =  "uiTexture/profession/profession_5_3.png",
	 -- 工会科技职业图标
	guildScienceActiveIcon =  "uiTexture/profession/profession_4_1.png",
	 -- 工会科技职业图标
	guildScienceInactiveIcon =  "uiTexture/profession/profession_4_2.png",
	 -- 初始英雄
	hero =  501,
	 -- 出现栏位编号
	showFieldId =  2,
	 -- 幻化起始id
	changeSkinId =  10501,
	 -- 职业描述
	describe =  "敏捷弓手，可以灵巧地与敌人周旋，也能暴力输出一击致命。",
	 -- 推荐星级
	star =  {{1,7},{2,8},{3,6}},
	 -- 推荐描述
	starDesc =  {"中等","强","适中"},
	 -- 属性类型
	attribute =  {12,14},
	 -- 属性描述
	attributeDesc =  {"物理","冰霜"},
	 -- 徽章
	badge =  705,
	 -- 高级徽章
	badgeHigh =  715,
	 -- 职业塔钥匙
	professionKey =  2705,
	 -- 天赋推荐
	talentRecommend =  {{1,1},{2,505,5},{1,5},{2,502,5},{1,10},{2,501,5},{2,514,5},{1,18},{2,516,5},{1,26},{1,30},{2,507,5},{1,34},{2,509,5},{2,523,5},{2,522,5}},
	 -- 英雄特色
	describe2 =  "对目标造成双倍伤害，物理和冰霜的掌控者，极致输出",
	 -- 流派推荐
	talentRecommendId =  {501,502,503},
	 -- 养成攻略
	describe3 =  "前期物理和冰霜装备都可以，优先需要攻击符石，比如：振奋，急速，锋利/冰寒，轻盈符石，锋利/冰寒选择一个就可以了，生存符石：防御，嗜血，活力，树叶。\r\n天赋选择优先输出技能，比如召唤野兽，猎人印记，然后是生存技能：寒冰之墙冰霜治愈，BUFF技能鹰之视野。\r\n宠物根据物理和冰霜，可以选择：岩化龙和御麟龙等物理和冰霜系宠物。\r\n光环可激活急速光环、暴击光环或防御光环。皮肤选择根据玩的方向选择。闪避流适合前期和PVP中使用，后期还是暴力输出为主。"
};

return gHeroProfession
