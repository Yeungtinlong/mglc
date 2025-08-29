
-- gAttribute.xlsx 属性表
local gAttribute = {};

-- 数量
gAttribute.count = 54;

-- key数组
gAttribute.keys = {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,46,47,48,49,53,22,23,24,25,26,27,28,29,50,54,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,51,52};

gAttribute.hp=1
gAttribute.mp=2
gAttribute.hpRecover=3
gAttribute.mpRecover=4
gAttribute.killHpRecover=5
gAttribute.killMpRecover=6
gAttribute.comboRecover=7
gAttribute.critRecover=8
gAttribute.parryRecover=9
gAttribute.dodgeRecover=10
gAttribute.atkInterval=11
gAttribute.physics=12
gAttribute.fire=13
gAttribute.ice=14
gAttribute.poison=15
gAttribute.haste=16
gAttribute.accurate=17
gAttribute.combo=18
gAttribute.crit=19
gAttribute.comboDamage=20
gAttribute.critDamage=21
gAttribute.cd=46
gAttribute.cost=47
gAttribute.level=48
gAttribute.damageAdd=49
gAttribute.pvpDamageAdd=53
gAttribute.physicsDef=22
gAttribute.fireDef=23
gAttribute.iceDef=24
gAttribute.poisonDef=25
gAttribute.def=26
gAttribute.toughness=27
gAttribute.parry=28
gAttribute.dodge=29
gAttribute.damageReduce=50
gAttribute.pvpDamageReduce=54
gAttribute.hpUp=30
gAttribute.mpUp=31
gAttribute.hpRecoverUp=32
gAttribute.mpRecoverUp=33
gAttribute.killHpRecoverUp=34
gAttribute.killMpRecoverUp=35
gAttribute.comboRecoverUp=36
gAttribute.critRecoverUp=37
gAttribute.parryRecoverUp=38
gAttribute.dodgeRecoverUp=39
gAttribute.physicsUp=40
gAttribute.fireUp=41
gAttribute.iceUp=42
gAttribute.poisonUp=43
gAttribute.allAtkUp=44
gAttribute.allDefUp=45
gAttribute.cdUp=51
gAttribute.costUp=52



gAttribute[1] = {
	 -- 键
	id =  1,
	 -- 属性类型
	name =  "hp",
	 -- 名称
	describe =  "生命值",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.3
};

gAttribute[2] = {
	 -- 键
	id =  2,
	 -- 属性类型
	name =  "mp",
	 -- 名称
	describe =  "法力值",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  2
};

gAttribute[3] = {
	 -- 键
	id =  3,
	 -- 属性类型
	name =  "hpRecover",
	 -- 名称
	describe =  "生命恢复",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  5.71
};

gAttribute[4] = {
	 -- 键
	id =  4,
	 -- 属性类型
	name =  "mpRecover",
	 -- 名称
	describe =  "法力恢复",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  5.71
};

gAttribute[5] = {
	 -- 键
	id =  5,
	 -- 属性类型
	name =  "killHpRecover",
	 -- 名称
	describe =  "击杀回血",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.571
};

gAttribute[6] = {
	 -- 键
	id =  6,
	 -- 属性类型
	name =  "killMpRecover",
	 -- 名称
	describe =  "击杀回蓝",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  2.08
};

gAttribute[7] = {
	 -- 键
	id =  7,
	 -- 属性类型
	name =  "comboRecover",
	 -- 名称
	describe =  "连击回血",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1.27
};

gAttribute[8] = {
	 -- 键
	id =  8,
	 -- 属性类型
	name =  "critRecover",
	 -- 名称
	describe =  "暴击回血",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1.27
};

gAttribute[9] = {
	 -- 键
	id =  9,
	 -- 属性类型
	name =  "parryRecover",
	 -- 名称
	describe =  "格挡回血",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1.27
};

gAttribute[10] = {
	 -- 键
	id =  10,
	 -- 属性类型
	name =  "dodgeRecover",
	 -- 名称
	describe =  "闪避回血",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1.27
};

gAttribute[11] = {
	 -- 键
	id =  11,
	 -- 属性类型
	name =  "atkInterval",
	 -- 名称
	describe =  "攻击间隔",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0.75",
	 -- 值上限
	valueMax =  "3",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  3,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0
};

