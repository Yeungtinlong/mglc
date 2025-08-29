using System;
using ShineEngine;

/// <summary>
/// 权重随机插件
/// </summary>
public class GRandomWeightTool
{
    private DIntData[] _dintArr;

    private int _weight;

    /** (key:权重,value:值) */
    public GRandomWeightTool(DIntData[] arr)
    {
        _dintArr = arr;
        foreach (DIntData v in arr)
        {
            _weight += v.key;
        }
    }

    /** 权重随机一个(dint)(重置随机) */
    public int random(ref uint send)
    {
        if (_weight == 0)
            return 0;

        DIntData[] dintArr;

        if ((dintArr = _dintArr).Length == 0)
            return -1;

        int rd = LGCRandom.random(0, _weight, ref send);

        int index = 0;

        while (rd >= dintArr[index].key)
        {
            rd -= dintArr[index++].key;
        }

        return dintArr[index].value;
    }
    
    /** 权重随机一个(dint)(重置随机) */
    public int random(ref LGCRandom random)
    {
        if (_weight == 0)
            return 0;

        DIntData[] dintArr;

        if ((dintArr = _dintArr).Length == 0)
            return -1;

        int rd = random.rand(0, _weight);

        int index = 0;

        while (rd >= dintArr[index].key)
        {
            rd -= dintArr[index++].key;
        }

        return dintArr[index].value;
    }

    /** 随机一组不重复的 */
    public void randomListNotRepeat(IntList re, int len, ref uint send)
    {
        re.clear();
        if (len > _dintArr.Length)
        {
            Ctrl.warnLog("randomListNoRepeat len非法");
            len = _dintArr.Length;
        }

        if (_weight == 0)
            return;

        int dLen = _dintArr.Length;

        int weight = _weight;

        bool[] repeats = new bool[dLen];

        for (int i = 0; i < len; i++)
        {
            int rd = LGCRandom.random(0, weight, ref send);

            int index = -1;

            for (int j = 0; j < dLen; j++)
            {
                if (!repeats[j])
                {
                    if (rd >= _dintArr[j].key)
                    {
                        rd -= _dintArr[j].key;
                    }
                    else
                    {
                        index = j;
                        break;
                    }
                }
            }

            if (index == -1)
            {
                Ctrl.errorLog("不该为-1");
            }
            else
            {
                weight -= _dintArr[index].key;
                re.add(_dintArr[index].value);
                repeats[index] = true;
            }
        }
    }

    /** 创建非重置逻辑 */
    public GRandomWeightNotResetLogic createNRLogic()
    {
        GRandomWeightNotResetLogic re = new GRandomWeightNotResetLogic();
        re.init(this);

        return re;
    }

    public class GRandomWeightNotResetLogic
    {
        private GRandomWeightTool _tool;

        private DIntData[] _dintArrL;
        private int _weightL;

        private int[] _nums;

        public void init(GRandomWeightTool tool)
        {
            _tool = tool;
            _dintArrL = _tool._dintArr;

            newRound();
        }

        private void newRound()
        {
            _weightL = _tool._weight;

            _nums = new int[_dintArrL.Length];

            for (int i = 0; i < _nums.Length; ++i)
            {
                _nums[i] = _dintArrL[i].key;
            }
        }

        /** 权重随机一个(dint)(非重置随机) */
        public int random(ref uint send)
        {
            if (_dintArrL.Length == 0)
                return -1;

            int rd = LGCRandom.random(0, _weightL,ref send);

            int len = _dintArrL.Length;

            int index = -1;

            for (int i = 0; i < len; ++i)
            {
                if (_nums[i] > 0)
                {
                    if (rd >= _dintArrL[i].key)
                    {
                        rd -= _dintArrL[i].key;
                    }
                    else
                    {
                        index = i;
                        break;
                    }
                }
            }

            if (index == -1)
                return -1;

            //一组
            if ((--_nums[index]) == 0)
            {
                _weightL -= _dintArrL[index].key;

                //新一轮
                if (_weightL <= 0)
                {
                    newRound();
                }
            }

            return _dintArrL[index].value;
        }
    }
}