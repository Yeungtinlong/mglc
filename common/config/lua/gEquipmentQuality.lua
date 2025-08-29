
-- gEquipmentQuality.xlsx 装备品质表
local gEquipmentQuality = {};

-- 数量
gEquipmentQuality.count = 6;

-- key数组
gEquipmentQuality.keys = {1,2,3,4,5,6};

gEquipmentQuality.normal=1
gEquipmentQuality.good=2
gEquipmentQuality.excellent=3
gEquipmentQuality.epic=4
gEquipmentQuality.legend=5
gEquipmentQuality.myth=6



gEquipmentQuality[1] = {
	 -- 品质
	id =  1,
	 -- 品质名字
	name =  "normal",
	 -- 描述
	describe =  "普通",
	 -- 内容
	content =  "",
	 -- 核心属性比例
	coreAttributeRate =  0.65,
	 -- 主属性条数
	mainAttributeNum =  {1,2},
	 -- 条数权重
	numRate =  {70,30},
	 -- 主属性比例
	mainAttributeRate =  {{0.025805,0.025805,0.025805,0.025805,0.025805,0.090285,0.090285,0.090285,0.090285,0.090285,0.090285,0.090285},{0.0232142857142857,0.0232142857142857,0.0232142857142857,0.0232142857142857,0.0232142857142857,0.08125,0.08125,0.08125,0.08125,0.08125,0.08125,0.08125}},
	 -- 品质强度系数
	qualityStrength =  1,
	 -- 转化出现高级品质概率
	transformQualityRate =  {{1,900},{2,90},{3,10},{4,0},{5,0},{6,0}},
	 -- 强化等级上限
	maxEnhanceLevel =  30,
	 -- 分解系数
	splitRate =  1,
	 -- 分解高级资源系数
	splitHighRate =  0,
	 -- 合成系数
	composeRate =  0.3,
	 -- 重铸系数
	recastRate =  0.3,
	 -- 强化系数
	enhanceRate =  0.3,
	 -- 装备详情底图路径
	detailBackUrl =  "uiTexture/uiIcons/share/ui_quality_detailBack_1.png",
	 -- 套装详情底图路径
	suitDetailBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitDetailBack_1.png",
	 -- 图标底图路径
	iconBackUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_1.png",
	 -- 套装图标底图路径
	suitIconBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitIocnBack_1.png",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_bg1.png",
	 -- 颜色
	color =  "#8A8A8A",
	 -- 宝箱打开动效
	openAniUrl =  "effects/Prefabs/ui_unpack_grey.prefab",
	 -- 宝箱打开动效2
	openAni2Url =  "",
	 -- 宝箱打开动效3(罐子)
	openAni3Url =  "effects/Prefabs/ui_forgeiron_grey.prefab",
	 -- 训练提示图标
	trainIconUrl =  "uiTexture/uiIcons/share/icon_train_1.png",
	 -- 宝箱打开背景
	boxOpenBg =  "uiTexture/uiIcons/share/bg_Openboxbg_1.png",
	 -- 宝箱打开装备品质背景
	boxOpenEquipQualityBg =  "uiTexture/uiIcons/share/bg_quality_gray.png"
};

