# P8SDK(微信小游戏) v1.0.18u1_obf 接口文档

## 必读

* 导入插件后请点击顶部菜单 P8SDK/初始化P8SDK 完成初始化。
* 所有接口功能，可在 /P8SDK/Scene/P8SDK_Sample 场景中测试。
* 所有接口均在P8SDKWeChat命名空间下的P8SDK类调用，均为静态方法。

## 一、登录

### 1、 登录，必接，在启动游戏后调用

``` csharp
public static void Login(LoginOption option);

[Preserve]
public class LoginOption
{
    public Action<LoginSuccessCallbackResult> success;
    public Action<LoginFailCallbackResult> fail;
}

[Preserve]
public class LoginSuccessCallbackResult
{
    [Preserve]
    public class Data
    {
        public string session_key;
        public string sign;
        public string time;
        
        /// <summary>
        /// 用户ID
        /// </summary>
        public string uid;
        
        /// <summary>
        /// 用户名
        /// </summary>
        public string account;
        
        /// <summary>
        /// 昵称
        /// </summary>
        public string nickname;
        
        /// <summary>
        /// 密码
        /// </summary>
        public string password;
        
        /// <summary>
        /// 0-正式
        /// 1-QQ登录
        /// 2-微信登录
        /// 3-临时
        /// </summary>
        public string istemp;
        
        public string sessionid;
        
        /// <summary>
        /// 过期时间
        /// </summary>
        public string sessiontime;
        
        /// <summary>
        /// 提醒需要绑定手机
        /// true-提醒
        /// false-不提醒
        /// </summary>
        public bool remind;
        
        /// <summary>
        /// 场景值：用户来源
        /// 场景值说明：https://developers.weixin.qq.com/miniprogram/dev/reference/scene-list.html
        /// </summary>
        public string scene;

        /// <summary>
        /// openid 按需使用
        /// </summary>
        public string openid;
    }
    
    public string result;
    public Data data;
}

[Preserve]
public class LoginFailCallbackResult
{
    [Preserve]
    public class Data
    {
        public string errorcode;
        public string msg;
    }

    /// <summary>
    /// 1   表示拿微信获取的jscode请求微信服务器异常
    /// -1  调用微信原生的登录(wx.login) 接口调用失败，这里一定要重启游戏
    /// 999 调用微信原生的登录成功，但不存在code
    /// </summary>
    public string result;

    public string msg;
    public Data data;
}

```

## 二、行为上报

### 1、SDK激活

``` csharp
public static void OnActiveFunc(GeneralCallbackOption option);

[Preserve]
public class GeneralCallbackOption
{
    public Action<GeneralSuccessCallbackResult> success;
    public Action<GeneralCallbackResult> fail;
}
[Preserve]
public class GeneralSuccessCallbackResult
{
    public string result;
}

[Preserve]
public class GeneralCallbackResult
{
    [Preserve]
    public class Data
    {
        public string errorcode;
        public string msg;
    }
    
    public Data data;
    public string result;
}
```

### 2、登录行为上报，必接

``` csharp
public static void PushLoginData(PushLoginDataOption option);

[Preserve]
public class PushLoginDataOption
{
    [Preserve]
    public class LoginData
    {
        /// <summary>
        /// 游戏服务器Id
        /// </summary>
        public string sid;

        /// <summary>
        /// 游戏角色ID
        /// </summary>
        public string roleid;

        /// <summary>
        /// 游戏角色名称
        /// </summary>
        public string rolename;

        /// <summary>
        /// 登录时角色等级
        /// </summary>
        public string level;

        /// <summary>
        /// vip等级
        /// </summary>
        public string vip;

        // -------- 选填 --------
        
        /// <summary>
        /// 安卓必须传，获取不了传空，ios不传
        /// </summary>
        public string oaid;
        
        /// <summary>
        /// Play800 sdk 用户登录账号
        /// </summary>
        public string username;

        /// <summary>
        /// 角色累计在线时长（单位分钟）
        /// </summary>
        public string onlinetime;
    }

    public LoginData loginData;
    public Action<GeneralCallbackResult> success { get; set; }
    public Action<GeneralCallbackResult> fail { get; set; }
}
[Preserve]
public class GeneralCallbackResult
{
    [Preserve]
    public class Data
    {
        public string errorcode;
        public string msg;
    }
    
    public Data data;
    public string result;
}
```

### 3、角色升级上报，必接

* 每次玩家升级或者过关的时候调用一下

