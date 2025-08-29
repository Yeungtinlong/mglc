using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;

#if !NETCOREAPP
using FairyGUI;
using UnityEngine;
#endif
using ShineEngine;

public class CommonUtils
{
    /// <summary>
    /// 根据权重随机
    /// </summary>
    /// <param name="weightArr"></param>
    /// <returns></returns>
    public static int randomWeight(int[][] weightArr)
    {
        DIntData[] dataArr = new DIntData[weightArr.Length];
        for (int i = 0; i < weightArr.Length; i++)
        {
            // weightArr[i][1] 这个是权重;  weightArr[i][0] 这个是值
            dataArr[i] = DIntData.create(weightArr[i][1], weightArr[i][0]);
        }

        RandomWeightTool tool = new RandomWeightTool(dataArr);
        return tool.random();
    }

    /// <summary>
    /// 根据权重随机
    /// </summary>
    /// <param name="weightList"></param>
    /// <returns></returns>
    public static int randomWeight(List<DIntData> weightList)
    {
        RandomWeightTool tool = new RandomWeightTool(weightList.ToArray());
        return tool.random();
    }

    /// <summary>
    /// 根据权重随机(带种子)
    /// </summary>
    /// <param name="weightArr"></param>
    /// <param name="seed"></param>
    /// <returns></returns>
    public static int gRandomWeight(int[] weightArr, ref uint seed)
    {
        DIntData[] dataArr = new DIntData[weightArr.Length];
        for (int i = 0; i < weightArr.Length; i++)
        {
            dataArr[i] = DIntData.create(weightArr[i], i);
        }

        GRandomWeightTool tool = new GRandomWeightTool(dataArr);
        return tool.random(ref seed);
    }
    
    /// <summary>
    /// 根据权重随机(带种子)
    /// </summary>
    /// <param name="weightArr"></param>
    /// <param name="seed"></param>
    /// <returns></returns>
    public static int gRandomWeight(int[] weightArr, ref LGCRandom random)
    {
        DIntData[] dataArr = new DIntData[weightArr.Length];
        for (int i = 0; i < weightArr.Length; i++)
        {
            dataArr[i] = DIntData.create(weightArr[i], i);
        }

        GRandomWeightTool tool = new GRandomWeightTool(dataArr);
        return tool.random(ref random);
    }

    /// <summary>
    /// 根据权重随机一个数
    /// </summary>
    /// <param name="numArr">数据</param>
    /// <param name="weightArr">权重</param>
    /// <returns></returns>
    public static int randomWeight(int[] numArr, int[] weightArr)
    {
        if (numArr.Length != weightArr.Length) return -1;

        List<DIntData> weightList = new List<DIntData>();

        int i = 0;
        for (; i < numArr.Length; i++)
        {
            weightList.Add(DIntData.create(weightArr[i], numArr[i]));
        }

        return randomWeight(weightList);
    }

    /// <summary>
    /// 等概率随机一个数
    /// </summary>
    /// <param name="arr"></param>
    /// <returns></returns>
    public static int randomWeight(int[] arr)
    {
        DIntData[] dataArr = new DIntData[arr.Length];
        for (int i = 0; i < arr.Length; i++)
        {
            dataArr[i] = DIntData.create(1, arr[i]);
        }

        RandomWeightTool tool = new RandomWeightTool(dataArr);
        return tool.random();
    }

    /// <summary>
    /// 等概率随机一个数
    /// </summary>
    /// <param name="arr"></param>
    /// <returns></returns>
    public static float randomWeightF(float[] arr)
    {
        return arr[MathUtils.randomRange(0, arr.Length)];
    }

    /// <summary>
    /// 从数组中获取没有重复的数
    /// </summary>
    /// <param name="numArr"></param>
    /// <param name="num">数量</param>
    /// <returns></returns>
    public static IntList getRandomArrWithNoRepeat(int[] numArr, int num)
    {
        IntList iList = new IntList(num);
        int index = 0;
        int i = 0;
        for (; i < num; i++)
        {
            int tmpIndex = MathUtils.randomRange(index, numArr.Length);

            (numArr[tmpIndex], numArr[index]) = (numArr[index], numArr[tmpIndex]);

            iList.add(numArr[index]);
            index++;
        }

        return iList;
    }
#if !NETCOREAPP
    /// <summary>
    /// 复制文本
    /// </summary>
    /// <param name="str"></param>
    public static void copyTxt(string str)
    {
        if (string.IsNullOrEmpty(str)) return;

        TextEditor te = new TextEditor();
        te.text = str;
        te.SelectAll();
        te.Copy();
    }

    /// <summary>
    /// 描边颜色透明度
    /// </summary>
    /// <param name="textField"></param>
    public static void strokeColor(GTextField textField)
    {
        Color strokeColor = textField.strokeColor;
        strokeColor.a = 0.8f;
        textField.strokeColor = strokeColor;
    }
#endif

