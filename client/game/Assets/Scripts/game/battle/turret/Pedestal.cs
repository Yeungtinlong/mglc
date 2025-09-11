using UnityEngine;

/// <summary>
/// 炮塔基座
/// </summary>
public class Pedestal : MonoBehaviour
{
    // 基座Id
    public int id;

    // 基座类型 
    public int turretType;
    
    private void OnMouseDown()
    {
        onPedestal();
    }

    /// <summary>
    /// 炮塔基座
    /// </summary>
    public void onPedestal()
    {
        if (!BattleManager.instance.isBattleOnly)
        {
            BattleManager.instance.pedestalManager.createTurretObj(id, TurretType.Gun);
            DYBattleData.shareData().battle2UIAction?.Invoke(new Battle2UIParam()
            {
                type = Battle2UIType.none,
            });    
        }
        else
        {
            if (BattleManager.instance.battleDataManager.pedestalDict.TryGetValue(id, out var pedestalItemData))
            {
                if (pedestalItemData.turretType == 0)
                {
                    BattleManager.instance.pedestalManager.createTurretObj(id, TurretType.Gun);
                    Object.Destroy(gameObject);        
                }
                else
                {
                    BattleManager.instance.pedestalManager.removeTurretObj(id);
                    Object.Destroy(gameObject);
                }
            }
        }
    }
}
