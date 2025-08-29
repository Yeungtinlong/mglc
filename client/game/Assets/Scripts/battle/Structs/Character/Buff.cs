using System;
using System.Collections;
using System.Collections.Generic;
using ShineEngine;


///<summary>
///用于添加一条buff的信息
///</summary>
public struct AddBuffInfo
{
    ///<summary>
    ///buff的负责人是谁，可以是null
    ///</summary>
    public ChaState caster;

    ///<summary>
    ///buff要添加给谁，这个必须有
    ///</summary>
    public ChaState target;

    ///<summary>
    ///buff的model，这里当然可以从数据里拿，也可以是逻辑脚本现生成的
    ///</summary>
    public BuffModel buffModel;

    ///<summary>
    ///要添加的层数，负数则为减少
    ///</summary>
    public int addStack;

    ///<summary>
    ///关于时间，是改变还是设置为, true代表设置为，false代表改变
    ///</summary>
    public bool durationSetTo;

    ///<summary>
    ///是否是一个永久的buff，即便=true，时间设置也是有意义的，因为时间如果被减少到0以下，即使是永久的也会被删除
    ///</summary>
    public int permanent;

    ///<summary>
    ///时间值，设置为这个值，或者加上这个值，单位：秒
    ///</summary>
    public float duration;
    
    ///<summary>
    ///buff激活次数，如果大于0,在激活次数消耗完时移除此buff
    ///</summary>
    public int activateCount;

    ///<summary>
    ///buff的一些参数，这些参数是逻辑使用的，比如wow中牧师的盾还能吸收多少伤害，就可以记录在buffParam里面
    ///</summary>
    public Dictionary<string, object> buffParam;

    public AddBuffInfo(
        BuffModel model, ChaState caster, ChaState target,
        int stack, bool durationSetTo = true,
        Dictionary<string, object> buffParam = null
    )
    {
        this.buffModel = model;
        this.caster = caster;
        this.target = target;
        this.addStack = stack;
        this.duration = model.duration;
        this.durationSetTo = durationSetTo;
        this.buffParam = buffParam;
        this.permanent = model.buffModelConfig.permanent;
        this.activateCount = model.buffModelConfig.activateCount;
        if (this.activateCount == 0) this.activateCount = -1;
    }
}


///<summary>
///游戏中运行的、角色身上存在的buff
///</summary>
public partial class BuffObj
{
    ///<summary>
    ///这是个什么buff
    ///</summary>
    public BuffModel model;

    ///<summary>
    ///剩余多久，单位：秒
    ///</summary>
    public float duration;
    
    ///<summary>
    ///buff激活次数，如果大于0,在激活次数消耗完时移除此buff
    ///</summary>
    public int activateCount = -1;

    ///<summary>
    ///是否是一个永久的buff，永久的duration不会减少，但是timeElapsed还会增加
    ///</summary>
    public int permanent;

    ///<summary>
    ///当前层数
    ///</summary>
    public int stack;

    ///<summary>
    ///buff的施法者是谁，当然可以是空的
    ///</summary>
    public ChaState caster;

    ///<summary>
    ///buff的携带者，实际上是作为参数传递给脚本用，具体是谁，可定是所在控件的this.gameObject了
    ///</summary>
    public ChaState carrier;

    //进入战斗后，获得的玩家属性包,引用，进入战斗后唯一对象
    public AttributePackage pg;

    ///<summary>
    ///角色现有的资源，比如hp之类的，引用，进入战斗后唯一对象
    ///</summary>
    public ChaResource resource;

    ///<summary>
    ///buff已经存在了多少时间了，单位：秒
    ///</summary>
    public float timeElapsed = 0.00f;

    // tickTime剩余时间
    public float tickTimeLeft = 0F;

    ///<summary>
    ///buff执行了多少次onTick了，如果不会执行onTick，那将永远是0
    ///</summary>
    public int ticked = 0;

