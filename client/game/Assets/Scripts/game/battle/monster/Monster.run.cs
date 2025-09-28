public partial class Monster
{
    /// <summary>
    /// 奔跑动画
    /// </summary>
    /// <param name="posData"></param>
    public void playRunAni(UnitPosData posData)
    {
        int targetAnimation = getRunTargetAnimation(posData.dir);
        _animator.CrossFade(targetAnimation, 0F);
    }

    /// <summary>
    /// 改变跑的方向
    /// </summary>
    /// <param name="dir"></param>
    public void changeRunDir(PathPosDir dir)
    {
        if (_dir == dir) {
            return;
        }
        
        int targetAnimation = getRunTargetAnimation(dir);
        
        if (_useSmoothTransition && _animator != null)
        {
            // 使用 CrossFade 进行平滑过渡
            _animator.CrossFade(targetAnimation, 0F);
        }
        
        _dir = dir;
    }
    
    private int getRunTargetAnimation(PathPosDir toDir)
    {
        if (toDir == PathPosDir.UP)
        {
            return ConstantUtils.runRight;
        }
        
        if (toDir == PathPosDir.DOWN)
        {
            return ConstantUtils.runLeft;
        }
        
        if (toDir == PathPosDir.LEFT)
        {
            return ConstantUtils.runLeft;
        }

        if (toDir == PathPosDir.LEFT_UP)
        {
            return ConstantUtils.runLeft;    
        }
        
        if (toDir == PathPosDir.LEFT_DOWN)
        {
            return ConstantUtils.runLeft;
        }
        
        if (toDir == PathPosDir.RIGHT)
        {
            return ConstantUtils.runRight;
        }
        
        if (toDir == PathPosDir.RIGHT_UP)
        {
            return ConstantUtils.runRight;
        }
        
        if (toDir == PathPosDir.RIGHT_DOWN)
        {
            return ConstantUtils.runRight;
        }
        return ConstantUtils.runLeft;
    }
}
