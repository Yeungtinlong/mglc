/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerTurretData : IShowData
{

}
public partial class LayerTurretLogic : BaseLogic
{
    private static LayerTurretLogic _logic;
    public static LayerTurretLogic logic => _logic;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;
    }
}