    ///<summary>
    ///buff的一些参数，这些参数是逻辑使用的，比如wow中牧师的盾还能吸收多少伤害，就可以记录在buffParam里面
    ///</summary>
    public Dictionary<string, object> buffParam = new Dictionary<string, object>();


    //buff加的属性包
    public AttributeChangePackage addAttributePacket = null;

    public BuffObj(
        BuffModel model, ChaState caster, ChaState carrier, float duration, int stack, ChaProperty prop,
        int permanent = 0,
        Dictionary<string, object> buffParam = null,
        int activateCount = -1
    )
    {
#if  UNITY_EDITOR
        if (DamageManager.isDebug)
        {
            string sb = string.Format(
                "战斗日志: 获得buff: 阵营： <color=#ff0000>{0}</color>  单位id: <color=#ff0000>{1}</color> ,站位id: <color=#ff0000>{2}</color>  buffid:<color=#ffff00>{3}</color> {4}\n",
                carrier.npcType, carrier.unitId,carrier.posStationIndex,model.buffModelConfig.id,model.buffModelConfig.describe);
            Ctrl.log(sb);
        }
#endif
        
        this.model = model;
        this.caster = caster;
        this.carrier = carrier;
        this.duration = duration;
        this.activateCount = activateCount;
        this.stack = stack;
        this.permanent = permanent;
        this.pg = prop.pkg;
        this.resource = prop.resourece;
        if (buffParam != null)
        {
            foreach (KeyValuePair<string, object> kv in buffParam)
            {
                this.buffParam.Add(kv.Key, kv.Value);
            }
        }

        if (model.addAttributes != null && model.addAttributes.Length > 0)
        {
            addAttributePacket = new AttributeChangePackage();
            for (int i = 0; i < model.addAttributes.Length; ++i)
            {
                addAttributePacket.AddAttID(model.addAttributes[i]);
            }

            addAttributePacket.Use(this.pg,this.carrier.unitId,this.carrier.posStationIndex,this.model.buffModelConfig.id,this.carrier.npcType);
            var attIDArry = addAttributePacket.getAttIDArry();
            int tmpMainIndex;
            bool mainAttrChangeFlag = false;
            foreach(int id in attIDArry)
            {
                GBattleAttributesConfig tempObj = GBattleAttributesConfig.getG(id);
                if (tempObj == null)
                {
                    Ctrl.errorLog("找不到 GBattleAttributesConfig 配置 key:" + id);
                    continue;
                }

                int attrType = AttributeChangePackage.getAttributeType(tempObj.attributeType);
                for ( tmpMainIndex= 0; tmpMainIndex < this.carrier.mainAttrs.Length; tmpMainIndex++)
                {
                    if (this.carrier.mainAttrs[tmpMainIndex] == attrType)
                    {
                        this.carrier.mainAttrChangeFlag = true;
                        mainAttrChangeFlag = true;
                        break;
                    }
                }

                if (mainAttrChangeFlag)
                {
                    break;
                }
            }
            
            
        }
    }

    //在移除buff前，先把pg包里的属性移除
    public void Remove(BuffObj buffObj)
    {
        if (addAttributePacket != null)
        {
            addAttributePacket.Clear(this.pg,this.carrier.unitId,this.carrier.posStationIndex,this.model.buffModelConfig.id,this.carrier.npcType);
            int i,j,attrTypeI,attrTypeJ;
            for (i = 0; i < buffObj.model.addAttributes.Length; i++)
            {
                attrTypeI = buffObj.model.addAttributes[i];
                
                GBattleAttributesConfig tempObj = GBattleAttributesConfig.getG(attrTypeI);
                if (tempObj == null)
                {
                    Ctrl.errorLog("找不到 GBattleAttributesConfig 配置 key:" + attrTypeI);
                    continue;
                }

                attrTypeI = AttributeChangePackage.getAttributeType(tempObj.attributeType);
                for (j = 0; j < buffObj.carrier.mainAttrs.Length; j++)
                {
                    attrTypeJ = buffObj.carrier.mainAttrs[j];
                    if (attrTypeI == attrTypeJ)
                    {
                        buffObj.carrier.mainAttrChangeFlag = true;
                        break;
                    }
                }

                if (buffObj.carrier.mainAttrChangeFlag)
                    break;
            }
        }
    }
    

