using UnityEngine;
using UnityEngine.UI;

public class UguiUIBattleItemTurretInfo : MonoBehaviour
{
    [Tooltip("详情按钮")]        
    public Button infoBtn;

    [Tooltip("射程")]
    public Image rangeImg;

    [HideInInspector]
    public int turretId;
    
    /// <summary>
    /// 信息按钮
    /// </summary>
    public void onInfoBtnClick()
    {
        DYBattleData.shareData().updateScene2UIType(new Scene2UIParam()
        {
            type = Scene2UIType.showTurretInfo,
            id = turretId,
        });
    }

    /// <summary>
    /// 显示信息
    /// </summary>
    public void showInfo(int turretId)
    {
        this.turretId = turretId;
        rangeImg.gameObject.SetActive(false);
    }
}