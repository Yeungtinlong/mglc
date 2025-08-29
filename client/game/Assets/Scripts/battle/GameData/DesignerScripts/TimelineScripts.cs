using System.Collections;
using System.Collections.Generic;
using ShineEngine;
#if NETCOREAPP
using System.Numerics;
#else
using UnityEngine;
#endif

namespace DesignerScripts
{
    public static class TimelineScripts
    {
        /// <summary>
        /// 子弹特效接口名
        /// </summary>
        public const string playSightEffectOnDefenderBullet = "playSightEffectOnDefenderBullet";

        /// <summary>
        /// 造成伤害接口名
        /// </summary>
        public const string createDamage = "createDamage";


        public static Dictionary<string, TimelineEvent> functions = new Dictionary<string, TimelineEvent>()
        {
            { "casterPlayAnim", casterPlayAnim },
            { "setCasterControlState", setCasterControlState },
            { "playSightEffectOnCaster", playSightEffectOnCaster },
            { "playSightEffectOnDefender", playSightEffectOnDefender },
            { playSightEffectOnDefenderBullet, playSightEffectOnDefenderBulletHandle },
            { "playSightEffectOnScene", playSightEffectOnScene },
            { "stopSightEffectOnCaster", stopSightEffectOnCaster },
            { "casterImmune", casterImmune },
            { "addBuffToCaster", addBuffToCaster },
            { "addBuffToDefender", addBuffToDefender },
            { "summonCharacter", summonCharacter },
            { createDamage, createDamageInfo },
            { "addHP", addHP },
            { "addMP", addMP },
            { "addShield", addShield },
            { "playSoundEffect", playSoundEffect },
            { "addBuff", addBuffToDefender },
        };

        ///<summary>
        ///timelien的焦点角色播放某个动作，是否是跳转到那个动作一直播放还是会回到站立，这取决于animator里面做的，我也无能为力
        ///<param name="args">总共3个参数：
        ///[0]string：是要播放的动画
        ///[1]bool：是否要取得动画的方向，如果不要就直接用预设的值了
        ///[2]bool：是否启用当前正在进行的面向和移动角度，如果false或者缺省了，就代表启用timelineObj中储存的（开始时的）
        ///</param>
        ///</summary>
        private static void casterPlayAnim(TimelineObj tlo, int id, params object[] args)
        {
            if (tlo.caster != null)
            {
                var cs = tlo.caster;
                var aniIndex = cs.dynamicData.casterPlayAnimIndex;
                if (args.Length <= aniIndex)
                {
                    aniIndex -= 1;
                }
                string animName = args.Length >= 1 ? (string)(args[aniIndex]) : "";
                if (animName == "") return;
                cs.dynamicData.casterPlayAnimIndex += 1;
                if (cs.dynamicData.casterPlayAnimIndex > args.Length - 1)
                {
                    cs.dynamicData.casterPlayAnimIndex = 0;
                }
                cs.onPlayAnimHandleTypeEvent(BattleAnimationName.getAniIndex(animName),
                    args.Length > 1 ? 1 : 0);
            }
        }


        ///<summary>
        ///设置timeline的焦点角色的ChaControlState
        ///<param name="args">总共3个参数：
        ///[0]bool：可否移动，如果得不到参数，就保持原值。
        ///[1]bool：可否转身，如果得不到参数，就保持原值。
        ///[2]bool：可否释放技能，如果得不到参数，就保持原值。
        ///</param>
        ///</summary>
        private static void setCasterControlState(TimelineObj tlo, int id, params object[] args)
        {
            if (tlo.caster != null)
            {
                ChaState cs = tlo.caster;
                if (cs != null)
                {
                }
            }
        }