``` csharp
public static void UpgradeRecord(UpgradeRecordOption option);

[Preserve]
public class UpgradeRecordOption
{
    [Preserve]
    public class GradeData
    {
        /// <summary>
        /// 用户等级或者关卡
        /// </summary>
        public string level;
        
        /// <summary>
        /// 服务器id
        /// </summary>
        public string sid;
        
        /// <summary>
        /// 角色id
        /// </summary>
        public string roleid;
        
        /// <summary>
        /// 角色名
        /// </summary>
        public string rolename;
        
        /// <summary>
        /// vip等级 
        /// </summary>
        public string vip;
        
        /// <summary>
        /// 角色累计在线时间（单位分钟）
        /// </summary>
        public string onlinetime;
        
        /// <summary>
        /// 安卓必须传，获取不了传空，ios不传
        /// </summary>
        public string oaid;
    }
    
    
    public GradeData gradeData = new GradeData();
    public Action<GeneralSuccessCallbackResult> success;
    public Action<GeneralCallbackResult> fail;
}

```

### 4、新创角色上报 按需接入

* 传入对应的请求参数
* 只有初次注册的时候会统计

``` csharp
public static void SignLog(SignLogOption option);

[Preserve]
public class SignLogOption
{
    [Preserve]
    public class LoginOrder
    {
        /// <summary>
        /// 服务器Id
        /// </summary>
        public string sid;
        
        /// <summary>
        /// 角色Id
        /// </summary>
        public string roleid;
        
        /// <summary>
        /// 角色名
        /// </summary>
        public string rolename;
        
        /// <summary>
        /// 角色等级
        /// </summary>
        public string level;
    }

    public LoginOrder loginOrder;
    public Action<GeneralSuccessCallbackResult> success { get; set; }
    public Action<GeneralCallbackResult> fail { get; set; }
}
[Preserve]
public class GeneralSuccessCallbackResult
{
    public string result;
}

[Preserve]
public class GeneralCallbackResult
{
    [Preserve]
    public class Data
    {
        public string errorcode;
        public string msg;
    }
    
    public Data data;
    public string result;
}
```

### 5、关卡进出上报

``` csharp
public static void LevelUpgrade(LevelUpGradeOption option);

[Preserve]
public class LevelUpgradeOption
{
    /// <summary>
    /// 关卡
    /// </summary>
    public string level;
    
    /// <summary>
    /// "0" 进入关卡
    /// "1" 通关成功
    /// "3" 通关失败
    /// "4" 中途退出
    /// </summary>
    public string level_status;
}
```

### 6、微信广告点击日志上报

``` csharp
public static void WxVideoAutoLog(WxVideoAutoLogOption option);

public class WxVideoAutoLogOption
{
    public class Data
    {
        /// <summary>
        /// 游戏服id
        /// </summary>
        public string sid;

        /// <summary>
        /// 角色id
        /// </summary>
        public string roleid;

        /// <summary>
        /// 角色名
        /// </summary>
        public string rolename;

        /// <summary>
        /// 角色等级
        /// </summary>
        public string level;

        /// <summary>
        /// 广告位创建的名称 在微信后台申请的广告位的名称
        /// </summary>
        public string ad_slot;

        /// <summary>
        /// 广告位id
        /// </summary>
        public string ad_unit_ad;

        /// <summary>
        /// 'BannerAd' 横幅 'RewardedVideoAd' 激励视频 'InterstitialAd' 插屏广告 'CustomAd' 模板广告
        /// </summary>
        public string type;

        /// <summary>
        /// 点击传入 0 观看成功传入 1 banner广告点击就算成功
        /// </summary>
        public string status;

        /// <summary>
        /// 广告展示位置 选填
        /// </summary>
        public string ad_position;
    }

    public Data data = new Data();
    public Action success;
    public Action<GeneralCallbackResult> fail;
}

```

## 三、广告接入

* 微信小游戏流量主广告 按需接入 （微信广告玩家当日有次数限制 CP应做下超额处理）

### 1、初始化广告，参数没有传空值

