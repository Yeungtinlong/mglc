
-- gChannelType.xlsx 渠道配置
local gChannelType = {};

-- 数量
gChannelType.count = 15;

-- key数组
gChannelType.keys = {appstore,overseas,android,googleplay,taptap,hykb,mmy,tfDouyin,webgl,html,dn,dnDy,mac,dnAndroid,dnIOS};

gChannelType.appstore=appstore
gChannelType.overseas=overseas
gChannelType.android=android
gChannelType.googleplay=googleplay
gChannelType.taptap=taptap
gChannelType.hykb=hykb
gChannelType.mmy=mmy
gChannelType.tfDouyin=tfDouyin
gChannelType.webgl=webgl
gChannelType.html=html
gChannelType.dn=dn
gChannelType.dnDy=dnDy
gChannelType.mac=mac
gChannelType.dnAndroid=dnAndroid
gChannelType.dnIOS=dnIOS



gChannelType[appstore] = {
	 -- id
	id =  "appstore",
	 -- 名字
	name =  "appstore"
};

gChannelType[overseas] = {
	 -- id
	id =  "overseas",
	 -- 名字
	name =  "overseas"
};

gChannelType[android] = {
	 -- id
	id =  "android",
	 -- 名字
	name =  "android"
};

gChannelType[googleplay] = {
	 -- id
	id =  "googleplay",
	 -- 名字
	name =  "googleplay"
};

gChannelType[taptap] = {
	 -- id
	id =  "taptap",
	 -- 名字
	name =  "taptap"
};

gChannelType[hykb] = {
	 -- id
	id =  "hykb",
	 -- 名字
	name =  "hykb"
};

gChannelType[mmy] = {
	 -- id
	id =  "mmy",
	 -- 名字
	name =  "mmy"
};

gChannelType[tfDouyin] = {
	 -- id
	id =  "tfDouyin",
	 -- 名字
	name =  "tfDouyin"
};

gChannelType[webgl] = {
	 -- id
	id =  "webgl",
	 -- 名字
	name =  "webgl"
};

gChannelType[html] = {
	 -- id
	id =  "html",
	 -- 名字
	name =  "html"
};

gChannelType[dn] = {
	 -- id
	id =  "dn",
	 -- 名字
	name =  "dn"
};

gChannelType[dnDy] = {
	 -- id
	id =  "dnDy",
	 -- 名字
	name =  "dnDy"
};

gChannelType[mac] = {
	 -- id
	id =  "mac",
	 -- 名字
	name =  "mac"
};

gChannelType[dnAndroid] = {
	 -- id
	id =  "dnAndroid",
	 -- 名字
	name =  "dnAndroid"
};

gChannelType[dnIOS] = {
	 -- id
	id =  "dnIOS",
	 -- 名字
	name =  "dnIOS"
};

return gChannelType
