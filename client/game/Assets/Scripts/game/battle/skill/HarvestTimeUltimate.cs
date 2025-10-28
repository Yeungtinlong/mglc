using UnityEngine;
using System.Collections.Generic;

/*
/// <summary>
/// 收割时刻大招：投出两枚回旋镖攻击最远目标
/// </summary>
public class HarvestTimeUltimate : MonoBehaviour
{
    [Header("大招设置")]
    public float damage = 150f;                 // 伤害值
    public float cooldown = 15f;                // 冷却时间
    public float boomerangSpeed = 20f;          // 回旋镖速度
    public float returnSpeed = 25f;             // 返回速度
    public float hitRadius = 1.5f;              // 命中半径
    
    [Header("预制体")]
    public GameObject boomerangPrefab;          // 回旋镖预制体
    public GameObject hitEffectPrefab;          // 命中特效预制体
    public GameObject castEffectPrefab;         // 施法特效预制体
    
    // 内部状态
    private float _lastCastTime;
    private BaseUnit _owner;
    private CombatTeam _ownerTeam;
    
    private void Start()
    {
        _owner = GetComponent<BaseUnit>();
        _ownerTeam = _owner?.team ?? CombatTeam.Neutral;
    }
    
    /// <summary>
    /// 释放大招
    /// </summary>
    public bool CastUltimate()
    {
        // 检查冷却时间
        if (Time.time - _lastCastTime < cooldown)
        {
            return false;
        }
        
        // 寻找最远的两个目标
        List<BaseUnit> farthestTargets = FindFarthestTargets(2);
        if (farthestTargets.Count == 0)
        {
            return false;
        }
        
        // 播放施法特效
        PlayCastEffect();
        
        // 创建回旋镖
        CreateBoomerangs(farthestTargets);
        
        // 更新冷却时间
        _lastCastTime = Time.time;
        
        return true;
    }
    
    /// <summary>
    /// 寻找最远的N个目标
    /// </summary>
    private List<BaseUnit> FindFarthestTargets(int count)
    {
        List<BaseUnit> targets = new List<BaseUnit>();
        List<float> distances = new List<float>();
        
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (monster == null || monster.isDie) continue;
            
            float distance = Vector2.Distance(transform.position, monster.posVec);
            
            // 插入排序，保持距离从大到小
            int insertIndex = 0;
            for (int i = 0; i < distances.Count; i++)
            {
                if (distance > distances[i])
                {
                    insertIndex = i + 1;
                }
                else
                {
                    break;
                }
            }
            
            targets.Insert(insertIndex, monster);
            distances.Insert(insertIndex, distance);
            
            // 保持列表长度不超过count
            if (targets.Count > count)
            {
                targets.RemoveAt(targets.Count - 1);
                distances.RemoveAt(distances.Count - 1);
            }
        }
        
        return targets;
    }
    
    /// <summary>
    /// 创建回旋镖
    /// </summary>
    private void CreateBoomerangs(List<BaseUnit> targets)
    {
        Vector2 ownerPos = transform.position;
        
        for (int i = 0; i < targets.Count; i++)
        {
            BaseUnit target = targets[i];
            if (target == null) continue;
            
            // 计算发射位置（左右偏移）
            Vector2 offset = Vector2.zero;
            if (i == 0)
            {
                offset = Vector2.left * 0.8f;  // 左手
            }
            else if (i == 1)
            {
                offset = Vector2.right * 0.8f; // 右手
            }
            
            Vector2 launchPos = ownerPos + offset;
            
            // 创建回旋镖实例
            GameObject boomerangObj = Instantiate(boomerangPrefab, launchPos, Quaternion.identity);
            BoomerangProjectile boomerang = boomerangObj.GetComponent<BoomerangProjectile>();
            
            if (boomerang == null)
            {
                boomerang = boomerangObj.AddComponent<BoomerangProjectile>();
            }
            
            // 设置回旋镖属性
            boomerang.damage = damage;
            boomerang.speed = boomerangSpeed;
            boomerang.returnSpeed = returnSpeed;
            boomerang.hitRadius = hitRadius;
            boomerang.hitEffect = hitEffectPrefab;
            
            // 发射回旋镖
            boomerang.Launch(target, _owner, _ownerTeam, damage, boomerangSpeed);
            
            // 延迟创建第二个回旋镖，增加视觉效果
            if (i == 0 && targets.Count > 1)
            {
                StartCoroutine(DelayedCreateSecondBoomerang(targets[1], ownerPos + Vector2.right * 0.8f));
            }
        }
    }
    
    /// <summary>
    /// 延迟创建第二个回旋镖
    /// </summary>
    private System.Collections.IEnumerator DelayedCreateSecondBoomerang(BaseUnit target, Vector2 launchPos)
    {
        yield return new WaitForSeconds(0.3f); // 延迟0.3秒
        
        if (target == null) yield break;
        
        // 创建第二个回旋镖
        GameObject boomerangObj = Instantiate(boomerangPrefab, launchPos, Quaternion.identity);
        BoomerangProjectile boomerang = boomerangObj.GetComponent<BoomerangProjectile>();
        
        if (boomerang == null)
        {
            boomerang = boomerangObj.AddComponent<BoomerangProjectile>();
        }
        
        // 设置回旋镖属性
        boomerang.damage = damage;
        boomerang.speed = boomerangSpeed;
        boomerang.returnSpeed = returnSpeed;
        boomerang.hitRadius = hitRadius;
        boomerang.hitEffect = hitEffectPrefab;
        
        // 发射回旋镖
        boomerang.Launch(target, _owner, _ownerTeam, damage, boomerangSpeed);
    }
    
    /// <summary>
    /// 播放施法特效
    /// </summary>
    private void PlayCastEffect()
    {
        if (castEffectPrefab != null)
        {
            GameObject effect = Instantiate(castEffectPrefab, transform.position, Quaternion.identity);
            Destroy(effect, 3f);
        }
        
        // 播放施法音效
        // AudioSource.PlayClipAtPoint(castSound, transform.position);
    }
    
    /// <summary>
    /// 检查大招是否可用
    /// </summary>
    public bool IsUltimateReady()
    {
        return Time.time - _lastCastTime >= cooldown;
    }
    
    /// <summary>
    /// 获取剩余冷却时间
    /// </summary>
    public float GetRemainingCooldown()
    {
        float remaining = cooldown - (Time.time - _lastCastTime);
        return Mathf.Max(0f, remaining);
    }
    
    /// <summary>
    /// 获取冷却进度（0-1）
    /// </summary>
    public float GetCooldownProgress()
    {
        return Mathf.Clamp01((Time.time - _lastCastTime) / cooldown);
    }
    
    /// <summary>
    /// 在Scene视图中绘制大招范围
    /// </summary>
    private void OnDrawGizmosSelected()
    {
        // 绘制搜索范围
        Gizmos.color = Color.yellow;
        Gizmos.DrawWireSphere(transform.position, 50f); // 假设搜索范围50单位
        
        // 绘制回旋镖命中半径
        Gizmos.color = Color.red;
        Gizmos.DrawWireSphere(transform.position, hitRadius);
    }
}
*/
