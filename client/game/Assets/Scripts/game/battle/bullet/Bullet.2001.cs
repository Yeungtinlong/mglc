using UnityEngine;

public partial class Bullet : MonoBehaviour
{
    // 舌尖左
    public GameObject shejianLeftObj;

    public void updateBullet2001Pos()
    {
        if (shejianLeftObj == null)
        {
            return;
        }
        
        if (DYBattleData.shareData().posMap.TryGetValue(serialId, out var posData))
        {
            shejianLeftObj.transform.position = posData.pos;
            effectUI.setLinePos2(shejianLeftObj);
        }
    }
}
