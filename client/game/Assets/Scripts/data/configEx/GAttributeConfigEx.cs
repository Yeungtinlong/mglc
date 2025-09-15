using System.Collections.Generic;

public class GAttributeConfigEx : IConfigEx
{
    // 属性类型和id映射
    public static Dictionary<string, int> attributeTypeDic = new Dictionary<string, int>();

    public void onInit()
    {
        AttributePackageTools.initConfig();

        var allAttributes = GAttributeConfig.getGDic();
        int len = allAttributes.Length;
        for (int i = 0; i < len; i++)
        {
            var attributeCfg = allAttributes[i];
            if (attributeCfg == null)
            {
                continue;
            }

            attributeTypeDic.Add(attributeCfg.name, attributeCfg.id);
        }
    }
}