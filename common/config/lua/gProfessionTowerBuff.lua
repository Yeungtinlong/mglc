
-- gProfessionTowerBuff.xlsx 职业塔卡组表
local gProfessionTowerBuff = {};

-- 数量
gProfessionTowerBuff.count = 24;

-- key数组
gProfessionTowerBuff.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24};




gProfessionTowerBuff[1] = {
	 -- buff类型
	id =  1,
	 -- buff编号
	buffId =  {109072,109073,109074,109075,109076,109077,109078,109079,109080,109081},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/hp.png",
	 -- 自动选择属性名
	name =  "生命值"
};

gProfessionTowerBuff[2] = {
	 -- buff类型
	id =  2,
	 -- buff编号
	buffId =  {110039,110040,110041,110042,110043,110044,110045,110046,110047,110048},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/mp.png",
	 -- 自动选择属性名
	name =  "法力值"
};

gProfessionTowerBuff[3] = {
	 -- buff类型
	id =  3,
	 -- buff编号
	buffId =  {111033,111034,111035,111036,111037,111038,111039,111040,111041,111042},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/cure.png",
	 -- 自动选择属性名
	name =  "生命恢复"
};

gProfessionTowerBuff[4] = {
	 -- buff类型
	id =  4,
	 -- buff编号
	buffId =  {112031,112032,112033,112034,112035,112036,112037,112038,112039,112040},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/mp.png",
	 -- 自动选择属性名
	name =  "法力恢复"
};

gProfessionTowerBuff[5] = {
	 -- buff类型
	id =  5,
	 -- buff编号
	buffId =  {124053,124054,124055,124056,124057,124058,124059,124060,124061,124062},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/haste.png",
	 -- 自动选择属性名
	name =  "急速"
};

gProfessionTowerBuff[6] = {
	 -- buff类型
	id =  6,
	 -- buff编号
	buffId =  {125033,125034,125035,125036,125037,125038,125039,125040,125041,125042},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/accurate.png",
	 -- 自动选择属性名
	name =  "精准"
};

gProfessionTowerBuff[7] = {
	 -- buff类型
	id =  7,
	 -- buff编号
	buffId =  {126052,126053,126054,126055,126056,126057,126058,126059,126060,126061},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/combo.png",
	 -- 自动选择属性名
	name =  "连击"
};

gProfessionTowerBuff[8] = {
	 -- buff类型
	id =  8,
	 -- buff编号
	buffId =  {127053,127054,127055,127056,127057,127058,127059,127060,127061,127062},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/crit.png",
	 -- 自动选择属性名
	name =  "暴击"
};

gProfessionTowerBuff[9] = {
	 -- buff类型
	id =  9,
	 -- buff编号
	buffId =  {133045,133046,133047,133048,133049,133050,133051,133052,133053,133054},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/def.png",
	 -- 自动选择属性名
	name =  "防御"
};

gProfessionTowerBuff[10] = {
	 -- buff类型
	id =  10,
	 -- buff编号
	buffId =  {134038,134039,134040,134041,134042,134043,134044,134045,134046,134047},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/toughness.png",
	 -- 自动选择属性名
	name =  "韧性"
};

gProfessionTowerBuff[11] = {
	 -- buff类型
	id =  11,
	 -- buff编号
	buffId =  {136051,136052,136053,136054,136055,136056,136057,136058,136059,136060},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/parry.png",
	 -- 自动选择属性名
	name =  "格挡"
};

gProfessionTowerBuff[12] = {
	 -- buff类型
	id =  12,
	 -- buff编号
	buffId =  {135051,135052,135053,135054,135055,135056,135057,135058,135059,135060},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/dodge.png",
	 -- 自动选择属性名
	name =  "闪避"
};

gProfessionTowerBuff[13] = {
	 -- buff类型
	id =  13,
	 -- buff编号
	buffId =  {119045,119046,119047,119048,119049,119050,119051,119052,119053,119054},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/physics.png",
	 -- 自动选择属性名
	name =  "物理攻击"
};

gProfessionTowerBuff[14] = {
	 -- buff类型
	id =  14,
	 -- buff编号
	buffId =  {120049,120050,120051,120052,120053,120054,120055,120056,120057,120058},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/fire.png",
	 -- 自动选择属性名
	name =  "火焰攻击"
};

gProfessionTowerBuff[15] = {
	 -- buff类型
	id =  15,
	 -- buff编号
	buffId =  {121055,121056,121057,121058,121059,121060,121061,121062,121063,121064},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/ice.png",
	 -- 自动选择属性名
	name =  "冰霜攻击"
};

gProfessionTowerBuff[16] = {
	 -- buff类型
	id =  16,
	 -- buff编号
	buffId =  {122055,122056,122057,122058,122059,122060,122061,122062,122063,122064},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/poison.png",
	 -- 自动选择属性名
	name =  "毒素攻击"
};

gProfessionTowerBuff[17] = {
	 -- buff类型
	id =  17,
	 -- buff编号
	buffId =  {128047,128048,128049,128050,128051,128052,128053,128054,128055,128056},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/physicsDef.png",
	 -- 自动选择属性名
	name =  "物理抗性"
};

gProfessionTowerBuff[18] = {
	 -- buff类型
	id =  18,
	 -- buff编号
	buffId =  {129038,129039,129040,129041,129042,129043,129044,129045,129046,129047},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/fireDef.png",
	 -- 自动选择属性名
	name =  "火焰抗性"
};

gProfessionTowerBuff[19] = {
	 -- buff类型
	id =  19,
	 -- buff编号
	buffId =  {130047,130048,130049,130050,130051,130052,130053,130054,130055,130056},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/iceDef.png",
	 -- 自动选择属性名
	name =  "冰霜抗性"
};

gProfessionTowerBuff[20] = {
	 -- buff类型
	id =  20,
	 -- buff编号
	buffId =  {131055,131056,131057,131058,131059,131060,131061,131062,131063,131064},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/poisonDef.png",
	 -- 自动选择属性名
	name =  "毒素抗性"
};

gProfessionTowerBuff[21] = {
	 -- buff类型
	id =  21,
	 -- buff编号
	buffId =  {137016,137017,137018,137019,137020,137021,137022,137023,137024,137025},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/combo.png",
	 -- 自动选择属性名
	name =  "连击伤害"
};

gProfessionTowerBuff[22] = {
	 -- buff类型
	id =  22,
	 -- buff编号
	buffId =  {138016,138017,138018,138019,138020,138021,138022,138023,138024,138025},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/crit.png",
	 -- 自动选择属性名
	name =  "暴击伤害"
};

gProfessionTowerBuff[23] = {
	 -- buff类型
	id =  23,
	 -- buff编号
	buffId =  {139010,139011,139012,139013,139014,139015,139016,139017,139018,139019},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/physics.png",
	 -- 自动选择属性名
	name =  "伤害增加"
};

gProfessionTowerBuff[24] = {
	 -- buff类型
	id =  24,
	 -- buff编号
	buffId =  {140010,140011,140012,140013,140014,140015,140016,140017,140018,140019},
	 -- 图标
	icon =  "uiTexture/uiIcons/professionTower/def.png",
	 -- 自动选择属性名
	name =  "受伤减少"
};

return gProfessionTowerBuff