    public int needRemoveBuff(bool condResult)
    {
        if (condResult == false)
        {
            foreach (var condition in model.condition)
            {
                if (condition.type >= 2 && condition.type <= 4)
                {
                    return condition.isSelf;
                }
            }
        }

        return -1;
    }
}

///<summary>
///策划填表的内容
///</summary>
public struct BuffModel
{
    ///<summary>
    ///buff的id
    ///</summary>
    //public string id;
    public int id;

    ///<summary>
    ///buff的名称
    ///</summary>
    public string name;

    ///<summary>
    ///buff的优先级，优先级越低的buff越后面执行，这是一个非常重要的属性
    ///比如经典的“吸收50点伤害”和“受到的伤害100%反弹给攻击者”应该反弹多少，取决于这两个buff的priority谁更高
    ///</summary>
    public int priority;

    ///<summary>
    ///buff堆叠的规则中需要的层数，在这个游戏里只要id和caster相同的buffObj就可以堆叠
    ///激战2里就不同，尽管图标显示堆叠，其实只是统计了有多少个相同id的buffObj作为层数显示了
    ///</summary>
    public int maxStack;

    ///<summary>
    ///buff的tag
    ///</summary>
    public string[] tags;

    ///<summary>
    ///buff的工作周期，单位：秒。
    ///每多少秒执行工作一次，如果<=0则代表不会周期性工作，只要>0，则最小值为Time.FixedDeltaTime。
    ///</summary>
    public float tickTime;

    //陪着buff持续时间
    public float duration;

    ///<summary>
    ///伤害来源，普攻，连击，技能直接伤害，buff伤害
    public int damageOrigin;

    ///<summary>
    ///buff会给角色添加的属性，这些属性根据这个游戏设计只有2种，plus和times，所以这个数组实际上只有2维
    ///</summary>
    // public ChaProperty[] propMod;
    public int[] addAttributes;

    public string[] backPointParams;

    ///<summary>
    ///buff在被添加、改变层数时候触发的事件
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///<param name="modifyStack">会传递本次改变的层数</param>
    ///</summary>
    public BuffOnOccur onOccur;

    ///<summary>
    ///buff在每个工作周期会执行的函数，如果这个函数为空，或者tickTime<=0，都不会发生周期性工作
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///</summary>
    public BuffOnTick onTick;

    ///<summary>
    ///在这个buffObj被移除之前要做的事情，如果运行之后buffObj又不足以被删除了就会被保留
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///</summary>
    public BuffOnRemoved onRemoved;

    ///<summary>
    ///在释放技能的时候运行的buff，执行这个buff获得最终技能要产生的Timeline
    ///<param name="buff">会传递给脚本的buffObj</param>
    ///<param name="skill">即将释放的技能skillObj</param>
    ///<param name="timeline">释放出来的技能，也就是一个timeline，这里的本质就是让你通过buff还能对timeline进行hack以达到修改技能效果的目的</return>
    ///</summary>
    public BuffOnCast onCast;

    ///<summary>
    ///在伤害流程中，持有这个buff的人作为攻击者会发生的事情
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///<param name="damageInfo">这次的伤害信息</param>
    ///<param name="target">挨打的角色对象</param>
    ///</summary>
    public BuffOnHit onHit;

//
    ///<summary>
    ///在伤害流程中，持有这个buff的人作为挨打者会发生的事情
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///<param name="damageInfo">这次的伤害信息</param>
    ///<param name="attacker">打我的角色，当然可以是空的</param>
    ///</summary>
    public BuffOnBeHurt onBeHurt;

