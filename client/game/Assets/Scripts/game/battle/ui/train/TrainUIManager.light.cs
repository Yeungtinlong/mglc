using UnityEngine;

public partial class TrainUIManager
{
    // 灯
    public GameObject lightObj;
    
    /// <summary>
    /// 车厢
    /// </summary>
    private void lightStart()
    {
        if (lightObj != null)
        {
            return;
        }
        
        lightObj = transform.Find("gCarriage/baoxianggx_2").gameObject;
        lightClose();
    }

    /// <summary>
    /// 车灯打开
    /// </summary>
    public void lightOpen()
    {
        lightObj.SetActive(true);
    }

    /// <summary>
    /// 车灯关闭
    /// </summary>
    public void lightClose()
    {
        lightObj.SetActive(false);
    }
}