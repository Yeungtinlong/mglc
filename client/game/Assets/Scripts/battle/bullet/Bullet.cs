using ShineEngine;
using UnityEngine;

public class Bullet : MonoBehaviour
{
    // 唯一标识
    [HideInInspector]
    public int serialId;
    
    // 子弹的目标
    public GameObject targetObj;

    // 子弹速度
    public float speed;

    // 子弹最大存活
    public float maxTime;
    
    void Start()
    {
        
    }
    
    void Update()
    {
        updatePos();
    }

    /// <summary>
    /// 更新子弹位置
    /// </summary>
    public void updatePos()
    {
        // 销毁子弹
        if (Time.time > maxTime)
        {
            Ctrl.log("销毁子弹, 时间到了");
            BattleObjectPool.instance.backToPool(gameObject);
            return;
        }

        
    }
}
