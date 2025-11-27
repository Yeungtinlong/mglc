using UnityEngine;

public partial class TrainUIManager : MonoBehaviour
{
    // 站台
    [HideInInspector]
    public StationUI stationUI;
    
    private void Start()
    {
        BattleUIManager.instance.trainUIManager = this;
        
        // 车轮
        wheelStart();

        // 窗户
        windowStart();

        // 梯子
        ladderStart();
    }

    /// <summary>
    /// 初始化列车数据
    /// </summary>
    public void initTrainData()
    {
        // 站台数据
        initStationData();
    }

    public void destoryBattle()
    {
        destoryWheelBattle();
    }
}