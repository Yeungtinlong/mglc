
-- gAdventureEvent.xlsx 冒险事件表
local gAdventureEvent = {};

-- 数量
gAdventureEvent.count = 5;

-- key数组
gAdventureEvent.keys = {101,201,301,401,501};




gAdventureEvent[101] = {
	 -- 键
	key =  101,
	 -- 事件类型
	type =  1,
	 -- 名称
	name =  "战斗",
	 -- 参数
	para =  {},
	 -- 小图标
	icon =  "uiTexture/uiIcons/battle/icon_monster.png",
	 -- 大图标
	iconBig =  "",
	 -- 事件提示
	tipDesc =  "",
	 -- 音效
	soundKey =  "",
	 -- 前景特效路径
	topEffectUrl =  "",
	 -- 后景特效路径
	bottomEffectUrl =  ""
};

gAdventureEvent[201] = {
	 -- 键
	key =  201,
	 -- 事件类型
	type =  2,
	 -- 名称
	name =  "营地",
	 -- 参数
	para =  {531001},
	 -- 小图标
	icon =  "uiTexture/uiIcons/battle/icon_camp.png",
	 -- 大图标
	iconBig =  "uiTexture/uiIcons/battle/icon_big_camp.png",
	 -- 事件提示
	tipDesc =  "正在休息",
	 -- 音效
	soundKey =  "sound/battle_cure.mp3",
	 -- 前景特效路径
	topEffectUrl =  "effects/Prefabs/event_camp",
	 -- 后景特效路径
	bottomEffectUrl =  "effects/Prefabs/event_camp_after"
};

gAdventureEvent[301] = {
	 -- 键
	key =  301,
	 -- 事件类型
	type =  3,
	 -- 名称
	name =  "泉水",
	 -- 参数
	para =  {631001},
	 -- 小图标
	icon =  "uiTexture/uiIcons/battle/icon_spring.png",
	 -- 大图标
	iconBig =  "uiTexture/uiIcons/battle/icon_big_spring.png",
	 -- 事件提示
	tipDesc =  "正在饮用",
	 -- 音效
	soundKey =  "sound/battle_cure_2.mp3",
	 -- 前景特效路径
	topEffectUrl =  "effects/Prefabs/event_spring",
	 -- 后景特效路径
	bottomEffectUrl =  "effects/Prefabs/event_spring_after"
};

gAdventureEvent[401] = {
	 -- 键
	key =  401,
	 -- 事件类型
	type =  4,
	 -- 名称
	name =  "陷阱",
	 -- 参数
	para =  {531002},
	 -- 小图标
	icon =  "uiTexture/uiIcons/battle/icon_trap.png",
	 -- 大图标
	iconBig =  "uiTexture/uiIcons/battle/icon_big_trap.png",
	 -- 事件提示
	tipDesc =  "正在通过",
	 -- 音效
	soundKey =  "sound/battle_hitDagger.mp3",
	 -- 前景特效路径
	topEffectUrl =  "effects/Prefabs/event_trap",
	 -- 后景特效路径
	bottomEffectUrl =  ""
};

gAdventureEvent[501] = {
	 -- 键
	key =  501,
	 -- 事件类型
	type =  5,
	 -- 名称
	name =  "宝箱",
	 -- 参数
	para =  {50,40,30,20,10},
	 -- 小图标
	icon =  "uiTexture/uiIcons/battle/icon_box.png",
	 -- 大图标
	iconBig =  "uiTexture/uiIcons/battle/icon_big_box.png",
	 -- 事件提示
	tipDesc =  "正在打开",
	 -- 音效
	soundKey =  "sound/ui_collect.mp3",
	 -- 前景特效路径
	topEffectUrl =  "effects/Prefabs/event_gold",
	 -- 后景特效路径
	bottomEffectUrl =  ""
};

return gAdventureEvent