gAttribute[12] = {
	 -- 键
	id =  12,
	 -- 属性类型
	name =  "physics",
	 -- 名称
	describe =  "物理攻击",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  3
};

gAttribute[13] = {
	 -- 键
	id =  13,
	 -- 属性类型
	name =  "fire",
	 -- 名称
	describe =  "火焰攻击",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  3
};

gAttribute[14] = {
	 -- 键
	id =  14,
	 -- 属性类型
	name =  "ice",
	 -- 名称
	describe =  "冰霜攻击",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  3
};

gAttribute[15] = {
	 -- 键
	id =  15,
	 -- 属性类型
	name =  "poison",
	 -- 名称
	describe =  "毒素攻击",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  3
};

gAttribute[16] = {
	 -- 键
	id =  16,
	 -- 属性类型
	name =  "haste",
	 -- 名称
	describe =  "急速",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "1",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[17] = {
	 -- 键
	id =  17,
	 -- 属性类型
	name =  "accurate",
	 -- 名称
	describe =  "命中",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {28,29},
	 -- 关联主体类型
	linkType =  "other",
	 -- 关联计算方式
	attributeMergeType =  3,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[18] = {
	 -- 键
	id =  18,
	 -- 属性类型
	name =  "combo",
	 -- 名称
	describe =  "连击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[19] = {
	 -- 键
	id =  19,
	 -- 属性类型
	name =  "crit",
	 -- 名称
	describe =  "暴击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[20] = {
	 -- 键
	id =  20,
	 -- 属性类型
	name =  "comboDamage",
	 -- 名称
	describe =  "连击伤害",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0
};

gAttribute[21] = {
	 -- 键
	id =  21,
	 -- 属性类型
	name =  "critDamage",
	 -- 名称
	describe =  "暴击伤害",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0
};

gAttribute[46] = {
	 -- 键
	id =  46,
	 -- 属性类型
	name =  "cd",
	 -- 名称
	describe =  "技能冷却",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0
};

gAttribute[47] = {
	 -- 键
	id =  47,
	 -- 属性类型
	name =  "cost",
	 -- 名称
	describe =  "技能消耗",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0
};

gAttribute[48] = {
	 -- 键
	id =  48,
	 -- 属性类型
	name =  "level",
	 -- 名称
	describe =  "技能等级",
	 -- 显示格式
	showFormat =  "",
	 -- 值下限
	valueMin =  "1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0
};

gAttribute[49] = {
	 -- 键
	id =  49,
	 -- 属性类型
	name =  "damageAdd",
	 -- 名称
	describe =  "伤害增加",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1
};

gAttribute[53] = {
	 -- 键
	id =  53,
	 -- 属性类型
	name =  "pvpDamageAdd",
	 -- 名称
	describe =  "PVP增伤",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1
};

gAttribute[22] = {
	 -- 键
	id =  22,
	 -- 属性类型
	name =  "physicsDef",
	 -- 名称
	describe =  "物理抗性",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[23] = {
	 -- 键
	id =  23,
	 -- 属性类型
	name =  "fireDef",
	 -- 名称
	describe =  "火焰抗性",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[24] = {
	 -- 键
	id =  24,
	 -- 属性类型
	name =  "iceDef",
	 -- 名称
	describe =  "冰霜抗性",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[25] = {
	 -- 键
	id =  25,
	 -- 属性类型
	name =  "poisonDef",
	 -- 名称
	describe =  "毒素抗性",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[26] = {
	 -- 键
	id =  26,
	 -- 属性类型
	name =  "def",
	 -- 名称
	describe =  "防御",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[27] = {
	 -- 键
	id =  27,
	 -- 属性类型
	name =  "toughness",
	 -- 名称
	describe =  "韧性",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {18,19},
	 -- 关联主体类型
	linkType =  "other",
	 -- 关联计算方式
	attributeMergeType =  3,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[28] = {
	 -- 键
	id =  28,
	 -- 属性类型
	name =  "parry",
	 -- 名称
	describe =  "格挡",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[29] = {
	 -- 键
	id =  29,
	 -- 属性类型
	name =  "dodge",
	 -- 名称
	describe =  "闪避",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  0.5
};

gAttribute[50] = {
	 -- 键
	id =  50,
	 -- 属性类型
	name =  "damageReduce",
	 -- 名称
	describe =  "受伤减少",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1
};

gAttribute[54] = {
	 -- 键
	id =  54,
	 -- 属性类型
	name =  "pvpDamageReduce",
	 -- 名称
	describe =  "PVP减伤",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "0",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {},
	 -- 关联主体类型
	linkType =  "",
	 -- 关联计算方式
	attributeMergeType =  0,
	 -- 属性战力
	attributePower =  1
};

gAttribute[30] = {
	 -- 键
	id =  30,
	 -- 属性类型
	name =  "hpUp",
	 -- 名称
	describe =  "生命值",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {1},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[31] = {
	 -- 键
	id =  31,
	 -- 属性类型
	name =  "mpUp",
	 -- 名称
	describe =  "法力值",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {2},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[32] = {
	 -- 键
	id =  32,
	 -- 属性类型
	name =  "hpRecoverUp",
	 -- 名称
	describe =  "生命恢复",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {3},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[33] = {
	 -- 键
	id =  33,
	 -- 属性类型
	name =  "mpRecoverUp",
	 -- 名称
	describe =  "法力恢复",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {4},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[34] = {
	 -- 键
	id =  34,
	 -- 属性类型
	name =  "killHpRecoverUp",
	 -- 名称
	describe =  "击杀回血",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {5},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[35] = {
	 -- 键
	id =  35,
	 -- 属性类型
	name =  "killMpRecoverUp",
	 -- 名称
	describe =  "击杀回蓝",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {6},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[36] = {
	 -- 键
	id =  36,
	 -- 属性类型
	name =  "comboRecoverUp",
	 -- 名称
	describe =  "连击回血",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {7},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[37] = {
	 -- 键
	id =  37,
	 -- 属性类型
	name =  "critRecoverUp",
	 -- 名称
	describe =  "暴击回血",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {8},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[38] = {
	 -- 键
	id =  38,
	 -- 属性类型
	name =  "parryRecoverUp",
	 -- 名称
	describe =  "格挡回血",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {9},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[39] = {
	 -- 键
	id =  39,
	 -- 属性类型
	name =  "dodgeRecoverUp",
	 -- 名称
	describe =  "闪避回血",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {10},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[40] = {
	 -- 键
	id =  40,
	 -- 属性类型
	name =  "physicsUp",
	 -- 名称
	describe =  "物理攻击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {12},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[41] = {
	 -- 键
	id =  41,
	 -- 属性类型
	name =  "fireUp",
	 -- 名称
	describe =  "火焰攻击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {13},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[42] = {
	 -- 键
	id =  42,
	 -- 属性类型
	name =  "iceUp",
	 -- 名称
	describe =  "冰霜攻击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {14},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[43] = {
	 -- 键
	id =  43,
	 -- 属性类型
	name =  "poisonUp",
	 -- 名称
	describe =  "毒素攻击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {15},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[44] = {
	 -- 键
	id =  44,
	 -- 属性类型
	name =  "allAtkUp",
	 -- 名称
	describe =  "所有攻击",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {40,41,42,43},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  2,
	 -- 属性战力
	attributePower =  0
};

gAttribute[45] = {
	 -- 键
	id =  45,
	 -- 属性类型
	name =  "allDefUp",
	 -- 名称
	describe =  "所有抗性",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {22,23,24,25},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  2,
	 -- 属性战力
	attributePower =  0
};

gAttribute[51] = {
	 -- 键
	id =  51,
	 -- 属性类型
	name =  "cdUp",
	 -- 名称
	describe =  "技能冷却",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {46},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

gAttribute[52] = {
	 -- 键
	id =  52,
	 -- 属性类型
	name =  "costUp",
	 -- 名称
	describe =  "技能消耗",
	 -- 显示格式
	showFormat =  "%",
	 -- 值下限
	valueMin =  "-1",
	 -- 值上限
	valueMax =  "",
	 -- 默认值
	defaultValue =  "",
	 -- 属性合并方式
	mergeType =  1,
	 -- 关联属性组
	linkTargets =  {47},
	 -- 关联主体类型
	linkType =  "own",
	 -- 关联计算方式
	attributeMergeType =  6,
	 -- 属性战力
	attributePower =  0
};

return gAttribute
