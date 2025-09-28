public partial class Monster
{
    /// <summary>
    /// 奔跑动画
    /// </summary>
    /// <param name="posData"></param>
    public void playRunAni(UnitPosData posData)
    {
        _animator.CrossFade(ConstantUtils.runLeft, 0F);
    }
}
