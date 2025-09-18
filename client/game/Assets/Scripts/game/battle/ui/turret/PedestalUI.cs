using UnityEngine;

/// <summary>
/// 炮塔基座
/// </summary>
public class PedestalUI : MonoBehaviour
{
    // 基座Id
    [Tooltip("基座Id")]
    public int id;

    // 基座类型
    [Tooltip("炮台类型")]
    public int turretType;

    // 开火点
    [Tooltip("开火点")]
    public Transform[] firePosArr;
    
    private void OnMouseDown()
    {
        if (BattleUIManager.instance.pedestalUIManager.pedestalDict.TryGetValue(id, out var pedestalItemData) && 
            pedestalItemData.turretType > 0)
        {
            DYBattleData.shareData().updateScene2UIType(new Scene2UIParam()
            {
                type = Scene2UIType.tips,
                msg = "这是炮台详情界面"
            });
            return;
        }
        
        BattleUIManager.instance.pedestalUIManager.createTurretObj(new CreateTurretParam()
        {
            id = id,
            turretType = TurretType.Gun,
        });
    }
}
