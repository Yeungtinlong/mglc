public class BattleScene : BaseScene
{
    public int _aLogicSerialID;

    public override SceneDefine getDefine()
    {
        _sceneDefine = new SceneDefine();
        _sceneDefine.sceneName = "BattleScene";
        _sceneDefine.addLoadRes("battle/scene/BattleScene.unity");
        return _sceneDefine;
    }

    public override void onSceneLoad()
    {
        base.onSceneLoad();
        UIShowUtils.initAndShow();
    }

    protected override void registLogics()
    {
        //添加Alogic
        _aLogicSerialID = addLogic<BattleSceneLogic>();
    }
    
}