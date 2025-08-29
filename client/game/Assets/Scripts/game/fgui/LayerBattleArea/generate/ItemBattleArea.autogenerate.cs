/** This is an automatically generated class by FairyGUI. Please do not modify it. **/

using System;
using FairyGUI;
using FairyGUI.Utils;
using UnityEngine;
using ShineEngine;

public class ItemBattleArea : BaseItemModel
{

    public class KEYS
    {
        public const string none = "none";
        public const string place2 = "place2";
        public const string place3 = "place3";
        public static SMap < string, string > uuidDict = new SMap<string, string>(3)
        {
            { "none", "ui://vimqab4gaiquj" },
            { "place2", "ui://vimqab4gaiquk" },
            { "place3", "ui://vimqab4gaiqur" }
        };
        public static void registFGUI()
        {
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.none], () => new ItemBattleArea(KEYS.none));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.place2], () => new ItemBattleArea(KEYS.place2));
            UIObjectFactory.SetPackageItemExtension(uuidDict[KEYS.place3], () => new ItemBattleArea(KEYS.place3));
        }
    }
    public static string URL(string subModelName = KEYS.none)
    {
        return KEYS.uuidDict[subModelName];
    }
    public ItemBattleAreaLogic logic => (ItemBattleAreaLogic) _logic;

    public ItemBattleAreaNode node1;
    public ItemBattleAreaNode node2;
    public ItemBattleAreaNode node3;
    public ItemBattleAreaNode node4;
    public ItemBattleAreaNode node5;
    public ItemBattleAreaNode node6;
    public ItemBattleAreaNode node7;
    public ItemBattleAreaNode node8;
    public ItemBattleAreaNode node9;
    public ItemBattleAreaNode node10;
    public GImage tree1;
    public GImage tree2;
    public GImage bg1;
    public GImage bg2;
    public GList heroList;

    public ItemBattleArea(string subName) : base(subName)
    {
        _logic = new ItemBattleAreaLogic(subName);
        _logic.bindModel(this);
        GameC.fgui.addItemLogic((ItemLogic)_logic);
    }

    public override void Dispose()
    {
        GameC.fgui.removeItemLogic(logic);
        logic.dispose();
        base.Dispose();
    }

    public override void ConstructFromXML(FairyGUI.Utils.XML xml)
    {
        base.ConstructFromXML(xml);

        try
        {
            if (subName == KEYS.none)
            {
                node1 = (ItemBattleAreaNode)GetChildAt(1);
                node2 = (ItemBattleAreaNode)GetChildAt(2);
                node3 = (ItemBattleAreaNode)GetChildAt(3);
                node4 = (ItemBattleAreaNode)GetChildAt(4);
                node5 = (ItemBattleAreaNode)GetChildAt(5);
                node6 = (ItemBattleAreaNode)GetChildAt(6);
                node7 = (ItemBattleAreaNode)GetChildAt(7);
                node8 = (ItemBattleAreaNode)GetChildAt(8);
                node9 = (ItemBattleAreaNode)GetChildAt(9);
                node10 = (ItemBattleAreaNode)GetChildAt(10);
                tree1 = (GImage)GetChildAt(11);
                tree2 = (GImage)GetChildAt(12);
                bg1 = (GImage)GetChildAt(13);
                bg2 = (GImage)GetChildAt(14);
                heroList = (GList)GetChildAt(15);
            }
            else if (subName == KEYS.place2)
            {
                node1 = (ItemBattleAreaNode)GetChildAt(1);
                node2 = (ItemBattleAreaNode)GetChildAt(2);
                node3 = (ItemBattleAreaNode)GetChildAt(3);
                node4 = (ItemBattleAreaNode)GetChildAt(4);
                node5 = (ItemBattleAreaNode)GetChildAt(5);
                node6 = (ItemBattleAreaNode)GetChildAt(6);
                node7 = (ItemBattleAreaNode)GetChildAt(7);
                node8 = (ItemBattleAreaNode)GetChildAt(8);
                node9 = (ItemBattleAreaNode)GetChildAt(9);
                node10 = (ItemBattleAreaNode)GetChildAt(10);
                tree1 = (GImage)GetChildAt(11);
                tree2 = (GImage)GetChildAt(12);
                bg1 = (GImage)GetChildAt(13);
                bg2 = (GImage)GetChildAt(14);
                heroList = (GList)GetChildAt(15);
            }
            else if (subName == KEYS.place3)
            {
                node1 = (ItemBattleAreaNode)GetChildAt(1);
                node2 = (ItemBattleAreaNode)GetChildAt(2);
                node3 = (ItemBattleAreaNode)GetChildAt(3);
                node4 = (ItemBattleAreaNode)GetChildAt(4);
                node5 = (ItemBattleAreaNode)GetChildAt(5);
                node6 = (ItemBattleAreaNode)GetChildAt(6);
                node7 = (ItemBattleAreaNode)GetChildAt(7);
                node8 = (ItemBattleAreaNode)GetChildAt(8);
                node9 = (ItemBattleAreaNode)GetChildAt(9);
                node10 = (ItemBattleAreaNode)GetChildAt(10);
                tree1 = (GImage)GetChildAt(11);
                tree2 = (GImage)GetChildAt(12);
                bg1 = (GImage)GetChildAt(13);
                bg2 = (GImage)GetChildAt(14);
                heroList = (GList)GetChildAt(15);
            }
        }
        catch (Exception e)
        {
            Ctrl.errorLog("[解析FGUI错误] 尝试重新导出fgui到unity项目");
        }
        logic.name = this.name;
        _logic.show();
    }

    /** 创建对象 */
    public static ItemBattleArea create(string subModelName = ItemBattleArea.KEYS.none)
    {
        string uuid = ItemBattleArea.URL(subModelName);
        if (string.IsNullOrEmpty(uuid))
        {
            Ctrl.errorLog("[ItemBattleArea.create] 找不到 指定 model ：" + subModelName);
            return null;
        }
        return UIPackage.CreateObjectFromURL(uuid) as ItemBattleArea;
    }

}

public partial class ItemBattleAreaLogic : ItemLogic
{

    /** 模块类型从定义 */
    public ItemBattleArea model => (ItemBattleArea) _model;

    public ItemBattleAreaLogic(string subModelName = "none"):base("ItemBattleArea",subModelName)
    {
    }

}