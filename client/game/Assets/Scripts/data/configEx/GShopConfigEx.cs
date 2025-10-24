using ShineEngine;

public class GShopConfigEx : IConfigEx
{
    // 商品按类型分类
    public static SMap<int, SList<GShopConfig>> shopTypeMap = new();
    public void onInit()
    {
        var idList = GShopConfig.getGDic().getSortedKeyList();
        
        idList.forEach(id =>
        {
            var config = GShopConfig.getG(id);
            if (!shopTypeMap.tryGetValue(config.type, out var tmpList))
            {
                tmpList = new SList<GShopConfig>();
                shopTypeMap[config.type] = tmpList;
            }
            tmpList.add(config);
        });
    }
}