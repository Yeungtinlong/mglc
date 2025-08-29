/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System.Collections.Generic;
using ShineEngine;
using FairyGUI;
using FairyGUI.Utils;

public partial class ItemBattleRoleGroupLogic : ItemLogic
{
    private Dictionary<int, Dictionary<int, ItemBattleRole>> _itemRoleDictionary = new();

    public override void onBindUIEvent()
    {
        base.onBindUIEvent();
    }

    public override void onShow()
    {
        // Ctrl.log("[ItemBattleRoleGroup] model 显示完成 ...");
    }

    /// <summary>
    /// 单位初始化事件
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    public void onEventInit(long serialId, BattlePlayerEventData playerEventData)
    {
        if (playerEventData.posStationIndex > 5)
        {
            return;
        }

        var dyBattleData = DYBattleData.serialData(serialId);
        var data = playerEventData.npcType == NPCType.hero
            ? dyBattleData.heroStateDataSMap
            : dyBattleData.monsterStateDataSMap;

        if (!_itemRoleDictionary.ContainsKey(playerEventData.npcType))
        {
            _itemRoleDictionary.Add(playerEventData.npcType, new());
        }

        var itemRoleDic = _itemRoleDictionary[playerEventData.npcType];
        if (!itemRoleDic.ContainsKey(playerEventData.posStationIndex))
        {
            var itemRole = createItemRole(data[playerEventData.posStationIndex]);
            itemRoleDic.Add(playerEventData.posStationIndex, itemRole);
        }

        itemRoleDic[playerEventData.posStationIndex].logic.onEventInit(serialId, playerEventData);
    }


    /// <summary>
    /// 加载所有单位
    /// </summary>
    /// <param name="serialID"></param>
    public void loadRole(long serialID)
    {
        var dyBattle = DYBattleData.serialData(serialID);

        dyBattle.heroStateDataSMap.forEach((int key, BattlePlayerEventRunData playerEventRunData) =>
        {
            if (playerEventRunData.posStationIndex <= 5)
            {
                if (!_itemRoleDictionary.ContainsKey(playerEventRunData.npcType))
                {
                    _itemRoleDictionary.Add(playerEventRunData.npcType, new());
                }

                if (!_itemRoleDictionary[playerEventRunData.npcType].ContainsKey(playerEventRunData.posStationIndex))
                {
                    _itemRoleDictionary[playerEventRunData.npcType].Add(playerEventRunData.posStationIndex,
                        createItemRole(playerEventRunData));
                }
                else
                {
                    _itemRoleDictionary[playerEventRunData.npcType][playerEventRunData.posStationIndex].logic
                        .refreshRole(playerEventRunData, 300);
                }
            }
        });

        dyBattle.monsterStateDataSMap.forEach((int key, BattlePlayerEventRunData playerEventRunData) =>
        {
            if (playerEventRunData.posStationIndex <= 5)
            {
                if (!_itemRoleDictionary.ContainsKey(playerEventRunData.npcType))
                {
                    _itemRoleDictionary.Add(playerEventRunData.npcType, new());
                }

                if (!_itemRoleDictionary[playerEventRunData.npcType].ContainsKey(playerEventRunData.posStationIndex))
                {
                    _itemRoleDictionary[playerEventRunData.npcType].Add(playerEventRunData.posStationIndex,
                        createItemRole(playerEventRunData));
                }
                else
                {
                    _itemRoleDictionary[playerEventRunData.npcType][playerEventRunData.posStationIndex].logic
                        .refreshRole(playerEventRunData, 300);
                }
            }
        });
    }


    /// <summary>
    /// 创建一个角色
    /// </summary>
    /// <param name="eventRunData"></param>
    public ItemBattleRole createItemRole(BattlePlayerEventRunData eventRunData)
    {
        ItemBattleRole ItemBattleRole = UIPackage.CreateObject("LayerBattle", "ItemBattleRole") as ItemBattleRole;
        model.AddChild(ItemBattleRole);

        ItemBattleRole.logic.refreshRole(eventRunData, 300);
        return ItemBattleRole;
    }

    /// <summary>
    /// 战斗移动状态更新位置
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="dt"></param>
    public void battleMoveSatteUpdatePos(long serialID, int dt)
    {
        foreach (var itemRoleDic in _itemRoleDictionary.Values)
        {
            foreach (var itemRole in itemRoleDic.Values)
            {
                itemRole.logic.battleMoveSatteUpdatePos(serialID, dt);
            }
        }
    }

    /// <summary>
    /// 播放动画
    /// </summary>
    /// <param name="animName"></param>
    public void playRoleAllAnim(string animName, bool loop = false)
    {
        foreach (var itemRoleDic in _itemRoleDictionary.Values)
        {
            foreach (var itemRole in itemRoleDic.Values)
            {
                itemRole.logic.playAnim(animName, loop);
            }
        }
    }

    /// <summary>
    /// 获取战场上某个角色
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    /// <returns></returns>
    public ItemBattleRole getRoleItem(long serialId, BattlePlayerEventData playerEventData)
    {
        return getRoleItem(playerEventData.npcType, playerEventData.posStationIndex);
    }

    /// <summary>
    /// 获取战场上某个角色
    /// </summary>
    /// <param name="serialId"></param>
    /// <param name="playerEventData"></param>
    /// <returns></returns>
    public ItemBattleRole getRoleItem(int npcType, int posStationIndex)
    {
        if (_itemRoleDictionary.ContainsKey(npcType) &&
            _itemRoleDictionary[npcType].ContainsKey(posStationIndex))
        {
            return _itemRoleDictionary[npcType][posStationIndex];
        }

        return null;
    }

    /// <summary>
    /// 清理角色
    /// </summary>
    public void clearRole()
    {
        foreach (var itemRoleDic in _itemRoleDictionary.Values)
        {
            foreach (var itemRole in itemRoleDic.Values)
            {
                itemRole.logic.clearRole();
            }
        }
    }
}