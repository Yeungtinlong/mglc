using ShineEngine;
using UnityEngine;

public class UnitUI : MonoBehaviour
{
    // 普攻发射点
    [Tooltip("普攻发射点")]
    public GameObject pgFirePos;

    // 普通子弹发射点
    [Tooltip("普通子弹发射点")]
    public GameObject pgBulletPos;
    
    // 被动发射点
    [Tooltip("被动发射点")]
    public GameObject bdFirePos;

    // 被动子弹发射点
    [Tooltip("被动子弹发射点")]
    public GameObject bdBulletPos;
    
    // 大招发射点
    [Tooltip("大招发射点")]
    public GameObject dzFirePos;

    // 大招子弹发射点
    [Tooltip("大招子弹发射点")]
    public GameObject dzBulletPos;
    
    // 英雄Id
    [HideInInspector]
    public int heroId;
    
    // 所在位置
    [HideInInspector]
    public int pos;
    
    // 动画
    private Animator _ani;
    private void Awake()
    {
        _ani = GetComponentInChildren<Animator>();
    }
    
    /// <summary>
    /// 播放单位技能动画
    /// </summary>
    public void playUnitSkillAni(Battle2SceneParam param)
    {
        if (param.skillType == EnumBattleSkillType.pg) // 普攻
        {
            _ani.Play("pg");
        }
        else if (param.skillType == EnumBattleSkillType.bd) // 被动
        {
            _ani.Play("bd");
        }
        else if (param.skillType == EnumBattleSkillType.dz) // 大招
        {
            _ani.Play("dz");
        }
        else
        {
            _ani.Play("idle");
        }
    }

    public void onAniOverEvent()
    {
        _ani.Play("idle");
    }
}