using UnityEngine;

public partial class TrainUIManager
{
    // 站台
    public GameObject stationObj1;
    
    /// <summary>
    /// 站台
    /// </summary>
    private void stationStart()
    {
        stationObj1 = transform.Find("station1").gameObject;

        if (stationObj1.GetComponent<StationUI>() == null)
        {
            stationObj1.AddComponent<StationUI>();
        }
    }
    
    /// <summary>
    /// 站台移动
    /// </summary>
    public void stationMove()
    {
        stationObj1.GetComponent<StationUI>().stationMove();
    }
    
    /// <summary>
    /// 重置位置
    /// </summary>
    public void stationPosReset()
    {
        stationObj1.GetComponent<StationUI>().stationPosReset();
    }

    /// <summary>
    /// 移动站台到顶部
    /// </summary>
    public void setStationToTop()
    {
        stationObj1.GetComponent<StationUI>().setStationToTop();
    }
    
    /// <summary>
    /// 火车进站了(站台开始移动)
    /// </summary>
    public void trainEnterStation()
    {
        stationObj1.GetComponent<StationUI>().trainEnterStation();
    }
}