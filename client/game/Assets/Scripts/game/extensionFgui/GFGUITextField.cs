using FairyGUI.Utils;
using UnityEngine;

public class GFGUITextField :FGUITextField
{
    public override void Setup_BeforeAdd(ByteBuffer buffer, int beginPos)
    {
        base.Setup_BeforeAdd(buffer, beginPos);

        if (this.strokeColor != null)
        {
            Color color = this.strokeColor;
            color.a = 0.8F;
            this.strokeColor = color;
        }
    }
}