/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class ItemFloatingTextLogic : ItemLogic, IAssetsPoolObject
{
    int tmpIndex1 = 0;
    int tmpIndex2 = 0;
    int tmpIndex3 = 0;
    int tmpIndex4 = 0;
    private int tmpIndex5 = 0;

    public string key { get; set; }

    public void onUse(AssetsObjectPool pool)
    {
        model.enabled = true;
    }

    public void clear()
    {
        model.enabled = false;
    }

    public void onDestroy()
    {
        model.Dispose();
    }


    public void playFGUIAction(Vector2 srcPos, bool isCrit, float speed, Action overFunc)
    {
        model.reset.Play();
        model.floatAni2.Play(() => { overFunc?.Invoke(); });
    }

    public void playTweenAction(Vector2 srcPos, bool isCrit, float speed, Action overFunc, int maxHeight = 280)
    {
        model.reset.Play();
        var randDisPos = new Vector2(0, -90);
        srcPos += new Vector2(-30, 0);
        // var randDisPos = new Vector2(LGCRandom.random(-40, 40), -200);
        var middlePos = srcPos + randDisPos * 0.6f;
        var endPos = srcPos + randDisPos;
        model.position = srcPos;
        var scale = 1.25f;
        if (isCrit)
        {
            scale = 2;
            model.scale = new Vector2(scale, scale);
        }
        else
        {
            model.scale = new Vector2(scale, scale);
        }

        if (tmpIndex5 > 0)
        {
            removeTimeOutFunc(tmpIndex5, false);
            tmpIndex5 = 0;
        }

        if (tmpIndex4 > 0)
        {
            Tween.normal.kill(tmpIndex4);
            tmpIndex4 = 0;
        }

        if (tmpIndex3 > 0)
        {
            Tween.normal.kill(tmpIndex3);
            tmpIndex3 = 0;
        }

        if (tmpIndex2 > 0)
        {
            Tween.vector2.kill(tmpIndex2);
            tmpIndex2 = 0;
        }

        if (tmpIndex1 > 0)
        {
            Tween.vector2.kill(tmpIndex1);
            tmpIndex1 = 0;
        }

        model.alpha = 1;
        tmpIndex5 = addTimeOutFunc(() =>
        {
            tmpIndex4 = 0;
            tmpIndex4 = Tween.normal.create(scale, 0.8f, (int) (200 / speed), (scale2) =>
            {
                if (IsDisposed())
                {
                    return;
                }

                model.scale = new Vector2(scale2, scale2);
            }, () => { tmpIndex4 = 0; });


            tmpIndex1 = 0;
            tmpIndex2 = 0;
            tmpIndex3 = 0;
            tmpIndex1 = Tween.vector2.create(srcPos, middlePos, (int) (200.0f / speed),
                (Vector2 value) =>
                {
                    if (IsDisposed())
                    {
                        return;
                    }

                    model.position = value;
                },
                (() =>
                {
                    tmpIndex1 = 0;
                    if (!IsDisposed())
                    {
                        tmpIndex2 = Tween.vector2.create(middlePos, endPos, (int) (500.0f / speed),
                            (Vector2 value) =>
                            {
                                tmpIndex2 = 0;
                                if (!IsDisposed())
                                {
                                    model.position = value;
                                }
                            });
                        tmpIndex3 = Tween.normal.create(1, 0, (int) (500.0f / speed),
                            (float value) => { model.alpha = value; },
                            () =>
                            {
                                tmpIndex3 = 0;
                                overFunc();
                            });
                    }
                }));
        }, 150);
    }

    public override void onDisable()
    {
        base.onDisable();
        if (tmpIndex1 != 0) Tween.normal.kill(tmpIndex1);
        if (tmpIndex2 != 0) Tween.vector2.kill(tmpIndex2);
        if (tmpIndex3 != 0) Tween.normal.kill(tmpIndex3);
        if (tmpIndex4 != 0) Tween.normal.kill(tmpIndex4);
        if (tmpIndex5 != 0) removeTimeOutFunc(tmpIndex5, false);
    }
}