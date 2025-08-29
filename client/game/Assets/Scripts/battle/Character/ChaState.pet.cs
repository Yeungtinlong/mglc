using DesingerTables;
using ShineEngine;


/// <summary>
/// 技能释放
/// </summary>
public partial class ChaState
{
    public int petId;
    public int petQuality;
    public int petElement;
    public int petExp;
    
    //助战宠物
    public int petId1;
    public int petQuality1;
    public int petExp1;
    
    private ChaState petCS = null;
    
   
    public SList<DynamicSkillCastData> petSkillList = new SList<DynamicSkillCastData>();

    public bool hasPet()
    {
        if (petId == 0)
        {
            return false;
        }

        return true;
    }

    public int getPetSkillTarget(int skillid)
    {
        foreach (var obj in GPetSkillLevelConfig.getGDic())
        {
            if (obj.para == skillid)
            {
                return obj.target;
            }
        }

        return 0;
    }

    
    public void setPetAnimation()
    {
        if (npcType == NPCType.hero)
        {
            if (petId != 0)
            {
                var list = GPetLevelConfigEx.getFairPetActiveSkill(petId,petQuality,petExp);
                foreach (var skillId in  list)
                {
                    if (skillId > 0)
                    {
                        learnPetSkill(skillId,getPetSkillTarget(skillId));
                    }
                }

                int lv = GPetLevelConfigEx.getPetLevel(petExp);
                
                var petLevelConfig = GPetLevelConfig.getG(lv);
                if (petLevelConfig == null)
                {
                    Ctrl.errorLog("找不到 GPetLevelConfig 配置 key:" + lv);
                }
                
                var petConfig = GPetConfig.getG(petId);
                this.petElement = petConfig.element;
            }
        }
    }
    
    public void setMonsterPetAnimation()
    {
        if (npcType == NPCType.monster)
        {
            if (petId != 0)
            {
                foreach (var skillId in  GPetLevelConfigEx.getFairPetActiveSkill(petId,petQuality,petExp))
                {
                    if (skillId > 0)
                    {
                        learnPetSkill(skillId,getPetSkillTarget(skillId));
                    }
                }

                int lv = GPetLevelConfigEx.getPetLevel(petExp);

                var petLevelConfig = GPetLevelConfig.getG(lv);
                if (petLevelConfig == null)
                {
                    Ctrl.errorLog("找不到 GPetLevelConfig 配置 key:" + lv);
                }
                
                var petConfig = GPetConfig.getG(petId);
                this.petElement = petConfig.element;
            }
        }
    }

    //添加宠物被动技能
    public void addPetBuff() 
    {
        if(petId == 0) return;
        
        //加宠物精准buff
        addBuff(GConstant.petAccurateBuff,this);
        
        var petQualityConfig = GPetQualityConfig.getG(petQuality);
        if (petQualityConfig == null)
        {
            Ctrl.errorLog("找不到 GPetQualityConfig 配置 key:" + petQuality);
        }
        
        for (int i = 0; i < petQualityConfig.skillNum; ++i)
        {
            var petConfig = GPetConfig.getG(petId);
            if (petConfig == null)
            {
                Ctrl.errorLog("找不到 GPetConfig 配置 key:" + petId);
            }
            
            int skill_layer1_id = petConfig.skillIdArr[i];

            int skill_layer2_id = GPetLevelConfigEx.getPetCurSkillId(skill_layer1_id, GPetLevelConfigEx.getPetLevel(petExp));
                
            //判断是否为主动技能 
            var battleSkillConfig = GBattleSkillConfig.getG(skill_layer2_id);
            if (battleSkillConfig != null && battleSkillConfig.isPassive == 1)
            {
                foreach (var i1 in battleSkillConfig.buffId)
                {
                    addBuff(i1,this);
                }
            }
        }

        //助战宠物被动技能先屏蔽掉
        //addPet1Buff();
    }
    
  

