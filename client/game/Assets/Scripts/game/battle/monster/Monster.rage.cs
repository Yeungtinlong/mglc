using UnityEngine;

public partial class Monster
{
    // 惊吓数据时
    private UnitPosData _ragePosData;
    
    /// <summary>
    /// 惊吓动画
    /// </summary>
    /// <param name="posData"></param>
    public void playRageAni(UnitPosData posData)
    {
        _ragePosData = posData;
        _animator.CrossFade(ConstantUtils.rageLeft, 0F);
    }
    
    /// <summary>
    /// 惊吓完成事件
    /// </summary>
    public void onRageOverEvent()
    {
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.rageOver,
            serialId = unitSerialId,
        });
        playRunAni(_ragePosData);
    }
}
