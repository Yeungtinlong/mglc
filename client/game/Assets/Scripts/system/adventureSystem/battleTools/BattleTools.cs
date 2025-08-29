using System;
using System.Collections.Generic;
using ShineEngine;
using ShineEngine.LitJson;
using SprotoType;

public partial class BattleTools
{
    /// <summary>
    /// 单场战斗最长时间 5分钟
    /// </summary>
    public const int battleSingleTime = 300; //(秒)

    /// <summary>
    /// 从英雄数据中，构建一个战斗单位需要的数据包
    /// </summary>
    /// <param name="heroBattleData"></param>
    /// <param name="npcType"></param>
    /// <param name="extraAttributeKvDatas"></param>
    /// <returns></returns>
    public static CreateChaBattleData createHero(HeroProtoData heroBattleData,int npcType,
        List<AttributeKVData> extraAttributeKvDatas = null)
    {
        CreateChaBattleData createChaBattleData = new CreateChaBattleData();
        createChaBattleData.posStationIndex = heroBattleData.posStation;
        createChaBattleData.unitCfgID = heroBattleData.heroData.configId;
        createChaBattleData.magicHeroId = 0;
        createChaBattleData.unitLevel = heroBattleData.heroData.level;
        createChaBattleData.npcType = npcType;
        createChaBattleData.configType = EnumConfigType.hero;

        createChaBattleData.attributePakcage = new List<AttributeKVData>();
        initAttributeKvData(heroBattleData.heroData,ref createChaBattleData.attributePakcage,extraAttributeKvDatas);
        List<int> skillList = HeroSystemUtils.getUnitSkillList(heroBattleData.heroData.configId, heroBattleData.heroData.starLevel,true);
        createChaBattleData.skillList = getSkillList(skillList,0);
        createChaBattleData.buffList = getBuffList(skillList);
        createChaBattleData.talentList = new List<int>();
        createChaBattleData.skillBuffList = new List<int>();

        createChaBattleData.haloId = 0;
        createChaBattleData.haloLevelConfigId = 0;
        createChaBattleData.wingId = 0;
        return createChaBattleData;
    }
    
    /// <summary>
    /// 获取单位合并后属性包
    /// </summary>
    /// <param name="heroBattleData"></param>
    /// <param name="extraPkg"></param>
    /// <param name="attributeKvDatas"></param>
    /// <returns></returns>
    public static void initAttributeKvData(HeroData heroData,ref List<AttributeKVData> attributeKvDatas,
        List<AttributeKVData> extraAttributeKvDatas = null)
    {
        initUnitAttributeKvData(heroData.configId, heroData.level, ref attributeKvDatas, extraAttributeKvDatas);
        
        // 装备属性添加
        foreach (var keyValuePair in heroData.equipDict)
        {
            var equipData = GPlayer.data.equip.equipDict[keyValuePair.Value];
            // 主属性
            var mainAttrList = EquipSystemUtils.getEquipMainAttrList(equipData);
            for (int i = 0; i < mainAttrList.Count; i++)
            {
                attributeKvDatas.Add(new AttributeKVData(mainAttrList[i].Item1, mainAttrList[i].Item2));
            }
            
            // 副属性
            var minorAttrList = EquipSystemUtils.getEquipMinorAttrList(equipData);
            for (var i = 0; i < minorAttrList.Count; i++)
            {
                attributeKvDatas.Add(new AttributeKVData( minorAttrList[i].Item1, minorAttrList[i].Item2));
            }
        }
        
        //祈愿属性
        foreach (var keyValuePair in heroData.attrDict)
        {
            attributeKvDatas.Add(new AttributeKVData(keyValuePair.Key, keyValuePair.Value));
        }
        
        // 共鸣属性
        var equipUnionAttrList = HeroSystemUtils.getHeroEquipUnionAttrList(heroData);
        if (equipUnionAttrList != null)
        {
            foreach (var valueTuple in equipUnionAttrList)
            {
                attributeKvDatas.Add(new AttributeKVData(valueTuple.Item1, valueTuple.Item2));
            }
        }
        
        // 升星属性
        var starAttrList = HeroSystemUtils.getHeroStarAttrList(heroData);
        if (starAttrList != null)
        {
            foreach (var valueTuple in starAttrList)
            {
                attributeKvDatas.Add(new AttributeKVData(valueTuple.Item1, valueTuple.Item2));
            }
        }
    }
    
    /// <summary>
    /// 获取单位合并后属性包
    /// </summary>
    /// <param name="unitId">单位Id</param>
    /// <param name="unitLevel">单位等级</param>
    /// <param name="attributeKvDatas"></param>
    /// <param name="extraAttributeKvDatas"></param>
    /// <returns></returns>
    public static void initUnitAttributeKvData(int unitId, int unitLevel, ref List<AttributeKVData> attributeKvDatas,
        List<AttributeKVData> extraAttributeKvDatas = null)
    {
        var unitLevelId = GUnitLevelConfigEx.unitLevelDic[unitId][unitLevel - 1];
        var unitLevelConfig = GUnitLevelConfig.getG(unitLevelId);
        
        // 英雄属性包 - 英雄等级属性
        addAttributeKvDatas(ref attributeKvDatas,GConstant.attributeArr,unitLevelConfig.attributeArr);
        
        if (extraAttributeKvDatas != null)
        {
            attributeKvDatas.AddRange(extraAttributeKvDatas);
        }
    }
    

