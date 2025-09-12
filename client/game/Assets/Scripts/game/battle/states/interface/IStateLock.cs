public interface IStateLock
{
    /// <summary>
    /// 锁定状态
    /// </summary>
    public void retainLock();

    /// <summary>
    /// 解除锁定状态
    /// </summary>
    public void releaseLock();
}