using UnityEngine;

public partial class Bullet : MonoBehaviour
{
    // 舌尖左
    public GameObject zhiZhuObj;

    public void updateBullet2301Pos()
    {
        if (zhiZhuObj == null)
        {
            return;
        }
        
        if (DYBattleData.shareData().posMap.TryGetValue(serialId, out var posData))
        {
            zhiZhuObj.transform.position = posData.pos;
            effectUI.setLinePos2(zhiZhuObj);
        }
    }
}
