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

        if (BattleManager.instance.battleDataManager.posMap.TryGetValue(serialId, out var pos))
        {
            transform.position = pos;
        }
    }
}
