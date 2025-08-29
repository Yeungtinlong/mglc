
-- gEquipClearAdd.xlsx 装备洗练加成表
local gEquipClearAdd = {};

-- 数量
gEquipClearAdd.count = 4;

-- key数组
gEquipClearAdd.keys = {1,2,3,4};




gEquipClearAdd[1] = {
	 -- 键
	key =  1,
	 -- 权重
	weight =  400,
	 -- 部位攻击
	atk =  1,
	 -- 部位生命
	hp =  10
};

gEquipClearAdd[2] = {
	 -- 键
	key =  2,
	 -- 权重
	weight =  300,
	 -- 部位攻击
	atk =  2,
	 -- 部位生命
	hp =  20
};

gEquipClearAdd[3] = {
	 -- 键
	key =  3,
	 -- 权重
	weight =  200,
	 -- 部位攻击
	atk =  3,
	 -- 部位生命
	hp =  30
};

gEquipClearAdd[4] = {
	 -- 键
	key =  4,
	 -- 权重
	weight =  100,
	 -- 部位攻击
	atk =  4,
	 -- 部位生命
	hp =  40
};

return gEquipClearAdd
