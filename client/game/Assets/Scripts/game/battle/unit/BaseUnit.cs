using ShineEngine;
using UnityEngine;

public partial class BaseUnit : IPoolObject
{
    // 单位唯一标识
    public int unitSerialId;
    
    // 单位资源(比如血量)
    public UnitProperty unitProperty;

    // 单位动态数据
    public DynamicUnitData dynamicData = new DynamicUnitData();

    // 位置参数
    public PathPosParam posParam;

    // 位置
    public Vector2 posVec;

    // 目标位置参数
    public PathPosParam targetParam;

    // 发射器
    public BaseEmiter[] emiterArr;
    
    // 单位大小 
    public ObjShapeData shapeData;

    // 是否已进入列车
    public bool isEntry;

    // 是否可销毁
    public bool canDestroy;
    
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

    // npc类型
    public int npcType => unitProperty.npcType;
    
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
        if (dynamicData.dead)
        {
            
            return;
        }
        
        // 更新角色位置
        updatePos(delay);
        
        // buff
        buffUpdate(delay);
        
        // 技能update
        skillUpdate(delay);
        
        // 发射器
        if (emiterArr != null)
        {
            foreach (var emiter in emiterArr)
            {
                emiter?.update(delay);
            }    
        }
        
        // 异常状态
        dynamicData.controlState.updateStateTime(delay);
    }

    /// <summary>
    /// 更新角色位置
    /// </summary>
    public void updatePos(float delay)
    {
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

        if (!DYBattleData.shareData().posMap.TryGetValue(unitSerialId, out var posData))
        {
            posData = new UnitPosData()
            {
                pos = posVec,
                dir = posParam.dir,
            };
            DYBattleData.shareData().posMap[unitSerialId] = posData;
        }
        else
        {
            posData.pos = posVec;
            posData.dir = posParam.dir;
        }

        // 到达目标位置, 寻找下一个目标位置
        if (isArrive)
        {
            posParam = targetParam;
            posVec = targetParam.pos;
            isEntry = posParam.isEntry;
            targetParam = BattleManager.instance.getNextPosParam(posParam);
        }
    }

    /// <summary>
    /// 销毁战斗单位
    /// </summary>
    public void onDestory()
    {
        buffObjList.Clear();
        needRemoveBuffObjList.Clear();
        
        skillObjList.Clear();
    }

    public void clear()
    {
    }

    /// <summary>
    /// 重置数据
    /// </summary>
    public void resetData()
    {
        unitSerialId = 0;
        unitProperty = null;
        dynamicData = null;
        posParam = null;
        posVec = Vector2.zero;
        targetParam = null;
        emiterArr = null;
        shapeData = null;
        isEntry = false;
        
        // buff
        buffObjList.Clear();
        needRemoveBuffObjList.Clear();
        
        // 技能
        skillObjList.Clear();
    }
}