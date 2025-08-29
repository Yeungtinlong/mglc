/// <summary>
/// 模式处理接口类型
/// </summary>
/// <typeparam name="T"></typeparam>
public interface IModelHandle<out T,in K> where T: IModelData where K : ABattleDataRequest
{
    /// <summary>
    /// 运行战斗
    /// </summary>
    /// <param name="sceneVariants"></param>
    /// <param name="data"></param>
    public T runBattle(SceneVariants sceneVariants, K data);
    
    /// <summary>
    /// 执行战斗
    /// </summary>
    /// <param name="sceneVariants"></param>
    /// <param name="data"></param>
    public bool execBattle(IModelData modelData,float maxRoundBattleTime,float dt);

}