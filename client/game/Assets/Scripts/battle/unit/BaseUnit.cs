using ShineEngine;
using UnityEngine;

public partial class BaseUnit
{
    // 单位唯一标识
    public int unitSerialId;
    
    // 单位资源(比如血量)
    public UnitProperty unitProperty;

    // 单位动态数据
    public DynamicUnitData dynamicData = new DynamicUnitData();

    // 单位对象
    public GameObject unitObj;

    // 位置参数
    public PathPosParam posParam;

    // 位置
    public Vector2 posVec;

    // 目标位置参数
    public PathPosParam targetParam;

    // 发射器
    public BaseEmiter emiter;
    
    // 是否死亡
    public bool isDie
    {
        get => dynamicData.dead;
        set => dynamicData.dead = value;
    }

    // 血量
    public int hp => unitProperty.resourece.hp;
    public int maxHp => unitProperty.resourece.maxHp;

    // 属性包
    public AttributePackage pkg => unitProperty.pkg;
    
    /// <summary>
    /// 构造函数
    /// </summary>
    public BaseUnit()
    {
        unitSerialId = BattleManager.instance.getAndIncrSerialId();
    }
    
    /// <summary>
    /// update更新
    /// </summary> 
    public void onUpdate(float delay)
    {
        if (!dynamicData.isBattleing || dynamicData.dead)
        {
            return;
        }
        
        // 更新角色位置
        updatePos(delay);
        
        // buff
        buffUpdate(delay);
        
        // 发射器
        emiter?.update(delay);
        
        // 异常状态
        dynamicData.controlState.updateStateTime(delay);
    }

    /// <summary>
    /// 更新角色位置
    /// </summary>
    public void updatePos(float delay)
    {
        if (delay > 0.005)
        {
            Ctrl.log("怪物移动", delay);    
        }
        
        if (targetParam == null)
        {
            return;
        }
        
        var tmpVec = targetParam.pos - posVec;
        var tmpDir = tmpVec.normalized;

        // 是否到达目标位置
        var isArrive = false;
        
        // 移动距离
        var moveDistance = unitProperty.moveSpeed * delay;
        if (tmpVec.magnitude <= moveDistance)
        {
            moveDistance = tmpVec.magnitude;
            isArrive = true;
        }

        posVec += tmpDir * moveDistance;
        
        BattleManager.instance.battleDataManager.posMap[unitSerialId] = posVec; 

        // 到达目标位置, 寻找下一个目标位置
        if (isArrive)
        {
            posParam = targetParam;
            posVec = targetParam.pos;
            targetParam = BattleManager.instance.getNextPosParam(posParam);
        }
    }

    /// <summary>
    /// 销毁战斗单位
    /// </summary>
    public void onDestory()
    {
        if (unitObj != null)
        {
            Object.Destroy(unitObj);
        }
        
        buffObjList.Clear();
        needRemoveBuffObjList.Clear();
    }
}