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

        // 站台
        stationStart();

        // 梯子
        ladderStart();
    }
}