    /// <summary>
    /// 每个元素权重(如果没有特殊元素，每个元素权重一样)
    /// </summary>
    /// <param name="eleList">元素列表</param>
    /// <param name="specialEle">特殊元素</param>
    /// <param name="specialEleWeight">特殊元素权重</param>
    /// <returns></returns>
    public static SList<DIntData> getElementWeight(IntList eleList, int specialEle, int specialEleWeight)
    {
        SList<DIntData> dataList = new SList<DIntData>();
        if (eleList.Count == 0) return dataList;

        if (eleList.Count == 1 || !eleList.Contains(specialEle) || specialEleWeight >= 100)
        {
            eleList.forEach(ele => { dataList.add(DIntData.create(100, ele)); });
        }
        else
        {
            int eleWeight = (100 - specialEleWeight) / (eleList.Count - 1);
            eleList.forEach(ele =>
            {
                if (ele != specialEle)
                {
                    dataList.add(DIntData.create(eleWeight, ele));
                }
            });

            dataList.add(DIntData.create(100 - eleWeight * (eleList.Count - 1), specialEle));
        }

        return dataList;
    }

    /// <summary>
    /// 每个元素权重(如果没有特殊元素，每个元素权重一样)
    /// </summary>
    /// <param name="eleArr">元素列表</param>
    /// <param name="specialEle">特殊元素</param>
    /// <param name="specialEleWeight">特殊元素权重</param>
    /// <returns></returns>
    public static SList<DIntData> getElementWeight(int[] eleArr, int specialEle, int specialEleWeight)
    {
        IntList eleList = new IntList();
        int i = 0;
        for (; i < eleArr.Length; i++)
        {
            eleList.add(eleArr[i]);
        }

        return getElementWeight(eleList, specialEle, specialEleWeight);
    }

#if !NETCOREAPP

    /// <summary>
    /// 设置UI滤镜
    /// </summary>
    /// <param name="obj"></param>
    /// <param name="val"></param>
    public static void changeUISaturation(GObject obj, float val)
    {
        ColorFilter colorFilter = new ColorFilter();
        colorFilter.AdjustSaturation(val);
        obj.blendMode = BlendMode.Normal;
        obj.filter = colorFilter;
    }

    public static void useAbsColor(GObject obj, bool useAbsColor, float r = 0, float g = 0, float b = 0)
    {
        ColorFilter colorFilter = (ColorFilter) obj.filter;
        if (useAbsColor)
        {
            if (colorFilter == null)
            {
                colorFilter = new ColorFilter();
            }

            colorFilter.AdjustAbsoluteColor(r, g, b);
            obj.filter = colorFilter;
        }
        else
        {
            colorFilter?.AdjustAbsoluteColor(r, g, b, 0);
        }
    }

    public static void useAbsColor(GObject obj, bool useColor, int r, int g, int b)
    {
        useAbsColor(obj, useColor, (float) r / 255, (float) g / 255, (float) b / 255);
    }

    /// <summary>
    /// 获取当前其实时间（0点）
    /// </summary>
    /// <returns></returns>
    public static long getDayStartTime(long timeMs)
    {
        long nextDayStartTime = TimeUtils.getNextDailyTime(timeMs);
        return nextDayStartTime - TimeUtils.dayTime;
    }

    /// <summary>
    /// 刷新元素位置
    /// </summary>
    /// <param name="eleList"></param>
    public static void flushElePos(SList<GObject> eleList)
    {
        SList<GObject> tmpEleList = new SList<GObject>();
        SMap<int, Vector2> posMap = new SMap<int, Vector2>();

        {
            int i = 1;
            for (; i <= eleList.length(); i++)
            {
                GObject ele = eleList[i - 1];
                posMap.put(i, ele.xy);
                if (ele.visible)
                {
                    tmpEleList.add(ele);
                }
            }
        }

        {
            int i = 1;
            for (; i <= tmpEleList.length(); i++)
            {
                tmpEleList[i - 1].xy = posMap[i];
            }
        }
    }

    /// <summary>
    /// 刷新元素位置
    /// </summary>
    /// <param name="eleList"></param>
    /// <param name="posList"></param>
    public static void flushElePos(SList<GObject> eleList, SList<Vector2> posList)
    {
        int i = 0;
        int y = 0;
        for (; i < eleList.Count(); i++)
        {
            if (!eleList[i].visible) continue;

            eleList[i].xy = posList[y];
            y++;
        }
    }
#endif

    /// <summary>
    /// 粘贴板的内容是否符合房间号要求
    /// </summary>
    /// <returns></returns>
    public static string getSystemCopyBuffer(string content)
    {
        if (string.IsNullOrEmpty(content)) return "";
        return Regex.Match(content, "^【([a-zA-Z0-9]{5,20})】").Groups[1].Value;
    }

