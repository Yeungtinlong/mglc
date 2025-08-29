
-- gFundProduct.xlsx 基金表
local gFundProduct = {};

-- 数量
gFundProduct.count = 8;

-- key数组
gFundProduct.keys = {101,102,103,104,105,106,107,108};

gFundProduct.playerLevelFund=101
gFundProduct.adventureFund=102
gFundProduct.towerFund=103
gFundProduct.petFund=104
gFundProduct.skinFund=105
gFundProduct.masterAdventureFund=106
gFundProduct.masterTowerFund=107
gFundProduct.wingFund=108



gFundProduct[101] = {
	 -- 键
	id =  101,
	 -- 名称
	name =  "playerLevelFund",
	 -- 描述
	describe =  "等级基金",
	 -- 内容
	content =  "提升玩家等级，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  98,
	 -- 激活立即获得钻石数量
	activateRewards =  980,
	 -- 奖励总价值（钻石）
	totalValue =  30000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  57,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_level.png"
};

gFundProduct[102] = {
	 -- 键
	id =  102,
	 -- 名称
	name =  "adventureFund",
	 -- 描述
	describe =  "冒险基金",
	 -- 内容
	content =  "通过冒险关卡，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  168,
	 -- 激活立即获得钻石数量
	activateRewards =  1680,
	 -- 奖励总价值（钻石）
	totalValue =  51000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  44,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_adv.png"
};

gFundProduct[103] = {
	 -- 键
	id =  103,
	 -- 名称
	name =  "towerFund",
	 -- 描述
	describe =  "爬塔基金",
	 -- 内容
	content =  "通过信仰高塔，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  128,
	 -- 激活立即获得钻石数量
	activateRewards =  1280,
	 -- 奖励总价值（钻石）
	totalValue =  39000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  3,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_tower.png"
};

gFundProduct[104] = {
	 -- 键
	id =  104,
	 -- 名称
	name =  "petFund",
	 -- 描述
	describe =  "宠物基金",
	 -- 内容
	content =  "获得D以上宠物，领取[color=#FFF172][size=40]$1%[/size][/color]返利",
	 -- 商品价格
	price =  168,
	 -- 激活立即获得钻石数量
	activateRewards =  1680,
	 -- 奖励总价值（钻石）
	totalValue =  51000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  67,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_pet.png"
};

gFundProduct[105] = {
	 -- 键
	id =  105,
	 -- 名称
	name =  "skinFund",
	 -- 描述
	describe =  "皮肤升级基金",
	 -- 内容
	content =  "升级皮肤，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  68,
	 -- 激活立即获得钻石数量
	activateRewards =  680,
	 -- 奖励总价值（钻石）
	totalValue =  21000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  35,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_skin.png"
};

gFundProduct[106] = {
	 -- 键
	id =  106,
	 -- 名称
	name =  "masterAdventureFund",
	 -- 描述
	describe =  "大师冒险基金",
	 -- 内容
	content =  "通过冒险关卡，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  168,
	 -- 激活立即获得钻石数量
	activateRewards =  1680,
	 -- 奖励总价值（钻石）
	totalValue =  51000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  44,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_adv.png"
};

gFundProduct[107] = {
	 -- 键
	id =  107,
	 -- 名称
	name =  "masterTowerFund",
	 -- 描述
	describe =  "大师爬塔基金",
	 -- 内容
	content =  "通过信仰高塔，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  128,
	 -- 激活立即获得钻石数量
	activateRewards =  1280,
	 -- 奖励总价值（钻石）
	totalValue =  39000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  3,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_tower.png"
};

gFundProduct[108] = {
	 -- 键
	id =  108,
	 -- 名称
	name =  "wingFund",
	 -- 描述
	describe =  "羽翼基金",
	 -- 内容
	content =  "羽翼寻宝，领取[color=#FFF172][size=40]$1%[/size][/color]超值返利",
	 -- 商品价格
	price =  128,
	 -- 激活立即获得钻石数量
	activateRewards =  1280,
	 -- 奖励总价值（钻石）
	totalValue =  39000,
	 -- 返利比
	rate =  3000,
	 -- 对应成就类型
	achievementType =  78,
	 -- 是否累计
	isCount =  1,
	 -- 背景图
	bg =  "uiTexture/fund/bg_wing.png"
};

return gFundProduct
