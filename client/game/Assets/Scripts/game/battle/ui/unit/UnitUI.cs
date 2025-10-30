using ShineEngine;
using UnityEngine;

public class UnitUI : MonoBehaviour
{
    [Header("发射点")]
    // 发射点
    public GameObject firePos;

    // 普攻发射点
    public GameObject pgFirePos;
    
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
        _ani = GetComponent<Animator>();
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