    /// <summary>
    /// 是否是海外渠道（Overseas || Googleplay）
    /// </summary>
    /// <returns></returns>
    public static bool isOverseasOrGoogleplayChannel()
    {
        return LocalSetting.channel == GChannelType.Overseas || LocalSetting.channel == GChannelType.Googleplay;
    }

    /// <summary>
    /// 浮点数转整数
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static int doubleToInt(double num)
    {
        return (int) Math.Floor(num);
    }

    /// <summary>
    /// 浮点数转整数
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static int floatToInt1(float num)
    {
        int tmp = num < 0 ? -1 : 1;
        num = Math.Abs(num);
        return ((int) Math.Floor(num)) * tmp;
    }

    /// <summary>
    /// 浮点数转整数字符串
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string doubleToIntStr(double num)
    {
        return doubleToInt(num).ToString();
    }
    
    /// <summary>
    /// 浮点数转整数字符串（保留两位小数）
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string doubleToIntStr2(double num)
    {
        return num.ToString("0.00");
    }

    /// <summary>
    /// 浮点数转整数字符串
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string doubleToLongStr(double num)
    {
        return ((long)num).ToString();
    }
    
    
    /// <summary>
    /// 浮点数转换成百分比
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string doubleToPerStr(double num)
    {
        return num.ToString("P0");
    }

    /// <summary>
    /// 浮点数转换成百分比，保留一位小数
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string doubleToPerStr0(double num)
    {
        return (num * 100).ToString("0") + "%";
    }

    /// <summary>
    /// 浮点数转换成百分比，保留一位小数
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string doubleToPerStr1(double num)
    {
        return (num * 100).ToString("0.#") + "%";
    }

    /// <summary>
    /// 浮点数转换成百分比，保留2位小数
    /// </summary>
    /// <param name="num"></param>
    /// <returns></returns>
    public static string floatToPerStr2(float num)
    {
        return (num * 100).ToString("0.##") + "%";
    }
#if !NETCOREAPP

    /// <summary>
    /// 字体透明度
    /// </summary>
    /// <param name="textField"></param>
    /// <param name="alpha"></param>
    /// <returns></returns>
    public static void txtColorAlpha(GTextField textField, float alpha)
    {
        Color color = textField.color;
        color.a = alpha;
        textField.color = color;
    }
#endif
    /// <summary>
    /// 克隆数组
    /// </summary>
    /// <param name="arr"></param>
    /// <returns></returns>
    public static int[][] cloneArr(int[][] arr)
    {
        int[][] tmpArr = new int[arr.Length][];

        int i = 0;
        for (; i < arr.Length; i++)
        {
            tmpArr[i] = cloneArr(arr[i]);
        }

        return tmpArr;
    }

    /// <summary>
    /// 克隆数组
    /// </summary>
    /// <param name="arr"></param>
    /// <returns></returns>
    public static int[] cloneArr(int[] arr)
    {
        int[] tmpArr = new int[arr.Length];

        Buffer.BlockCopy(arr, 0, tmpArr, 0, arr.Length * 4);

        return tmpArr;
    }

    public static SList<int> cloneSList(SList<int> eleList)
    {
        SList<int> tmpList = new SList<int>();
        eleList.forEach(ele => tmpList.add(ele));
        return tmpList;
    }

#if !NETCOREAPP

    /// <summary>
    /// 获取粒子时长
    /// </summary>
    /// <param name="transform"></param>
    /// <returns></returns>
    public static float getParticleSystemLength(Transform transform)
    {
        ParticleSystem[] particleSystemArr = transform.GetComponentsInChildren<ParticleSystem>();

        float maxDuration = 0;
        for (int index = 0; index < particleSystemArr.Length; index++)
        {
            ParticleSystem ps = particleSystemArr[index];
            if (ps.loop)
                return -1;
            float dunration = 0f;
            dunration += getParticleSystemLength(ps);
            //是否有子关联
            int subEmittersCount = ps.subEmitters.subEmittersCount;
            float maxSubDuration = 0f;
            for (int i = 0; i < subEmittersCount; i++)
            {
                ParticleSystem particle = ps.subEmitters.GetSubEmitterSystem(i);
                float subDuration = getParticleSystemLength(particle);
                if (subDuration > maxSubDuration)
                    maxSubDuration = subDuration;
            }

            dunration += maxSubDuration;
            if (dunration > maxDuration)
            {
                maxDuration = dunration;
            }
        }

        return maxDuration;
    }