    /// <summary>
    /// 获取英雄属性包
    /// </summary>
    /// <param name="heroData"></param>
    /// <returns></returns>
    public static AttributePackage getHeroAttributePackage(HeroData heroData)
    {
        List<AttributeKVData> attributeKvDatas = new List<AttributeKVData>(); 
        initAttributeKvData(heroData, ref attributeKvDatas);
        AttributePackage attributePackage = getAttributeKvDatasToAttributePackage(attributeKvDatas);
        return attributePackage;
    }

    public static long getMainHeroPower()
    {
        var mainHeroData = HeroSystemUtils.getMainHeroData();
        return getHeroPower(mainHeroData);
    }

    public static long getGroupPower()
    {
        var power = getMainHeroPower();

        var allHeroData = HeroSystemUtils.getAllHeroData();
        allHeroData.Sort((a, b) =>
        {
            return (int)(getHeroPower(b) - getHeroPower(a));
        });
        for (int i = 0; i < 4; i++)
        {
            if (allHeroData.Count > i)
            {
                power += getHeroPower(allHeroData[i]);
            }
        }
        
        return power;
    }
    
    
    /// <summary>
    /// 获取英雄战力
    /// </summary>
    /// <param name="heroData"></param>
    /// <returns></returns>
    public static long getHeroPower(HeroData heroData)
    {
        //生命*0.3*（1+暴击抵抗*1+闪避*2+暴伤抵抗*0.5+减伤*2+治疗效果*1+受治疗效果*1）
        //+攻击*5*（1+速度*1+暴击*1+命中*0.5+暴伤加成*0.5+增伤*1）
        //+防御*5
        double power = 0;
        
        AttributePackage attributePackage = getHeroAttributePackage(heroData);

        var unitCfg = GUnitConfig.getG(heroData.configId);
        power = getPower(attributePackage,unitCfg.range == 1);
        
        return (long)power;
    }
    
    /// <summary>
    /// 获取怪物额外属性包
    /// </summary>
    /// <param name="attributeArr"></param>
    /// <returns></returns>
    public static List<AttributeKVData> getMonsterExtraAttributeKvDatas(float[] attributeArr)
    {
        var attributeKvDatas = new List<AttributeKVData>();
        addAttributeKvDatas(ref attributeKvDatas, GConstant.attributeArr, attributeArr);
        return attributeKvDatas;
    }

    /// <summary>
    /// 添加属性 kv数据
    /// 给定接受属性容器，指定的属性模版，指定的数据源
    /// </summary>
    /// <param name="attributeKvDatas"></param>
    /// <param name="typeTempLateArr"> 类型模版数据 </param>
    /// <param name="attributeArr"> 数据源 </param>
    public static void addAttributeKvDatas(ref List<AttributeKVData> attributeKvDatas, int[] typeTempLateArr,float[] attributeArr)
    {
        if (typeTempLateArr == null || attributeArr == null || typeTempLateArr.Length == 0 ||
            attributeArr.Length == 0 || typeTempLateArr.Length != attributeArr.Length)
        {
            Ctrl.errorLog("[属性合并错误] 给定数据模版，或属性数据格式错误 模版长度：" + typeTempLateArr?.Length + "  数据长度：" + attributeArr?.Length);
            return;
        }

        if (attributeKvDatas == null)
        {
            Ctrl.errorLog("[属性合并错误] 属性容器不可为空：" + typeTempLateArr?.Length + "  数据长度：" + attributeArr?.Length);
            return;
        }
        
        for (var i = 0; i < typeTempLateArr.Length; i++)
        {
            attributeKvDatas.Add(new AttributeKVData(typeTempLateArr[i], attributeArr[i]));
        }
    }

    public static List<int> getSkillList(List<int> heroSkillList, int isPassive)
    {
        var skillList = new List<int>();
        int len = heroSkillList.Count;
        for (int i = 0; i < len; i++)
        {
            var skillCfg = GBattleSkillConfig.getG(heroSkillList[i]);
            if (skillCfg.isPassive == isPassive)
            {
                skillList.Add(heroSkillList[i]);
            }
        }

        return skillList;
    }

    /// <summary>
    /// 被动技能buff
    /// </summary>
    /// <param name="heroSkillList">技能Id列表</param>
    /// <returns></returns>
    public static List<int> getBuffList(List<int> heroSkillList)
    {
        var buffList = new List<int>();

        //被动技能产生的buff
        var skillList = getSkillList(heroSkillList, 1);
        int skillLen = skillList.Count;
        for (int i = 0; i < skillLen; i++)
        {
            var skillCfg = GBattleSkillConfig.getG(skillList[i]);
            int buffLen = skillCfg.buffId.Length;
            for (int j = 0; j < buffLen; j++)
            {
                buffList.Add(skillCfg.buffId[j]);
            }
        }

        return buffList;
    }