    public ChaState getPetCS(int npcType)
    {
        if (petId == 0) return null;

        if (petCS != null)
        {
            return petCS;
        }

        var petQualityConfig = GPetQualityConfig.getG(petQuality);
        if (petQualityConfig == null)
        {
            Ctrl.errorLog("找不到 GPetQualityConfig 配置 key:" + petQuality);
        }
        
     
        
        float rateFlg = petQualityConfig.inheritRate;
            
        AttributePackage pkg = new AttributePackage(){};

        dynamicData._prop.pkg.forEach((k,v) =>
        {
            if (!(k == GAttributeType.HpUp || k == GAttributeType.AllAtkUp
                                           || k == GAttributeType.FireUp
                                           || k == GAttributeType.IceUp
                                           || k == GAttributeType.PhysicsUp
                                           || k == GAttributeType.PoisonUp))
            {
                pkg.addAttribute(k, v*rateFlg);
            }
        });
        

        // 角色资源
        ChaResource chaRes = new ChaResource((int)pkg[GAttributeType.Hp], (int)pkg[GAttributeType.Mp]);
        // 角色属性
        ChaProperty chaProp = new ChaProperty(pkg, chaRes, 1, 1, NPCType.pet, 1);
        
        petCS  = sceneVariants().heroManager.createUnit( sceneVariants(),npcType,  chaProp);
        petCS.petParentId = this.property.id;
        petCS.battlePlayerEventDatas = this.battlePlayerEventDatas;
        
        var petConfig = GPetConfig.getG(petId);
        petCS.petElement = petConfig.element;
        
        return petCS;
    }
    

    
    /// <summary>
    /// 学习技能
    /// </summary>
    /// <param name="skillId">技能Id</param>
    public void learnPetSkill(int skillId,int target)
    {
        GBattleSkillConfig skillConfig = GBattleSkillConfig.getG(skillId);
        if (skillConfig == null)
        {
            Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillId);
        }
        if (skillConfig == null) return;

        // 技能buff
        if (skillConfig.buffId.Length != 0)
        {
            for (int i = 0; i < skillConfig.buffId.Length; ++i)
            {
                if (skillConfig.buffId[i] > 0)
                {
                    GBuffModelConfig buffConfig = GBuffModelConfig.getG(skillConfig.buffId[i]);
                    if (buffConfig == null)
                    {
                        Ctrl.errorLog("找不到 GBuffModelConfig 配置 key:" + skillConfig.buffId[i]);
                    }
                    AddBuffInfo buff = new AddBuffInfo(new BuffModel(buffConfig), null, this, 1);
                    buff.durationSetTo = true;
                    addBuff(buff);
                }
            }
        }

        SkillModel mode = new SkillModel();
        mode.skillConfig = skillConfig;
        mode.targetConfig = GBattleTargetConfig.getG(skillConfig.targetType);
        mode.timeLineConfig = GBattleTimeLineConfig.getG(skillConfig.timeLineId);
        
        mode.target = target;
        
        //宠物技能没有消耗
        mode.cost = new SkillCastResouce(0, 0);

        // 技能释放条件
        GBattleConditionConfig conditionConfig = null;
        if (skillConfig.conditionIdArr.Length > 0 && skillConfig.conditionIdArr[0] > 0)
        {
            conditionConfig = GBattleConditionConfig.getG(skillConfig.conditionIdArr[0]);
            if (conditionConfig == null)
            {
                Ctrl.errorLog("找不到 GBattleConditionConfig 配置 key:" + skillConfig.conditionIdArr[0]);
            }
        }

        if (conditionConfig != null)
        {
            if (conditionConfig.type == 1 || conditionConfig.type == 5)
            {
                mode.condition = new SkillConstion(conditionConfig.type, conditionConfig.param[0], 0, 0, 0);
            }
            else
            {
                mode.condition = new SkillConstion(conditionConfig.type, 0, (int) conditionConfig.param[0],
                    conditionConfig.param[1], conditionConfig.param[2]);
            }
        }
        else
        {
            mode.condition = SkillConstion.Zero();
        }

        mode.coolTime = skillConfig.coolTime;

        //初始化技能本身基本属性
        if (mode.baseProp == null) mode.baseProp = new AttributePackage();
        mode.baseProp.addAttribute(GAttributeType.Cd, skillConfig.coolTime);
        mode.baseProp.addAttribute(GAttributeType.Cost, mode.cost.mp);
        mode.baseProp.addAttribute(GAttributeType.Level, skillConfig.level);

        // 技能时间线
        if (skillConfig.timeLineId > 0)
        {
            var timelineCfg = GBattleTimeLineConfig.getG(skillConfig.timeLineId);
            if (timelineCfg == null)
            {
                Ctrl.errorLog("找不到 GBattleTimeLineConfig 配置 key:" + skillConfig.timeLineId);
            }
            for (var i = 0; i < timelineCfg.pointArr.Length; i++)
            {
                var pointCfg = GBattleTimeLinePointConfig.getG(timelineCfg.pointArr[i]);
                if (pointCfg == null)
                {
                    Ctrl.errorLog("找不到 GBattleTimeLinePointConfig 配置 key:" + timelineCfg.pointArr[i]);
                }
            }

            mode.effect = TimelineTables.data[skillConfig.timeLineId];
        }

        SkillObj skObj = new SkillObj(mode, skillConfig.level);
        skObj.UpdateSkillPkg();
        petskills.Add(skObj);
    }
    
    /// <summary>
    /// 技能是否在队列中
    /// </summary>
    /// <param name="skillId"></param>
    /// <returns></returns>
    public bool isInPetQueue(int skillId)
    {
        bool result = false;
        

        return result;
    }
    
    public void addSkillCastDataPet(int skillId)
    {
      

    }
    
}