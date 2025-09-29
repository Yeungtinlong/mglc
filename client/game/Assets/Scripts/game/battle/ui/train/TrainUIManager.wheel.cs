using UnityEngine;

public partial class TrainUIManager
{
    // 轮子
    [HideInInspector]
    public GameObject wheelObj;

    // 动画
    [HideInInspector]
    public Animator wheelAni;
    
    private void wheelStart()
    {
        wheelObj = transform.Find("gCarriage/wheel").gameObject;
        wheelAni = wheelObj.GetComponent<Animator>();
        wheelAni.enabled = false;
    }

    /// <summary>
    /// 轮子滚动
    /// </summary>
    public void playWheelStart()
    {
        wheelAni.enabled = true;
    }

    /// <summary>
    /// 轮子停止
    /// </summary>
    public void playWheelStop()
    {
        wheelAni.enabled = false;
    }
}