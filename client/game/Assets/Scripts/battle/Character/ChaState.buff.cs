using ShineEngine;

public partial class ChaState
{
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