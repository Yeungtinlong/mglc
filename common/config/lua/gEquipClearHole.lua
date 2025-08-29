
-- gEquipClearHole.xlsx 装备洗练孔数表
local gEquipClearHole = {};

-- 数量
gEquipClearHole.count = 5;

-- key数组
gEquipClearHole.keys = {1,2,3,4,5};




gEquipClearHole[1] = {
	 -- 孔数
	hole =  1,
	 -- 开孔累计洗练次数
	count =  0,
	 -- 洗练消耗
	clearCost =  30
};

gEquipClearHole[2] = {
	 -- 孔数
	hole =  2,
	 -- 开孔累计洗练次数
	count =  10,
	 -- 洗练消耗
	clearCost =  30
};

gEquipClearHole[3] = {
	 -- 孔数
	hole =  3,
	 -- 开孔累计洗练次数
	count =  110,
	 -- 洗练消耗
	clearCost =  30
};

gEquipClearHole[4] = {
	 -- 孔数
	hole =  4,
	 -- 开孔累计洗练次数
	count =  610,
	 -- 洗练消耗
	clearCost =  30
};

gEquipClearHole[5] = {
	 -- 孔数
	hole =  5,
	 -- 开孔累计洗练次数
	count =  2610,
	 -- 洗练消耗
	clearCost =  30
};

return gEquipClearHole
