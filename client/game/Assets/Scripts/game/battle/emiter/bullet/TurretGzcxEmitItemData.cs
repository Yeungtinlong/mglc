using ShineEngine;
using UnityEngine;

/// <summary>
/// 鬼蛛巢穴子弹：从屏幕外向目标方向移动
/// </summary>
public class TurretGzcxEmitItemData : EmitItemData
{
    // 屏幕外的起始位置
    private Vector2 screenOutStartPos;
    
    // 屏幕外偏移距离（确保子弹从屏幕外足够远的地方开始）
    public float screenOutOffset = 0f;

    // 是否停留
    public bool isStay;

    // 是否去
    public bool isGo;
    
    public override void createBullet()
    {
        // 计算屏幕外的起始位置
        CalculateScreenOutStartPos();
        
        // 设置初始位置为屏幕外位置
        itemPos = screenOutStartPos;

        isGo = true;
        isStay = false;
        
        base.createBullet();
    }

    /// <summary>
    /// 计算屏幕外的起始位置（从屏幕上方）
    /// </summary>
    private void CalculateScreenOutStartPos()
    {
        // 获取屏幕上方边界
        float screenTop = BattleManager.instance.screenTop;
        
        // 起始位置：目标位置的正上方，在屏幕外
        screenOutStartPos = new Vector2(targetPos.x, screenTop + screenOutOffset);
    }

    /// <summary>
    /// 更新位置
    /// </summary>
    /// <param name="delay"></param>
    public override void updatePos(float delay)
    {
        if (isStay)
        {
            return;
        }
        
        // 更新目标位置（如果目标移动了）
        Vector2 currentTargetPos = targetPos;
        if (trackTargetUnit != null && !trackTargetUnit.isDie && !isUseTargetPos)
        {
            currentTargetPos = trackTargetUnit.posVec;
            // 考虑目标形状偏移
            if (trackTargetUnit.shapeData != null)
            {
                if (trackTargetUnit.shapeData.isCircle())
                {
                    currentTargetPos.y += trackTargetUnit.shapeData.radius;
                }
                else if (trackTargetUnit.shapeData.isRect())
                {
                    currentTargetPos.y += trackTargetUnit.shapeData.size.y / 2;
                }
            }
        }

        // 计算从当前位置到目标的方向
        Vector2 toTarget = currentTargetPos - itemPos;
        float distanceToTarget = toTarget.magnitude;
        
        // 计算移动距离
        float moveDistance = speed * delay;
        
        // 检查是否到达目标
        if (distanceToTarget <= moveDistance)
        {
            itemPos = currentTargetPos;
            handleArriveTarget();
        }
        else
        {
            // 沿方向移动
            Vector2 moveDir = toTarget.normalized;
            itemPos += moveDir * moveDistance;
        }
        
        // 更新位置
        updateEmitItemDataPos(itemPos, angle);
        
        // 更新飞行距离
        bulletFlyRange += moveDistance;
    }

    public override void handleArriveTarget()
    {
        if (isGo)
        {
            var bulletConfig = GBattleBulletConfig.getG(bulletId);
            
            // 命中特效
            if (bulletConfig.effectid2 > 0)
            {
                bulletEffectSerialId = BattleManager.instance.getAndIncrSerialId();
                DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                {
                    type = Battle2SceneType.bulletHitEffect,
                    bulletId = bulletId,
                    pos = itemPos,
                    bulletEffectSerialId = bulletEffectSerialId,
                });
            }

            // 命中后的行为
            if (bulletConfig.skillid > 0)
            {
                if (sourceUnit != null)
                {
                    var tmpPos = itemPos;
                    if (trackTargetUnit != null && !trackTargetUnit.isDie && !isUseTargetPos)
                    {
                        tmpPos = trackTargetUnit.posVec;
                    }
                    
                    var skillObjList = sourceUnit.gzcxUnitData.skillObjList;
                    if (skillObj.isBd())
                    {
                        skillObjList = sourceUnit.gzcxUnitData.bdSkillObjList; 
                    }
                    if (skillObjList.Count < bulletNum)
                    {
                        for (int i = skillObjList.Count; i <= bulletNum; i++)
                        {
                            var learnSkillObj = sourceUnit.learnBaseSkillObj(bulletConfig.skillid);
                            skillObjList.Add(learnSkillObj);
                        }
                    }
                    var tmpSkillObj = skillObjList[bulletNum - 1];
                    var damageEmiter = tmpSkillObj.emiter as DamageRangeEmiter;
                    damageEmiter.targeUnitSerialId = targetUnit.unitSerialId;
                    damageEmiter.emitOverCb = () =>
                    {
                        isStay = false;
                        if (bulletEffectSerialId > 0)
                        {
                            DYBattleData.shareData().battle2SceneAction?.Invoke(new Battle2SceneParam()
                            {
                                type = Battle2SceneType.destroyBulletEffect,
                                bulletEffectSerialId = bulletEffectSerialId,
                            });
                            bulletEffectSerialId = 0;
                        }

                        if (targetUnit != null)
                        {
                            targetUnit.monsterData.isAtkFrozen = false;
                        }
                    };
                    damageEmiter.pos = tmpPos;
                    damageEmiter.resetData();
                }
            }
            
            if (targetUnit.monsterData != null)
            {
                targetUnit.monsterData.isAtkFrozen = true;
            }
            
            trackTargetUnit = sourceUnit;
            targetPos = screenOutStartPos;
            isUseTargetPos = true;
            speed = GBattleBulletConfig.getG(bulletId).speed1;
            
            isStay = true;
            isGo = false;
        }
        else
        {
            canDestroy = true;
            checkSkillCastOver();
        }
    }
    
    /// <summary>
    /// 检查技能是否施法完成
    /// </summary>
    public void checkSkillCastOver()
    {
        if (skillObj != null && BattleSkillCastOverType.isHxBulletArrive(skillObj.skillConfig.castOverType))
        {
            skillObj.castOver();
        }
    }
    
    public override void destory()
    {
        overCb?.Invoke();
        base.destory();
    }
}