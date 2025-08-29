using System;
using System.Collections.Generic;
using System.Reflection;
using ShineEngine;
using SprotoType;
using UnityEngine;
using EquipAttributeItemData = SprotoType.EquipAttributeItemData;
using ItemShopDailyData = SprotoType.ItemShopDailyData;
using ShopDailyData = SprotoType.ShopDailyData;

/// <summary>
/// 服务器数据
/// </summary>
public partial class GServerDataControl : ServerDataControl
{
    public void handleBattleResult(List<SprotoType.BattleData> stDataList) 
    {
        if (stDataList == null) return;

        stDataList.ForEach(stData => { 
            int mode = (int)stData.mode;

            if (stData.progress != -1 && stData.isbattleResult == 0)
            {
                var req = new SprotoType.C2GS_BattleResult.request();
                // req.battleResult = battleResult;
                req.serialId = stData.serialId;
                req.progress = stData.progress;
                req.roleid = GameC.gameLogin._config.data.roleid;
                
                NetSender.Send<Protocol.C2GS_BattleResult>(req, (data) =>
                {
                    var rsp = data as SprotoType.C2GS_BattleResult.response;
                    if (rsp.code == 0)
                    {
                        
                        
                    }
                    else
                    {
                        Ctrl.log("[节点结算失败] " + rsp.msg);
                    }
                });
            }
        });
    }
}