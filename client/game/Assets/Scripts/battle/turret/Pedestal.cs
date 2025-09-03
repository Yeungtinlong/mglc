using UnityEngine;

/// <summary>
/// 炮塔基座
/// </summary>
public class Pedestal : MonoBehaviour
{
    void Start()
    {
        
    }
    
    void Update()
    {
        // 检查点击
        checkClick();
    }

    /// <summary>
    /// 检查点击事件
    /// </summary>
    public void checkClick()
    {
        if (Input.GetMouseButtonDown(0))
        {
            onPedestal();
        }
    }

    /// <summary>
    /// 炮塔基座
    /// </summary>
    public void onPedestal()
    {
    }
}
