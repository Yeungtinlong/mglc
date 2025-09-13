using ShineEngine;
using UnityEngine;

public partial class BattleUIManager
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
}