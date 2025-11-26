using UnityEngine;

public partial class Bullet : MonoBehaviour
{
    // 唯一标识
    [HideInInspector]
    public int serialId;

    // 子弹Id
    [HideInInspector]
    public int bulletId;

    // 特效组件
    [HideInInspector]
    public EffectUI effectUI;
    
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

        if (bulletId == 2001)
        {
            updateBullet2001Pos();
            return;
        }

        if (bulletId == 2301 || bulletId == 2302 || bulletId == 2303 || bulletId == 2304)
        {
            updateBullet2301Pos();
            return;
        }
        
        if (DYBattleData.shareData().posMap.TryGetValue(serialId, out var posData))
        {
            transform.position = posData.pos;

            if (bulletId == BulletIdType.bullet2403)
            {
                posData.angle = 0;
            }
            transform.localEulerAngles = new Vector3(0, 0, posData.angle);
        }
    }
}
