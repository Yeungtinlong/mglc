/// <summary>
/// 签到数据
/// </summary>
public static partial class UserSystemUtils
{
    /// <summary>
    ///  签到数据
    /// </summary>
    public static void initNewSignData()
    {
    }
    
    /// <summary>
    /// 重置每天签到数据
    /// </summary>
    public static void resetDaySignData()
    {
        var signData = getSignData();
        signData.isSign = 0;

        var maxDays = signMaxDays();
        if (signData.days >= maxDays)
        {
            resetWeekSignData();
        }
        
        initSignRedPoint();
    }

    /// <summary>
    /// 重置周签到数据
    /// </summary>
    public static void resetWeekSignData()
    {
        var signData = getSignData();
        signData.days = 0;
        signData.videoDaysList.Clear();
        signData.signCount += 1;
    }

    /// <summary>
    /// 最大签到天数
    /// </summary>
    public static int signMaxDays()
    {
        return 7;
    }

    /// <summary>
    /// 签到
    /// </summary>
    /// <param name="evt"></param>
    public static void sign(EventSignData evt)
    {
        var signData = getSignData();
        if (signData.isSign == 1)
        {
            if (evt.isSign() || (evt.isVideoSign() && signData.isTodayVideoSign()))
            {
                evt.code = ErrorCode.ERROR_CODE_PARAM_INVALID;
                evt.message = "今日已签到";
                return;    
            }
        }

        // 普通签到
        if (evt.isSign())
        {
            signData.isSign = 1;
            signData.days += 1;
            var maxDays = signMaxDays();
            if (signData.days > maxDays)
            {
                signData.days = maxDays;
            }
        }

        // 视频签到
        if (evt.isVideoSign())
        {
            if (signData.days > 0)
            {
                signData.videoDaysList.Add(signData.days);    
            }
        }

        var signConfig = GSignConfig.getG(signData.days);
        var rewardIdArr = signConfig.reward;
        if (signData.signCount > 0)
        {
            rewardIdArr = signConfig.reward1;
        }
        
        // 发奖
        var rewardEvt = EventSendRewardData.create();
        rewardEvt.rewardConfigIdArr = rewardIdArr;
        rewardEvt.dispatch();
        
        evt.rewardList = rewardEvt.rewardList;
        
        initSignRedPoint();
    }

    /// <summary>
    /// 签到数据
    /// </summary>
    /// <returns></returns>
    public static SignData getSignData()
    {
        return GPlayer.data.user.signData;
    }

    /// <summary>
    /// 签到红点
    /// </summary>
    public static void initSignRedPoint()
    {
        var signData = getSignData();
        getRedPosition(GRedPointType.Sign).redPointNum = signData.isSign == 0 ? 1 : 0;
    }
}