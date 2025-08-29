using System.Collections.Generic;

public partial class UnitManager : IManager
{
    /// <summary>
    /// 创建NPC
    /// </summary>
    /// <param name="sceneVariants"></param>
    /// <param name="createChaBattleData"></param>
    /// <param name="eventList"></param>
    /// <param name="startTimePiece"></param>
    /// <returns></returns>
    public ChaState createNpcUnit(SceneVariants sceneVariants, CreateChaBattleData createChaBattleData,
        List<BattlePlayerEventData> eventList = null, float startTimePiece = 0)
    {
        npcPlayer = createUnit(sceneVariants, createChaBattleData, eventList, startTimePiece);
        return npcPlayer;
    }

    /// <summary>
    /// 创建英雄ChaState
    /// </summary>
    /// <param name="sceneVariants"></param>
    /// <param name="createChaBattleData"></param>
    /// <param name="eventList"></param>
    /// <returns></returns>
    public virtual ChaState createUnit(SceneVariants sceneVariants, CreateChaBattleData createChaBattleData, List<BattlePlayerEventData> eventList = null, float startTimePiece = 0)
    {
        // 属性包
        AttributePackage package = new AttributePackage();
        foreach (var attributeKvData in createChaBattleData.attributePakcage)
        {
            package.addAttribute(attributeKvData.tag, attributeKvData.value);
        }
        
        // 角色资源
        ChaResource chaRes = new ChaResource((int)package[GAttributeType.Hp], (int)package[GAttributeType.Mp]);
        
        // 角色属性
        ChaProperty chaProp = new ChaProperty(package, chaRes, 1, 1, createChaBattleData.npcType, createChaBattleData.unitCfgID);
        chaProp.magicHeroId = createChaBattleData.magicHeroId;
        
        ChaState mcs = createUnit(sceneVariants, createChaBattleData.npcType, chaProp);
        
        return mcs;
    }
    
    ///<summary>
    ///创建一个角色到场上
    ///<param name="sceneVariants">角色的动画信息</param>
    ///<param name="side">所属阵营</param>
    ///<param name="baseProp">初期的基础属性</param>
    ///</summary>
    public ChaState createUnit(SceneVariants sceneVariants, int side, ChaProperty baseProp)
    {
        ChaState cs = new ChaState((() => sceneVariants));
        cs.InitBaseProp(baseProp);
        cs.dynamicData.side = side;
        return cs;
    }
}
