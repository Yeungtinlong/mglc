using UnityEngine;
using System.Collections.Generic;

/// <summary>
/// 弧形子弹技能：发射10发弧形轨迹子弹
/// </summary>
/*
public class ArcBulletSkill : MonoBehaviour
{
    [Header("技能设置")]
    public float damage = 80f;                  // 伤害值
    public float cooldown = 5f;                 // 冷却时间
    public float bulletSpeed = 15f;             // 子弹速度
    public float arcHeight = 3f;                // 弧形高度
    public int bulletCount = 10;                // 子弹数量
    public float spreadAngle = 45f;             // 扇形角度
    
    [Header("预制体")]
    public GameObject arcBulletPrefab;           // 弧形子弹预制体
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
    /// 释放技能
    /// </summary>
    public bool CastSkill(Vector2 targetDirection)
    {
        // 检查冷却时间
        if (Time.time - _lastCastTime < cooldown)
        {
            return false;
        }
        
        // 检查是否有目标方向
        if (targetDirection.sqrMagnitude < 0.1f)
        {
            return false;
        }
        
        // 播放施法特效
        PlayCastEffect();
        
        // 创建弧形子弹
        CreateArcBullets(targetDirection);
        
        // 更新冷却时间
        _lastCastTime = Time.time;
        
        return true;
    }
    
    /// <summary>
    /// 自动释放技能（寻找目标）
    /// </summary>
    public bool AutoCast()
    {
        // 寻找最近的敌人
        BaseUnit nearestEnemy = FindNearestEnemy();
        if (nearestEnemy == null) return false;
        
        // 计算方向
        Vector2 direction = (nearestEnemy.posVec - (Vector2)transform.position).normalized;
        
        return CastSkill(direction);
    }
    
    /// <summary>
    /// 创建弧形子弹
    /// </summary>
    private void CreateArcBullets(Vector2 baseDirection)
    {
        float halfAngle = spreadAngle * 0.5f;
        float angleStep = spreadAngle / (bulletCount - 1);
        
        for (int i = 0; i < bulletCount; i++)
        {
            // 计算子弹方向
            float bulletAngle = -halfAngle + (i * angleStep);
            Vector2 bulletDirection = RotateVector(baseDirection, bulletAngle);
            
            // 计算发射位置
            Vector2 launchPos = (Vector2)transform.position + bulletDirection * 0.5f;
            
            // 创建子弹实例
            GameObject bulletObj = Instantiate(arcBulletPrefab, launchPos, Quaternion.identity);
            ArcProjectile bullet = bulletObj.GetComponent<ArcProjectile>();
            
            if (bullet == null)
            {
                bullet = bulletObj.AddComponent<ArcProjectile>();
            }
            
            // 设置子弹属性
            bullet.damage = damage;
            bullet.speed = bulletSpeed;
            bullet.arcHeight = arcHeight;
            bullet.hitEffect = hitEffectPrefab;
            
            // 寻找目标（沿子弹方向）
            BaseUnit target = FindTargetInDirection(bulletDirection);
            
            // 发射子弹
            bullet.Launch(target, _owner, _ownerTeam, damage, bulletSpeed, arcHeight);
            
            // 延迟创建子弹，增加视觉效果
            if (i < bulletCount - 1)
            {
                StartCoroutine(DelayedCreateBullet(i + 1, bulletDirection, target));
            }
        }
    }
    
    /// <summary>
    /// 延迟创建子弹
    /// </summary>
    private System.Collections.IEnumerator DelayedCreateBullet(int index, Vector2 direction, BaseUnit target)
    {
        yield return new WaitForSeconds(0.05f); // 延迟0.05秒
        
        // 计算发射位置
        Vector2 launchPos = (Vector2)transform.position + direction * 0.5f;
        
        // 创建子弹实例
        GameObject bulletObj = Instantiate(arcBulletPrefab, launchPos, Quaternion.identity);
        ArcProjectile bullet = bulletObj.GetComponent<ArcProjectile>();
        
        if (bullet == null)
        {
            bullet = bulletObj.AddComponent<ArcProjectile>();
        }
        
        // 设置子弹属性
        bullet.damage = damage;
        bullet.speed = bulletSpeed;
        bullet.arcHeight = arcHeight;
        bullet.hitEffect = hitEffectPrefab;
        
        // 发射子弹
        bullet.Launch(target, _owner, _ownerTeam, damage, bulletSpeed, arcHeight);
    }
    
    /// <summary>
    /// 在指定方向寻找目标
    /// </summary>
    private BaseUnit FindTargetInDirection(Vector2 direction)
    {
        BaseUnit bestTarget = null;
        float bestScore = float.MaxValue;
        
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (monster == null || monster.isDie) continue;
            
            Vector2 toMonster = (monster.posVec - (Vector2)transform.position).normalized;
            float dot = Vector2.Dot(direction, toMonster);
            
            // 只考虑前方目标
            if (dot < 0.3f) continue;
            
            // 计算综合分数（距离 + 角度偏差）
            float distance = Vector2.Distance(transform.position, monster.posVec);
            float angleDeviation = 1f - dot; // 角度偏差
            float score = distance + angleDeviation * 10f;
            
            if (score < bestScore)
            {
                bestScore = score;
                bestTarget = monster;
            }
        }
        
        return bestTarget;
    }
    
    /// <summary>
    /// 寻找最近的敌人
    /// </summary>
    private BaseUnit FindNearestEnemy()
    {
        BaseUnit nearest = null;
        float nearestDistance = float.MaxValue;
        
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (monster == null || monster.isDie) continue;
            
            float distance = Vector2.Distance(transform.position, monster.posVec);
            if (distance < nearestDistance)
            {
                nearestDistance = distance;
                nearest = monster;
            }
        }
        
        return nearest;
    }
    
    /// <summary>
    /// 旋转向量
    /// </summary>
    private Vector2 RotateVector(Vector2 vector, float angle)
    {
        float radians = angle * Mathf.Deg2Rad;
        float cos = Mathf.Cos(radians);
        float sin = Mathf.Sin(radians);
        
        return new Vector2(
            vector.x * cos - vector.y * sin,
            vector.x * sin + vector.y * cos
        );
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
    /// 检查技能是否可用
    /// </summary>
    public bool IsSkillReady()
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
    /// 在Scene视图中绘制技能范围
    /// </summary>
    private void OnDrawGizmosSelected()
    {
        // 绘制扇形范围
        Gizmos.color = Color.cyan;
        float halfAngle = spreadAngle * 0.5f;
        int segments = 20;
        
        Vector2 baseDirection = Vector2.right; // 默认向右
        Vector2 startDir = RotateVector(baseDirection, -halfAngle);
        Vector2 endDir = RotateVector(baseDirection, halfAngle);
        
        // 绘制扇形边界
        Gizmos.DrawLine(transform.position, (Vector2)transform.position + startDir * 10f);
        Gizmos.DrawLine(transform.position, (Vector2)transform.position + endDir * 10f);
        
        // 绘制弧形轨迹示例
        Gizmos.color = Color.yellow;
        for (int i = 0; i < segments; i++)
        {
            float progress = (float)i / segments;
            float angle = -halfAngle + (progress * spreadAngle);
            Vector2 direction = RotateVector(baseDirection, angle);
            
            Vector2 pos = (Vector2)transform.position + direction * 5f;
            pos.y += Mathf.Sin(progress * Mathf.PI) * arcHeight;
            
            if (i > 0)
            {
                Gizmos.DrawLine(prevPos, pos);
            }
            prevPos = pos;
        }
    }
    
    private Vector2 prevPos;
}

*/