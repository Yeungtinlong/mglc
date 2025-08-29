using System.Collections.Generic;
using ShineEngine;

public class GPetLevelConfigEx : IConfigEx
{
    public void onInit()
    {
        
    }
    
    public static List<int> getFairPetActiveSkill(int petId,int petQuality,int petExp)
    {
        List<int> returnArr = new List<int>();
            
        for (int i = 0; i < GPetQualityConfig.getG(petQuality).skillNum; ++i)
        {
            int skill_layer1_id = GPetConfig.getG(petId).skillIdArr[i];
                
            if (skill_layer1_id < 1)
            {
                continue;
            }

            int skill_layer2_id = getPetCurSkillId(skill_layer1_id, getPetLevel(petExp));

            if (skill_layer2_id < 1)
            {
                continue;
            }
            //判断是否为主动技能 
            if (GBattleSkillConfig.getG(skill_layer2_id).isPassive == 0)
            {
                returnArr.Add(skill_layer2_id);
            }
        }

        return returnArr;
    }

    public static List<int> getFairPetActiveSkill( SprotoType.PetData pet)
    {
        if (pet == null)
        {
            return null;
        }
        return getFairPetActiveSkill((int)pet.id,(int)pet.quality,(int)pet.exp);
    }
    
    //返回petskill表,当前技能id
    public static int getPetCurSkillId(int skillid,int petlv)
    {
        int realSkill = 0;
        foreach (var skillcfg in GPetSkillLevelConfig.getGDic())
        {
            if (skillcfg.skillId == skillid && petlv >= skillcfg.unlockLevel)
            {
                if(skillcfg.para > realSkill)
                    realSkill = skillcfg.para;
            }
        }

        return realSkill;
    }
    
    public static int getPetLevel(int exp)
    {
        IntList petLevelList = GPetLevelConfig.getGDic().getSortedKeyList();
        
        int lv = 1;
        int oldExp = 0;
        foreach (var i in petLevelList)
        {
            oldExp = oldExp + GPetLevelConfig.getG(i).exp;

            if (exp > oldExp)
            {
                 
                ++lv;
            }
        }

        if (lv > petLevelList.Count)
        {
            lv = petLevelList.Count;
        }

        return lv;

    }
    
}