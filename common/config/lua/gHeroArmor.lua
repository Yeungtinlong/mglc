
-- gHeroArmor.xlsx 灵铠表
local gHeroArmor = {};

-- 数量
gHeroArmor.count = 5;

-- key数组
gHeroArmor.keys = {100101,100201,100301,100401,100501};




gHeroArmor[100101] = {
	 -- 键
	key =  100101,
	 -- 名字
	name =  "赤兔神将",
	 -- 职业
	profession =  1,
	 -- 头像
	head =  "unit/hero/heroHead_120.png",
	 -- 全身像
	body =  "unit/hero/heroBody_120.png",
	 -- 动画
	animation =  "generated/unit/heroAnimation_120.prefab",
	 -- 描述
	describe =  "画戟荧煌射秋水，出关搦战谁敢当？",
	 -- 属性加成（属性类型，加成值）
	attribute =  {{40,0.05},{41,0.05},{19,0.1},{28,0.1},{49,0.05},{50,0.05}},
	 -- 天命技能
	buffId =  {801939},
	 -- 天命技能描述
	buffDesc =  "人中之龙：开始战斗后，使自身每2秒获得一层（所有攻击+1%）效果，使目标每2秒获得一层（防御-1%）效果，持续整场战斗，最多叠加20层。(该效果不可被驱散/净化)"
};

gHeroArmor[100201] = {
	 -- 键
	key =  100201,
	 -- 名字
	name =  "天空领主",
	 -- 职业
	profession =  2,
	 -- 头像
	head =  "unit/hero/heroHead_220.png",
	 -- 全身像
	body =  "unit/hero/heroBody_220.png",
	 -- 动画
	animation =  "generated/unit/heroAnimation_220.prefab",
	 -- 描述
	describe =  "手握天空权柄，审判云层之下的一切罪恶。",
	 -- 属性加成（属性类型，加成值）
	attribute =  {{41,0.05},{42,0.05},{19,0.1},{17,0.1},{49,0.05},{50,0.05}},
	 -- 天命技能
	buffId =  {801942,801943},
	 -- 天命技能描述
	buffDesc =  "空之神杖：施放技能时，使目标获得一层（所有攻击-1%，韧性-1%）效果，持续整场战斗，最多叠加20层。(该效果不可被净化)"
};

gHeroArmor[100301] = {
	 -- 键
	key =  100301,
	 -- 名字
	name =  "暗影主宰",
	 -- 职业
	profession =  3,
	 -- 头像
	head =  "unit/hero/heroHead_320.png",
	 -- 全身像
	body =  "unit/hero/heroBody_320.png",
	 -- 动画
	animation =  "generated/unit/heroAnimation_320.prefab",
	 -- 描述
	describe =  "融入夜色的迅捷豹影，悄无声息地划过魔物的咽喉。",
	 -- 属性加成（属性类型，加成值）
	attribute =  {{42,0.05},{43,0.05},{29,0.1},{18,0.1},{49,0.05},{50,0.05}},
	 -- 天命技能
	buffId =  {801944,801946},
	 -- 天命技能描述
	buffDesc =  "刀锋之跃：进入战斗时，使自身获得（闪避+30%，连击+30%）效果，该效果每2秒衰减1%，60秒后效果结束。(该效果不可被驱散)"
};

gHeroArmor[100401] = {
	 -- 键
	key =  100401,
	 -- 名字
	name =  "万兽统领",
	 -- 职业
	profession =  4,
	 -- 头像
	head =  "unit/hero/heroHead_420.png",
	 -- 全身像
	body =  "unit/hero/heroBody_420.png",
	 -- 动画
	animation =  "generated/unit/heroAnimation_420.prefab",
	 -- 描述
	describe =  "让所有野蛮的来犯者，臣服在巨熊的咆哮与践踏之下。",
	 -- 属性加成（属性类型，加成值）
	attribute =  {{43,0.05},{40,0.05},{28,0.1},{18,0.1},{49,0.05},{50,0.05}},
	 -- 天命技能
	buffId =  {801947},
	 -- 天命技能描述
	buffDesc =  "兽王怒吼：开始战斗后，使自身每2秒获得一层（命中+1%）效果，使目标每2秒获得一层（格挡-1%）效果，持续整场战斗，最多叠加20层。(该效果不可被驱散/净化)"
};

gHeroArmor[100501] = {
	 -- 键
	key =  100501,
	 -- 名字
	name =  "绿野仙灵",
	 -- 职业
	profession =  5,
	 -- 头像
	head =  "unit/hero/heroHead_520.png",
	 -- 全身像
	body =  "unit/hero/heroBody_520.png",
	 -- 动画
	animation =  "generated/unit/heroAnimation_520.prefab",
	 -- 描述
	describe =  "神秘的丛林精灵，与灵鹿一起守护着万物生灵。",
	 -- 属性加成（属性类型，加成值）
	attribute =  {{40,0.05},{42,0.05},{29,0.1},{19,0.1},{49,0.05},{50,0.05}},
	 -- 天命技能
	buffId =  {801950},
	 -- 天命技能描述
	buffDesc =  "灵魂标记：攻击命中时，使目标获得一层（防御-1%）效果，持续整场战斗，最多叠加30层。(该效果不可被净化)"
};

return gHeroArmor
