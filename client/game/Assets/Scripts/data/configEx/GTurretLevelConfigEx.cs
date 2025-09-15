using ShineEngine;

public class GTurretLevelConfigEx : IConfigEx
{
    public static IntList idList;
    public void onInit()
    {
        idList = GTurretLevelConfig.getGDic().getSortedKeyList();
    }
}