    /// <summary>
    /// 超时判定
    /// </summary>
    /// <returns></returns>
    public static bool getBattleTimeOutResult()
    {
        return false;
    }


    /// <summary>
    /// 获取怪物属性包
    /// </summary>
    /// <param name="unitId"></param>
    /// <param name="level"></param>
    /// <returns></returns>
    public static AttributePackage getMonsterAttributePackage(int unitId, int level,float[] attributeArr)
    {
        var extraAttributeKvDatas = BattleTools.getMonsterExtraAttributeKvDatas(attributeArr);
        var attributeKvDatas = new List<AttributeKVData>();
        initUnitAttributeKvData(unitId,level,ref attributeKvDatas,extraAttributeKvDatas);
        return getAttributeKvDatasToAttributePackage(attributeKvDatas);
    }

    public static AttributePackage getAttributeKvDatasToAttributePackage(List<AttributeKVData> attributeKvDatas)
    {
        AttributePackage attributePackage = new AttributePackage();
        foreach (var attributeKvData in attributeKvDatas)
        {
            attributePackage.addAttribute(attributeKvData.tag, attributeKvData.value);
        }
        return attributePackage;
    }

    /// <summary>
    /// 获取战力
    /// </summary>
    /// <param name="attributePackage"></param>
    /// <returns></returns>
    public static long getPower(AttributePackage attributePackage,bool isShort)
    {
        var power = attributePackage[GAttributeType.Hp] * GAttributeConfig.getG(GAttributeType.Hp).attributePower *
                    (1 + 
                     attributePackage[GAttributeType.CritDef] * GAttributeConfig.getG(GAttributeType.CritDef).attributePower + 
                     attributePackage[GAttributeType.Dodge] * GAttributeConfig.getG(GAttributeType.Dodge).attributePower + 
                     attributePackage[GAttributeType.CritDamageDef] * GAttributeConfig.getG(GAttributeType.CritDamageDef).attributePower + 
                     attributePackage[GAttributeType.DamageReduce] * GAttributeConfig.getG(GAttributeType.DamageReduce).attributePower + 
                     attributePackage[GAttributeType.Treat] * GAttributeConfig.getG(GAttributeType.Treat).attributePower + 
                     attributePackage[GAttributeType.BeTreat] * GAttributeConfig.getG(GAttributeType.BeTreat).attributePower +
                     attributePackage[GAttributeType.BreakResist] * GAttributeConfig.getG(GAttributeType.BreakResist).attributePower +
                     attributePackage[GAttributeType.Block] * GAttributeConfig.getG(GAttributeType.Block).attributePower +
                     attributePackage[GAttributeType.ShortDamageReduce] * GAttributeConfig.getG(GAttributeType.ShortDamageReduce).attributePower +
                     attributePackage[GAttributeType.LongDamageReduce] * GAttributeConfig.getG(GAttributeType.LongDamageReduce).attributePower +
                     attributePackage[GAttributeType.ImmuneControl] * GAttributeConfig.getG(GAttributeType.ImmuneControl).attributePower +
                     attributePackage[GAttributeType.ControlResist] * GAttributeConfig.getG(GAttributeType.ControlResist).attributePower +
                     attributePackage[GAttributeType.Reflect] * GAttributeConfig.getG(GAttributeType.Reflect).attributePower
                     
                    ) +
                    attributePackage[GAttributeType.Physics] * GAttributeConfig.getG(GAttributeType.Physics).attributePower * (
                        1 + 
                        attributePackage[GAttributeType.Haste] * GAttributeConfig.getG(GAttributeType.Haste).attributePower + 
                        attributePackage[GAttributeType.Crit] * GAttributeConfig.getG(GAttributeType.Crit).attributePower + 
                        attributePackage[GAttributeType.Accurate] * GAttributeConfig.getG(GAttributeType.Accurate).attributePower + 
                        attributePackage[GAttributeType.CritDamageAdd] * GAttributeConfig.getG(GAttributeType.CritDamageAdd).attributePower + 
                        attributePackage[GAttributeType.DamageAdd] * GAttributeConfig.getG(GAttributeType.DamageAdd).attributePower +
                        attributePackage[GAttributeType.Break] * GAttributeConfig.getG(GAttributeType.Break).attributePower +
                        attributePackage[GAttributeType.BlockThrough] * GAttributeConfig.getG(GAttributeType.BlockThrough).attributePower +
                        (isShort ? attributePackage[GAttributeType.ShortDamageAdd] * GAttributeConfig.getG(GAttributeType.ShortDamageAdd).attributePower:
                            attributePackage[GAttributeType.LongDamageAdd] * GAttributeConfig.getG(GAttributeType.LongDamageAdd).attributePower) +
                        attributePackage[GAttributeType.Wound] * GAttributeConfig.getG(GAttributeType.Wound).attributePower + 
                        attributePackage[GAttributeType.Suck] * GAttributeConfig.getG(GAttributeType.Suck).attributePower
                    ) + 
                    attributePackage[GAttributeType.Def] * GAttributeConfig.getG(GAttributeType.Def).attributePower;
        
        return (long)power;
    }

}