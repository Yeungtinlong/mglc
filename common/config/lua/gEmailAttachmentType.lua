
-- gEmailAttachmentType.xlsx 邮件附件类型配置表
local gEmailAttachmentType = {};

-- 数量
gEmailAttachmentType.count = 3;

-- key数组
gEmailAttachmentType.keys = {1,2,3};

gEmailAttachmentType.res=1
gEmailAttachmentType.item=2
gEmailAttachmentType.stone=3



gEmailAttachmentType[1] = {
	 -- 键
	id =  1,
	 -- 名称
	name =  "res",
	 -- 描述
	describe =  "资源"
};

gEmailAttachmentType[2] = {
	 -- 键
	id =  2,
	 -- 名称
	name =  "item",
	 -- 描述
	describe =  "道具"
};

gEmailAttachmentType[3] = {
	 -- 键
	id =  3,
	 -- 名称
	name =  "stone",
	 -- 描述
	describe =  "灵石"
};

return gEmailAttachmentType