    /// <summary>
    /// 在伤害流程中，持有这个buff的人作为挨打者被打之后会发生的事情
    /// </summary>
    public BuffOnBeHurtAfter onBeHurtAfter;
    
    ///<summary>
    ///在伤害流程中，如果击杀目标，则会触发的啥事情
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///<param name="damageInfo">这次的伤害信息</param>
    ///<param name="target">挨打的角色对象</param>
    ///</summary>
    public BuffOnKill onKill;

    ///<summary>
    ///在伤害流程中，持有这个buff的人被杀死了，会触发的事情
    ///<param name="buff">会传递给脚本buffObj作为参数</param>
    ///<param name="damageInfo">这次的伤害信息</param>
    ///<param name="attacker">发起攻击造成击杀的角色对象</param>
    ///</summary>
    public BuffOnBeKilled onBeKilled;


    public BuffOnHitSucess onHitSucess;
    public BuffOnBeHitSucess onBeHitSucess;
    public BuffOnBeHitAllSucess onBeHitAllSucess;

    public BuffOnHitSucess onSkillHitSucess;

    public BuffOnCrit onCrit;
    public BuffOnCrit onSkillCrit;
    public BuffOnBeCrit onBeCrit;

    public BuffOnDodge onDodge;
    public BuffOnBeDodge onBeDodge;

    public BuffOnParry onParry;
    public BuffOnBeParry onBeParry;

    public BuffOnCombo onCombo;
    public BuffOnBeCombo onBeCombo;

    public BuffOnAddShield addShield;
    public BuffOnHasShield hasShield;
    public BuffOnSeeMonster onSeeMonster;


    //获得治疗时(生命属性恢复不算)
    public BuffOnTreatment onTreatment;

    //获得异常状态时
    public BuffOnHaveAbnormalState onHaveAbnormalState;

    //获得增益buff时
    public BuffOnHaveBuff onHaveGoodBuff;

    //获得减益buff时
    public BuffOnHaveDebuff onHaveDebuff;

    //施加异常状态时 (给目标施加，给自己施加都算)
    public BuffOnCastAbnormalState onCastAbnormalState;

    //施加增益buff时 (给目标施加，给自己施加都算)
    public BuffOnCastBuff onCastGoodBuff;

    //施加减益buff时 (给目标施加，给自己施加都算)
    public BuffOnCastDebuff onCastDebuff;


    public GBuffModelConfig buffModelConfig;
    
    public GBattleTargetConfig targetConfig;

    ///<summary>
    ///buff触发条件
    ///</summary>
    public SList<SkillConstion> condition;


