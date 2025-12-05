using UnityEngine;

/// <summary>
/// 炮塔基座
/// </summary>
public partial class PedestalUI : MonoBehaviour
{
    /// <summary>
    /// 宝箱鬼--吐动作结束
    /// </summary>
    public void onBxgTuEventOver()
    {
        if (DYBattleData.shareData().pedestalMap.tryGetValue(id, out var itemData))
        {
            var unit = BattleManager.instance.heroUnitManager.getUnitBySerialId(itemData.unitSerialId);
            if (unit == null)
            {
                return;
            }
            
            DYBattleData.shareData().ui2BattleAction.Invoke(new UI2BattleParam()
            {
                type = UI2BattleType.bxgTuAniOver,
                unitSerialId = unit.unitSerialId,
            });
        }
    }

    /// <summary>
    /// 播放宝箱鬼动画
    /// </summary>
    public void playBxgIdleAni()
    {
        if (DYBattleData.shareData().pedestalMap.tryGetValue(id, out var itemData))
        {
            var unit = BattleManager.instance.heroUnitManager.getUnitBySerialId(itemData.unitSerialId);
            if (unit == null)
            {
                return;
            }

            if (unit.bxgUnitData.isCanEat())
            {
                if (unit.bxgUnitData.getEatNum() > 0)
                {
                    playBxgIdleRedAni();
                }
                else
                {
                    playIdleAni();
                }
            }
        }
    }
    
    /// <summary>
    /// 播放吃状态
    /// </summary>
    public void playBxgIdleRedAni()
    {
        checkAni();
        if (isFlipX)
        {
            _ani.Play("idle_red_flipx");
        }
        else
        {
            _ani.Play("idle_red");    
        }
    }

    /// <summary>
    /// 播放宝箱鬼吐动画
    /// </summary>
    public void playBxgTuAni()
    {
        checkAni();
        if (isFlipX)
        {
            _ani.Play("tu_flipx");
        }
        else
        {
            _ani.Play("tu");    
        }
    }
}
