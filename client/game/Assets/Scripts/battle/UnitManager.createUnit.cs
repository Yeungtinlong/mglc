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
        var unitCfg = GUnitConfig.getG(createChaBattleData.unitCfgID);
        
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
        mcs.unitType = unitCfg.type;
        mcs.unitRange = unitCfg.range;
        mcs.petId = createChaBattleData.petId;
        mcs.petQuality = createChaBattleData.petQuality;
        mcs.petExp = createChaBattleData.petExp;
        
        mcs.petId1 = createChaBattleData.petId1;
        mcs.petQuality1 = createChaBattleData.petQuality1;
        mcs.petExp1 = createChaBattleData.petExp1;
        
        mcs.battlePlayerEventDatas = eventList;
        mcs.createChaBattleData = createChaBattleData;
        mcs.posStationIndex = createChaBattleData.posStationIndex;
        mcs.unitId = createChaBattleData.unitCfgID;
        mcs.pos = createChaBattleData.pos;
        
        mcs.SetNPCType(createChaBattleData.npcType, createChaBattleData.unitCfgID, createChaBattleData.configType,createChaBattleData.magicHeroId);
        chaProp.magicHeroId = createChaBattleData.magicHeroId;

        mcs.haloId = createChaBattleData.haloId;
        mcs.wingId = createChaBattleData.wingId;
        mcs.haloLevelConfigId = createChaBattleData.haloLevelConfigId;
        
        mcs.timePiece = startTimePiece;
        mcs.onInitHandleTypeEvent();

        // 学习技能（主动技能）
        int skillIndex = 0;
        int skillLen = createChaBattleData.skillList.Count;
        for (; skillIndex < skillLen; skillIndex++)
        {
            var skillId = createChaBattleData.skillList[skillIndex];
            mcs.learnSkill(skillId, skillIndex);
        }

        mcs.manualSkillObj = null;

        // 技能buff
        foreach (var buffId in createChaBattleData.skillBuffList)
        {
            mcs.addSkillBuff(buffId);
        }

        // buff
        foreach (var buffId in createChaBattleData.buffList)
        {
            mcs.addBuff(buffId, mcs);
        }

        // mcs.addBuff(GConstant.shieldReduceBuffId, mcs);

        mcs.simpleAI = new SimpleAI(mcs);

        mcs.setSkillObjCoolDownTime();
        
        //设置宠物信息
        if (createChaBattleData.configType == EnumConfigType.hero && createChaBattleData.npcType == NPCType.monster)
        {
            mcs.setMonsterPetAnimation();
            mcs.addPetBuff();
        }
        else
        {
            mcs.setPetAnimation();
            mcs.addPetBuff();
        }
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
