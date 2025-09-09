using UnityEngine;

public partial class BattleManager : MonoBehaviour
{
    // 检测鼠标点击
    public void checkMouseClick()
    {
        if (Input.GetKeyDown(KeyCode.W))
        {
            spawnGun();
        }
    }

    /// <summary>
    /// 生成一把枪
    /// </summary>
    public void spawnGun()
    {
        
    }
}