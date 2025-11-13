using UnityEngine;

/// <summary>
/// 章节
/// </summary>
public partial class LayerMainLogic
{
    public int curChapterId = 0;
    public int minChapterId;
    public int maxChapterId;
    public void onChapterBindUIEvent()
    {
        // 向左箭头
        model.contentComp.leftArrowBtn.onClick.Set(() =>
        {
            onChapterArrow(-1);
        });
        
        // 向右箭头
        model.contentComp.rightArrowBtn.onClick.Set(() =>
        {
            onChapterArrow(1);
        });
        
        // 发车
        model.goBtn.onClick.Set(onGo);
        
        // 前往最新章节
        model.goChapterBtn.onClick.Set(goNewChapterBtn);
        
        // 说明
        model.contentComp.explainBtn.onClick.Set(() =>
        {
            BoardLevelMonsterInfoLogic.show(new BoardLevelMonsterInfoData()
            {
                chapter = AdventureSystemUtils.curChapterId,
                level = AdventureSystemUtils.curLevelId,
            });
        });
        
        minChapterId = AdventureSystemUtils.minChapterId;
        maxChapterId = AdventureSystemUtils.maxShowChapterId;
    }

    /// <summary>
    /// 切换到战斗动画
    /// </summary>
    public void playEntryChapterAni()
    {
        addTimeOutFunc(() =>
        {
            playEntryAni();
        }, 100);
    }
    
    /// <summary>
    /// 刷新章节UI
    /// </summary>
    public void refreshChapterUI()
    {
        curChapterId = AdventureSystemUtils.curChapterId;
        var curLevelId = AdventureSystemUtils.curLevelId;
        var chapterConfig = GChapterConfig.getG(curChapterId);
        var levelNum = AdventureSystemUtils.getLevelNum(curLevelId);
        model.contentComp.titleLb.text = curChapterId + "-" + levelNum + "  " + GLanguageConfig.getText(chapterConfig.desc);

        // 显示章节等级
        showChapterLevel();
        
        // 章节图标
        refreshChapterIconUI();
        
        // 显示章节关卡奖励
        showChapterLevelReward();

        // 发车状态
        refreshGoBtnState();
        
        // 前往最新章节
        refreshGoNewChapter();
        
        // 左右箭头状态
        refreshArrowState();
        
        // 左右箭头红点
        refreshArrowRedPoint();
    }
    
    /// <summary>
    /// 显示章节等级
    /// </summary>
    public void showChapterLevel()
    {
        // 最大解锁关卡Id
        var maxUnlockLevelId = AdventureSystemUtils.nextLevelId;
        var chapterConfig = GChapterConfig.getG(curChapterId);
        model.contentComp.levelList.itemRenderer = (index, item) =>
        {
            var itemLevel = item as ItemChapterLevelBtn;
            var level = chapterConfig.level[index];
            itemLevel.logic.level = level;
            itemLevel.level1Lb.text = (index + 1).ToString();
            itemLevel.level2Lb.text = (index + 1).ToString();
            itemLevel.level3Lb.text = (index + 1).ToString();
            itemLevel.level4Lb.text = (index + 1).ToString();
            itemLevel.level5Lb.text = (index + 1).ToString();
            
            // 未通过
            if (level > maxUnlockLevelId)
            {
                itemLevel.stateController.selectedIndex = 4;
                itemLevel.redPointComp.visible = false;
                return;
            }
            
            var itemData = AdventureSystemUtils.getLevelItemData(level);
            var star = itemData == null ? 0 : itemData.star;
            var rewardStar = itemData == null ? 0 : itemData.rewardStar;
            
            if (level == maxUnlockLevelId)
            {
                itemLevel.redPointComp.visible = false;
            }
            else
            {                
                // 几星通过
                itemLevel.starList.itemRenderer = (index, item) =>
                {
                    var itemStar = item as ItemStar;
                    itemStar.stateController.selectedIndex = index + 1 <= star ? 1 : 0;
                };
                itemLevel.starList.numItems = 3;
                
                itemLevel.redPointComp.visible = star > 0 && star > rewardStar;
            }

            if (star == 3)
            {
                itemLevel.stateController.selectedIndex = level == AdventureSystemUtils.curLevelId ? 3 : 2;    
            }
            else
            {
                itemLevel.stateController.selectedIndex = level == AdventureSystemUtils.curLevelId ? 1 : 0;
            }
        };
        model.contentComp.levelList.numItems = chapterConfig.level.Length;
    }

