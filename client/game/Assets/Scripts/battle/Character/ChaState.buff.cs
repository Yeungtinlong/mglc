using ShineEngine;

public partial class ChaState
{
    
    /// <summary>
    /// 宠物加生命
    /// </summary>
    /// <param name="buffObj"></param>
    /// <param name="target"></param>
    public void petAddHp(BuffObj buffObj, ChaState target = null)
    {
   
        if (target == null)
        {
            target = this;
        }
        
        string[] paramArr = buffObj.model.backPointParams;
        int damageOrigin = buffObj.model.damageOrigin;
        if (paramArr.Length <= 1 || target.dynamicData.controlState.wound != 0) return;

        if (damageOrigin == -1)
        {
            damageOrigin = DamageOrgin.skillGeneralDamage;
        }

        ChaProperty tmpProperty = target.getPetCS(target.npcType).property;

        int equipId = 0;
        int stoneId = 0;
        int[] buffOriginArr = buffObj.model.buffModelConfig.buffOrigin;
        if (buffOriginArr != null && buffOriginArr.Length == 2)
        {
            if (buffOriginArr[0] == 1)
            {
                equipId = buffOriginArr[1];
            }
            else if (buffOriginArr[0] == 2)
            {
                stoneId = buffOriginArr[1];
            }
        }
        
        Damage dg = new Damage();
        dg.isRecover = true;
        dg.equipId = equipId;
        dg.stoneId = stoneId;
        dg.buffDamageID = buffObj.model.id;
        
        for (int i = 0; i < paramArr.Length; i += 2)
        {
            dg.AddHPVal(paramArr[i], float.Parse(paramArr[i + 1]), tmpProperty);
        }

        // 回血伤害
        sceneVariants().createDamage(this, target, dg, damageOrigin,
            new DamageInfoTag[] {DamageInfoTag.directHeal,});
        
        
        //触发获得治疗回调点
        for (var index = 0; index < buffs.Count; index++)
        {
            if (buffs[index].model.onTreatment != null)
            {
                buffs[index].model.onTreatment(buffs[index]);
            }
        }
    }
    
    /// <summary>
    /// 加生命
    /// </summary>
    /// <param name="buffObj"></param>
    /// <param name="target"></param>
    public void addHp(BuffObj buffObj, ChaState target = null)
    {
        if (target == null)
        {
            target = this;
        }
        
        string[] paramArr = buffObj.model.backPointParams;
        int damageOrigin = buffObj.model.damageOrigin;
        if (paramArr.Length <= 1 || target.dynamicData.controlState.wound != 0) return;

        if (damageOrigin == -1)
        {
            damageOrigin = DamageOrgin.skillGeneralDamage;
        }

       

        ChaProperty tmpProperty = property;
        if (this != target)
        {
            tmpProperty = target.property;
        }

        int equipId = 0;
        int stoneId = 0;
        int[] buffOriginArr = buffObj.model.buffModelConfig.buffOrigin;
        if (buffOriginArr != null && buffOriginArr.Length == 2)
        {
            if (buffOriginArr[0] == 1)
            {
                equipId = buffOriginArr[1];
            }
            else if (buffOriginArr[0] == 2)
            {
                stoneId = buffOriginArr[1];
            }
        }
        
        Damage dg = new Damage();
        dg.isRecover = true;
        dg.equipId = equipId;
        dg.stoneId = stoneId;
        dg.buffDamageID = buffObj.model.id;
        
        for (int i = 0; i < paramArr.Length; i += 2)
        {
            dg.AddHPVal(paramArr[i], float.Parse(paramArr[i + 1]), tmpProperty);
        }

        // 回血伤害
        sceneVariants().createDamage(this, target, dg, damageOrigin,
            new DamageInfoTag[] {DamageInfoTag.directHeal,});
        
        
        //触发获得治疗回调点
        for (var index = 0; index < buffs.Count; index++)
        {
            if (buffs[index].model.onTreatment != null)
            {
                buffs[index].model.onTreatment(buffs[index]);
            }
        }
    }