        ///<summary>
        ///在timeline焦点角色身上播放一个视觉特效
        ///<param name="args">总共4个参数：
        ///[0]string：要播放特效的绑点
        ///[1]string：特效的文件名，位于Prafabs/下
        ///[2]string：特效的key，用于删除的
        ///[3]bool：是否循环播放特效（循环就要手动删除）
        ///</param>
        ///</summary>
        private static void playSightEffectOnCaster(TimelineObj tlo, int id, params object[] args)
        {
            if (tlo.caster != null)
            {
                ChaState cs = tlo.caster;
                if (cs != null)
                {
                    var effectId = int.Parse((string)args[0]);
                    cs.onPlayEffectHandleEvent(effectId);
                }
            }
        }

        private static void playSightEffectOnDefender(TimelineObj tlo, int id, object[] args)
        {
            if (tlo.defender != null)
            {
                ChaState cs = tlo.defender;
                if (cs != null)
                {
                    int effectId = 0;
                    string skillEffectPath = "";
                    if (tlo.param != null)
                    {
                        effectId = int.Parse((string)args[0]);
                    }
                    else
                    {
                        skillEffectPath = (string)args[0];
                    }

                    cs.onPlayEffectHandleEvent(effectId, skillEffectPath,
                        casterNpcType: tlo.caster.npcType, casterPosStationIndex: tlo.caster.posStationIndex);
                }
            }
        }

        private static void playSightEffectOnDefenderBulletHandle(TimelineObj tlo, int id, object[] args)
        {
            if (tlo.defender != null)
            {
                ChaState cs = tlo.defender;
                if (cs != null)
                {
                    int effectId = 0;
                    string skillEffectPath = "";
                    if (tlo.param != null)
                    {
                        effectId = int.Parse((string)args[0]);
                    }
                    else
                    {
                        skillEffectPath = (string)args[0];
                    }

                    cs.onPlayEffectHandleEvent(effectId, skillEffectPath,loop:true,
                        casterNpcType: tlo.caster.npcType, casterPosStationIndex: tlo.caster.posStationIndex,
                        bulletTime: tlo.model.bulletTime);
                }
            }
        }

        /// <summary>
        /// 播放一个特效到场景
        /// </summary>
        /// <param name="tlo"></param>
        /// <param name="id"></param>
        /// <param name="args"></param>
        private static void playSightEffectOnScene(TimelineObj tlo, int id, params object[] args)
        {
            if (tlo.caster != null && tlo.index == 0) //同一个技能产生的tineLine中心点特效只允许有一个
            {
                ChaState cs = tlo.caster;
                if (cs != null)
                {
                    cs.onPlayEffectHandleEvent(int.Parse((string)args[0]), type: EnumBattleEffectType.scene);
                }
            }
        }

        ///<summary>
        ///在timeline焦点角色身上关闭一个视觉特效
        ///<param name="args">总共2个参数：
        ///[0]string：要关闭的特效所处绑点
        ///[1]string：特效的key，创建时产生的
        ///</param>
        ///</summary>
        private static void stopSightEffectOnCaster(TimelineObj tlo, int id, params object[] args)
        {
            if (tlo.caster != null)
            {
                ChaState cs = tlo.caster;
                if (cs != null)
                {
                    // string bindPointKey = args.Length >= 1 ? (string) args[0] : "Body";
                    // string effectKey = args.Length >= 2 ? (string) args[1] : "";
                    // if (effectKey == "") return;
                    // cs.StopSightEffect(bindPointKey, effectKey);
                }
            }
        }

        ///<summary>
        ///设置timeline的caster身上的无敌时间
        ///<param name="args">总共1个参数：
        ///[0]float：无敌的时间，单位：秒
        ///</param>
        ///</summary>
        private static void casterImmune(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.caster != null)
            {
                ChaState cs = timelineObj.caster;
                if (cs != null && args.Length > 0)
                {
                    float immT = (float)args[0];
                    cs.SetImmuneTime(immT);
                }
            }
        }


