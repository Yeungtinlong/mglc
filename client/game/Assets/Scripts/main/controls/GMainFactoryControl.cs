using ShineEngine;

/// <summary>
/// 
/// </summary>
public class GMainFactoryControl : MainFactoryControl
{
    /** 创建登录控制 */
    public override MainControl createLoginControl()
    {
        return new GMainControl();
    }
    
    public override LocalSaveControl createLocalSaveControl()
    {
        return new GLocalSaveControl();
    }
    
    public override NativeSDKControl createNativeSDKControl()
    {
        return new GNativeSDKControl();
    }
    
    
    public override RemoteConfigControl createRemoteConfigControl()
    {
        return new GRemoteConfigControl();
    }
}