using UnityEngine;

public partial class TrainUIManager
{
    // 站台
    public GameObject stationObj1;
    public GameObject stationObj2;
    
    /// <summary>
    /// 站台
    /// </summary>
    private void stationStart()
    {
        stationObj1 = transform.Find("station1").gameObject;
        stationObj2 = transform.Find("station2").gameObject;

        if (stationObj1.GetComponent<StationUI>() == null)
        {
            stationObj1.AddComponent<StationUI>();
        }
        
        if (stationObj2.GetComponent<StationUI>() == null)
        {
            stationObj2.AddComponent<StationUI>();
        }
    }
    
    /// <summary>
    /// 站台移动
    /// </summary>
    public void stationMove()
    {
        stationObj1.GetComponent<StationUI>().stationMove();
        stationObj2.GetComponent<StationUI>().stationMove();
    }
    
    /// <summary>
    /// 重置位置
    /// </summary>
    public void stationPosReset()
    {
        stationObj1.GetComponent<StationUI>().stationPosReset();
        stationObj2.GetComponent<StationUI>().stationPosReset();
    }
}