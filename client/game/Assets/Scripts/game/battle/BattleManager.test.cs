using ShineEngine;
using UnityEngine;

public partial class BattleManager : MonoBehaviour
{
    // 检测鼠标点击
    public void checkMouseClick()
    {
        TimeDriver.instance.update();
        ThreadControl.onFrame();
        if (Input.GetMouseButton(0))
        {
        }
    }

    /// <summary>
    /// 生成一把枪
    /// </summary>
    public void spawnGun()
    {
        
    }
}