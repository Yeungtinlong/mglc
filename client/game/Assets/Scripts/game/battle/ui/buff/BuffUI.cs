using UnityEngine;

public class BuffUI : MonoBehaviour
{
    // buff 所属对象
    [HideInInspector]
    public int unitSerialId;

    [HideInInspector]
    public Monster monsterComp;

    [HideInInspector]
    public Animator _ani;

    // 特效Id
    public int effectId;
    
    private void Update()
    {
        // 更新buff位置
        updateBuffPos();
    }

    /// <summary>
    /// 更新buff位置
    /// </summary>
    public void updateBuffPos()
    {
        if (monsterComp == null)
        {
            if (BattleUIManager.instance.monsterDict.TryGetValue(unitSerialId, out var monsterObj))
            {
                monsterComp = monsterObj.GetComponent<Monster>();
            }
        }
        
        if (monsterComp != null)
        {
            // 眩晕
            if (effectId == EffectIdType.effectId1405001)
            {
                var tmpPos = monsterComp.transform.position;
                var tmpPosY = monsterComp.hpOffsetTransform.position.y;
                if (monsterComp.isBoss)
                {
                    tmpPosY += 0.2F;
                }
                transform.position = new Vector2(tmpPos.x, tmpPosY);
            }
            else if (effectId == EffectIdType.effectId1405002) // 灼烧 
            {
                transform.position = monsterComp.transform.position;
            }
        }
    }

    /// <summary>
    /// 播放动画
    /// </summary>
    public void playAni()
    {
        checkAni();
        _ani.Play("buff");
    }
    
    public void checkAni()
    {
        if (_ani == null)
        {
            _ani = GetComponentInChildren<Animator>();
        }
    }
}