gEquipmentQuality[2] = {
	 -- 品质
	id =  2,
	 -- 品质名字
	name =  "good",
	 -- 描述
	describe =  "优秀",
	 -- 内容
	content =  "",
	 -- 核心属性比例
	coreAttributeRate =  0.75,
	 -- 主属性条数
	mainAttributeNum =  {1,2},
	 -- 条数权重
	numRate =  {30,70},
	 -- 主属性比例
	mainAttributeRate =  {{0.029775,0.029775,0.029775,0.029775,0.029775,0.104175,0.104175,0.104175,0.104175,0.104175,0.104175,0.104175},{0.0267857142857143,0.0267857142857143,0.0267857142857143,0.0267857142857143,0.0267857142857143,0.09375,0.09375,0.09375,0.09375,0.09375,0.09375,0.09375}},
	 -- 品质强度系数
	qualityStrength =  1.1,
	 -- 转化出现高级品质概率
	transformQualityRate =  {{1,0},{2,900},{3,90},{4,10},{5,0},{6,0}},
	 -- 强化等级上限
	maxEnhanceLevel =  30,
	 -- 分解系数
	splitRate =  2,
	 -- 分解高级资源系数
	splitHighRate =  0,
	 -- 合成系数
	composeRate =  0.4,
	 -- 重铸系数
	recastRate =  0.4,
	 -- 强化系数
	enhanceRate =  0.4,
	 -- 装备详情底图路径
	detailBackUrl =  "uiTexture/uiIcons/share/ui_quality_detailBack_2.png",
	 -- 套装详情底图路径
	suitDetailBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitDetailBack_2.png",
	 -- 图标底图路径
	iconBackUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_2.png",
	 -- 套装图标底图路径
	suitIconBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitIocnBack_2.png",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_bg2.png",
	 -- 颜色
	color =  "#829B63",
	 -- 宝箱打开动效
	openAniUrl =  "effects/Prefabs/ui_unpack_green.prefab",
	 -- 宝箱打开动效2
	openAni2Url =  "",
	 -- 宝箱打开动效3(罐子)
	openAni3Url =  "effects/Prefabs/ui_forgeiron_green.prefab",
	 -- 训练提示图标
	trainIconUrl =  "uiTexture/uiIcons/share/icon_train_2.png",
	 -- 宝箱打开背景
	boxOpenBg =  "uiTexture/uiIcons/share/bg_Openboxbg_2.png",
	 -- 宝箱打开装备品质背景
	boxOpenEquipQualityBg =  "uiTexture/uiIcons/share/bg_quality_green.png"
};

gEquipmentQuality[3] = {
	 -- 品质
	id =  3,
	 -- 品质名字
	name =  "excellent",
	 -- 描述
	describe =  "精良",
	 -- 内容
	content =  "",
	 -- 核心属性比例
	coreAttributeRate =  0.8,
	 -- 主属性条数
	mainAttributeNum =  {2,3},
	 -- 条数权重
	numRate =  {70,30},
	 -- 主属性比例
	mainAttributeRate =  {{0.03176,0.03176,0.03176,0.03176,0.03176,0.11112,0.11112,0.11112,0.11112,0.11112,0.11112,0.11112},{0.0285714285714286,0.0285714285714286,0.0285714285714286,0.0285714285714286,0.0285714285714286,0.1,0.1,0.1,0.1,0.1,0.1,0.1}},
	 -- 品质强度系数
	qualityStrength =  1.2,
	 -- 转化出现高级品质概率
	transformQualityRate =  {{1,0},{2,0},{3,900},{4,90},{5,10},{6,0}},
	 -- 强化等级上限
	maxEnhanceLevel =  30,
	 -- 分解系数
	splitRate =  4,
	 -- 分解高级资源系数
	splitHighRate =  0,
	 -- 合成系数
	composeRate =  0.5,
	 -- 重铸系数
	recastRate =  0.5,
	 -- 强化系数
	enhanceRate =  0.5,
	 -- 装备详情底图路径
	detailBackUrl =  "uiTexture/uiIcons/share/ui_quality_detailBack_3.png",
	 -- 套装详情底图路径
	suitDetailBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitDetailBack_3.png",
	 -- 图标底图路径
	iconBackUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_3.png",
	 -- 套装图标底图路径
	suitIconBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitIocnBack_3.png",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_bg3.png",
	 -- 颜色
	color =  "#6F8CCB",
	 -- 宝箱打开动效
	openAniUrl =  "effects/Prefabs/ui_unpack_blue.prefab",
	 -- 宝箱打开动效2
	openAni2Url =  "effects/Prefabs/ui_box_open_blue.prefab",
	 -- 宝箱打开动效3(罐子)
	openAni3Url =  "effects/Prefabs/ui_forgeiron_blue.prefab",
	 -- 训练提示图标
	trainIconUrl =  "uiTexture/uiIcons/share/icon_train_3.png",
	 -- 宝箱打开背景
	boxOpenBg =  "uiTexture/uiIcons/share/bg_Openboxbg_3.png",
	 -- 宝箱打开装备品质背景
	boxOpenEquipQualityBg =  "uiTexture/uiIcons/share/bg_quality_blue.png"
};

