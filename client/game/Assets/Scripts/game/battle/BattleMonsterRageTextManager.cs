using ShineEngine;
using UnityEngine;

public class BattleMonsterRageTextManager
{
    public SList<BattleTmpRageTextData> dataList = new();
    public BattleMonsterRageTextManager()
    {
        for (int i = 0; i < GConstant.TalkPlatformNumMax; i++)
        {
            dataList.add(new BattleTmpRageTextData()
            {
                nextShowTime = 0
            });
        }
    }
    
    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void onUpdate(float delay)
    {
        var canShow = false;
        foreach (var tmpData in dataList)
        {
            if (Time.time > tmpData.nextShowTime)
            {
                var tmpTime = MathUtils.randomRange2(GConstant.TalkPlatformInterval[0], GConstant.TalkPlatformInterval[1]);
                tmpData.nextShowTime = Time.time + GConstant.TalkPlatformKeep + tmpTime;
                tmpData.canShow = true;
                canShow = true;
            }
        }

        if (canShow)
        {
            var tmpList = new SList<BaseUnit>();
            foreach (var kv in BattleManager.instance.getAllMonsterUnit())
            {
                if (!kv.Value.isEntry && !kv.Value.isDie && !kv.Value.canDestroy)
                {
                    tmpList.add(kv.Value);
                }
            }
            
            foreach (var tmpData in dataList)
            {
                if (!tmpData.canShow)
                {
                    continue;
                }
                
                if (tmpList.size() <= 0)
                {
                    break;
                }
                tmpData.canShow = false;
                var tmpUnit = tmpList[MathUtils.randomRange2(0, tmpList.size() - 1)];

                TimeDriver.instance.setTimeOut(() =>
                {
                    DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                    {
                        type = Battle2SceneType.showRageText,
                        serialId = tmpUnit.unitSerialId, 
                        unitId = tmpUnit.unitId,
                        isStation = true,
                    });
                }, 1000);
            }
        }
    }
}

public class BattleTmpRageTextData
{
    // 下次显示时间
    public float nextShowTime;

    // 是否可显示
    public bool canShow;
}