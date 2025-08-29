using ShineEngine;

public class GBattleTimeLinePointConfigEx : IConfigEx
{
    public static SMap<int, float[]> createDamagePointIDMap = new SMap<int, float[]>();

    public static SMap<int, string> playEffectPointIDMap = new SMap<int, string>();

    public void onInit()
    {
        var pointCfgs = GBattleTimeLinePointConfig.getGDic();
        pointCfgs.forEach((id, cfg) =>
        {
            if (cfg.Name == "createDamage")
            {
                float[] attr = new float[4];
                for (var i = 0; i < cfg.paramArr.Length; i += 2)
                {
                    float val = float.Parse(cfg.paramArr[i + 1]);
                    if (cfg.paramArr[i] == "all")
                    {
                        attr[GAttributeType.Physics - GAttributeType.Physics] = val;
                        attr[GAttributeType.Fire - GAttributeType.Physics] = val;
                        attr[GAttributeType.Ice - GAttributeType.Physics] = val;
                        attr[GAttributeType.Poison - GAttributeType.Physics] = val;
                        break;
                    }
                    else if (cfg.paramArr[i] == "physics")
                    {
                        attr[GAttributeType.Physics - GAttributeType.Physics] = val;
                    }
                    else if (cfg.paramArr[i] == "fire")
                    {
                        attr[GAttributeType.Fire - GAttributeType.Physics] = val;
                    }
                    else if (cfg.paramArr[i] == "ice")
                    {
                        attr[GAttributeType.Ice - GAttributeType.Physics] = val;
                    }
                    else if (cfg.paramArr[i] == "poison")
                    {
                        attr[GAttributeType.Poison - GAttributeType.Physics] = val;
                    }
                    else
                    {
                        Ctrl.errorLog("[GBattleTimeLinePointConfigEx] createDamage解析失败！属性：" + cfg.paramArr[i]);
                        break;
                    }
                }

                createDamagePointIDMap.put(id, attr);
            }
            else if (cfg.Name == "playSightEffectOnDefender")
            {
                if (cfg.paramArr != null && cfg.paramArr.Length > 0)
                {
                    playEffectPointIDMap.put(id, cfg.paramArr[0]);
                }
            }
        });
    }
}