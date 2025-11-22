using ShineEngine;

public partial class DebugPanelLogic : BaseLogic
{
    public void gameTesting(SList<DebugItemInfo> list)
    {
        list.add(new DebugItemInfo()
        {
            name = "获取资源",
            newLine = false,
            des = "请输入资源ID,数量(或者数量)",
            onExecFunc = (info) =>
            {
                model.tipsLb.text = info.des;
                if (info.args == null || info.args.Length < 1)
                {
                    return;
                }

                int resId = 0;
                int num = 0;
                if (info.args.Length == 1)
                {
                    num = info.args[0];
                }
                else if (info.args.Length == 2)
                {
                    resId = info.args[0];
                    num = info.args[1];
                }

                resUpdate(resId, num);
            }
        });
        
        list.add(new DebugItemInfo()
        {
            name = "拉起广告",
            newLine = false,
            des = "请输入法宝id, 数量",
            onExecFunc = (info) =>
            {
                var _adType = 1;
                GameC.ad.showAd(_adType, ((playType) =>
                {
                    Ctrl.log("广告播放完成！");
                    
                }), (data =>
                {
                    TopTextInfoLogic.show(new TopTextInfoData()
                    {
                        info = data.message,
                    });
                }));
            }
        });
        
        list.add(new DebugItemInfo()
        {
            name = "清除今日数据",
            newLine = false,
            des = "",
            onExecFunc = (info) =>
            {
                var tmpTime = UserSystemUtils.getCurServerTimeMillis();
                tmpTime = tmpTime - TimeUtils.dayTime;
                GPlayer.data.user.timeData.curServerTime = tmpTime;
            }
        });
        
        // 签到
        sign(list);
    }
    
    /// <summary>
    /// 资源更新
    /// </summary>
    /// <param name="resId"></param>
    /// <param name="num"></param>
    public void resUpdate(int resId, int num)
    {
        GItemConfig.getGDic().forEachValue(tmpConfig =>
        {
            if (tmpConfig != null)
            {
                if (resId == 0 || tmpConfig.id == resId)
                {
                    if (tmpConfig.id == EnumResType.energy)
                    {
                        UserSystemUtils.updateEnergyCount(num);
                    }
                    else
                    {
                        ResSystemUtils.resUpdate(tmpConfig.id, num);    
                    }
                }
            }
        });
    }
}