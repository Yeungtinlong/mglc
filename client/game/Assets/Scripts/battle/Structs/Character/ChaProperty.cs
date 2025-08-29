using System;
using System.Collections;
using System.Collections.Generic;


///<summary>
///角色的数值属性部分，比如最大hp、攻击力等等都在这里
///这个建一个结构是因为并非只有角色有这些属性，包括装备、buff、aoe、damageInfo等都会用上
///</summary>
public struct ChaProperty{
    

    ///<summary>
    ///移动速度，他不是米/秒作为单位的，而是一个可以培养的数值。
    ///具体转化为米/秒，是需要一个规则的，所以是策划脚本 int SpeedToMoveSpeed(int speed)来返回
    ///</summary>
    public int moveSpeed;

    ///<summary>
    ///行动速度，和移动速度不同，他是增加角色行动速度，也就是变化timeline和动画播放的scale的，比如wow里面开嗜血就是加行动速度
    ///具体多少也不是一个0.2f（我这个游戏中规则设定的最快为正常速度的20%，你的游戏你自己定）到5.0f（我这个游戏设定了最慢是正常速度20%），和移动速度一样需要脚本接口返回策划公式
    ///</summary>
    public double actionSpeed;

    public int id;

    public int magicHeroId;

    public int npcType;

    // 配置类型
    public int configType;
    
    public AttributePackage pkg;
    public ChaResource resourece;

    public ChaProperty( AttributePackage pg,
        ChaResource res,int moveSpeed,double actionSpeed, int npctype,int id)
    {
        this.pkg = pg;
        this.resourece = res;
        this.moveSpeed = moveSpeed;
        this.actionSpeed = actionSpeed;
        this.npcType = npctype;
        this.id = id;
        this.configType = EnumConfigType.monster;
        this.magicHeroId = 0;
    }

    public static ChaProperty Zero()
    {
        return new ChaProperty(null, new ChaResource(-1,-1), 1, 1, NPCType.none,-1);
    }

    /// <summary>
    /// 修改生命值
    /// </summary>
    /// <param name="val"></param>
    public void changeHp(double val)
    {
        resourece.AddHp(val);
        // if (val != 0)
        // {
        //     EventBattleHpChangeData.create(slot, resourece.hp, val, resourece.maxHp, npcType).dispatch();
        // }
    }

    /// <summary>
    /// 修改法力值
    /// </summary>
    /// <param name="val"></param>
    public void changeMp(double val)
    {
        resourece.AddMp(val);
        // if (val != 0)
        // {
        //     EventBattleMpChangeData.create(slot,resourece.mp, val, resourece.maxMp, npcType).dispatch();    
        // }
    }

    /// <summary>
    /// 护盾值变化
    /// </summary>
    /// <param name="val"></param>
    public void changeShield(double val)
    {
        if(val == 0)return;
            
        resourece.AddShield(val);
        
        
        // EventBattleShieldChangeData.create(slot,resourece.shield, val, resourece.maxShield, npcType).dispatch();    
        
    }
}


public struct SkillCastResouce
{
    public SkillCastResouce(double hp, double mp)
    {
        this.hp = hp;
        this.mp = mp;
    }

    public double hp;
    public double mp;
  

    public void ChangeData(double val)
    {
        if(val > 0)
        {
            hp = (1 + val) * hp;
            mp = (1 + val) * mp;
        }
        else
        {
            hp = (1 - Math.Abs(val)) * hp;
            mp = (1 - Math.Abs(val)) * mp;
        }
    }
}

public struct SkillConstion
{
    public SkillConstion(int type,float rate,int isSf,double hpmin,double hpmax)
    {
        this.type = type;
        this.rate = rate;
        this.isSelf = isSf;
        this.hpMin = hpmin;
        this.hpMax = hpmax;
        param = new[] {0f};
    }

    //释放条件
    public int type;
    public float rate;
    public int isSelf;
    public double hpMin;
    public double hpMax;
    public float[] param;

    public static SkillConstion Zero()
    {
        return new SkillConstion(-1,0,0,0,0);
    }

}

///<summary>
///角色的资源类属性，比如hp，mp等都属于这个
///</summary>
public class ChaResource{
    ///<summary>
    ///当前生命
    ///</summary>
    public double hp;

    ///<summary>
    ///蓝
    ///</summary>
    public double mp;

    //护盾
    public double shield;

    //当前等级
    public int level;

    //职业
    public int professional;

    // 最大生命
    public double maxHp;
    
    // 最大法力
    public double maxMp;

    // 最大护盾值
    public double maxShield;
    
    public ChaResource(double hp, double mp){
        this.hp = hp;
        this.mp = mp;
        maxHp = hp;
        maxMp = mp;
        maxShield = hp;
        this.professional = 0;
        this.level = 1;
        this.shield = 0;
    }

    public bool MPEnough(SkillCastResouce requirement)
    {
        return (
            this.hp >= requirement.hp &&
            this.mp >= requirement.mp
           
        );


    }

    /// <summary>
    /// 生命值
    /// </summary>
    /// <param name="val"></param>
    public void AddHp(double val)
    {
        this.hp += val;
        
        if(this.hp > maxHp)
        {
            this.hp = maxHp;
        }
        else if (hp < 0)
        {
            hp = 0;
        }
    }

    /// <summary>
    /// 法力值变化
    /// </summary>
    /// <param name="val"></param>
    public void AddMp(double val)
    {
        this.mp += val;
        
        if (this.mp > maxMp)
        {
            this.mp = maxMp;
        }
        else if (mp < 0)
        {
            mp = 0;
        }
    }

    /// <summary>
    /// 护盾值变化
    /// </summary>
    /// <param name="val"></param>
    public void AddShield(double val)
    {
        this.shield += val;
       
        if (this.shield > maxShield)
        {
            this.shield = maxShield;
        }
        else if (shield < 0)
        {
            shield = 0;
        }
    }

    ///<summary>
    ///是否足够
    ///</summary>
    public bool EnoughConstion(SkillConstion requirement, ChaResource otherRes, double myMaxHp, double otherMaxHp,double randomFloat){

        if (requirement.type  < 1) return true;

        if (requirement.type == 1)
        {
            double randomValue =  randomFloat;
            return (requirement.rate > randomValue);
        }
        else if (requirement.type == 2)
        {

            if(requirement.isSelf == 1)
            {
                if(requirement.hpMax > 0)
                {
                    return this.hp / myMaxHp > requirement.hpMax;
                }
                else if(requirement.hpMin > 0)
                {
                    return this.hp / myMaxHp < requirement.hpMin ;
                }
            }
            else if(requirement.isSelf == 0)
            {
                if (requirement.hpMax > 0)
                {
                    return otherRes.hp / otherMaxHp > requirement.hpMax;
                }
                else if (requirement.hpMin > 0)
                {
                    return otherRes.hp / otherMaxHp < requirement.hpMin;
                }
            }

            return true;
        }
        else if (requirement.type == 3)
        {

            if (requirement.isSelf == 1)
            {
                if (requirement.hpMax > 0)
                {
                    return this.mp / myMaxHp > requirement.hpMax;
                }
                else if (requirement.hpMin > 0)
                {
                    return this.mp / myMaxHp < requirement.hpMin;
                }
            }
            else if (requirement.isSelf == 0)
            {
                if (requirement.hpMax > 0)
                {
                    return otherRes.mp / otherMaxHp > requirement.hpMax;
                }
                else if (requirement.hpMin > 0)
                {
                    return otherRes.mp / otherMaxHp < requirement.hpMin;
                }
            }

            return true;
        }

        return false;

    }

}