using DG.Tweening;
using UnityEngine;

public partial class BattleUIManager
{
    [Header("炮台射程")]
    public GameObject turretRangeObj;
    
    /// <summary>
    /// 显示炮台射程
    /// </summary>
    /// <param name="turretId"></param>
    public void showTurretRange(int unitSerialId, int turretId, Vector2 pos)
    { 
        turretRangeObj.transform.position = pos;
        turretRangeObj.SetActive(true);
        var turretConfig = GTurretConfig.getG(turretId);
        var atkRange = turretConfig.range;
        var unit = BattleManager.instance.heroUnitManager.getUnitBySerialId(unitSerialId);
        if (unit != null)
        {
            atkRange = unit.atkRange;
        }
        var tmpScale = atkRange * ConstantUtils.rangeRate;
        turretRangeObj.transform.localScale = new Vector3(tmpScale, tmpScale, 1);

        rangeScale(turretRangeObj);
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

    /// <summary>
    /// 控制射程缩放
    /// </summary>
    /// <param name="obj"></param>
    public void rangeScale(GameObject obj)
    {
        var tmpScale = obj.transform.localScale;
        var targetScale = tmpScale * 1.1f;
        var originalScale = tmpScale;

        // 设置初始缩放为较小值
        obj.transform.localScale = tmpScale * 0.4F;
    
        // 创建动画序列
        Sequence sequence = DOTween.Sequence();
        sequence.Append(obj.transform.DOScale(targetScale, 0.25F))
            .Append(obj.transform.DOScale(originalScale, 0.25F));
    }
}