gEquipmentQuality[4] = {
	 -- 品质
	id =  4,
	 -- 品质名字
	name =  "epic",
	 -- 描述
	describe =  "史诗",
	 -- 内容
	content =  "",
	 -- 核心属性比例
	coreAttributeRate =  0.9,
	 -- 主属性条数
	mainAttributeNum =  {2,3},
	 -- 条数权重
	numRate =  {30,70},
	 -- 主属性比例
	mainAttributeRate =  {{0.03573,0.03573,0.03573,0.03573,0.03573,0.12501,0.12501,0.12501,0.12501,0.12501,0.12501,0.12501},{0.0321428571428571,0.0321428571428571,0.0321428571428571,0.0321428571428571,0.0321428571428571,0.1125,0.1125,0.1125,0.1125,0.1125,0.1125,0.1125}},
	 -- 品质强度系数
	qualityStrength =  1.4,
	 -- 转化出现高级品质概率
	transformQualityRate =  {{1,0},{2,0},{3,0},{4,950},{5,45},{6,5}},
	 -- 强化等级上限
	maxEnhanceLevel =  30,
	 -- 分解系数
	splitRate =  6,
	 -- 分解高级资源系数
	splitHighRate =  0,
	 -- 合成系数
	composeRate =  0.6,
	 -- 重铸系数
	recastRate =  0.6,
	 -- 强化系数
	enhanceRate =  0.6,
	 -- 装备详情底图路径
	detailBackUrl =  "uiTexture/uiIcons/share/ui_quality_detailBack_4.png",
	 -- 套装详情底图路径
	suitDetailBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitDetailBack_4.png",
	 -- 图标底图路径
	iconBackUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_4.png",
	 -- 套装图标底图路径
	suitIconBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitIocnBack_4.png",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_bg4.png",
	 -- 颜色
	color =  "#9B6CAE",
	 -- 宝箱打开动效
	openAniUrl =  "effects/Prefabs/ui_unpack_purple.prefab",
	 -- 宝箱打开动效2
	openAni2Url =  "effects/Prefabs/ui_box_open_purple.prefab",
	 -- 宝箱打开动效3(罐子)
	openAni3Url =  "effects/Prefabs/ui_forgeiron_purple.prefab",
	 -- 训练提示图标
	trainIconUrl =  "uiTexture/uiIcons/share/icon_train_4.png",
	 -- 宝箱打开背景
	boxOpenBg =  "uiTexture/uiIcons/share/bg_Openboxbg_4.png",
	 -- 宝箱打开装备品质背景
	boxOpenEquipQualityBg =  "uiTexture/uiIcons/share/bg_quality_violet.png"
};

gEquipmentQuality[5] = {
	 -- 品质
	id =  5,
	 -- 品质名字
	name =  "legend",
	 -- 描述
	describe =  "传说",
	 -- 内容
	content =  "",
	 -- 核心属性比例
	coreAttributeRate =  1,
	 -- 主属性条数
	mainAttributeNum =  {3,4},
	 -- 条数权重
	numRate =  {70,30},
	 -- 主属性比例
	mainAttributeRate =  {{0.0397,0.0397,0.0397,0.0397,0.0397,0.1389,0.1389,0.1389,0.1389,0.1389,0.1389,0.1389},{0.0357142857142857,0.0357142857142857,0.0357142857142857,0.0357142857142857,0.0357142857142857,0.125,0.125,0.125,0.125,0.125,0.125,0.125}},
	 -- 品质强度系数
	qualityStrength =  1.6,
	 -- 转化出现高级品质概率
	transformQualityRate =  {{1,0},{2,0},{3,0},{4,0},{5,950},{6,50}},
	 -- 强化等级上限
	maxEnhanceLevel =  50,
	 -- 分解系数
	splitRate =  12,
	 -- 分解高级资源系数
	splitHighRate =  1,
	 -- 合成系数
	composeRate =  1,
	 -- 重铸系数
	recastRate =  1,
	 -- 强化系数
	enhanceRate =  1,
	 -- 装备详情底图路径
	detailBackUrl =  "uiTexture/uiIcons/share/ui_quality_detailBack_5.png",
	 -- 套装详情底图路径
	suitDetailBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitDetailBack_5.png",
	 -- 图标底图路径
	iconBackUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_5.png",
	 -- 套装图标底图路径
	suitIconBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitIocnBack_5.png",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_bg5.png",
	 -- 颜色
	color =  "#E5620B",
	 -- 宝箱打开动效
	openAniUrl =  "effects/Prefabs/ui_unpack_orange.prefab",
	 -- 宝箱打开动效2
	openAni2Url =  "effects/Prefabs/ui_box_open_orange.prefab",
	 -- 宝箱打开动效3(罐子)
	openAni3Url =  "effects/Prefabs/ui_forgeiron_orange.prefab",
	 -- 训练提示图标
	trainIconUrl =  "uiTexture/uiIcons/share/icon_train_5.png",
	 -- 宝箱打开背景
	boxOpenBg =  "uiTexture/uiIcons/share/bg_Openboxbg_5.png",
	 -- 宝箱打开装备品质背景
	boxOpenEquipQualityBg =  "uiTexture/uiIcons/share/bg_quality_orange.png"
};

