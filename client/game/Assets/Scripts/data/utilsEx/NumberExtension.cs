using System;
using System.Numerics;
using System.Text;
using ShineEngine;


public static class NumberExtension
{
	public static BigInteger fromStr(string str)
	{
			BigInteger r = BigInteger.Zero;
		if (!string.IsNullOrEmpty(str))
		{
			BigInteger.TryParse(str, out r);
		}
		return r;
	}

	public static string toStr(BigInteger v)
	{
		return v.ToString("#");
	}
	
	/// <summary>
	/// 数字转中文
	/// </summary>
	/// <param name="value"></param>
	/// <returns></returns>
	public static string NumberToString(BigInteger value)
	{
		string numStr = value.ToString();
		char[] chars = numStr.ToCharArray();

		if (chars.Length <= 5) // 小于十万，直接返回原值
		{
			return numStr;
		}
		else if (chars.Length >= 6 && chars.Length <= 8) // 大于十万（5~8位，对应10^4~10^8）
		{
			return StringUtils.roundStrD2((double)value / 10000f) + "万";
		}
		else if (chars.Length >= 9 && chars.Length <= 12) // 亿（9~12位，对应10^8~10^12）
		{
			return StringUtils.roundStrD2((double)value / 100000000f) + "亿";
		}
		else if (chars.Length >= 13 && chars.Length <= 16) // 兆（13~16位，对应10^12~10^16）
		{
			return StringUtils.roundStrD2((double)value / 1000000000000f) + "兆";
		}
		else if (chars.Length >= 17 && chars.Length <= 20) // 京（17~20位，对应10^16~10^20）
		{
			return StringUtils.roundStrD2((double)value / 10000000000000000f) + "京";
		}
		else if (chars.Length >= 21 && chars.Length <= 24) // 垓（21~24位，对应10^20~10^24）
		{
			return StringUtils.roundStrD2((double)value / 100000000000000000000f) + "垓";
		}

		return numStr; // 默认返回原值（如超大数值或负数）
	}
	
	/*Debug.Log(123 + " " + 123.ToLargeNum());
        Debug.Log(1234 + " " + 1234.ToLargeNum());
        Debug.Log(12345 + " " + 12345.ToLargeNum());
        Debug.Log(123456 + " " + 123456.ToLargeNum());
        Debug.Log(1234567 + " " + 1234567.ToLargeNum());


        int i = int.MaxValue;
    Debug.Log("Int:" + i.ToString("#") + " " + i.ToLargeNum());
        long l = long.MaxValue;
    Debug.Log("Long:" + l.ToString("#") + " " + l.ToLargeNum());
        float f = float.MaxValue;
    Debug.Log("Float:" + f.ToString("#") + " " + f.ToLargeNum());
        double d = double.MaxValue;
    Debug.Log("Double:" + d.ToString("#") + " " + d.ToLargeNum());
        var b = new BigInteger(d) * new BigInteger(d);
    Debug.Log("BigInteger:" + b.ToString("#") + " " + b.ToLargeNum());

        b = b* b;
    Debug.Log("BigInteger:" + b.ToString("#") + " " + b.ToLargeNum());
        b = -b;
        Debug.Log("BigInteger:" + b.ToString("#") + " " + b.ToLargeNum());*/
	#region 转换大数值
	private static string[] toLargeNumSignold = new string[] {"K", "M", "B", "T"
		, "AA", "AB", "AC", "AD", "AE", "AF", "AG", "AH", "AI", "AJ", "AK", "AL", "AM", "AN", "AO", "AP", "AQ", "AR", "AS", "AT", "AU", "AV", "AW", "AX", "AY", "AZ"
		, "BA", "BB", "BC", "BD", "BE", "BF", "BG", "BH", "BI", "BJ", "BK", "BL", "BM", "BN", "BO", "BP", "BQ", "BR", "BS", "BT", "BU", "BV", "BW", "BX", "BY", "BZ"
		, "CA", "CC", "CC", "CD", "CE", "CF", "CG", "CH", "CI", "CJ", "CK", "CL", "CM", "CN", "CO", "CP", "CQ", "CR", "CS", "CT", "CU", "CV", "CW", "CX", "CY", "CZ"
		, "DA", "DD", "DC", "DD", "DE", "DF", "DG", "DH", "DI", "DJ", "DK", "DL", "DM", "DN", "DO", "DP", "DQ", "DR", "DS", "DT", "DU", "DV", "DW", "DX", "DY", "DZ"
	};

	private static string toLargeNumSign(int index)
	{
		var v = index;
		if (v < 4)
		{
			return toLargeNumSignold[v];
		}
		v -= 4;
		int a = 'A';
		var ret = "";
		do
		{
			var v1 = v % 26;
			ret = char.ConvertFromUtf32(a + v1) + ret;
			v = (v - v1) / 26;
		}
		while (v > 0);
		/*if (index < toLargeNumSignold.Length)
		{
			Debug.Log(toLargeNumSignold[index] + "," + ret);
		}*/
		if (ret.Length == 1) ret = "A" + ret;
		return ret;
	}

	public static string ToLargeNum(this int value)
	{
		if (value < 1000 && value > -1000)
			return value.ToString();
		string str = value.ToString("#");
		return GetToLargeNum(str);
	}
	public static string ToLargeNum(this long value)
	{
		if (value < 1000 && value > -1000)
			return value.ToString();
		string str = value.ToString("#");
		return GetToLargeNum(str);
	}
	public static string ToLargeNum(this float value)
	{
		if (value < 1000 && value > -1000)
			return value.ToString();
		string str = value.ToString("#");
		return GetToLargeNum(str);
	}
	public static string ToLargeNum(this double value)
	{
		if (value < 1000 && value > -1000)
			return value.ToString();
		string str = value.ToString("#");
		return GetToLargeNum(str);
	}

	public static string ToLargeNum(this System.Numerics.BigInteger value)
	{
		if (value < 1000 && value > -1000)
			return value.ToString();
		string str = value.ToString("#");
		return GetToLargeNum(str);
	}

	private static string GetToLargeNum(string str)
	{
		bool isNegative = str[0] == '-';
		if (isNegative)
			str = str.Remove(0, 1);
		int count = str.Length - 4;
		string sign = toLargeNumSign((int)Math.Floor(count / 3f));
		int dotLeftCount = count % 3 + 1;

		StringBuilder valueStr = new StringBuilder();
		int i = 0;
		for (; i < dotLeftCount; i++)
		{
			valueStr.Append(str[i]);
		}
		var s0 = str[i++];
		var s1 = str[i];
		if (s1 != '0')
		{
			valueStr.Append('.');
			valueStr.Append(s0);
			valueStr.Append(s1);
		}
		else if (s0 != '0')
		{
			valueStr.Append('.');
			valueStr.Append(s0);
		}

		valueStr.Append(sign);
		if (isNegative)
			return '-' + valueStr.ToString();
		else
			return valueStr.ToString();
	}

	#endregion
}
