using UnityEngine;

public class Bullet : MonoBehaviour
{
    // 唯一标识
    [HideInInspector]
    public int serialId;
    
    void Update()
    {
        updatePos();
    }

    /// <summary>
    /// 更新子弹位置
    /// </summary>
    public void updatePos()
    {
        if (serialId <= 0)
        {
            return;
        }

        if (DYBattleData.shareData().posMap.TryGetValue(serialId, out var posData))
        {
            transform.position = posData.pos;
            transform.localEulerAngles = new Vector3(0, 0, posData.angle);
        }
    }
}
