using UnityEngine;

public class UguiUITurretInfo : MonoBehaviour
{
    [Tooltip("炮台信息")]
    public GameObject turretInfoObj;

    /// <summary>
    /// 显示炮台信息
    /// </summary>
    public void showInfo(int turretId, Vector2 pos)
    {
        turretInfoObj.transform.position = pos;
        turretInfoObj.SetActive(true);
        turretInfoObj.GetComponent<UguiUIBattleItemTurretInfo>().showInfo(turretId);
    }

    /// <summary>
    /// 隐藏炮台信息
    /// </summary>
    public void hideInfo()
    {
        if (DYBattleData.shareData().isTurretInfoClick)
        {
            return;
        }
        turretInfoObj.SetActive(false);
    }
}