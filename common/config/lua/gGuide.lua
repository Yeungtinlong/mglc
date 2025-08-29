
-- gGuide.xlsx 游戏引导表
local gGuide = {};

-- 数量
gGuide.count = 92;

-- key数组
gGuide.keys = {101,201,301,302,303,304,305,306,401,402,403,404,405,406,407,501,502,4201,601,602,603,701,702,2601,901,902,903,4001,4002,1101,1102,1103,1201,1202,1401,1402,1501,1601,1701,1702,1801,1901,1902,2001,2002,2301,2302,2303,3001,3002,2401,2402,2403,2404,2501,2700,2701,2702,2801,2802,2803,2901,3101,3102,3201,3202,3301,3401,3503,3501,3502,3601,3602,3701,3702,3703,3704,3705,3706,3801,3802,3803,3901,3902,3903,4101,4301,4302,4401,4402,4501,4502};




gGuide[101] = {
	 -- 键
	key =  101,
	 -- 描述
	describe =  "开始游戏-介绍背景",
	 -- 组编号
	groupIndex =  1,
	 -- 描述
	content =  "魔物大军来袭，请尽快招募英雄前往抵抗！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.677",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[201] = {
	 -- 键
	key =  201,
	 -- 描述
	describe =  "招募英雄-介绍招募",
	 -- 组编号
	groupIndex =  2,
	 -- 描述
	content =  "点击头像可以选择英雄，快招募喜欢的英雄吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-81",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[301] = {
	 -- 键
	key =  301,
	 -- 描述
	describe =  "开宝箱-点击任意宝箱",
	 -- 组编号
	groupIndex =  3,
	 -- 描述
	content =  "打开$1就能获得装备，快买一个看看吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[302] = {
	 -- 键
	key =  302,
	 -- 描述
	describe =  "穿戴装备-点击装备按钮",
	 -- 组编号
	groupIndex =  3,
	 -- 描述
	content =  "",
	 -- 前置指引步骤
	preGuideId =  301,
	 -- 不显示对话
	hideDialog =  1,
	 -- 对话位置偏移
	dialogOffset =  "0.72",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[303] = {
	 -- 键
	key =  303,
	 -- 描述
	describe =  "开宝箱-点击任意宝箱",
	 -- 组编号
	groupIndex =  3,
	 -- 描述
	content =  "",
	 -- 前置指引步骤
	preGuideId =  302,
	 -- 不显示对话
	hideDialog =  1,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[304] = {
	 -- 键
	key =  304,
	 -- 描述
	describe =  "穿戴装备-点击替换按钮",
	 -- 组编号
	groupIndex =  3,
	 -- 描述
	content =  "开出了更好的装备，快换上吧！",
	 -- 前置指引步骤
	preGuideId =  303,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.72",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[305] = {
	 -- 键
	key =  305,
	 -- 描述
	describe =  "开宝箱-点击任意宝箱",
	 -- 组编号
	groupIndex =  3,
	 -- 描述
	content =  "",
	 -- 前置指引步骤
	preGuideId =  304,
	 -- 不显示对话
	hideDialog =  1,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[306] = {
	 -- 键
	key =  306,
	 -- 描述
	describe =  "穿戴装备-点击分解按钮",
	 -- 组编号
	groupIndex =  3,
	 -- 描述
	content =  "开到较差的装备可以选择分解。",
	 -- 前置指引步骤
	preGuideId =  305,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.72",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[401] = {
	 -- 键
	key =  401,
	 -- 描述
	describe =  "穿戴装备-点击英雄按钮",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "拿到装备了！现在为你的英雄穿上吧。",
	 -- 前置指引步骤
	preGuideId =  304,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[402] = {
	 -- 键
	key =  402,
	 -- 描述
	describe =  "穿戴装备-点击背包装备",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "穿戴装备前，先查看一下装备属性。",
	 -- 前置指引步骤
	preGuideId =  401,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[403] = {
	 -- 键
	key =  403,
	 -- 描述
	describe =  "穿戴装备-点击穿戴按钮",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "虽然是一件普通的装备，但也好过赤手空拳，现在给英雄穿上吧。",
	 -- 前置指引步骤
	preGuideId =  402,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[404] = {
	 -- 键
	key =  404,
	 -- 描述
	describe =  "穿戴装备-点击背包装备",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "再来看看这件装备吧。",
	 -- 前置指引步骤
	preGuideId =  403,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[405] = {
	 -- 键
	key =  405,
	 -- 描述
	describe =  "穿戴装备-点击穿戴按钮",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "这件装备看起来不错，属性也更高，快穿上吧。",
	 -- 前置指引步骤
	preGuideId =  404,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[406] = {
	 -- 键
	key =  406,
	 -- 描述
	describe =  "穿戴装备-点击背包装备",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "请再穿一件装备吧。",
	 -- 前置指引步骤
	preGuideId =  405,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[407] = {
	 -- 键
	key =  407,
	 -- 描述
	describe =  "穿戴装备-点击穿戴按钮",
	 -- 组编号
	groupIndex =  4,
	 -- 描述
	content =  "竟然是史诗装备，真的太稀有了！快穿上吧。",
	 -- 前置指引步骤
	preGuideId =  406,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[501] = {
	 -- 键
	key =  501,
	 -- 描述
	describe =  "前往冒险-点击冒险按钮",
	 -- 组编号
	groupIndex =  5,
	 -- 描述
	content =  "穿齐一身装备了，快去冒险试试吧！",
	 -- 前置指引步骤
	preGuideId =  303,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[502] = {
	 -- 键
	key =  502,
	 -- 描述
	describe =  "前往冒险-点击开始按钮",
	 -- 组编号
	groupIndex =  5,
	 -- 描述
	content =  "",
	 -- 前置指引步骤
	preGuideId =  501,
	 -- 不显示对话
	hideDialog =  1,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[4201] = {
	 -- 键
	key =  4201,
	 -- 描述
	describe =  "开宝箱-介绍继续开宝箱",
	 -- 组编号
	groupIndex =  42,
	 -- 描述
	content =  "战斗中可以继续开$1，给英雄每个部位都穿上装备！战斗会更加轻松！",
	 -- 前置指引步骤
	preGuideId =  504,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.49",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[601] = {
	 -- 键
	key =  601,
	 -- 描述
	describe =  "冒险首败-点击收取按钮",
	 -- 组编号
	groupIndex =  6,
	 -- 描述
	content =  "冒险失败也有奖励，快领取吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[602] = {
	 -- 键
	key =  602,
	 -- 描述
	describe =  "冒险首败-点击开始按钮",
	 -- 组编号
	groupIndex =  6,
	 -- 描述
	content =  "继续冒险吧，不停地战斗升级才能变得更强！",
	 -- 前置指引步骤
	preGuideId =  601,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[603] = {
	 -- 键
	key =  603,
	 -- 描述
	describe =  "冒险首败-点击英雄按钮",
	 -- 组编号
	groupIndex =  6,
	 -- 描述
	content =  "开始冒险后，英雄会自动战斗，我们去开$1吧！",
	 -- 前置指引步骤
	preGuideId =  602,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[701] = {
	 -- 键
	key =  701,
	 -- 描述
	describe =  "学习天赋-点击天赋按钮",
	 -- 组编号
	groupIndex =  7,
	 -- 描述
	content =  "英雄等级提升了，获得了新的天赋点数，现在去学习天赋吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[702] = {
	 -- 键
	key =  702,
	 -- 描述
	describe =  "学习天赋-点击任意位置",
	 -- 组编号
	groupIndex =  7,
	 -- 描述
	content =  "点击属性条这里进行加点，可以获得属性提升！",
	 -- 前置指引步骤
	preGuideId =  701,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2601] = {
	 -- 键
	key =  2601,
	 -- 描述
	describe =  "学习天赋-点击天赋按钮",
	 -- 组编号
	groupIndex =  26,
	 -- 描述
	content =  "英雄升级获得了天赋点数，现在去学习天赋吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[901] = {
	 -- 键
	key =  901,
	 -- 描述
	describe =  "冒险收取-点击收取按钮",
	 -- 组编号
	groupIndex =  9,
	 -- 描述
	content =  "哇，真厉害！轻松过关，快点领取奖励吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[902] = {
	 -- 键
	key =  902,
	 -- 描述
	describe =  "下一关-点击下一关按钮",
	 -- 组编号
	groupIndex =  9,
	 -- 描述
	content =  "下一关奖励更多哦，请继续冒险吧！",
	 -- 前置指引步骤
	preGuideId =  901,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[903] = {
	 -- 键
	key =  903,
	 -- 描述
	describe =  "继续开宝箱-点击英雄按钮",
	 -- 组编号
	groupIndex =  9,
	 -- 描述
	content =  "开始冒险后，英雄会自动战斗，我们继续开$1吧！",
	 -- 前置指引步骤
	preGuideId =  902,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[4001] = {
	 -- 键
	key =  4001,
	 -- 描述
	describe =  "选择章节-点击领取按钮",
	 -- 组编号
	groupIndex =  40,
	 -- 描述
	content =  "恭喜通过第1章，强大的勇士！请收下您的奖励吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[4002] = {
	 -- 键
	key =  4002,
	 -- 描述
	describe =  "选择章节-点击前往下一章按钮",
	 -- 组编号
	groupIndex =  40,
	 -- 描述
	content =  "",
	 -- 前置指引步骤
	preGuideId =  4001,
	 -- 不显示对话
	hideDialog =  1,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1101] = {
	 -- 键
	key =  1101,
	 -- 描述
	describe =  "仓库-点击仓库按钮",
	 -- 组编号
	groupIndex =  11,
	 -- 描述
	content =  "仓库功能开启了，去看一下你的私人仓库吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1102] = {
	 -- 键
	key =  1102,
	 -- 描述
	describe =  "仓库-介绍仓库",
	 -- 组编号
	groupIndex =  11,
	 -- 描述
	content =  "可以把暂时不用的装备放入仓库，空间不够用时，可以解锁更多空间。",
	 -- 前置指引步骤
	preGuideId =  1101,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1103] = {
	 -- 键
	key =  1103,
	 -- 描述
	describe =  "仓库-点击关闭按钮",
	 -- 组编号
	groupIndex =  11,
	 -- 描述
	content =  "再次点击可以收起仓库，等有需要的时候再来吧。",
	 -- 前置指引步骤
	preGuideId =  1102,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1201] = {
	 -- 键
	key =  1201,
	 -- 描述
	describe =  "装备分解-点击分解按钮",
	 -- 组编号
	groupIndex =  12,
	 -- 描述
	content =  "您的背包已满，请清理一些无用装备吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1202] = {
	 -- 键
	key =  1202,
	 -- 描述
	describe =  "装备分解-介绍装备分解",
	 -- 组编号
	groupIndex =  12,
	 -- 描述
	content =  "选择不想要的装备，点击确定就可以分解啦！",
	 -- 前置指引步骤
	preGuideId =  1201,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.38",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1401] = {
	 -- 键
	key =  1401,
	 -- 描述
	describe =  "宝箱升级-点击升级按钮",
	 -- 组编号
	groupIndex =  14,
	 -- 描述
	content =  "每次通过章节可以突破$1等级，快试试吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[1402] = {
	 -- 键
	key =  1402,
	 -- 描述
	describe =  "宝箱升级-点击升级按钮",
	 -- 组编号
	groupIndex =  14,
	 -- 描述
	content =  "",
	 -- 前置指引步骤
	preGuideId =  1401,
	 -- 不显示对话
	hideDialog =  1,
	 -- 对话位置偏移
	dialogOffset =  "0.75",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[1501] = {
	 -- 键
	key =  1501,
	 -- 描述
	describe =  "自动战斗-点击自动战斗按钮",
	 -- 组编号
	groupIndex =  15,
	 -- 描述
	content =  "开启自动战斗，解放双手安心等收益吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1601] = {
	 -- 键
	key =  1601,
	 -- 描述
	describe =  "战斗加速-点击战斗加速按钮",
	 -- 组编号
	groupIndex =  16,
	 -- 描述
	content =  "开启战斗加速，可以大幅加快战斗速度，快试试吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1701] = {
	 -- 键
	key =  1701,
	 -- 描述
	describe =  "装备合成-点击铁匠铺按钮",
	 -- 组编号
	groupIndex =  17,
	 -- 描述
	content =  "装备合成功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1702] = {
	 -- 键
	key =  1702,
	 -- 描述
	describe =  "装备合成-介绍装备合成",
	 -- 组编号
	groupIndex =  17,
	 -- 描述
	content =  "等级和品质相同的装备可以合成，获得新装备。",
	 -- 前置指引步骤
	preGuideId =  1701,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1801] = {
	 -- 键
	key =  1801,
	 -- 描述
	describe =  "商店-介绍商店",
	 -- 组编号
	groupIndex =  18,
	 -- 描述
	content =  "商城有大量商品和礼包供您挑选，记得常来看看哦。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1901] = {
	 -- 键
	key =  1901,
	 -- 描述
	describe =  "装备重铸-点击铁匠铺按钮",
	 -- 组编号
	groupIndex =  19,
	 -- 描述
	content =  "装备重铸功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[1902] = {
	 -- 键
	key =  1902,
	 -- 描述
	describe =  "装备重铸-介绍装备重铸",
	 -- 组编号
	groupIndex =  19,
	 -- 描述
	content =  "重铸可以重新随机装备的属性值，想要变强就来重铸吧！",
	 -- 前置指引步骤
	preGuideId =  1901,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[2001] = {
	 -- 键
	key =  2001,
	 -- 描述
	describe =  "装备强化-点击强化按钮",
	 -- 组编号
	groupIndex =  20,
	 -- 描述
	content =  "装备强化功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2002] = {
	 -- 键
	key =  2002,
	 -- 描述
	describe =  "装备强化-介绍装备强化",
	 -- 组编号
	groupIndex =  20,
	 -- 描述
	content =  "强化可以大幅提升装备属性，快来打造神器吧！",
	 -- 前置指引步骤
	preGuideId =  2001,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2301] = {
	 -- 键
	key =  2301,
	 -- 描述
	describe =  "训练-点击训练按钮",
	 -- 组编号
	groupIndex =  23,
	 -- 描述
	content =  "训练功能开启了，去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2302] = {
	 -- 键
	key =  2302,
	 -- 描述
	describe =  "训练-介绍普通训练",
	 -- 组编号
	groupIndex =  23,
	 -- 描述
	content =  "放入指定装备可以训练英雄，提升大量属性。",
	 -- 前置指引步骤
	preGuideId =  2301,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2303] = {
	 -- 键
	key =  2303,
	 -- 描述
	describe =  "训练-介绍普通训练",
	 -- 组编号
	groupIndex =  23,
	 -- 描述
	content =  "训练需要消耗粉尘和卷轴，点击提升即可完成训练。",
	 -- 前置指引步骤
	preGuideId =  2302,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3001] = {
	 -- 键
	key =  3001,
	 -- 描述
	describe =  "进阶训练-点击进阶训练按钮",
	 -- 组编号
	groupIndex =  30,
	 -- 描述
	content =  "普通训练每4级可以进阶训练1次，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3002] = {
	 -- 键
	key =  3002,
	 -- 描述
	describe =  "进阶训练-介绍进阶训练",
	 -- 组编号
	groupIndex =  30,
	 -- 描述
	content =  "进阶训练难度更大，效果也更强，快试试吧。",
	 -- 前置指引步骤
	preGuideId =  3001,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[2401] = {
	 -- 键
	key =  2401,
	 -- 描述
	describe =  "爬塔-点击挑战按钮",
	 -- 组编号
	groupIndex =  24,
	 -- 描述
	content =  "信仰高塔开启了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2402] = {
	 -- 键
	key =  2402,
	 -- 描述
	describe =  "爬塔-点击爬塔入口按钮",
	 -- 组编号
	groupIndex =  24,
	 -- 描述
	content =  "点击这里进入高塔。",
	 -- 前置指引步骤
	preGuideId =  2401,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2403] = {
	 -- 键
	key =  2403,
	 -- 描述
	describe =  "爬塔-介绍爬塔",
	 -- 组编号
	groupIndex =  24,
	 -- 描述
	content =  "高塔的怪物异常凶猛，勇士快去挑战吧！",
	 -- 前置指引步骤
	preGuideId =  2402,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2404] = {
	 -- 键
	key =  2404,
	 -- 描述
	describe =  "爬塔-介绍祝福",
	 -- 组编号
	groupIndex =  24,
	 -- 描述
	content =  "爬塔会获得全局加成效果，勇士快去挑战吧！",
	 -- 前置指引步骤
	preGuideId =  2403,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2501] = {
	 -- 键
	key =  2501,
	 -- 描述
	describe =  "爬塔刷新-介绍刷新",
	 -- 组编号
	groupIndex =  25,
	 -- 描述
	content =  "如果本层较为困难，可以尝试刷新，试试看吧。",
	 -- 前置指引步骤
	preGuideId =  2404,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[2700] = {
	 -- 键
	key =  2700,
	 -- 描述
	describe =  "皮肤-点击幻化按钮",
	 -- 组编号
	groupIndex =  27,
	 -- 描述
	content =  "皮肤功能开启了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2701] = {
	 -- 键
	key =  2701,
	 -- 描述
	describe =  "皮肤-点击皮肤按钮",
	 -- 组编号
	groupIndex =  27,
	 -- 描述
	content =  "点击这里打开皮肤。",
	 -- 前置指引步骤
	preGuideId =  2700,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2702] = {
	 -- 键
	key =  2702,
	 -- 描述
	describe =  "皮肤-介绍皮肤",
	 -- 组编号
	groupIndex =  27,
	 -- 描述
	content =  "升级皮肤可以获得属性和天赋等级加成，快试试吧！",
	 -- 前置指引步骤
	preGuideId =  2701,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2801] = {
	 -- 键
	key =  2801,
	 -- 描述
	describe =  "深渊-点击挑战按钮",
	 -- 组编号
	groupIndex =  28,
	 -- 描述
	content =  "深渊试练开启了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2802] = {
	 -- 键
	key =  2802,
	 -- 描述
	describe =  "深渊-点击深渊入口按钮",
	 -- 组编号
	groupIndex =  28,
	 -- 描述
	content =  "点击这里打开深渊试练。",
	 -- 前置指引步骤
	preGuideId =  2801,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2803] = {
	 -- 键
	key =  2803,
	 -- 描述
	describe =  "深渊-介绍深渊",
	 -- 组编号
	groupIndex =  28,
	 -- 描述
	content =  "深渊可以获得皮肤材料和大量钻石，快去挑战吧！",
	 -- 前置指引步骤
	preGuideId =  2802,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[2901] = {
	 -- 键
	key =  2901,
	 -- 描述
	describe =  "城镇-介绍城镇",
	 -- 组编号
	groupIndex =  29,
	 -- 描述
	content =  "城镇里集合了多种玩法和功能，请耐心探索吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3101] = {
	 -- 键
	key =  3101,
	 -- 描述
	describe =  "加入公会-点击公会入口",
	 -- 组编号
	groupIndex =  31,
	 -- 描述
	content =  "公会解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3102] = {
	 -- 键
	key =  3102,
	 -- 描述
	describe =  "加入公会-介绍公会",
	 -- 组编号
	groupIndex =  31,
	 -- 描述
	content =  "公会玩法丰富，还有强力加成效果，快来加入吧！",
	 -- 前置指引步骤
	preGuideId =  3101,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3201] = {
	 -- 键
	key =  3201,
	 -- 描述
	describe =  "公会狩猎-点击狩猎入口按钮",
	 -- 组编号
	groupIndex =  32,
	 -- 描述
	content =  "公会狩猎解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3202] = {
	 -- 键
	key =  3202,
	 -- 描述
	describe =  "公会狩猎-介绍公会狩猎",
	 -- 组编号
	groupIndex =  32,
	 -- 描述
	content =  "击退怪物可以领取豪华宝箱奖励，记得每天来参加哦！",
	 -- 前置指引步骤
	preGuideId =  3201,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3301] = {
	 -- 键
	key =  3301,
	 -- 描述
	describe =  "公会科技-介绍公会科技",
	 -- 组编号
	groupIndex =  33,
	 -- 描述
	content =  "培养公会科技树，所有成员都可以获得强力加成效果！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3401] = {
	 -- 键
	key =  3401,
	 -- 描述
	describe =  "公会商店-介绍公会商店",
	 -- 组编号
	groupIndex =  34,
	 -- 描述
	content =  "公会商店可以购买多种珍贵道具，不要错过哦！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3503] = {
	 -- 键
	key =  3503,
	 -- 描述
	describe =  "符石-点击英雄按钮",
	 -- 组编号
	groupIndex =  35,
	 -- 描述
	content =  "符石功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3501] = {
	 -- 键
	key =  3501,
	 -- 描述
	describe =  "符石-点击符石按钮",
	 -- 组编号
	groupIndex =  35,
	 -- 描述
	content =  "符石功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3502] = {
	 -- 键
	key =  3502,
	 -- 描述
	describe =  "符石-介绍符石",
	 -- 组编号
	groupIndex =  35,
	 -- 描述
	content =  "镶嵌符石可以获得属性加成和特殊能力，快试试吧！",
	 -- 前置指引步骤
	preGuideId =  3501,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3601] = {
	 -- 键
	key =  3601,
	 -- 描述
	describe =  "符石洗练-点击符石洗练按钮",
	 -- 组编号
	groupIndex =  36,
	 -- 描述
	content =  "符石洗练功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3602] = {
	 -- 键
	key =  3602,
	 -- 描述
	describe =  "符石洗练-介绍符石洗练",
	 -- 组编号
	groupIndex =  36,
	 -- 描述
	content =  "洗练可以重新随机加成效果，快试试吧！",
	 -- 前置指引步骤
	preGuideId =  3601,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3701] = {
	 -- 键
	key =  3701,
	 -- 描述
	describe =  "宠物-点击宠物入口按钮",
	 -- 组编号
	groupIndex =  37,
	 -- 描述
	content =  "宠物功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3702] = {
	 -- 键
	key =  3702,
	 -- 描述
	describe =  "宠物-点击D级宠物蛋",
	 -- 组编号
	groupIndex =  37,
	 -- 描述
	content =  "点击这里打开宠物蛋，获得一只随机D级宠物。",
	 -- 前置指引步骤
	preGuideId =  3701,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3703] = {
	 -- 键
	key =  3703,
	 -- 描述
	describe =  "宠物-点击D级宠物蛋",
	 -- 组编号
	groupIndex =  37,
	 -- 描述
	content =  "恭喜你获得了一只新宠物，请再开一个蛋吧。",
	 -- 前置指引步骤
	preGuideId =  3702,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3704] = {
	 -- 键
	key =  3704,
	 -- 描述
	describe =  "宠物-介绍吞噬",
	 -- 组编号
	groupIndex =  37,
	 -- 描述
	content =  "拖动宠物进行合成，同品质合成有概率直接进化。",
	 -- 前置指引步骤
	preGuideId =  3703,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  2,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3705] = {
	 -- 键
	key =  3705,
	 -- 描述
	describe =  "宠物-介绍升级",
	 -- 组编号
	groupIndex =  37,
	 -- 描述
	content =  "拖动食物进行喂食，可以提升宠物等级。",
	 -- 前置指引步骤
	preGuideId =  3704,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  2,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3706] = {
	 -- 键
	key =  3706,
	 -- 描述
	describe =  "宠物-介绍出战",
	 -- 组编号
	groupIndex =  37,
	 -- 描述
	content =  "拖动宠物到出战位，可以协助英雄战斗。",
	 -- 前置指引步骤
	preGuideId =  3705,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  2,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  0
};

gGuide[3801] = {
	 -- 键
	key =  3801,
	 -- 描述
	describe =  "竞技场-点击竞技场入口按钮",
	 -- 组编号
	groupIndex =  38,
	 -- 描述
	content =  "竞技场功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3802] = {
	 -- 键
	key =  3802,
	 -- 描述
	describe =  "竞技场-介绍职业排行",
	 -- 组编号
	groupIndex =  38,
	 -- 描述
	content =  "同职业进行PK排行，点击旗帜可以切换查看职业排名。",
	 -- 前置指引步骤
	preGuideId =  3801,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3803] = {
	 -- 键
	key =  3803,
	 -- 描述
	describe =  "竞技场-介绍竞技场功能",
	 -- 组编号
	groupIndex =  38,
	 -- 描述
	content =  "下方页签可以切换查看竞技场的各个玩法。",
	 -- 前置指引步骤
	preGuideId =  3802,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3901] = {
	 -- 键
	key =  3901,
	 -- 描述
	describe =  "派遣-点击派遣格子",
	 -- 组编号
	groupIndex =  39,
	 -- 描述
	content =  "派遣功能解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3902] = {
	 -- 键
	key =  3902,
	 -- 描述
	describe =  "派遣-介绍派遣",
	 -- 组编号
	groupIndex =  39,
	 -- 描述
	content =  "拖动宠物到资源点上进行派遣，完成后可收取奖励。",
	 -- 前置指引步骤
	preGuideId =  3901,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[3903] = {
	 -- 键
	key =  3903,
	 -- 描述
	describe =  "派遣-介绍派遣宝箱",
	 -- 组编号
	groupIndex =  39,
	 -- 描述
	content =  "顶部宝箱有大量奖励，记得合理安排路线，领取宝箱哦！",
	 -- 前置指引步骤
	preGuideId =  3902,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4101] = {
	 -- 键
	key =  4101,
	 -- 描述
	describe =  "钓鱼-介绍钓鱼",
	 -- 组编号
	groupIndex =  41,
	 -- 描述
	content =  "点击进行钓鱼，掌握好起竿时机，才能获得更多奖励！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "100",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4301] = {
	 -- 键
	key =  4301,
	 -- 描述
	describe =  "光环-点击光环按钮",
	 -- 组编号
	groupIndex =  43,
	 -- 描述
	content =  "光环功能开启了，快去为英雄选择强力的光环吧！",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-100",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4302] = {
	 -- 键
	key =  4302,
	 -- 描述
	describe =  "光环-点击光环按钮",
	 -- 组编号
	groupIndex =  43,
	 -- 描述
	content =  "升级光环可以获得属性，进阶可以获得额外加成哦！",
	 -- 前置指引步骤
	preGuideId =  4301,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4401] = {
	 -- 键
	key =  4401,
	 -- 描述
	describe =  "魔物之地-点击入口按钮",
	 -- 组编号
	groupIndex =  44,
	 -- 描述
	content =  "魔物之地解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4402] = {
	 -- 键
	key =  4402,
	 -- 描述
	describe =  "魔物之地-介绍",
	 -- 组编号
	groupIndex =  44,
	 -- 描述
	content =  "挑战魔物之地，获取专属职业套装，快出发吧！",
	 -- 前置指引步骤
	preGuideId =  4401,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4501] = {
	 -- 键
	key =  4501,
	 -- 描述
	describe =  "王座之巅-点击入口按钮",
	 -- 组编号
	groupIndex =  45,
	 -- 描述
	content =  "王座之巅解锁了，现在去看看吧。",
	 -- 前置指引步骤
	preGuideId =  0,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "-50",
	 -- 点击任意位置继续
	isTouch =  0,
	 -- 是否小手提示
	isHand =  1,
	 -- 是否完成
	isFinish =  1,
	 -- 是否检测二级界面
	isCheckBoard =  1,
	 -- 是否跳过直接完成
	isJump =  1
};

gGuide[4502] = {
	 -- 键
	key =  4502,
	 -- 描述
	describe =  "王座之巅-介绍",
	 -- 组编号
	groupIndex =  45,
	 -- 描述
	content =  "参与王座之巅跨服竞技，勇攀职业巅峰！",
	 -- 前置指引步骤
	preGuideId =  4501,
	 -- 不显示对话
	hideDialog =  0,
	 -- 对话位置偏移
	dialogOffset =  "0.4",
	 -- 点击任意位置继续
	isTouch =  1,
	 -- 是否小手提示
	isHand =  0,
	 -- 是否完成
	isFinish =  0,
	 -- 是否检测二级界面
	isCheckBoard =  0,
	 -- 是否跳过直接完成
	isJump =  1
};

return gGuide
