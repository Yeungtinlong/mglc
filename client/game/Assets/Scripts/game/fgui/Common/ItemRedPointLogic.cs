using ShineEngine;

public partial class ItemRedPointLogic : ItemLogic
{
    // 红点Id
    int redPonit = 0;
    
    // 标签
    string tag = "";
    
    public override void onShow()
    {
        if (model.data != null&& model.data.ToString()!="") {
            var strs = model.data.ToString().Split(",");
            int id = int.Parse(strs[0]);
            string tag = "";
            if (strs.Length > 1)
                tag = strs[1];
            initRed(id, tag);
        }
    }

    /// <summary>
    /// 设置红点是否可见
    /// </summary>
    /// <param name="visible"></param>
    public void setVisible(bool visible = false)
    {
        model.visible = visible;
    }
    
    /// <summary>
    /// 初始化红点
    /// </summary>
    /// <param name="id">红点Id</param>
    /// <param name="tag">标签</param>
    public void initRed(int id, string tag="") {
        redPonit = id;
        this.tag = tag;
        if (tag == "")
            model.visible = UserSystemUtils.getRedPosition(redPonit).isRed;
        else
            model.visible = UserSystemUtils.getRedPosition(redPonit).getRedPositionNum(tag) > 0;
    }
    
    [BindSysEvent]
    public void onEventRedData(EventSetRedPointData evt)
    {
        if (evt.id != redPonit)
            return;
        
        if(tag == "")
            model.visible = UserSystemUtils.getRedPosition(redPonit).isRed;
        else
            model.visible = UserSystemUtils.getRedPosition(redPonit).getRedPositionNum(tag) > 0;
    }
}