gEquipmentQuality[6] = {
	 -- 品质
	id =  6,
	 -- 品质名字
	name =  "myth",
	 -- 描述
	describe =  "神话",
	 -- 内容
	content =  "",
	 -- 核心属性比例
	coreAttributeRate =  1.2,
	 -- 主属性条数
	mainAttributeNum =  {3,4},
	 -- 条数权重
	numRate =  {30,70},
	 -- 主属性比例
	mainAttributeRate =  {{0.04764,0.04764,0.04764,0.04764,0.04764,0.16668,0.16668,0.16668,0.16668,0.16668,0.16668,0.16668},{0.0428571428571429,0.0428571428571429,0.0428571428571429,0.0428571428571429,0.0428571428571429,0.15,0.15,0.15,0.15,0.15,0.15,0.15}},
	 -- 品质强度系数
	qualityStrength =  2,
	 -- 转化出现高级品质概率
	transformQualityRate =  {{1,0},{2,0},{3,0},{4,0},{5,0},{6,1000}},
	 -- 强化等级上限
	maxEnhanceLevel =  60,
	 -- 分解系数
	splitRate =  24,
	 -- 分解高级资源系数
	splitHighRate =  2,
	 -- 合成系数
	composeRate =  2,
	 -- 重铸系数
	recastRate =  2,
	 -- 强化系数
	enhanceRate =  1.2,
	 -- 装备详情底图路径
	detailBackUrl =  "uiTexture/uiIcons/share/ui_quality_detailBack_6.png",
	 -- 套装详情底图路径
	suitDetailBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitDetailBack_6.png",
	 -- 图标底图路径
	iconBackUrl =  "uiTexture/uiIcons/share/ui_quality_iconBack_6.png",
	 -- 套装图标底图路径
	suitIconBackUrl =  "uiTexture/uiIcons/share/ui_quality_suitIocnBack_6.png",
	 -- 品质底图路径
	backUrl =  "uiTexture/uiIcons/share/ui_quality_bg6.png",
	 -- 颜色
	color =  "#DD3C3C",
	 -- 宝箱打开动效
	openAniUrl =  "effects/Prefabs/ui_unpack_red.prefab",
	 -- 宝箱打开动效2
	openAni2Url =  "effects/Prefabs/ui_box_open_rad.prefab",
	 -- 宝箱打开动效3(罐子)
	openAni3Url =  "effects/Prefabs/ui_forgeiron_red.prefab",
	 -- 训练提示图标
	trainIconUrl =  "uiTexture/uiIcons/share/icon_train_6.png",
	 -- 宝箱打开背景
	boxOpenBg =  "uiTexture/uiIcons/share/bg_Openboxbg_6.png",
	 -- 宝箱打开装备品质背景
	boxOpenEquipQualityBg =  "uiTexture/uiIcons/share/bg_quality_red.png"
};

return gEquipmentQuality
