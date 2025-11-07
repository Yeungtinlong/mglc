using UnityEngine;

public partial class BattleUIManager
{
    [Header("炮台射程")]
    public GameObject turretRangeObj;
    
    /// <summary>
    /// 显示炮台射程
    /// </summary>
    /// <param name="turretId"></param>
    public void showTurretRange(int turretId, Vector2 pos)
    { 
        turretRangeObj.transform.position = pos;
        turretRangeObj.SetActive(true);
        var turretConfig = GTurretConfig.getG(turretId);
        var tmpScale = turretConfig.range * ConstantUtils.rangeRate;
        turretRangeObj.transform.localScale = new Vector3(tmpScale, tmpScale, 1);
    }
    
    /// <summary>
    /// 隐藏炮台射程
    /// </summary>
    public void hideTurretRange()
    {
        if (DYBattleData.shareData().isTurretInfoClick)
        {
            return;
        }
        turretRangeObj.SetActive(false);
    }
}