    public BuffModel(GBuffModelConfig data)
    {
        this.id = data.id;
        this.priority = data.priority;
        this.maxStack = data.maxStack;
        this.tickTime = data.tickTime;
        this.duration = data.permanent == 1 ? 1 : data.duration;
        this.damageOrigin = data.damageOrigin;
        this.buffModelConfig = data;
        targetConfig = data.targetType == 0 ? null : GBattleTargetConfig.getG(data.targetType);
        this.addAttributes = data.addAttributes;
        this.condition = new SList<SkillConstion>();
        

        // buff条件
        if (data.conditionIdArr.Length > 0)
        {
            for (int i = 0; i < data.conditionIdArr.Length; ++i)
            {
                GBattleConditionConfig conditionConfig = GBattleConditionConfig.getG(data.conditionIdArr[i]);
                if (conditionConfig == null)
                {
                    Ctrl.errorLog("找不到 GBattleConditionConfig 配置 key:" + data.conditionIdArr[i]);
                }
                if (conditionConfig == null) continue;

                if (conditionConfig.type == 1 || conditionConfig.type == 5 || conditionConfig.type == 6 || conditionConfig.type == 9 || conditionConfig.type == 10) //一个参数
                {
                    this.condition.Add(new SkillConstion(conditionConfig.type, conditionConfig.param[0], 0, 0, 0));
                }
                else if (conditionConfig.type == 4 ) //两个参数
                {
                    this.condition.Add(new SkillConstion(conditionConfig.type, 0, (int)conditionConfig.param[0],
                        conditionConfig.param[1], 0));
                }
                else if (conditionConfig.type == 7 || conditionConfig.type == 8 )
                {
                    SkillConstion item = SkillConstion.Zero();
                    item.type = conditionConfig.type;
                    item.param = conditionConfig.param;
                    
                    this.condition.Add(item);
                }
                else
                {
                    //三个参数
                    this.condition.Add(new SkillConstion(conditionConfig.type, 0, (int)conditionConfig.param[0],
                        conditionConfig.param[1], conditionConfig.param[2]));
                }
            }
        }

        this.name = data.iconUrl;
        this.tags = new string[] { "" };

        // buff触发时机
        this.onOccur =
            data.backPoint != "occur" || !DesignerScripts.BuffScripts.onOccurFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onOccurFunc[data.scriptsName];
        this.onRemoved =
            data.backPoint != "removed" || !DesignerScripts.BuffScripts.onRemovedFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onRemovedFunc[data.scriptsName];
        this.onTick =
            (data.backPoint != "ontick") || !DesignerScripts.BuffScripts.onTickFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onTickFunc[data.scriptsName];
        this.onCast =
            (data.backPoint != "cast") || !DesignerScripts.BuffScripts.onCastFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onCastFunc[data.scriptsName];
        this.onHit = (data.backPoint != "hit") || !DesignerScripts.BuffScripts.onHitFunc.ContainsKey(data.scriptsName)
            ? null
            : DesignerScripts.BuffScripts.onHitFunc[data.scriptsName];
        this.onBeHurt =
            (data.backPoint != "behurt") || !DesignerScripts.BuffScripts.beHurtFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.beHurtFunc[data.scriptsName];
        this.onBeHurtAfter =
            (data.backPoint != "behurtafter") || !DesignerScripts.BuffScripts.beHurtAfterFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.beHurtAfterFunc[data.scriptsName];
        this.onKill =
            (data.backPoint != "kill") || !DesignerScripts.BuffScripts.onKillFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onKillFunc[data.scriptsName];
        this.onBeKilled =
            (data.backPoint != "bekill") || !DesignerScripts.BuffScripts.beKilledFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.beKilledFunc[data.scriptsName];
        this.onHitSucess =
            (data.backPoint != "hitsucess") ||
            !DesignerScripts.BuffScripts.onHitSuccessFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onHitSuccessFunc[data.scriptsName];
        this.onBeHitSucess =
            (data.backPoint != "behitsucess") ||
            !DesignerScripts.BuffScripts.onBeHitSuccessFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onBeHitSuccessFunc[data.scriptsName];
        this.onBeHitAllSucess =
            (data.backPoint != "behitsucessAll") ||
            !DesignerScripts.BuffScripts.onBeHitSuccessAllFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onBeHitSuccessAllFunc[data.scriptsName];
        this.onCrit =
            (data.backPoint != "crit") || !DesignerScripts.BuffScripts.onCritFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onCritFunc[data.scriptsName];
        this.onSkillCrit =
            (data.backPoint != "skillcrit") ||
            !DesignerScripts.BuffScripts.onSkillCritFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onSkillCritFunc[data.scriptsName];

        this.onBeCrit =
            data.backPoint != "becrit" || !DesignerScripts.BuffScripts.onBeCritFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onBeCritFunc[data.scriptsName];
        this.onDodge =
            data.backPoint != "dodge" || !DesignerScripts.BuffScripts.onDodgeFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onDodgeFunc[data.scriptsName];
        this.onBeDodge =
            data.backPoint != "bedodge" || !DesignerScripts.BuffScripts.onBeDodgeFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onBeDodgeFunc[data.scriptsName];
        this.onParry =
            data.backPoint != "parry" || !DesignerScripts.BuffScripts.onParryFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onParryFunc[data.scriptsName];
        this.onBeParry =
            data.backPoint != "beparry" || !DesignerScripts.BuffScripts.onBeParryFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onBeParryFunc[data.scriptsName];
        this.onCombo =
            data.backPoint != "combo" || !DesignerScripts.BuffScripts.onComboFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onComboFunc[data.scriptsName];
        this.onBeCombo =
            data.backPoint != "becombo" || !DesignerScripts.BuffScripts.onBeComboFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onBeComboFunc[data.scriptsName];
        this.addShield =
            data.backPoint != "addshield" || !DesignerScripts.BuffScripts.onAddShieldFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onAddShieldFunc[data.scriptsName];

        this.hasShield =
            data.backPoint != "hasshield" || !DesignerScripts.BuffScripts.onHasShieldFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onHasShieldFunc[data.scriptsName];
        this.onSeeMonster =
            data.backPoint != "seemonster" ||
            !DesignerScripts.BuffScripts.onSeeMonsterFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onSeeMonsterFunc[data.scriptsName];

        this.onSkillHitSucess =
            (data.backPoint != "skillhitsucess") ||
            !DesignerScripts.BuffScripts.onSkillHitSuccessFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onSkillHitSuccessFunc[data.scriptsName];


        this.onTreatment =
            (data.backPoint != "treatment") ||
            !DesignerScripts.BuffScripts.onTreatmentFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onTreatmentFunc[data.scriptsName];
        this.onHaveAbnormalState =
            (data.backPoint != "haveabnormalstate") ||
            !DesignerScripts.BuffScripts.onHaveAbnormalStateFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onHaveAbnormalStateFunc[data.scriptsName];
        this.onHaveGoodBuff =
            (data.backPoint != "havegoodbuff") ||
            !DesignerScripts.BuffScripts.onHaveGoodBuffFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onHaveGoodBuffFunc[data.scriptsName];
        this.onHaveDebuff =
            (data.backPoint != "havedebuff") ||
            !DesignerScripts.BuffScripts.onHaveDebuffFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onHaveDebuffFunc[data.scriptsName];
        this.onCastAbnormalState =
            (data.backPoint != "castabnormalstate") ||
            !DesignerScripts.BuffScripts.onCastAbnormalStateFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onCastAbnormalStateFunc[data.scriptsName];
        this.onCastGoodBuff =
            (data.backPoint != "castgoodbuff") ||
            !DesignerScripts.BuffScripts.onCastGoodBuffFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onCastGoodBuffFunc[data.scriptsName];
        this.onCastDebuff =
            (data.backPoint != "castdebuff") ||
            !DesignerScripts.BuffScripts.onCastDebuffFunc.ContainsKey(data.scriptsName)
                ? null
                : DesignerScripts.BuffScripts.onCastDebuffFunc[data.scriptsName];


        if (data.backPoint.Length > 1)
        {
            this.backPointParams = data.pointParam;
        }
        else
        {
            this.backPointParams = new string[] { };
        }
    }
 
