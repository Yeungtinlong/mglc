
using System;
using System.Collections.Generic;
using FairyGUI;

public partial class LayerMainLogic : BaseLogic
{
    // 左侧功能按钮
    public List<ItemFuncItemParam> leftFuncBtnList = new List<ItemFuncItemParam>();
    // 右侧功能按钮
    public List<ItemFuncItemParam> rightFuncBtnList = new List<ItemFuncItemParam>();

    public void onFuncBtnBindUIEvent()
    {
        // 左侧功能按钮
        model.contentComp.leftFuncBtnList.onClickItem.Set(onFuncBtn);
        
        // 右侧功能按钮
        model.contentComp.rightFuncBtnList.onClickItem.Set(onFuncBtn);
        
        // 排行榜
        model.contentComp.rankBtn.onClick.Set(onRankBtn);
        
        // 设置
        model.contentComp.settingBtn.onClick.Set(onSettingBtn);
    }

    /// <summary>
    /// 排行榜
    /// </summary>
    public void onRankBtn()
    {
        TopTextInfoLogic.show("排行榜");
    }

    /// <summary>
    /// 设置
    /// </summary>
    public void onSettingBtn()
    {
        BoardSettingLogic.show();
    }
    
    /// <summary>
    /// 功能按钮
    /// </summary>
    /// <param name="ctx"></param>
    public void onFuncBtn(EventContext ctx)
    {
        var itemBtn = ctx.data as ItemFuncBtn;
        var itemParam = getItemFuncItemParam(itemBtn.logic.id);

        if (itemParam.clickCb != null)
        {
            itemParam.clickCb.Invoke();
        }
        else
        {
            TopTextInfoLogic.show(itemParam?.title);    
        }
    }
    
    /// <summary>
    /// 获取功能按钮数据
    /// </summary>
    /// <param name="id"></param>
    /// <returns></returns>
    public ItemFuncItemParam getItemFuncItemParam(int id)
    {
        foreach (var item in leftFuncBtnList)
        {
            if (item.id == id)
            {
                return item;
            }
        }
        
        foreach (var item in rightFuncBtnList)
        {
            if (item.id == id)
            {
                return item;
            }
        }
        
        return null;
    }
    
    /// <summary>
    /// 初始化功能按钮数据
    /// </summary>
    public void initFuncBtnData()
    {
        // 邀请有礼
        leftFuncBtnList.Add(new ItemFuncItemParam()
        {
            id = 1,
            icon = "ui://qqeb7ivjrdoxoy1okw",
            title = ConstantUtils.inviteTxt,
        });
        
        // 游戏圈
        leftFuncBtnList.Add(new ItemFuncItemParam()
        {
            id = 2,
            icon = "ui://qqeb7ivjrdoxoy1okx",
            title = ConstantUtils.gameHubTxt,
        });
        
        // 礼盒放送
        leftFuncBtnList.Add(new ItemFuncItemParam()
        {
            id = 3,
            icon = "ui://qqeb7ivjrdoxoy1oky",
            title = ConstantUtils.giftTxt,
        });
        
        // 任务
        rightFuncBtnList.Add(new ItemFuncItemParam()
        {
            id = 4,
            icon = "ui://qqeb7ivjrdoxoy1oks",
            title = ConstantUtils.taskTxt,
            clickCb = () =>
            {
                BoardTaskLogic.show();
            },
            redPointType = GRedPointType.Richang,
        });
        
        // 挑战赛
        rightFuncBtnList.Add(new ItemFuncItemParam()
        {
            id = 5,
            icon = "ui://qqeb7ivjrdoxoy1okt",
            title = ConstantUtils.challengeTxt,
            redPointType = GRedPointType.Championship,
        });
    }
    
    /// <summary>
    /// 左侧功能按钮
    /// </summary>
    public void refreshLeftFuncBtnList()
    {
        var showBtnList = getShowFuncBtnList(leftFuncBtnList);
        refreshBtnList(showBtnList, model.contentComp.leftFuncBtnList);
    }
    
    /// <summary>
    /// 右侧功能按钮
    /// </summary>
    public void refreshRightFuncBtnList()
    {
        var showBtnList = getShowFuncBtnList(rightFuncBtnList);
        refreshBtnList(showBtnList, model.contentComp.rightFuncBtnList);
    }

    /// <summary>
    /// 刷新列表
    /// </summary>
    /// <param name="btnList"></param>
    /// <param name="list"></param>
    public void refreshBtnList(List<ItemFuncItemParam> btnList, GList list)
    {
        list.itemRenderer = (index, item) =>
        {
            var itemParam = btnList[index];
            var itemBtn = item as ItemFuncBtn;
            itemBtn.icon = itemParam.icon;
            itemBtn.title = itemParam.title;
            itemBtn.logic.id = itemParam.id;
            if (itemParam.redPointType > 0)
            {
                itemBtn.redPointComp.logic.initRed(itemParam.redPointType);
            }
        };
        list.numItems = btnList.Count;
        list.ResizeToFit();
    }
    
    /// <summary>
    /// 判断是否显示功能按钮
    /// </summary>
    /// <param name="btnList"></param>
    /// <returns></returns>
    public List<ItemFuncItemParam> getShowFuncBtnList(List<ItemFuncItemParam> btnList)
    {
        var showBtnList = new List<ItemFuncItemParam>();
        foreach (var item in btnList)
        {
            if (item.id == 1) // 邀请有礼
            {
                showBtnList.Add(item);
            }
            else if (item.id == 2) // 游戏圈
            {
                showBtnList.Add(item);
            }
            else if (item.id == 3) // 礼盒放送
            {
                showBtnList.Add(item);
            }
            else if (item.id == 4) // 任务
            {
                showBtnList.Add(item);
            }
            else if (item.id == 5) // 挑战赛
            {
                showBtnList.Add(item);
            }
        }

        return showBtnList;
    }
}

public class ItemFuncItemParam
{
    // id
    public int id;
    // 图片地址
    public string icon;
    // 标题
    public string title;
    // 点击
    public Action clickCb;
    // 红点类型
    public int redPointType;
}