using System;
using System.Collections;
using System.Collections.Generic;
using ShineEngine;


public class AttributeChangePackage
{
    public static int getAttributeType(string key)
    {
        return GAttributeConfigEx.attributeTypeDic[key];
    }

    private ArrayList attIDArry;
    private ArrayList recordIDArry;

    public void AddAttID(int id)
    {
       if(attIDArry == null) attIDArry = new ArrayList();
       if (recordIDArry == null) recordIDArry = new ArrayList();

        attIDArry.Add(id);
    }

    public ArrayList getAttIDArry()
    {
        return attIDArry;
    }

    public bool Use(AttributePackage pg,int logUnitId,int logPosStationIndex,int logBuffId,int logNpcType)
    {
        if (attIDArry.Count == 0) return false;
        
        foreach(int id in attIDArry )
        {
            GBattleAttributesConfig tempObj = GBattleAttributesConfig.getG(id);
            if (tempObj == null)
            {
                Ctrl.errorLog("找不到 GBattleAttributesConfig 配置 key:" + id);
                continue;
            }
            var attrType = getAttributeType(tempObj.attributeType);
            var oldValue = pg[attrType];
            int serialId = pg.addAttribute(getAttributeType(tempObj.attributeType), tempObj.val);
            recordIDArry.Add(serialId);
            
#if  UNITY_EDITOR
            string sb = string.Format(
                "战斗日志: 获得buff时，buff携带的属性变化:阵营： <color=#ff0000>{0}</color>  单位id: <color=#ff0000>{1}</color> ,站位id: <color=#ff0000>{2}</color>  buffid:<color=#ffff00>{3}</color> 属性类型：{4} 属性变化前值:{5} 属性变化后值:{6}\n",
                logNpcType,logUnitId,logPosStationIndex,logBuffId,tempObj.attributeType,oldValue,pg[attrType]);
            Ctrl.log(sb);
#endif
        }

        return true;
    }

    public bool Clear(AttributePackage pg,int logUnitId,int logPosStationIndex,int logBuffId,int logNpcType)
    {
        
#if  UNITY_EDITOR
        List<double> oldValues = new List<double>();
        foreach(int id in attIDArry )
        {
            GBattleAttributesConfig tempObj = GBattleAttributesConfig.getG(id);
            if (tempObj == null)
            {
                Ctrl.errorLog("找不到 GBattleAttributesConfig 配置 key:" + id);
                continue;
            }

            var attrType = getAttributeType(tempObj.attributeType);
            oldValues.Add(pg[attrType]);
        }
#endif
        
        
        foreach(int id in recordIDArry)
        {
            pg.removeAttribute(id);
        }
        
#if  UNITY_EDITOR
        int index = 0;
        foreach(int id in attIDArry )
        {
            GBattleAttributesConfig tempObj = GBattleAttributesConfig.getG(id);
            if (tempObj == null)
            {
                Ctrl.errorLog("找不到 GBattleAttributesConfig 配置 key:" + id);
                continue;
            }
            var attrType = getAttributeType(tempObj.attributeType);
            var oldValue = oldValues[index];
            index++;
            
            string sb = string.Format(
                "战斗日志: 移除buff时，buff携带的属性变化:阵营： <color=#ff0000>{0}</color>  单位id: <color=#ff0000>{1}</color> ,站位id: <color=#ff0000>{2}</color>  buffid:<color=#ffff00>{3}</color> 属性类型：{4} 属性变化前值:{5} 属性变化后值:{6}\n",
                logNpcType,logUnitId,logPosStationIndex,logBuffId,tempObj.attributeType,oldValue,pg[attrType]);
            Ctrl.log(sb);
        }
#endif

        // pg.showInfo("移除buff后角色属性");

        return true;
    }


}