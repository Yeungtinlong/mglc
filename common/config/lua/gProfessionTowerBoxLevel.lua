
-- gProfessionTowerBoxLevel.xlsx 套装宝箱等级
local gProfessionTowerBoxLevel = {};

-- 数量
gProfessionTowerBoxLevel.count = 6;

-- key数组
gProfessionTowerBoxLevel.keys = {1,2,3,4,5,6};




gProfessionTowerBoxLevel[1] = {
	 -- 宝箱等级
	level =  1,
	 -- 对应章节宝箱等级
	chapterBoxLevel =  {1,40},
	 -- 可开出碎片数量组
	debrisNum =  {{1,1000}}
};

gProfessionTowerBoxLevel[2] = {
	 -- 宝箱等级
	level =  2,
	 -- 对应章节宝箱等级
	chapterBoxLevel =  {41,80},
	 -- 可开出碎片数量组
	debrisNum =  {{1,900},{2,100}}
};

gProfessionTowerBoxLevel[3] = {
	 -- 宝箱等级
	level =  3,
	 -- 对应章节宝箱等级
	chapterBoxLevel =  {81,120},
	 -- 可开出碎片数量组
	debrisNum =  {{1,840},{2,120},{3,40}}
};

gProfessionTowerBoxLevel[4] = {
	 -- 宝箱等级
	level =  4,
	 -- 对应章节宝箱等级
	chapterBoxLevel =  {121,160},
	 -- 可开出碎片数量组
	debrisNum =  {{1,760},{2,180},{3,60}}
};

gProfessionTowerBoxLevel[5] = {
	 -- 宝箱等级
	level =  5,
	 -- 对应章节宝箱等级
	chapterBoxLevel =  {161,200},
	 -- 可开出碎片数量组
	debrisNum =  {{1,710},{2,200},{3,70},{4,20}}
};

gProfessionTowerBoxLevel[6] = {
	 -- 宝箱等级
	level =  6,
	 -- 对应章节宝箱等级
	chapterBoxLevel =  {201,240},
	 -- 可开出碎片数量组
	debrisNum =  {{1,650},{2,230},{3,90},{4,30}}
};

return gProfessionTowerBoxLevel