    // 是否眩晕buff
    public bool isDizziness()
    {
        return backPointParams.Length > 0 && ConstantUtils.dizziness == backPointParams[0];
    }

    /// <summary>
    /// 是否重伤buff
    /// </summary>
    /// <returns></returns>
    public bool isWound()
    {
        return backPointParams.Length > 0 && ConstantUtils.wound == backPointParams[0];
    }

    /// <summary>
    /// 是否禁锢buff
    /// </summary>
    /// <returns></returns>
    public bool isImprison()
    {
        return backPointParams.Length > 0 && ConstantUtils.imprison == backPointParams[0];
    }

    /// <summary>
    /// 是否沉默buff
    /// </summary>
    /// <returns></returns>
    public bool isSilence()
    {
        return backPointParams.Length > 0 && ConstantUtils.silence == backPointParams[0];
    }

    public bool isInhibition()
    {
        return backPointParams.Length > 0 && ConstantUtils.inhibition == backPointParams[0];
    }

    /// <summary>
    /// 是否免疫眩晕buff
    /// </summary>
    /// <returns></returns>
    public bool isImmunityDizziness()
    {
        return backPointParams.Length > 0 && ConstantUtils.immunityDizziness == backPointParams[0];
    }

    /// <summary>
    /// 是否免疫重伤
    /// </summary>
    /// <returns></returns>
    public bool isImmunityWound()
    {
        return backPointParams.Length > 0 && ConstantUtils.immunityWound == backPointParams[0];
    }

