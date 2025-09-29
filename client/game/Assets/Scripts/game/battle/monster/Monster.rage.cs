using ShineEngine;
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
        int targetAnimation = getRageTargetAnimation(posData.dir);
        _animator.CrossFade(targetAnimation, 0F);
    }
    
    /// <summary>
    /// 惊吓完成事件
    /// </summary>
    public void onRageOverEvent()
    {
        rageState = 2;
        DYBattleData.shareData().ui2SceneAction?.Invoke(new UI2SceneParam()
        {
            type = UI2SceneType.rageOver,
            serialId = unitSerialId,
        });
        playRunAni(_ragePosData);
        if (rageTextUIComp != null)
        {
            rageTextUIComp.hide();    
        }
    }
    
    private int getRageTargetAnimation(PathPosDir toDir)
    {
        if (toDir == PathPosDir.UP)
        {
            return ConstantUtils.rageRight;
        }
        
        if (toDir == PathPosDir.DOWN)
        {
            return ConstantUtils.rageLeft;
        }
        
        if (toDir == PathPosDir.LEFT)
        {
            return ConstantUtils.rageLeft;
        }

        if (toDir == PathPosDir.LEFT_UP)
        {
            return ConstantUtils.rageLeft;    
        }
        
        if (toDir == PathPosDir.LEFT_DOWN)
        {
            return ConstantUtils.rageLeft;
        }
        
        if (toDir == PathPosDir.RIGHT)
        {
            return ConstantUtils.rageRight;
        }
        
        if (toDir == PathPosDir.RIGHT_UP)
        {
            return ConstantUtils.rageRight;
        }
        
        if (toDir == PathPosDir.RIGHT_DOWN)
        {
            return ConstantUtils.rageRight;
        }
        return ConstantUtils.rageLeft;
    }
}
