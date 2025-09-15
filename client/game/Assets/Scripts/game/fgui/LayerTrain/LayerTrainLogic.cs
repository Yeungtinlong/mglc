/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class LayerTrainData : IShowData
{

}
public partial class LayerTrainLogic : BaseLogic
{
    private static LayerTrainLogic _logic;
    public static LayerTrainLogic logic => _logic;
    
    public override void onShow()
    {
        base.onShow();
        _logic = this;
    }
}