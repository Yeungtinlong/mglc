/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using ShineEngine;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;

public partial class BoardPrayInfoData : IShowData
{
    public int prayId;
    public PrayInfo prayInfo;
    public Vector3 pos;
    public Action over;
    public Action flyInvoke;
}

public partial class BoardPrayInfoLogic : BaseLogic
{
    private bool isFly = false;

    public override void onDispose()
    {
        base.onDispose();
        if (showData.over != null)
        {
            showData.over.Invoke();
            showData.over = null;
        }
        
        if (showData.flyInvoke != null)
        {
            showData.flyInvoke.Invoke();
            showData.flyInvoke = null;
        }
    }

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
        model.maskImg.onTouchEnd.Set(flyRes);
    }

    public override void onShow()
    {
        config.isHaveMask = false;
        var prayCfg = GPrayConfig.getG(showData.prayId);
        model.itemRune.logic.refreshInfo(prayCfg, showData.prayInfo);
        model.itemRune.position = model.bornPos.position;
        model.itemRune.visible = true;
        model.itemRune.scale = new Vector2(1, 1);
        model.itemRune.onClick.Set(onPrayClick);
        model.onClick.Set(() => { flyRes(); });
        model.itemRune.newTip.visible = showData.prayInfo.isNew;
        if (showData.prayInfo.type == GEventType.Unit)
        {
            if (!showData.prayInfo.isNew)
            {
                isFly = true;
                addTimeOutFunc(() => { isFly = false; }, 1000);
            }
            else
            {
                model.continueTip.visible = false;
            }
        }
    }

    private void flyRes()
    {
        if (isFly)
        {
            return;
        }

        if (showData.flyInvoke != null)
        {
            showData.flyInvoke.Invoke();
            showData.flyInvoke = null;
        }
        isFly = true;
        model.maskImg.visible = false;
        model.continueTip.visible = false;
        model.itemRune.bgEffect.visible = false;
        Tween.vector3.create(model.bornPos.position, showData.pos, 500,
            (pos) =>
            {
                if (IsDisposed())
                {
                    return;
                }

                model.itemRune.position = pos;
            }, () =>
            {
                if (IsDisposed())
                {
                    return;
                }

                model.itemRune.visible = false;
            });
        Tween.normal.create(1, 0, 500,
            (scale) =>
            {
                if (IsDisposed())
                {
                    return;
                }

                model.itemRune.scale = new Vector2(scale, scale);
            }, () =>
            {
                if (showData.over != null)
                {
                    showData.over.Invoke();
                    showData.over = null;
                }

                if (IsDisposed())
                {
                    return;
                }

                isFly = false;
                model.itemRune.scale = new Vector2(1, 1);
                dispose();
            });
    }

    private void onPrayClick(EventContext ctx)
    {
        ctx.StopPropagation();
        if (showData.prayInfo.type == GEventType.Attr || showData.prayInfo.type == GEventType.Res ||
            showData.prayInfo.type == GEventType.HeroicPiece)
        {
            BoardPrayItemLogic.show(new BoardPrayItemData() {prayId = showData.prayId, prayInfo = showData.prayInfo});
        }
        else if (showData.prayInfo.type == GEventType.Equipment)
        {
            var equipData = EquipSystemUtils.getEquipDataByUniqueId(showData.prayInfo.equipUnoinId);
            BoardEquipDetailLogic.show(new BoardEquipDetailData() {_equipData = equipData, isHideUpgradeBtn = true});
        }
        else if (showData.prayInfo.type == GEventType.Unit && !showData.prayInfo.isNew)
        {
            BoardPrayItemLogic.show(new BoardPrayItemData() {prayId = showData.prayId, prayInfo = showData.prayInfo});
        }
    }

    [BindSysEvent]
    private void onEventCloseLayerPrayHeroData(EventCloseLayerPrayHeroData evt)
    {
        flyRes();
    }
}