        ///<summary>
        ///给timeline的caster添加一个buff
        ///[0]AddBuffInfo：如何添加一个buff，其中caster和carrier都会是timeline.caster本身
        ///</summary>
        private static void addBuffToCaster(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.caster != null && args.Length > 0)
            {
                for (int i = 0; i < args.Length; i++)
                {
                    timelineObj.caster.addBuff(int.Parse(args[i].ToString()), timelineObj.caster);
                }
            }
        }

        ///<summary>
        ///给timeline的defender添加一个buff
        ///[0]AddBuffInfo：如何添加一个buff，其中caster和carrier都会是timeline.caster本身
        ///</summary>
        private static void addBuffToDefender(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.defender != null && args.Length > 0)
            {
                for (int i = 0; i < args.Length; i++)
                {
                    timelineObj.defender.addBuff(int.Parse(args[i].ToString()), timelineObj.caster);
                }
            }
        }

        ///<summary>
        ///创建一个buff给角色，并且给他添加一系列buff
        ///[0]string： prefab, 
        ///[1]ChaProperty: baseProp, 
        ///[2]float: degree, 
        ///[3]string: unitAnimInfo = "Default_Gunner", 
        ///[4]string[]: tags = null
        ///[5]AddBuffInfo[]: 开始时候要添加的buff
        ///</summary>
        private static void summonCharacter(TimelineObj timelineObj, int id, params object[] args)
        {
        }


        private static void createDamageInfo(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.caster == null || timelineObj.defender == null) return;

            if (args.Length > 1 && timelineObj.param != null)
            {
                Damage dg = new Damage();
                dg.changeSkillBuffIDList = timelineObj.param.changeSkillBuffIDList;
                dg.timeLinePointID = id;
                dg.Crit = timelineObj.param.curPkg[GAttributeType.Crit];
                dg.Accurate = timelineObj.param.curPkg[GAttributeType.Accurate];
                dg.battleSkillId = timelineObj.param.model.skillConfig.id;

                //附带参数攻击
                timelineObj.caster.sceneVariants().createDamage(timelineObj.caster,
                    timelineObj.defender,
                    dg,
                    DamageOrgin.skillGeneralDamage,
                    new DamageInfoTag[] { DamageInfoTag.directDamage, });
            }
            else
            {
                //普攻
                timelineObj.caster.sceneVariants().createDamage(timelineObj.caster,
                    timelineObj.defender,
                    DamageOrgin.generalDamage,
                    new DamageInfoTag[] { DamageInfoTag.directDamage, });
            }
        }

        private static void addHP(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.caster == null || timelineObj.param == null) return;

            ChaState cs = timelineObj.caster;


            if (args.Length > 1 && cs.dynamicData.controlState.canRecoverHP)
            {
                Damage dg = new Damage();
                dg.isRecover = true;
                for (int i = 0; i < args.Length; i += 2)
                {
                    // float tmpHp =
                    //     timelineObj.param.curPkg[AttributeChangePackage.GetAttributeIndex(args[i].ToString())];


                    //累加属性包里“hpUp”的增幅
                    double tmpHpBuff =
                        timelineObj.param.curPkg[AttributeChangePackage.getAttributeType("hpUp")];

                    double hpRate = double.Parse(args[i + 1].ToString()) * (1 + tmpHpBuff);
                    dg.AddHPVal(args[i].ToString(), hpRate, cs.property);
                }

                dg.Crit = timelineObj.param.curPkg[GAttributeType.Crit];
                dg.Accurate = timelineObj.param.curPkg[GAttributeType.Accurate];

                ChaState target;
                target = timelineObj.defender;

                dg.battleSkillId = timelineObj.param.model.skillConfig.id;

                //附带参数攻击
                timelineObj.caster.sceneVariants().createDamage(timelineObj.caster,
                    target,
                    dg,
                    DamageOrgin.skillGeneralDamage,
                    new DamageInfoTag[] { DamageInfoTag.directHeal, });
            }
        }

        private static void addMP(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.caster == null || timelineObj.param == null) return;

            ChaState cs = timelineObj.caster;


            if (args.Length > 1)
            {
                Damage dg = new Damage();
                dg.isRecover = true;
                for (int i = 0; i < args.Length; i += 2)
                {
                    // float tmpMP =
                    //     timelineObj.param.curPkg[AttributeChangePackage.GetAttributeIndex(args[i].ToString())];
                    // float mp = tmpMP + float.Parse(args[i + 1].ToString());


                    double tmpHpBuff =
                        timelineObj.param.curPkg[AttributeChangePackage.getAttributeType("hpUp")];

                    double mpRate = double.Parse(args[i + 1].ToString()) * (1 + tmpHpBuff);

                    dg.AddMPVal(args[i].ToString(),
                        mpRate,
                        cs.property);
                }

                dg.Crit = timelineObj.param.curPkg[GAttributeType.Crit];
                dg.Accurate = timelineObj.param.curPkg[GAttributeType.Accurate];

                ChaState target;

                target = timelineObj.defender;

                dg.battleSkillId = timelineObj.param.model.skillConfig.id;
                //附带参数攻击
                timelineObj.caster.sceneVariants().createDamage(timelineObj.caster,
                    target,
                    dg,
                    DamageOrgin.skillGeneralDamage,
                    new DamageInfoTag[] { DamageInfoTag.directMP, });
            }
        }

        private static void addShield(TimelineObj timelineObj, int id, params object[] args)
        {
            if (timelineObj.caster == null || timelineObj.param == null) return;

            ChaState cs = timelineObj.caster;


            if (args.Length > 1)
            {
                Damage dg = new Damage();
                dg.isRecover = true;
                for (int i = 0; i < args.Length; i += 2)
                {
                    //float tmpShield = float.Parse(args[i + 1].ToString());

                    double tmpHpBuff =
                        timelineObj.param.curPkg[AttributeChangePackage.getAttributeType("hpUp")];

                    double tmpShieldRate = double.Parse(args[i + 1].ToString()) * (1 + tmpHpBuff);


                    dg.AddShieldVal(args[i].ToString(), tmpShieldRate, cs.property);
                }

                dg.Crit = timelineObj.param.curPkg[GAttributeType.Crit];
                dg.Accurate = timelineObj.param.curPkg[GAttributeType.Accurate];
                dg.battleSkillId = timelineObj.param.model.skillConfig.id;
                ChaState target;

                target = timelineObj.defender;

                //附带参数攻击
                timelineObj.caster.sceneVariants().createDamage(timelineObj.caster,
                    target,
                    dg,
                    DamageOrgin.skillGeneralDamage,
                    new DamageInfoTag[] { DamageInfoTag.directShield, });
            }
        }

        /// <summary>
        /// 播放战斗音效(普通，技能)
        /// </summary>
        /// <param name="timelineObj"></param>
        /// <param name="args"></param>
        private static void playSoundEffect(TimelineObj timelineObj, int id, params object[] args)
        {
            ChaState obj = timelineObj.caster ?? timelineObj.defender;
            if (obj == null) return;

            double[] eventParams = new double[2];
            string soundKey = null;
            if (args.Length > 0)
            {
                soundKey = args[0].ToString();
                eventParams[0] = id;
            }
            else
            {
                int skillID = timelineObj.param.model.skillConfig.id;
                var battleSkillCfg = GBattleSkillConfig.getG(skillID);
                if (battleSkillCfg == null)
                {
                    Ctrl.errorLog("找不到 GBattleSkillConfig 配置 key:" + skillID);
                }

                soundKey = battleSkillCfg.soundKey;
                eventParams[1] = skillID;
            }

            if (string.IsNullOrEmpty(soundKey)) return;

            ChaState cs = obj;

            cs.onPlaySoundHandleTypeEvent(eventParams);
        }
    }
}