    /// <summary>
    /// 刷新章节图标UI
    /// </summary>
    public void refreshChapterIconUI()
    {
        model.contentComp.chapterIconComp.stateController.selectedIndex =
            curChapterId > AdventureSystemUtils.nextChapterId ? 0 : 1;
    }
    
    /// <summary>
    /// 显示章节关卡奖励
    /// </summary>
    public void showChapterLevelReward()
    {
        var level = AdventureSystemUtils.curLevelId;
        var itemData = AdventureSystemUtils.getLevelItemData(level);
        var star = itemData == null ? 0 : itemData.star;
        var rewardStar = itemData == null ? 0 : itemData.rewardStar;
        model.contentComp.rewardList.itemRenderer = (index, item) =>
        {
            var itemReward = item as ItemMainLevelPass;
            itemReward.stateController.selectedIndex = index + 1 <= star ? 1 : 0;
            itemReward.descLb.text = GLanguageConfig.getText("tongguan" + (index + 1));
            itemReward.redPointComp.visible = index + 1 <= star && index + 1 > rewardStar;
            
            itemReward.onClick.Set((ctx) =>
            {
                ctx.StopPropagation();
                
                // 已通过
                if (itemReward.stateController.selectedIndex == 1)
                {
                    if (itemReward.redPointComp.visible)
                    {
                        var chapterEvt = EventChapterData.create();
                        chapterEvt.type = chapterEvt.receiveLevelRewardType();
                        chapterEvt.level = level;
                        chapterEvt.dispatch(() =>
                        {
                            if (chapterEvt.code == ErrorCode.ERROR_CODE_OK)
                            {
                                refreshChapterUI();

                                if (chapterEvt.rewardList.Count > 0)
                                {
                                    BoardRewardGetLogic.show(new BoardRewardGetData()
                                    {
                                        rewardList = chapterEvt.rewardList
                                    });    
                                }
                            }
                            else
                            {
                                TopTextInfoLogic.show(chapterEvt.message);
                            }
                        });
                    }
                }
                else // 未通过
                {
                    var posVec = itemReward.TransformPoint(Vector2.zero, model);
                    posVec.x += itemReward.width / 2;
                    posVec.y -= 40;
                    model.contentComp.rewardInfoComp.logic.showReward(level, index + 1, posVec);
                }
            });
        };
        model.contentComp.rewardList.numItems = 3;
        if (star <= 1)
        {
            model.contentComp.proImg.width = 0;
        }
        else if (star <= 2)
        {
            model.contentComp.proImg.width = model.contentComp.proBgImg.width / 2F;
        }
        else
        {
            model.contentComp.proImg.width = model.contentComp.proBgImg.width;
        }
    }

    /// <summary>
    /// 刷新发车按钮状态
    /// </summary>
    public void refreshGoBtnState()
    {
        if (curChapterId > AdventureSystemUtils.nextChapterId)
        {
            model.goBtn.visible = false;
        }
        else
        {
            model.goBtn.visible = true;

            if (AdventureSystemUtils.curLevelId == AdventureSystemUtils.nextLevelId)
            {
                model.goBtn.text = GLanguageConfig.getText("fachele");    
            }
            else
            {
                var itemData = AdventureSystemUtils.getLevelItemData(AdventureSystemUtils.curLevelId);
                if (itemData == null || itemData.star < 3)
                {
                    model.goBtn.text = GLanguageConfig.getText("fachele");
                }
                else
                {
                    model.goBtn.text = GLanguageConfig.getText("zaicitiaozhan");
                }
            }
        }
    }
    
    /// <summary>
    /// 前往最新章节
    /// </summary>
    public void refreshGoNewChapter()
    {
        var curChapterId = AdventureSystemUtils.curChapterId;
        var nextChapterId = AdventureSystemUtils.nextChapterId;
        if (this.curChapterId > nextChapterId)
        {
            model.goChapterBtn.visible = false;
        }
        else if (curChapterId == nextChapterId)
        {
            model.goChapterBtn.visible = AdventureSystemUtils.curLevelId < AdventureSystemUtils.nextLevelId;
        }
        else
        {
            model.goChapterBtn.visible = true;
        }
        model.goChapterBtn.text = GLanguageConfig.getText("qianwangzuixin");
    }
    
    /// <summary>
    /// 刷新箭头状态
    /// </summary>
    public void refreshArrowState()
    {
        model.contentComp.leftArrowBtn.visible = curChapterId > minChapterId;
        model.contentComp.rightArrowBtn.visible = curChapterId < maxChapterId;
    }

