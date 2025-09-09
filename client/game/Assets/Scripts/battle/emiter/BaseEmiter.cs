using UnityEngine;

public class BaseEmiter : MonoBehaviour, IEmiter
{
    // 发射物预制体
    public GameObject prefab;

    // 发射位置
    public GameObject firePos;
    
    // 发射速度
    public float fireRate = 3f;
    
    // 下次发射时间
    [HideInInspector]
    public float nextFireTime = 0f;

    /// <summary>
    /// 帧更新
    /// </summary>
    /// <param name="delay"></param>
    public void update(float delay)
    {
        if (Time.time >= nextFireTime)
        {
            nextFireTime = Time.time + fireRate;
            emit();
        }
    }
    
    /// <summary>
    /// 发射
    /// </summary>
    public virtual void emit()
    {
    }
}