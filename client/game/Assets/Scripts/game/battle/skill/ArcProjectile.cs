using UnityEngine;
/*
/// <summary>
/// 弧形轨迹子弹：沿抛物线飞行到目标
/// </summary>
public class ArcProjectile : MonoBehaviour
{
    [Header("弧形子弹设置")]
    public float speed = 15f;                   // 飞行速度
    public float damage = 80f;                  // 伤害值
    public float arcHeight = 3f;                // 弧形高度
    public float hitRadius = 0.8f;             // 命中半径
    
    [Header("视觉效果")]
    public SpriteRenderer bulletSprite;         // 子弹精灵
    public GameObject hitEffect;               // 命中特效
    public GameObject trailEffect;             // 拖尾特效
    
    // 内部状态
    private Vector2 _startPosition;
    private Vector2 _targetPosition;
    private float _travelTime;
    private float _currentTime;
    private bool _hasHit = false;
    
    // 发射者信息
    private BaseUnit _sourceUnit;
    private CombatTeam _sourceTeam;
    private BaseUnit _targetUnit;
    
    /// <summary>
    /// 发射弧形子弹
    /// </summary>
    public void Launch(BaseUnit targetUnit, BaseUnit sourceUnit, CombatTeam sourceTeam, float dmg, float spd, float arcH)
    {
        _targetUnit = targetUnit;
        _targetPosition = targetUnit.posVec;
        _startPosition = transform.position;
        _sourceUnit = sourceUnit;
        _sourceTeam = sourceTeam;
        damage = dmg;
        speed = spd;
        arcHeight = arcH;
        
        // 计算飞行时间
        float distance = Vector2.Distance(_startPosition, _targetPosition);
        _travelTime = distance / speed;
        _currentTime = 0f;
        _hasHit = false;
        
        // 设置初始旋转
        if (bulletSprite != null)
        {
            Vector2 direction = (_targetPosition - _startPosition).normalized;
            float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;
            bulletSprite.transform.rotation = Quaternion.AngleAxis(angle, Vector3.forward);
        }
    }
    
    private void Update()
    {
        if (_hasHit) return;
        
        // 更新飞行
        UpdateFlight();
        
        // 碰撞检测
        CheckCollisions();
        
        // 检查是否到达目标
        CheckArrival();
    }
    
    /// <summary>
    /// 更新飞行轨迹
    /// </summary>
    private void UpdateFlight()
    {
        _currentTime += Time.deltaTime;
        float progress = _currentTime / _travelTime;
        
        if (progress >= 1f)
        {
            progress = 1f;
        }
        
        // 计算弧形位置
        Vector2 currentPosition = CalculateArcPosition(progress);
        transform.position = currentPosition;
        
        // 更新子弹旋转（朝向飞行方向）
        if (bulletSprite != null && progress < 1f)
        {
            Vector2 velocity = CalculateVelocity(progress);
            float angle = Mathf.Atan2(velocity.y, velocity.x) * Mathf.Rad2Deg;
            bulletSprite.transform.rotation = Quaternion.AngleAxis(angle, Vector3.forward);
        }
    }
    
    /// <summary>
    /// 计算弧形位置
    /// </summary>
    private Vector2 CalculateArcPosition(float progress)
    {
        // 线性插值基础位置
        Vector2 linearPos = Vector2.Lerp(_startPosition, _targetPosition, progress);
        
        // 添加弧形高度
        float arcOffset = Mathf.Sin(progress * Mathf.PI) * arcHeight;
        linearPos.y += arcOffset;
        
        return linearPos;
    }
    
    /// <summary>
    /// 计算当前速度向量
    /// </summary>
    private Vector2 CalculateVelocity(float progress)
    {
        float deltaProgress = 0.01f;
        Vector2 pos1 = CalculateArcPosition(Mathf.Max(0f, progress - deltaProgress));
        Vector2 pos2 = CalculateArcPosition(Mathf.Min(1f, progress + deltaProgress));
        
        return (pos2 - pos1) / (deltaProgress * 2f);
    }
    
    /// <summary>
    /// 碰撞检测
    /// </summary>
    private void CheckCollisions()
    {
        Vector2 bulletPos = transform.position;
        
        // 获取所有怪物单位
        var monsterUnits = BattleManager.instance.monsterUnitManager.unitMap;
        
        foreach (var kvp in monsterUnits)
        {
            var monster = kvp.Value;
            if (monster == null || monster.isDie) continue;
            
            // 检查子弹与怪物的碰撞
            if (IsBulletHitMonster(bulletPos, monster))
            {
                // 造成伤害
                ApplyDamage(monster);
                
                // 播放命中特效
                PlayHitEffect(monster.transform.position);
                
                // 标记已命中
                _hasHit = true;
                return;
            }
        }
    }
    
    /// <summary>
    /// 检查子弹是否命中怪物
    /// </summary>
    private bool IsBulletHitMonster(Vector2 bulletPos, BaseUnit monster)
    {
        Vector2 monsterPos = monster.posVec;
        float distance = Vector2.Distance(bulletPos, monsterPos);
        
        return distance <= hitRadius;
    }
    
    /// <summary>
    /// 造成伤害
    /// </summary>
    private void ApplyDamage(BaseUnit target)
    {
        if (target == null || target.isDie) return;
        
        // 计算伤害
        var dhpResultData = BattleDamageUtils.getAttributeDPH(new DPHBattleDamageParam()
        {
            atkPkg = _sourceUnit.pkg,
            defPkg = target.pkg,
        });
        
        int damageVal = -(int)dhpResultData.damageVal;
        target.changeHp(damageVal);
        
        // 发送被攻击事件
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.beAtk,
            serialId = target.unitSerialId,
            curHp = target.hp,
            val = damageVal,
            isDie = target.isDie,
        });
    }
    
    /// <summary>
    /// 播放命中特效
    /// </summary>
    private void PlayHitEffect(Vector2 hitPosition)
    {
        if (hitEffect != null)
        {
            GameObject effect = Instantiate(hitEffect, hitPosition, Quaternion.identity);
            Destroy(effect, 2f);
        }
    }
    
    /// <summary>
    /// 检查是否到达目标
    /// </summary>
    private void CheckArrival()
    {
        if (_currentTime >= _travelTime)
        {
            // 到达目标位置，销毁子弹
            DestroyBullet();
        }
    }
    
    /// <summary>
    /// 销毁子弹
    /// </summary>
    private void DestroyBullet()
    {
        // 发送销毁事件
        DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
        {
            type = Battle2SceneType.destroyBullet,
            serialId = GetInstanceID(),
        });
        
        // 销毁对象
        Destroy(gameObject);
    }
    
    /// <summary>
    /// 在Scene视图中绘制弧形轨迹
    /// </summary>
    private void OnDrawGizmosSelected()
    {
        if (_startPosition == Vector2.zero && _targetPosition == Vector2.zero) return;
        
        // 绘制弧形轨迹
        Gizmos.color = Color.yellow;
        int segments = 20;
        
        for (int i = 0; i < segments; i++)
        {
            float progress1 = (float)i / segments;
            float progress2 = (float)(i + 1) / segments;
            
            Vector2 pos1 = CalculateArcPosition(progress1);
            Vector2 pos2 = CalculateArcPosition(progress2);
            
            Gizmos.DrawLine(pos1, pos2);
        }
        
        // 绘制命中范围
        Gizmos.color = Color.red;
        Gizmos.DrawWireSphere(transform.position, hitRadius);
    }
}

*/