using UnityEngine;
using UnityEngine.UI;

public class UguiUIBattleItemTurretInfo : MonoBehaviour
{
    [Tooltip("详情按钮")]        
    public Button infoBtn;

    [Tooltip("射程")]
    public Image rangeImg;

    /// <summary>
    /// 信息按钮
    /// </summary>
    public void onInfoBtnClick()
    {
        DYBattleData.shareData().updateScene2UIType(new Scene2UIParam()
        {
            type = Scene2UIType.tips,
            msg = "按钮被点击了"
        });
    }

    /// <summary>
    /// 显示信息
    /// </summary>
    public void showInfo(int turretId)
    {
        rangeImg.gameObject.SetActive(false);
    }
}