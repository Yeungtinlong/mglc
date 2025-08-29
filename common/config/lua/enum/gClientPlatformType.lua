
-- gClientPlatformType.xlsx 客户端平台类型
local gClientPlatformType = {};

-- 数量
gClientPlatformType.count = 4;

-- key数组
gClientPlatformType.keys = {1,2,3,4};

gClientPlatformType.windows=1
gClientPlatformType.mac=2
gClientPlatformType.android=3
gClientPlatformType.ios=4



gClientPlatformType[1] = {
	 -- id
	id =  1,
	 -- 名字
	name =  "windows"
};

gClientPlatformType[2] = {
	 -- id
	id =  2,
	 -- 名字
	name =  "mac"
};

gClientPlatformType[3] = {
	 -- id
	id =  3,
	 -- 名字
	name =  "android"
};

gClientPlatformType[4] = {
	 -- id
	id =  4,
	 -- 名字
	name =  "ios"
};

return gClientPlatformType
