using System;

/// <summary>
/// 场景2战斗逻辑的交互
/// </summary>
public partial class BattleManager
{
    // 场景2战斗
    public Action<Scene2BattleParam> scene2BattleAction => handleUI2Battle;
    
    /// <summary>
    /// 处理场景2战斗
    /// </summary>
    /// <param name="param"></param>
    public void handleUI2Battle(Scene2BattleParam param)
    {
        if (param.type == Scene2BattleType.createTurret) // 建造炮台
        {
            createTurret(param);
        }
        else if (param.type == Scene2BattleType.pathPos) // 设置路径点
        {
            pathPos(param);
        }
    }

    /// <summary>
    /// 建造炮台
    /// </summary>
    /// <param name="param"></param>
    public void createTurret(Scene2BattleParam param)
    {
        var baseUnit = BattleUnitUtils.createTurretBattleUnit(new CreateTurretParam()
        {
            id = param.turretId,
            turretType = param.turretType,
            firePosArr = param.firePosArr,
        });
        param.unit = baseUnit;
    }
    
    /// <summary>
    /// 设置路径点
    /// </summary>
    /// <param name="param"></param>
    public void pathPos(Scene2BattleParam param)
    {
        instance.battleDataManager.pathList = param.pathList;
    }
}