``` csharp
public static void WXAdInit(WXAdInitOption option);

[Preserve]
public class RewardedVideoAdOption
{
    /// <summary>
    /// 激励视频id
    /// </summary>
    public string adUnitId;

    /// <summary>
    /// 激励视频名称，在微信后台申请的广告位的名称。
    /// </summary>
    public string adSlot;
    
    /// <summary>
    /// 加载广告成功回调
    /// </summary>
    public Action loadAdSuccessCallback;

    /// <summary>
    /// 加载广告失败回调
    /// </summary>
    public Action<GeneralCallbackResult> loadAdFailCallback;
}

[Preserve]
public class InterstitialAdOption
{
    /// <summary>
    /// 插屏视频id
    /// </summary>
    public string adUnitId;

    /// <summary>
    /// 插屏视频名称，在微信后台申请的广告位的名称。
    /// </summary>
    public string adSlot;
}

[Preserve]
public class BannerAdOption
{
    public string adUnitId;
    public float left;
    public float top;
    public float width;
    public float height;

    /// <summary>
    /// banner广告名称，在微信后台申请的广告位的名称。
    /// </summary>
    public string adSlot;
}

[Preserve]
public class CustomAdOption
{
    public string adUnitId;
    public float left;
    public float top;
    public float width;
    public float height;

    /// <summary>
    /// 模版广告名称，在微信后台申请的广告位的名称。
    /// </summary>
    public string adSlot;
}

[Preserve]
public class WXAdInitOption
{
    /// <summary>
    /// 激励广告参数
    /// </summary>
    public RewardedVideoAdOption rewardedVideoAdOption = new RewardedVideoAdOption();

    /// <summary>
    /// 插屏广告参数
    /// </summary>
    public InterstitialAdOption interstitialAdOption = new InterstitialAdOption();

    /// <summary>
    /// banner广告参数 
    /// </summary>
    public BannerAdOption bannerAdOption = new BannerAdOption();

    /// <summary>
    /// 模版广告参数
    /// </summary>
    public CustomAdOption customAdOption = new CustomAdOption();
}
```

### 2、激励广告

``` csharp
public static void VideoAdShow(VideoAdShowOption option);

[Preserve]
public class VideoAdShowOption
{
    [Preserve]
    public class Data
    {
        /// <summary>
        /// 广告展示位置选填
        /// </summary>
        public string adPosition;
    }
    
    /// <summary>
    /// 激励广告视频观看完毕回调
    /// </summary>
    public Action success { get; set; }
    
    /// <summary>
    /// 激励广告视频没看完回调
    /// </summary>
    public Action close { get; set; }
    
    /// <summary>
    /// 激励广告播放异常回调
    /// </summary>
    public Action<VideoAdShowFailCallbackResult> fail;

    public Data data;
}

[Preserve]
public class VideoAdShowFailCallbackResult
{
    public string err;
}
```

### 3、插屏广告

``` csharp
public static void SceneAdShow(SceneAdShowOption option);

[Preserve]
public class SceneAdShowOption
{
    [Preserve]
    public class Data
    {
        /// <summary>
        /// 广告展示位置选填
        /// </summary>
        public string adPosition;
    }

    /// <summary>
    /// 插屏广告关闭回调
    /// </summary>
    public Action close { get; set; }

    /// <summary>
    /// 插屏广告加载异常回调
    /// </summary>
    public Action fail { get; set; }

    public Data data;
}
```

### 4、Banner广告

* 显示banner

``` csharp
public static void BannerAdShow(BannerAdShowOption option);

[Preserve]
public class BannerAdShowOption
{
    /// <summary>
    /// 广告展示位置选填
    /// </summary>
    public string adPosition;
}
```

* 隐藏Banner

``` csharp
public static void BannerAdHide();
```

### 5、模版广告

* 显示模版广告

``` csharp
public static void CustomAdShow(CustomAdShowOption option);

[Preserve]
public class CustomAdShowOption
{
    /// <summary>
    /// 广告展示位置选填
    /// </summary>
    public string adPosition;
}
```

* 隐藏模版广告

``` csharp
public static void CustomAdHide();
```

* 注册模版广告关闭事件

``` csharp
public static void CustomAdOnClose(GeneralCompleteCallbackOption option);

[Preserve]
public class GeneralCompleteCallbackOption
{
    public Action complete;
}
```

## 四、微信小程序平台功能

* 跳转小程序

``` csharp
public static void GotoMiniProgram(GotoMiniProgramOption option);

[Preserve]
public class GotoMiniProgramOption
{
    [Preserve]
    public class GotoMiniProgramData
    {
        public string appId;
        public string query;
        public string envVersion;
    }
    
    public GotoMiniProgramData data;
    public Action<GeneralCallbackResult> success;
    public Action<GeneralCallbackResult> fail;
}

[Preserve]
public class GeneralCallbackResult
{
    [Preserve]
    public class Data
    {
        public string errorcode;
        public string msg;
    }
    
    public Data data;
    public string result;
}
```