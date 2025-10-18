using ShineEngine;

public class GCardConfigEx : IConfigEx
{
    // 新建
    public static SList<int> newList = new SList<int>();
    
    public void onInit()
    {
        GCardConfig.getGDic().forEach((id, cardConfig) =>
        {
            if (cardConfig.build == 1)
            {
                newList.add(id);
            }
        });
    }
}