    /// <summary>
    /// 是否免疫禁锢
    /// </summary>
    /// <returns></returns>
    public bool isImmunityImprison()
    {
        return backPointParams.Length > 0 && ConstantUtils.immunityImprison == backPointParams[0];
    }

    /// <summary>
    /// 是否免疫沉默
    /// </summary>
    /// <returns></returns>
    public bool isImmunitySilence()
    {
        return backPointParams.Length > 0 && ConstantUtils.immunitySilence == backPointParams[0];
    }

    /// <summary>
    /// 是否免疫抑制
    /// </summary>
    /// <returns></returns>
    public bool isImmunityInhibition()
    {
        return backPointParams.Length > 0 && ConstantUtils.immunityInhibition == backPointParams[0];
    }
}

//加buff后
public delegate void BuffOnOccur(BuffObj buff);

public delegate void BuffOnRemoved(BuffObj buff);

public delegate void BuffOnTick(BuffObj buff);

//释放技能后
public delegate TimelineObj BuffOnCast(BuffObj buff, SkillObj skill, TimelineObj timeline);


public delegate void BuffOnHit(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

public delegate void BuffOnBeHurt(BuffObj buff, ref DamageInfo damageInfo, ChaState attacker);

// 被攻击之后
public delegate void BuffOnBeHurtAfter(BuffObj buff, ref DamageInfo damageInfo, double val);

public delegate void BuffOnKill(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

public delegate void BuffOnBeKilled(BuffObj buff, ref DamageInfo damageInfo, ChaState attacker);

//命中时
public delegate void BuffOnHitSucess(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//被普攻命中时
public delegate void BuffOnBeHitSucess(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//被所有伤害命中时
public delegate void BuffOnBeHitAllSucess(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//暴击时
public delegate void BuffOnCrit(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//被暴击时
public delegate void BuffOnBeCrit(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//闪避时
public delegate void BuffOnDodge(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//被闪避时
public delegate void BuffOnBeDodge(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//格挡时
public delegate void BuffOnParry(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//被格挡时
public delegate void BuffOnBeParry(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//连击时
public delegate void BuffOnCombo(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//被连击时
public delegate void BuffOnBeCombo(BuffObj buff, ref DamageInfo damageInfo, ChaState target);

//获得护盾时
public delegate void BuffOnAddShield(BuffObj buff);

//护盾存在时
public delegate void BuffOnHasShield(BuffObj buff);

//遇敌时
public delegate void BuffOnSeeMonster(BuffObj buff);

//获得治疗时(生命属性恢复不算)
public delegate void BuffOnTreatment(BuffObj buff);

//获得异常状态时
public delegate void BuffOnHaveAbnormalState(BuffObj buff);

//获得增益buff时
public delegate void BuffOnHaveBuff(BuffObj buff);

//获得减益buff时
public delegate void BuffOnHaveDebuff(BuffObj buff);

//施加异常状态时 (给目标施加，给自己施加都算)
public delegate void BuffOnCastAbnormalState(BuffObj buff);

//施加增益buff时 (给目标施加，给自己施加都算)
public delegate void BuffOnCastBuff(BuffObj buff);

//施加减益buff时 (给目标施加，给自己施加都算)
public delegate void BuffOnCastDebuff(BuffObj buff);