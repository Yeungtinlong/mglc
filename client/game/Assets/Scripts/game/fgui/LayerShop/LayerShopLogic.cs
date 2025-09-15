/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerShopData : IShowData
{

}
public partial class LayerShopLogic : BaseLogic
{
    private static LayerShopLogic _logic;
    public static LayerShopLogic logic => _logic;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;
    }
}