using UnityEngine;

public partial class TrainUIManager : MonoBehaviour
{
    /// <summary>
    /// 初始化列车数据
    /// </summary>
    public void initTrainData()
    {
        BattleUIManager.instance.trainUIManager = this;
        
        // 车轮
        wheelStart();

        // 窗户
        windowStart();

        // 梯子
        ladderStart();
        
        // 车厢
        carriageStart();
        
        // 站台数据
        initStationData();

        // 车灯
        lightStart();
    }

    public void destoryBattle()
    {
        destoryWheelBattle();
    }
}