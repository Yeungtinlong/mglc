using System;
using ShineEngine;

public class GConfigControl : ConfigControl
{
    /** 当前数据版本号 */
    public override int getDBDataVersion()
    {
        return 1;
    }
}