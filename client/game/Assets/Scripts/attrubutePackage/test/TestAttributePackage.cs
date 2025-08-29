//
// using System;
// using System.Collections;
// // public class AttributeItemData
// // {
// //     public int tag;
// //     public float srcValue;
// // }
//
// // public class EnumAttrbuteMergeCalcType
// // {
// //     public const string mulValue = "mulValue"; //乘改变当前值
// //     public const string addValue = "addValue"; //加改变当前值
// //     public const string subValue = "subValue"; //减改变当前值
// //     public const string mulMax = "mulMax"; //乘法最大值
// //     public const string addMax = "addMax"; //加法最大值
// // }
//
// /// <summary>
// /// 关联属性关联类型 TODO:修改到配置表
// /// </summary>
// // public class EnumAttributeLinkType
// // {
// //     public const string own = "own";
// //     public const string other = "other";
// // }
// public class TestAttributePackage
// {
//
//     
//
//     public static void test1()
//     {
//         AttributePackage pkg = new AttributePackage("测试1");
//
//         System.Diagnostics.Stopwatch stop = new System.Diagnostics.Stopwatch();
//         stop.Start();//计算任务完成速度
//
//         int index = 0;
//         for (; index < 1; index++)
//         {
//             
//             // int hp1SerialID = pkg.addAttribute(GAttributeType.Hp, 100);
//             // pkg.showInfo("添加100生命值");
//
//             //int hp2SerialID = pkg.addAttribute(GAttributeType.Hp, 120);
//             //pkg.showInfo("添加120生命值");
//
//             //int hp3SerialID = pkg.addAttribute(GAttributeType.Hp, 90);
//             //pkg.showInfo("添加90生命值");
//
//             // int hpActionSerialID = pkg.addAction(GAttributeType.Hp,AttributePackage.EnumAttributesAction.MUL, 2);
//             // pkg.showInfo("添加 2 倍 生命值");
//
//             // int attSerialID = pkg.addAttribute(GAttributeType.Atk, 100);
//             //pkg.showInfo("添加100攻击");
//                 
//              //int attUpSerialID = pkg.addAttribute(GAttributeType.AtkUp, 2);
//             //pkg.showInfo("添加攻击倍率2");
//             
//             // int addAtkSerialID = pkg.addAction(GAttributeType.Atk, AttributePackage.EnumAttributesAction.ADD, 22);
//             //pkg.showInfo("添加属性动作 add 22");
//
//             // int attSerialID2 = pkg.addAttribute(GAttributeType.Atk, 11);
//            // pkg.showInfo("添加攻击力11");
//                 
//             // int mulAtkSerialID = pkg.addAction(GAttributeType.Atk, AttributePackage.EnumAttributesAction.MUL, 2);
//             //pkg.showInfo("添加属性动作 mul 2");
//                 
//             // pkg.removeAction(GAttributeType.Atk,addAtkSerialID);
//             //pkg.showInfo("移除动作22");
//                 
//             // pkg.removeAction(GAttributeType.Atk,mulAtkSerialID);
//             //pkg.showInfo("移除属性动作 mul 2");
//
//             // pkg.removeAttribute(attSerialID);
//             //pkg.showInfo("移除100攻击力");
//
//             // pkg.removeAttribute(attSerialID2);
//             //pkg.showInfo("移除攻击力11");
//                 
//             // pkg.removeAttribute(attUpSerialID);
//             //pkg.showInfo("移除atkUp属性2");
//             
//             
//             //pkg.removeAttribute(hp2SerialID);
//             //pkg.showInfo("移除生命值 120");
//             
//             //pkg.removeAttribute(hp3SerialID);
//             //pkg.showInfo("移除生命值 90");
//             
//             //pkg.removeAction(GAttributeType.Hp,hpActionSerialID);
//             //pkg.showInfo("移除生命值动作 2");
//
//             //pkg.removeAttribute(hp1SerialID);
//             //pkg.showInfo("移除生命值 100");
//
//         }
//                 
//         stop.Stop();
//
//         Ctrl.log("[test1] 消耗时间：" + stop.Elapsed);
//     }
//
//     /// <summary>
//     /// dph计算测试
//     /// </summary>
//     public static void test2()
//     {
//         Ctrl.log("===============================================");
//
//         AttributePackage pkg1 = new AttributePackage("DPH-1");
//         AttributePackage pkg2 = new AttributePackage("DPH-2");
//
//         System.Diagnostics.Stopwatch stop = new System.Diagnostics.Stopwatch();
//         stop.Start();//计算任务完成速度
//
//         int index = 0;
//         for (; index < 1; index++)
//         {
//             pkg1.addAttribute(GAttributeType.Hp, 1000);
//             pkg1.addAttribute(GAttributeType.Crit, 1);
//             //pkg1.addAttribute(GAttributeType.Toughness, 0.2f);
//             // pkg1.addAttribute(GAttributeType.Hit, 0.8f);
//             //pkg1.addAttribute(GAttributeType.Dodge, 0.3f);
//             
//             pkg2.addAttribute(GAttributeType.Hp, 1000);
//             pkg2.addAttribute(GAttributeType.Crit, 1);
//             //pkg2.addAttribute(GAttributeType.Toughness, 0.5f);
//             // pkg2.addAttribute(GAttributeType.Hit, 0.9f);
//             //pkg2.addAttribute(GAttributeType.Dodge, 0.8f);
//             
//             pkg1.showInfo("pkg1 - 前");
//             pkg2.showInfo("pkg2 - 前");
//
//             bool[] opposeFlags = new bool[size];
//             
//             //忽略任性的影响
//             // opposeFlags[GAttributeType.Toughness] = true;
//             
//             AttributePackage.handleOpposeMerge(pkg1,pkg2,(() =>
//             {
//                 pkg1.showInfo("pkg1");
//                 pkg2.showInfo("pkg2");
//             }),AttributePackage.EnumAttributeOpposeMargeType.all,opposeFlags);
//             
//             pkg1.showInfo("pkg1 - 后");
//             pkg2.showInfo("pkg2 - 后");
//         }
//         stop.Stop();
//         Ctrl.log("[test1] 消耗时间：===============================================" + stop.Elapsed);
//     }
// }
//
//
//
//
// //把多个加成属性表里的条目合并到属性包里，不用的时候移除掉