    /// <summary>
    /// 获取单个粒子时长
    /// </summary>
    /// <param name="ps"></param>
    /// <returns></returns>
    public static float getParticleSystemLength(ParticleSystem ps)
    {
        float dunration = 0f;
        if (ps != null && ps.enableEmission)
        {
            if (ps.loop)
            {
                return -1f;
            }

            if (ps.emissionRate <= 0)
            {
                dunration = ps.startDelay + ps.startLifetime;
            }
            else
            {
                dunration = ps.startDelay + Mathf.Max(ps.duration, ps.startLifetime);
            }
        }

        return dunration;
    }
#endif

    /// <summary>
    /// long集合转换
    /// </summary>
    /// <param name="eleList"></param>
    /// <returns></returns>
    public static SList<int> longListToSListInt(List<long> eleList)
    {
        SList<int> tmpList = new SList<int>();

        if (eleList != null)
        {
            eleList.ForEach(ele => { tmpList.add((int) ele); });
        }

        return tmpList;
    }

    /// <summary>
    /// long集合转换
    /// </summary>
    /// <param name="eleList"></param>
    /// <returns></returns>
    public static List<int> longListToListInt(List<long> eleList)
    {
        List<int> tmpList = new List<int>();

        if (eleList != null)
        {
            eleList.ForEach(ele => { tmpList.Add((int) ele); });
        }

        return tmpList;
    }

    /// <summary>
    /// long集合转换
    /// </summary>
    /// <param name="eleList"></param>
    /// <returns></returns>
    public static IntList longListToIntList(List<long> eleList)
    {
        IntList tmpList = new IntList();

        if (eleList != null)
        {
            eleList.ForEach(ele => { tmpList.add((int) ele); });
        }

        return tmpList;
    }

    /// <summary>
    /// int集合转换成long集合
    /// </summary>
    /// <param name="eleList"></param>
    /// <returns></returns>
    public static List<long> intSListToListLong(SList<int> eleList)
    {
        List<long> tmpList = new List<long>();

        eleList.forEach(ele => { tmpList.Add(ele); });

        return tmpList;
    }

    /// <summary>
    /// 字符串集合转换
    /// </summary>
    /// <param name="stList"></param>
    /// <returns></returns>
    public static SList<string> stringListToSList(List<string> stList)
    {
        SList<string> tmpList = new SList<string>();
        if (stList == null) return tmpList;

        stList.ForEach(stData => tmpList.add(stData));

        return tmpList;
    }


    /// <summary>
    /// 数组转字典
    /// </summary>
    /// <returns></returns>
    public static Dictionary<int, float> arrayToDictionary(float[][] array)
    {
        var dict = new Dictionary<int, float>();
        foreach (var arr in array)
        {
            dict[(int) arr[0]] = arr[1];
        }

        return dict;
    }

    /// <summary>
    /// 格式化时间
    /// </summary>
    /// <param name="deltaTs">间隔时间(毫秒)</param>
    /// <returns></returns>
    public static string formatTime2(long deltaTs)
    {
        if (deltaTs <= 0) return "1秒前";

        // 年
        {
            long yearTs = TimeUtils.dayTime * 365;
            int year = (int) (deltaTs / yearTs);
            if (year >= 1)
            {
                return year + "年前";
            }
        }

        // 月
        {
            long monthTs = TimeUtils.dayTime * 30;
            int month = (int) (deltaTs / monthTs);
            if (month >= 1)
            {
                return month + "月前";
            }
        }

        // 天
        {
            long dayTs = TimeUtils.dayTime;
            int month = (int) (deltaTs / dayTs);
            if (month >= 1)
            {
                return month + "天前";
            }
        }

        // 小时
        {
            long hourTs = TimeUtils.hourTime;
            int hour = (int) (deltaTs / hourTs);
            if (hour >= 1)
            {
                return hour + "小时前";
            }
        }

        // 分钟
        {
            long minuteTs = TimeUtils.minuteTime;
            int minute = (int) (deltaTs / minuteTs);
            if (minute >= 1)
            {
                return minute + "分钟前";
            }
        }

        long senondTs = TimeUtils.secondTime;
        int second = (int) (deltaTs / senondTs);
        return second + "秒前";
    }

    /// <summary>
    /// 获取名字
    /// </summary>
    /// <param name="name"></param>
    /// <param name="length"></param>
    /// <returns></returns>
    public static string getName(string name, int length = 6)
    {
        if (string.IsNullOrEmpty(name)) return "";

        if (name.Length > length)
        {
            name = name.Substring(0, length);
            name += "...";
        }

        return name;
    }
    
    /** 随一float(start<=value<=end) */
    public static float randomRangeF(float start, float end)
    {
        if (end <= start)
        {
            return start;
        }
        var randomNumber = (float) Math.Round(start + MathUtils.randomFloat() * (end - start), 2);
        randomNumber = randomNumber > end ? end : randomNumber;
        return randomNumber;
    }
}

/// <summary>
/// 配置枚举
/// </summary>
public class EnumConfigBool
{
    public const int FALSE = 0;
    public const int TRUE = 1;
}