    /// <summary>
    /// 加法力
    /// </summary>
    /// <param name="paramArr"></param>
    /// <param name="target"></param>
    /// <param name="damageOrigin"></param>
    public void addMp(string[] paramArr, ChaState target = null, int damageOrigin = -1,int buffId = 0)
    {
        if (paramArr.Length <= 1) return;

        
        if (damageOrigin == -1)
        {
            damageOrigin = DamageOrgin.skillGeneralDamage;
        }

        if (target == null)
        {
            target = this;
        }

        ChaProperty tmpProperty = property;
        if (this != target)
        {
            tmpProperty = target.property;
        }

        Damage dg = new Damage();
        dg.isRecover = true;
        for (int i = 0; i < paramArr.Length; i += 2)
        {
            dg.AddMPVal(paramArr[i], float.Parse(paramArr[i + 1]), tmpProperty);
        }

        dg.buffDamageID = buffId;
        
        // 回法力伤害
        sceneVariants().createDamage(this, target, dg, damageOrigin,
            new DamageInfoTag[] {DamageInfoTag.directMP,});
    }

    /// <summary>
    /// 加护盾
    /// </summary>
    /// <param name="paramArr"></param>
    /// <param name="target"></param>
    /// <param name="damageOrigin"></param>
    public void addShield(string[] paramArr, ChaState target = null, int damageOrigin = -1,int buffId = 0)
    {
        if (paramArr.Length <= 1) return;

        if (damageOrigin == -1)
        {
            damageOrigin = DamageOrgin.skillGeneralDamage;
        }

        if (target == null)
        {
            target = this;
        }

        ChaProperty tmpProperty = property;
        if (this != target)
        {
            tmpProperty = target.property;
        }

        Damage dg = new Damage();
        dg.isRecover = true;
        for (int i = 0; i < paramArr.Length; i += 2)
        {
            dg.AddShieldVal(paramArr[i], float.Parse(paramArr[i + 1]), tmpProperty);
        }

        dg.buffDamageID = buffId;
        // 加护盾伤害
        sceneVariants().createDamage(this, target, dg, damageOrigin,
            new DamageInfoTag[] {DamageInfoTag.directShield,});
    }

    /// <summary>
    /// 加盾
    /// </summary>
    /// <param name="paramArr"></param>
    public void addShield(string[] paramArr,int buffId)
    {
        if (paramArr.Length <= 1) return;

        Damage dg = new Damage();
        dg.isRecover = true;
        for (int i = 0; i < paramArr.Length; i += 2)
        {
            dg.AddShieldVal(paramArr[i], float.Parse(paramArr[i + 1]), property);
        }

        dg.buffDamageID = buffId;
        changeShield(dg.shield);
    }

    public void changeShield(double shield)
    {
        //抑制状态加不了护盾
        if (shield > 0 && dynamicData.controlState.inhibition != 0)
        {
            return;
        }
        
        if (shield > 0)
        {
            for (int i = 0; i < buffs.Count; i++)
            {
                if (buffs[i].model.addShield != null)
                {
                    buffs[i].model.addShield(buffs[i]);
                }
            }
        }
        property.changeShield(shield);

        if (shield != 0)
        {
            //onChangeShieldHandle?.Invoke(dynamicData._prop.resourece.shield, shield, dynamicData._prop.resourece.maxShield);

            onChangeShieldHandleTypeEvent(shield);
        }
    }


    /// <summary>
    /// buff是否控制类状态buff
    /// </summary>
    /// <returns></returns>
    public int BuffControlType(AddBuffInfo buff)
    {
        if (buff.buffModel.buffModelConfig.scriptsName == "addState") // 加状态
        {
            return 1;
        }
        else if (buff.buffModel.buffModelConfig.scriptsName == "undead") // 无敌状态
        {
            return 2;
        };

        return 0;


    }
}