    /// <summary>
    /// 左右箭头红点
    /// </summary>
    public void refreshArrowRedPoint()
    {
        if (curChapterId > minChapterId)
        {
            var tmpChapterId = curChapterId - 1;
            var chapterConfig = GChapterConfig.getG(tmpChapterId);
            var tmpLevel = chapterConfig.level[^1];
            model.contentComp.leftArrowBtn.redPointComp.visible = AdventureSystemUtils.isBeforeLevelCanReceive(tmpLevel);
        }
        else
        {
            model.contentComp.leftArrowBtn.redPointComp.visible = false;
        }

        if (curChapterId >= AdventureSystemUtils.nextChapterId)
        {
            model.contentComp.rightArrowBtn.redPointComp.visible = false;
        }
        else
        {
            var tmpChapterId = curChapterId + 1;
            var chapterConfig = GChapterConfig.getG(tmpChapterId);
            var tmpLevel = chapterConfig.level[0];
            model.contentComp.rightArrowBtn.redPointComp.visible = AdventureSystemUtils.isAfterLevelCanReceive(tmpLevel);
        }
    }

    /// <summary>
    /// 章节动画
    /// </summary>
    public void playChapterAni()
    {
        model.contentComp.chapterAni.invalidateBatchingEveryFrame = true;
        model.entryAni.Play();
        model.contentComp.chapterAni.Play();
    }

    public void playEntryAni()
    {
        model.entryAni.Play();
        model.contentComp.entryAni.Play();
        playChapterAni();
        model.topAni.Play();
    }
    
    /// <summary>
    /// 隐藏功能动画Item
    /// </summary>
    public void hideChapterAniItem()
    {
        model.gBottom.visible = false;
        model.contentComp.gTitle.visible = false;
        model.contentComp.gReward.visible = false;
        model.contentComp.levelList.visible = false;
    }
    
    /// <summary>
    /// 隐藏进入动画Item
    /// </summary>
    public void hideEntryAniItem()
    {
        model.contentComp.gLeftBtn.visible = false;
        model.contentComp.gRightBtn.visible = false;
        model.gTop.visible = false;
        hideChapterAniItem();
    }
    
    /// <summary>
    /// 点击箭头
    /// </summary>
    /// <param name="dir"></param>
    public void onChapterArrow(int dir)
    {
        // 隐藏章节动画
        hideChapterAniItem();
        
        curChapterId += dir;
        curChapterId = Mathf.Clamp(curChapterId, minChapterId, maxChapterId);
        var chapterConfig = GChapterConfig.getG(curChapterId);
        int tmpLevel = 0;
        if (curChapterId > AdventureSystemUtils.nextChapterId)
        {
            tmpLevel = chapterConfig.level[0];    
        }
        else if (curChapterId == AdventureSystemUtils.nextChapterId)
        {
            tmpLevel = AdventureSystemUtils.nextLevelId;
        }
        else
        {
            tmpLevel = chapterConfig.level[^1];    
        }

        goChapter(tmpLevel);
        
        playChapterAni();
    }
    
    /// <summary>
    /// 发车
    /// </summary>
    public void onGo()
    {
        // 战斗进行中
        if (DYBattleData.shareData().isUIBattleStart)
        {
            TopTextInfoLogic.show("战斗进行中");
            return;
        }

        // 未上阵任何英雄
        if (UserSystemUtils.getHeroPosList().Count <= 0)
        {
            TopTextInfoLogic.show("未上阵英雄");
            return;
        }
        
        // 是否三星通关
        var itemData = AdventureSystemUtils.getLevelItemData(AdventureSystemUtils.curLevelId);
        if (itemData != null && itemData.star == 3)
        {
            BoardLevelPerfectTipLogic.show();
            return;
        }
        
        var goEvt = EventBattleLevelGoData.create();
        goEvt.dispatch(() =>
        {
            if (goEvt.code == ErrorCode.ERROR_CODE_OK)
            {
                startBattle();
            }
            else
            {
                TopTextInfoLogic.show(GLanguageConfig.getText(goEvt.message));
            }
        });
    }

    /// <summary>
    /// 开始战斗
    /// </summary>
    public void startBattle()
    {
        DYBattleData.shareData().isUIBattleStart = true;
        UIBattleNewLogic.show();
    }
    
    /// <summary>
    /// 前往章节(指定关卡)
    /// </summary>
    /// <param name="level"></param>
    public void goChapter(int level = 0)
    {
        var chapterEvt = EventChapterData.create();
        chapterEvt.type = chapterEvt.goChapterType();
        chapterEvt.level = level;
        chapterEvt.dispatch();
    }

    /// <summary>
    /// 前往最新章节
    /// </summary>
    public void goNewChapterBtn()
    {
        hideChapterAniItem();
        goChapter(0);
        playChapterAni();
    }
}