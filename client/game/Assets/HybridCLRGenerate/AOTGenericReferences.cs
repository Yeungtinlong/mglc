using System.Collections.Generic;
public class AOTGenericReferences : UnityEngine.MonoBehaviour
{

	// {{ AOT assemblies
	public static readonly IReadOnlyList<string> PatchedAOTAssemblyList = new List<string>
	{
		"C5.dll",
		"Newtonsoft.Json.dll",
		"System.Core.dll",
		"System.dll",
		"UnityEngine.CoreModule.dll",
		"mscorlib.dll",
		"shine-framework.dll",
		"spine-csharp.dll",
	};
	// }}

	// {{ constraint implement type
	// }} 

	// {{ AOT generic types
	// BaseSystem<object>
	// C5.Fun<object>
	// CLGameLoginServerRequest.<>c__DisplayClass22_0<object>
	// CLGameLoginServerRequest.<>c__DisplayClass24_0<object>
	// CLGameLoginServerRequest.<>c__DisplayClass27_0<object>
	// CLGameLoginServerRequest.<>c__DisplayClass29_0<object>
	// CLGameLoginServerRequest.<>c__DisplayClass33_0<object>
	// CLGameLoginServerRequest.<>c__DisplayClass35_0<object>
	// ShineEngine.ASingleQueueStateHelper<object>
	// ShineEngine.ASingleStateHelper<object>
	// ShineEngine.AStateObject<object>
	// ShineEngine.AStateObjectHelper.<>c<object>
	// ShineEngine.AStateObjectHelper<object>
	// ShineEngine.CustomComparer<SkillConstion>
	// ShineEngine.CustomComparer<System.Collections.Generic.KeyValuePair<int,int>>
	// ShineEngine.CustomComparer<TimelineNode>
	// ShineEngine.CustomComparer<UnityEngine.Vector2>
	// ShineEngine.CustomComparer<byte>
	// ShineEngine.CustomComparer<int>
	// ShineEngine.CustomComparer<long>
	// ShineEngine.CustomComparer<object>
	// ShineEngine.DynamicDataPool<object>
	// ShineEngine.IStateObject<object>
	// ShineEngine.IntObjectMap.EntryIterator<byte>
	// ShineEngine.IntObjectMap.EntryIterator<object>
	// ShineEngine.IntObjectMap.EntrySet<byte>
	// ShineEngine.IntObjectMap.EntrySet<object>
	// ShineEngine.IntObjectMap.ForEachIterator<byte>
	// ShineEngine.IntObjectMap.ForEachIterator<object>
	// ShineEngine.IntObjectMap<byte>
	// ShineEngine.IntObjectMap<object>
	// ShineEngine.LongObjectMap.EntryIterator<object>
	// ShineEngine.LongObjectMap.EntrySet<object>
	// ShineEngine.LongObjectMap.ForEachIterator<object>
	// ShineEngine.LongObjectMap<object>
	// ShineEngine.ObjectPool<object>
	// ShineEngine.SList.ForEachIterator<SkillConstion>
	// ShineEngine.SList.ForEachIterator<System.Collections.Generic.KeyValuePair<int,int>>
	// ShineEngine.SList.ForEachIterator<TimelineNode>
	// ShineEngine.SList.ForEachIterator<UnityEngine.Vector2>
	// ShineEngine.SList.ForEachIterator<byte>
	// ShineEngine.SList.ForEachIterator<int>
	// ShineEngine.SList.ForEachIterator<long>
	// ShineEngine.SList.ForEachIterator<object>
	// ShineEngine.SList<SkillConstion>
	// ShineEngine.SList<System.Collections.Generic.KeyValuePair<int,int>>
	// ShineEngine.SList<TimelineNode>
	// ShineEngine.SList<UnityEngine.Vector2>
	// ShineEngine.SList<byte>
	// ShineEngine.SList<int>
	// ShineEngine.SList<long>
	// ShineEngine.SList<object>
	// ShineEngine.SMap.EntryIterator<int,UnityEngine.Vector2>
	// ShineEngine.SMap.EntryIterator<int,byte>
	// ShineEngine.SMap.EntryIterator<int,double>
	// ShineEngine.SMap.EntryIterator<int,float>
	// ShineEngine.SMap.EntryIterator<int,int>
	// ShineEngine.SMap.EntryIterator<int,long>
	// ShineEngine.SMap.EntryIterator<int,object>
	// ShineEngine.SMap.EntryIterator<long,object>
	// ShineEngine.SMap.EntryIterator<object,float>
	// ShineEngine.SMap.EntryIterator<object,int>
	// ShineEngine.SMap.EntryIterator<object,long>
	// ShineEngine.SMap.EntryIterator<object,object>
	// ShineEngine.SMap.EntrySet<int,UnityEngine.Vector2>
	// ShineEngine.SMap.EntrySet<int,byte>
	// ShineEngine.SMap.EntrySet<int,double>
	// ShineEngine.SMap.EntrySet<int,float>
	// ShineEngine.SMap.EntrySet<int,int>
	// ShineEngine.SMap.EntrySet<int,long>
	// ShineEngine.SMap.EntrySet<int,object>
	// ShineEngine.SMap.EntrySet<long,object>
	// ShineEngine.SMap.EntrySet<object,float>
	// ShineEngine.SMap.EntrySet<object,int>
	// ShineEngine.SMap.EntrySet<object,long>
	// ShineEngine.SMap.EntrySet<object,object>
	// ShineEngine.SMap.ForEachIterator<int,UnityEngine.Vector2>
	// ShineEngine.SMap.ForEachIterator<int,byte>
	// ShineEngine.SMap.ForEachIterator<int,double>
	// ShineEngine.SMap.ForEachIterator<int,float>
	// ShineEngine.SMap.ForEachIterator<int,int>
	// ShineEngine.SMap.ForEachIterator<int,long>
	// ShineEngine.SMap.ForEachIterator<int,object>
	// ShineEngine.SMap.ForEachIterator<long,object>
	// ShineEngine.SMap.ForEachIterator<object,float>
	// ShineEngine.SMap.ForEachIterator<object,int>
	// ShineEngine.SMap.ForEachIterator<object,long>
	// ShineEngine.SMap.ForEachIterator<object,object>
	// ShineEngine.SMap<int,UnityEngine.Vector2>
	// ShineEngine.SMap<int,byte>
	// ShineEngine.SMap<int,double>
	// ShineEngine.SMap<int,float>
	// ShineEngine.SMap<int,int>
	// ShineEngine.SMap<int,long>
	// ShineEngine.SMap<int,object>
	// ShineEngine.SMap<long,object>
	// ShineEngine.SMap<object,float>
	// ShineEngine.SMap<object,int>
	// ShineEngine.SMap<object,long>
	// ShineEngine.SMap<object,object>
	// ShineEngine.SQueue.ForEachIterator<int>
	// ShineEngine.SQueue.ForEachIterator<object>
	// ShineEngine.SQueue<int>
	// ShineEngine.SQueue<object>
	// ShineEngine.SSet.ForEachIterator<int>
	// ShineEngine.SSet.ForEachIterator<object>
	// ShineEngine.SSet<int>
	// ShineEngine.SSet<object>
	// ShineEngine.TweenBase<UnityEngine.Vector2>
	// ShineEngine.TweenBase<UnityEngine.Vector3>
	// ShineEngine.TweenBase<float>
	// ShineEngine.TweenFactoryBase<UnityEngine.Vector2>
	// ShineEngine.TweenFactoryBase<UnityEngine.Vector3>
	// ShineEngine.TweenFactoryBase<float>
	// Spine.ExposedList.Enumerator<object>
	// Spine.ExposedList<object>
	// System.Action<AddBuffInfo>
	// System.Action<AttributeKVData>
	// System.Action<BattlePlayerEventData>
	// System.Action<PayResultData>
	// System.Action<ResultData>
	// System.Action<SkillConstion>
	// System.Action<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Action<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Action<System.ValueTuple<int,int>>
	// System.Action<TimelineNode>
	// System.Action<UnityEngine.Vector2>
	// System.Action<UnityEngine.Vector3>
	// System.Action<byte,object,object>
	// System.Action<byte>
	// System.Action<double>
	// System.Action<float>
	// System.Action<int,UnityEngine.Vector2>
	// System.Action<int,byte>
	// System.Action<int,double>
	// System.Action<int,float>
	// System.Action<int,int,UnityEngine.Vector3,object,int>
	// System.Action<int,int,UnityEngine.Vector3,object>
	// System.Action<int,int>
	// System.Action<int,long>
	// System.Action<int,object>
	// System.Action<int>
	// System.Action<long,int,object>
	// System.Action<long,object>
	// System.Action<long>
	// System.Action<object,float>
	// System.Action<object,int>
	// System.Action<object,long>
	// System.Action<object,object,object>
	// System.Action<object,object>
	// System.Action<object>
	// System.Collections.Generic.ArraySortHelper<AddBuffInfo>
	// System.Collections.Generic.ArraySortHelper<AttributeKVData>
	// System.Collections.Generic.ArraySortHelper<BattlePlayerEventData>
	// System.Collections.Generic.ArraySortHelper<SkillConstion>
	// System.Collections.Generic.ArraySortHelper<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.ArraySortHelper<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.ArraySortHelper<System.ValueTuple<int,int>>
	// System.Collections.Generic.ArraySortHelper<TimelineNode>
	// System.Collections.Generic.ArraySortHelper<UnityEngine.Vector2>
	// System.Collections.Generic.ArraySortHelper<byte>
	// System.Collections.Generic.ArraySortHelper<double>
	// System.Collections.Generic.ArraySortHelper<float>
	// System.Collections.Generic.ArraySortHelper<int>
	// System.Collections.Generic.ArraySortHelper<long>
	// System.Collections.Generic.ArraySortHelper<object>
	// System.Collections.Generic.Comparer<AddBuffInfo>
	// System.Collections.Generic.Comparer<AttributeKVData>
	// System.Collections.Generic.Comparer<BattlePlayerEventData>
	// System.Collections.Generic.Comparer<SkillConstion>
	// System.Collections.Generic.Comparer<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.Comparer<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.Comparer<System.ValueTuple<int,int>>
	// System.Collections.Generic.Comparer<TimelineNode>
	// System.Collections.Generic.Comparer<UnityEngine.Vector2>
	// System.Collections.Generic.Comparer<byte>
	// System.Collections.Generic.Comparer<double>
	// System.Collections.Generic.Comparer<float>
	// System.Collections.Generic.Comparer<int>
	// System.Collections.Generic.Comparer<long>
	// System.Collections.Generic.Comparer<object>
	// System.Collections.Generic.Dictionary.Enumerator<int,TimelineModel>
	// System.Collections.Generic.Dictionary.Enumerator<int,UnityEngine.Vector2>
	// System.Collections.Generic.Dictionary.Enumerator<int,byte>
	// System.Collections.Generic.Dictionary.Enumerator<int,double>
	// System.Collections.Generic.Dictionary.Enumerator<int,float>
	// System.Collections.Generic.Dictionary.Enumerator<int,int>
	// System.Collections.Generic.Dictionary.Enumerator<int,long>
	// System.Collections.Generic.Dictionary.Enumerator<int,object>
	// System.Collections.Generic.Dictionary.Enumerator<long,object>
	// System.Collections.Generic.Dictionary.Enumerator<object,SkillModel>
	// System.Collections.Generic.Dictionary.Enumerator<object,float>
	// System.Collections.Generic.Dictionary.Enumerator<object,int>
	// System.Collections.Generic.Dictionary.Enumerator<object,long>
	// System.Collections.Generic.Dictionary.Enumerator<object,object>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,TimelineModel>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,UnityEngine.Vector2>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,byte>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,double>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,float>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,int>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,long>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<int,object>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<long,object>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<object,SkillModel>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<object,float>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<object,int>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<object,long>
	// System.Collections.Generic.Dictionary.KeyCollection.Enumerator<object,object>
	// System.Collections.Generic.Dictionary.KeyCollection<int,TimelineModel>
	// System.Collections.Generic.Dictionary.KeyCollection<int,UnityEngine.Vector2>
	// System.Collections.Generic.Dictionary.KeyCollection<int,byte>
	// System.Collections.Generic.Dictionary.KeyCollection<int,double>
	// System.Collections.Generic.Dictionary.KeyCollection<int,float>
	// System.Collections.Generic.Dictionary.KeyCollection<int,int>
	// System.Collections.Generic.Dictionary.KeyCollection<int,long>
	// System.Collections.Generic.Dictionary.KeyCollection<int,object>
	// System.Collections.Generic.Dictionary.KeyCollection<long,object>
	// System.Collections.Generic.Dictionary.KeyCollection<object,SkillModel>
	// System.Collections.Generic.Dictionary.KeyCollection<object,float>
	// System.Collections.Generic.Dictionary.KeyCollection<object,int>
	// System.Collections.Generic.Dictionary.KeyCollection<object,long>
	// System.Collections.Generic.Dictionary.KeyCollection<object,object>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,TimelineModel>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,UnityEngine.Vector2>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,byte>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,double>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,float>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,int>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,long>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<int,object>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<long,object>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<object,SkillModel>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<object,float>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<object,int>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<object,long>
	// System.Collections.Generic.Dictionary.ValueCollection.Enumerator<object,object>
	// System.Collections.Generic.Dictionary.ValueCollection<int,TimelineModel>
	// System.Collections.Generic.Dictionary.ValueCollection<int,UnityEngine.Vector2>
	// System.Collections.Generic.Dictionary.ValueCollection<int,byte>
	// System.Collections.Generic.Dictionary.ValueCollection<int,double>
	// System.Collections.Generic.Dictionary.ValueCollection<int,float>
	// System.Collections.Generic.Dictionary.ValueCollection<int,int>
	// System.Collections.Generic.Dictionary.ValueCollection<int,long>
	// System.Collections.Generic.Dictionary.ValueCollection<int,object>
	// System.Collections.Generic.Dictionary.ValueCollection<long,object>
	// System.Collections.Generic.Dictionary.ValueCollection<object,SkillModel>
	// System.Collections.Generic.Dictionary.ValueCollection<object,float>
	// System.Collections.Generic.Dictionary.ValueCollection<object,int>
	// System.Collections.Generic.Dictionary.ValueCollection<object,long>
	// System.Collections.Generic.Dictionary.ValueCollection<object,object>
	// System.Collections.Generic.Dictionary<int,TimelineModel>
	// System.Collections.Generic.Dictionary<int,UnityEngine.Vector2>
	// System.Collections.Generic.Dictionary<int,byte>
	// System.Collections.Generic.Dictionary<int,double>
	// System.Collections.Generic.Dictionary<int,float>
	// System.Collections.Generic.Dictionary<int,int>
	// System.Collections.Generic.Dictionary<int,long>
	// System.Collections.Generic.Dictionary<int,object>
	// System.Collections.Generic.Dictionary<long,object>
	// System.Collections.Generic.Dictionary<object,SkillModel>
	// System.Collections.Generic.Dictionary<object,float>
	// System.Collections.Generic.Dictionary<object,int>
	// System.Collections.Generic.Dictionary<object,long>
	// System.Collections.Generic.Dictionary<object,object>
	// System.Collections.Generic.EqualityComparer<SkillModel>
	// System.Collections.Generic.EqualityComparer<TimelineModel>
	// System.Collections.Generic.EqualityComparer<UnityEngine.Vector2>
	// System.Collections.Generic.EqualityComparer<byte>
	// System.Collections.Generic.EqualityComparer<double>
	// System.Collections.Generic.EqualityComparer<float>
	// System.Collections.Generic.EqualityComparer<int>
	// System.Collections.Generic.EqualityComparer<long>
	// System.Collections.Generic.EqualityComparer<object>
	// System.Collections.Generic.HashSet.Enumerator<int>
	// System.Collections.Generic.HashSet.Enumerator<object>
	// System.Collections.Generic.HashSet<int>
	// System.Collections.Generic.HashSet<object>
	// System.Collections.Generic.ICollection<AddBuffInfo>
	// System.Collections.Generic.ICollection<AttributeKVData>
	// System.Collections.Generic.ICollection<BattlePlayerEventData>
	// System.Collections.Generic.ICollection<SkillConstion>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,TimelineModel>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,UnityEngine.Vector2>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,byte>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,double>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,float>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,long>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<int,object>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<long,object>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<object,SkillModel>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<object,float>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<object,int>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<object,long>>
	// System.Collections.Generic.ICollection<System.Collections.Generic.KeyValuePair<object,object>>
	// System.Collections.Generic.ICollection<System.ValueTuple<int,int>>
	// System.Collections.Generic.ICollection<TimelineNode>
	// System.Collections.Generic.ICollection<UnityEngine.Vector2>
	// System.Collections.Generic.ICollection<byte>
	// System.Collections.Generic.ICollection<double>
	// System.Collections.Generic.ICollection<float>
	// System.Collections.Generic.ICollection<int>
	// System.Collections.Generic.ICollection<long>
	// System.Collections.Generic.ICollection<object>
	// System.Collections.Generic.IComparer<AddBuffInfo>
	// System.Collections.Generic.IComparer<AttributeKVData>
	// System.Collections.Generic.IComparer<BattlePlayerEventData>
	// System.Collections.Generic.IComparer<SkillConstion>
	// System.Collections.Generic.IComparer<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.IComparer<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.IComparer<System.ValueTuple<int,int>>
	// System.Collections.Generic.IComparer<TimelineNode>
	// System.Collections.Generic.IComparer<UnityEngine.Vector2>
	// System.Collections.Generic.IComparer<byte>
	// System.Collections.Generic.IComparer<double>
	// System.Collections.Generic.IComparer<float>
	// System.Collections.Generic.IComparer<int>
	// System.Collections.Generic.IComparer<long>
	// System.Collections.Generic.IComparer<object>
	// System.Collections.Generic.IDictionary<object,ShineEngine.LitJson.ArrayMetadata>
	// System.Collections.Generic.IDictionary<object,ShineEngine.LitJson.ObjectMetadata>
	// System.Collections.Generic.IDictionary<object,ShineEngine.LitJson.PropertyMetadata>
	// System.Collections.Generic.IDictionary<object,object>
	// System.Collections.Generic.IEnumerable<AddBuffInfo>
	// System.Collections.Generic.IEnumerable<AttributeKVData>
	// System.Collections.Generic.IEnumerable<BattlePlayerEventData>
	// System.Collections.Generic.IEnumerable<SkillConstion>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,TimelineModel>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,UnityEngine.Vector2>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,byte>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,double>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,float>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,long>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<int,object>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<long,object>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<object,SkillModel>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<object,float>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<object,int>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<object,long>>
	// System.Collections.Generic.IEnumerable<System.Collections.Generic.KeyValuePair<object,object>>
	// System.Collections.Generic.IEnumerable<System.ValueTuple<int,int>>
	// System.Collections.Generic.IEnumerable<TimelineNode>
	// System.Collections.Generic.IEnumerable<UnityEngine.Vector2>
	// System.Collections.Generic.IEnumerable<byte>
	// System.Collections.Generic.IEnumerable<double>
	// System.Collections.Generic.IEnumerable<float>
	// System.Collections.Generic.IEnumerable<int>
	// System.Collections.Generic.IEnumerable<long>
	// System.Collections.Generic.IEnumerable<object>
	// System.Collections.Generic.IEnumerator<AddBuffInfo>
	// System.Collections.Generic.IEnumerator<AttributeKVData>
	// System.Collections.Generic.IEnumerator<BattlePlayerEventData>
	// System.Collections.Generic.IEnumerator<SkillConstion>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,TimelineModel>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,UnityEngine.Vector2>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,byte>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,double>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,float>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,long>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<int,object>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<long,object>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<object,SkillModel>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<object,float>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<object,int>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<object,long>>
	// System.Collections.Generic.IEnumerator<System.Collections.Generic.KeyValuePair<object,object>>
	// System.Collections.Generic.IEnumerator<System.ValueTuple<int,int>>
	// System.Collections.Generic.IEnumerator<TimelineNode>
	// System.Collections.Generic.IEnumerator<UnityEngine.Vector2>
	// System.Collections.Generic.IEnumerator<byte>
	// System.Collections.Generic.IEnumerator<double>
	// System.Collections.Generic.IEnumerator<float>
	// System.Collections.Generic.IEnumerator<int>
	// System.Collections.Generic.IEnumerator<long>
	// System.Collections.Generic.IEnumerator<object>
	// System.Collections.Generic.IEqualityComparer<int>
	// System.Collections.Generic.IEqualityComparer<long>
	// System.Collections.Generic.IEqualityComparer<object>
	// System.Collections.Generic.IList<AddBuffInfo>
	// System.Collections.Generic.IList<AttributeKVData>
	// System.Collections.Generic.IList<BattlePlayerEventData>
	// System.Collections.Generic.IList<SkillConstion>
	// System.Collections.Generic.IList<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.IList<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.IList<System.ValueTuple<int,int>>
	// System.Collections.Generic.IList<TimelineNode>
	// System.Collections.Generic.IList<UnityEngine.Vector2>
	// System.Collections.Generic.IList<byte>
	// System.Collections.Generic.IList<double>
	// System.Collections.Generic.IList<float>
	// System.Collections.Generic.IList<int>
	// System.Collections.Generic.IList<long>
	// System.Collections.Generic.IList<object>
	// System.Collections.Generic.KeyValuePair<int,TimelineModel>
	// System.Collections.Generic.KeyValuePair<int,UnityEngine.Vector2>
	// System.Collections.Generic.KeyValuePair<int,byte>
	// System.Collections.Generic.KeyValuePair<int,double>
	// System.Collections.Generic.KeyValuePair<int,float>
	// System.Collections.Generic.KeyValuePair<int,int>
	// System.Collections.Generic.KeyValuePair<int,long>
	// System.Collections.Generic.KeyValuePair<int,object>
	// System.Collections.Generic.KeyValuePair<long,long>
	// System.Collections.Generic.KeyValuePair<long,object>
	// System.Collections.Generic.KeyValuePair<object,SkillModel>
	// System.Collections.Generic.KeyValuePair<object,float>
	// System.Collections.Generic.KeyValuePair<object,int>
	// System.Collections.Generic.KeyValuePair<object,long>
	// System.Collections.Generic.KeyValuePair<object,object>
	// System.Collections.Generic.LinkedList.Enumerator<object>
	// System.Collections.Generic.LinkedList<object>
	// System.Collections.Generic.LinkedListNode<object>
	// System.Collections.Generic.List.Enumerator<AddBuffInfo>
	// System.Collections.Generic.List.Enumerator<AttributeKVData>
	// System.Collections.Generic.List.Enumerator<BattlePlayerEventData>
	// System.Collections.Generic.List.Enumerator<SkillConstion>
	// System.Collections.Generic.List.Enumerator<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.List.Enumerator<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.List.Enumerator<System.ValueTuple<int,int>>
	// System.Collections.Generic.List.Enumerator<TimelineNode>
	// System.Collections.Generic.List.Enumerator<UnityEngine.Vector2>
	// System.Collections.Generic.List.Enumerator<byte>
	// System.Collections.Generic.List.Enumerator<double>
	// System.Collections.Generic.List.Enumerator<float>
	// System.Collections.Generic.List.Enumerator<int>
	// System.Collections.Generic.List.Enumerator<long>
	// System.Collections.Generic.List.Enumerator<object>
	// System.Collections.Generic.List<AddBuffInfo>
	// System.Collections.Generic.List<AttributeKVData>
	// System.Collections.Generic.List<BattlePlayerEventData>
	// System.Collections.Generic.List<SkillConstion>
	// System.Collections.Generic.List<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.List<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.List<System.ValueTuple<int,int>>
	// System.Collections.Generic.List<TimelineNode>
	// System.Collections.Generic.List<UnityEngine.Vector2>
	// System.Collections.Generic.List<byte>
	// System.Collections.Generic.List<double>
	// System.Collections.Generic.List<float>
	// System.Collections.Generic.List<int>
	// System.Collections.Generic.List<long>
	// System.Collections.Generic.List<object>
	// System.Collections.Generic.ObjectComparer<AddBuffInfo>
	// System.Collections.Generic.ObjectComparer<AttributeKVData>
	// System.Collections.Generic.ObjectComparer<BattlePlayerEventData>
	// System.Collections.Generic.ObjectComparer<SkillConstion>
	// System.Collections.Generic.ObjectComparer<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.Generic.ObjectComparer<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.Generic.ObjectComparer<System.ValueTuple<int,int>>
	// System.Collections.Generic.ObjectComparer<TimelineNode>
	// System.Collections.Generic.ObjectComparer<UnityEngine.Vector2>
	// System.Collections.Generic.ObjectComparer<byte>
	// System.Collections.Generic.ObjectComparer<double>
	// System.Collections.Generic.ObjectComparer<float>
	// System.Collections.Generic.ObjectComparer<int>
	// System.Collections.Generic.ObjectComparer<long>
	// System.Collections.Generic.ObjectComparer<object>
	// System.Collections.Generic.ObjectEqualityComparer<SkillModel>
	// System.Collections.Generic.ObjectEqualityComparer<TimelineModel>
	// System.Collections.Generic.ObjectEqualityComparer<UnityEngine.Vector2>
	// System.Collections.Generic.ObjectEqualityComparer<byte>
	// System.Collections.Generic.ObjectEqualityComparer<double>
	// System.Collections.Generic.ObjectEqualityComparer<float>
	// System.Collections.Generic.ObjectEqualityComparer<int>
	// System.Collections.Generic.ObjectEqualityComparer<long>
	// System.Collections.Generic.ObjectEqualityComparer<object>
	// System.Collections.Generic.Queue.Enumerator<object>
	// System.Collections.Generic.Queue<object>
	// System.Collections.ObjectModel.ReadOnlyCollection<AddBuffInfo>
	// System.Collections.ObjectModel.ReadOnlyCollection<AttributeKVData>
	// System.Collections.ObjectModel.ReadOnlyCollection<BattlePlayerEventData>
	// System.Collections.ObjectModel.ReadOnlyCollection<SkillConstion>
	// System.Collections.ObjectModel.ReadOnlyCollection<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Collections.ObjectModel.ReadOnlyCollection<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Collections.ObjectModel.ReadOnlyCollection<System.ValueTuple<int,int>>
	// System.Collections.ObjectModel.ReadOnlyCollection<TimelineNode>
	// System.Collections.ObjectModel.ReadOnlyCollection<UnityEngine.Vector2>
	// System.Collections.ObjectModel.ReadOnlyCollection<byte>
	// System.Collections.ObjectModel.ReadOnlyCollection<double>
	// System.Collections.ObjectModel.ReadOnlyCollection<float>
	// System.Collections.ObjectModel.ReadOnlyCollection<int>
	// System.Collections.ObjectModel.ReadOnlyCollection<long>
	// System.Collections.ObjectModel.ReadOnlyCollection<object>
	// System.Comparison<AddBuffInfo>
	// System.Comparison<AttributeKVData>
	// System.Comparison<BattlePlayerEventData>
	// System.Comparison<SkillConstion>
	// System.Comparison<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Comparison<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Comparison<System.ValueTuple<int,int>>
	// System.Comparison<TimelineNode>
	// System.Comparison<UnityEngine.Vector2>
	// System.Comparison<byte>
	// System.Comparison<double>
	// System.Comparison<float>
	// System.Comparison<int>
	// System.Comparison<long>
	// System.Comparison<object>
	// System.Converter<object,int>
	// System.Func<SkillConstion,byte>
	// System.Func<System.Collections.Generic.KeyValuePair<int,int>,byte>
	// System.Func<TimelineNode,byte>
	// System.Func<UnityEngine.Vector2,UnityEngine.Vector2,float,UnityEngine.Vector2>
	// System.Func<UnityEngine.Vector2,byte>
	// System.Func<UnityEngine.Vector3,UnityEngine.Vector3,float,UnityEngine.Vector3>
	// System.Func<UnityEngine.Vector3>
	// System.Func<byte,byte>
	// System.Func<byte>
	// System.Func<float,float,float,float,float>
	// System.Func<float,float,float,float>
	// System.Func<int,UnityEngine.Vector2,byte>
	// System.Func<int,UnityEngine.Vector2>
	// System.Func<int,byte,byte>
	// System.Func<int,byte>
	// System.Func<int,double,byte>
	// System.Func<int,double>
	// System.Func<int,float,byte>
	// System.Func<int,float>
	// System.Func<int,int,byte>
	// System.Func<int,int>
	// System.Func<int,long,byte>
	// System.Func<int,long>
	// System.Func<int,object,byte>
	// System.Func<int,object>
	// System.Func<int>
	// System.Func<long,byte>
	// System.Func<long,object,byte>
	// System.Func<long,object>
	// System.Func<object,byte>
	// System.Func<object,float,byte>
	// System.Func<object,float>
	// System.Func<object,int,byte>
	// System.Func<object,int>
	// System.Func<object,long,byte>
	// System.Func<object,long>
	// System.Func<object,object,byte>
	// System.Func<object,object>
	// System.Func<object>
	// System.Linq.Buffer<object>
	// System.Linq.Enumerable.<TakeIterator>d__25<int>
	// System.Linq.Enumerable.Iterator<int>
	// System.Linq.Enumerable.Iterator<object>
	// System.Linq.Enumerable.WhereArrayIterator<int>
	// System.Linq.Enumerable.WhereArrayIterator<object>
	// System.Linq.Enumerable.WhereEnumerableIterator<int>
	// System.Linq.Enumerable.WhereEnumerableIterator<object>
	// System.Linq.Enumerable.WhereListIterator<int>
	// System.Linq.Enumerable.WhereListIterator<object>
	// System.Linq.Enumerable.WhereSelectArrayIterator<object,int>
	// System.Linq.Enumerable.WhereSelectEnumerableIterator<object,int>
	// System.Linq.Enumerable.WhereSelectListIterator<object,int>
	// System.Linq.EnumerableSorter<object,int>
	// System.Linq.EnumerableSorter<object>
	// System.Linq.OrderedEnumerable.<GetEnumerator>d__1<object>
	// System.Linq.OrderedEnumerable<object,int>
	// System.Linq.OrderedEnumerable<object>
	// System.Nullable<int>
	// System.Nullable<long>
	// System.Predicate<AddBuffInfo>
	// System.Predicate<AttributeKVData>
	// System.Predicate<BattlePlayerEventData>
	// System.Predicate<SkillConstion>
	// System.Predicate<System.Collections.Generic.KeyValuePair<int,int>>
	// System.Predicate<System.Collections.Generic.KeyValuePair<long,long>>
	// System.Predicate<System.ValueTuple<int,int>>
	// System.Predicate<TimelineNode>
	// System.Predicate<UnityEngine.Vector2>
	// System.Predicate<byte>
	// System.Predicate<double>
	// System.Predicate<float>
	// System.Predicate<int>
	// System.Predicate<long>
	// System.Predicate<object>
	// System.ValueTuple<double,double>
	// System.ValueTuple<int,int>
	// }}

	public void RefMethods()
	{
		// int BaseScene.addLogic<object>()
		// System.Void CLGameLoginServerRequest.requestAddRole<object>(string,RequestData_addRole,System.Action<object>,System.Action<string>)
		// System.Void CLGameLoginServerRequest.requestDeliver<object>(RequestData_Deliver,string,System.Action<object>,System.Action<string>)
		// System.Void CLGameLoginServerRequest.requestGetRole<object>(string,RequestData_getRole,System.Action<object>,System.Action<string>)
		// System.Void CLGameLoginServerRequest.requestLogin<object>(string,string,string,string,string,string,string,System.Action<object>,System.Action<string>)
		// System.Void CLGameLoginServerRequest.requestRoleList<object>(string,string,string,System.Action<object>,System.Action<string>)
		// System.Void CLGameLoginServerRequest.requestServerList<object>(string,string,string,System.Action<object>,System.Action<string>)
		// object DataControl.getSerialData<object>(int,long)
		// object DataControl.getShareData<object>(int)
		// System.Void GameLoginServerControl.login<object>(string,string,string,string,System.Action,System.Action<string>)
		// object Newtonsoft.Json.JsonConvert.DeserializeObject<object>(string)
		// object Newtonsoft.Json.JsonConvert.DeserializeObject<object>(string,Newtonsoft.Json.JsonSerializerSettings)
		// object Player.onDencryptData<object>(byte[])
		// object ShineEngine.LitJson.JsonMapper.ToObject<object>(string)
		// System.Void ShineEngine.ObjectUtils.arrayPutAll<object>(object[],object[])
		// object System.Activator.CreateInstance<object>()
		// int[] System.Array.ConvertAll<object,int>(object[],System.Converter<object,int>)
		// int[] System.Array.Empty<int>()
		// object[] System.Array.Empty<object>()
		// int System.Array.IndexOf<float>(float[],float)
		// int System.Array.IndexOf<int>(int[],int)
		// int System.Array.IndexOfImpl<float>(float[],float,int,int)
		// int System.Array.IndexOfImpl<int>(int[],int,int,int)
		// System.Void System.Array.Sort<int>(int[],System.Collections.Generic.IComparer<int>)
		// System.Void System.Array.Sort<int>(int[],int,int,System.Collections.Generic.IComparer<int>)
		// System.Void System.Array.Sort<long>(long[])
		// System.Void System.Array.Sort<long>(long[],int,int,System.Collections.Generic.IComparer<long>)
		// System.Void System.Array.Sort<object>(object[],System.Comparison<object>)
		// System.Collections.Generic.KeyValuePair<int,object> System.Collections.Generic.KeyValuePair.Create<int,object>(int,object)
		// bool System.Linq.Enumerable.Contains<int>(System.Collections.Generic.IEnumerable<int>,int)
		// bool System.Linq.Enumerable.Contains<int>(System.Collections.Generic.IEnumerable<int>,int,System.Collections.Generic.IEqualityComparer<int>)
		// bool System.Linq.Enumerable.Contains<long>(System.Collections.Generic.IEnumerable<long>,long)
		// bool System.Linq.Enumerable.Contains<long>(System.Collections.Generic.IEnumerable<long>,long,System.Collections.Generic.IEqualityComparer<long>)
		// int System.Linq.Enumerable.Count<int>(System.Collections.Generic.IEnumerable<int>)
		// int System.Linq.Enumerable.Count<object>(System.Collections.Generic.IEnumerable<object>)
		// int System.Linq.Enumerable.Count<object>(System.Collections.Generic.IEnumerable<object>,System.Func<object,bool>)
		// object System.Linq.Enumerable.First<object>(System.Collections.Generic.IEnumerable<object>,System.Func<object,bool>)
		// int System.Linq.Enumerable.FirstOrDefault<int>(System.Collections.Generic.IEnumerable<int>,System.Func<int,bool>)
		// object System.Linq.Enumerable.FirstOrDefault<object>(System.Collections.Generic.IEnumerable<object>,System.Func<object,bool>)
		// int System.Linq.Enumerable.LastOrDefault<int>(System.Collections.Generic.IEnumerable<int>)
		// System.Linq.IOrderedEnumerable<object> System.Linq.Enumerable.OrderBy<object,int>(System.Collections.Generic.IEnumerable<object>,System.Func<object,int>)
		// System.Collections.Generic.IEnumerable<int> System.Linq.Enumerable.Select<object,int>(System.Collections.Generic.IEnumerable<object>,System.Func<object,int>)
		// int System.Linq.Enumerable.Sum<object>(System.Collections.Generic.IEnumerable<object>,System.Func<object,int>)
		// System.Collections.Generic.IEnumerable<int> System.Linq.Enumerable.Take<int>(System.Collections.Generic.IEnumerable<int>,int)
		// System.Collections.Generic.IEnumerable<int> System.Linq.Enumerable.TakeIterator<int>(System.Collections.Generic.IEnumerable<int>,int)
		// System.Collections.Generic.List<int> System.Linq.Enumerable.ToList<int>(System.Collections.Generic.IEnumerable<int>)
		// System.Collections.Generic.List<object> System.Linq.Enumerable.ToList<object>(System.Collections.Generic.IEnumerable<object>)
		// System.Collections.Generic.IEnumerable<int> System.Linq.Enumerable.Where<int>(System.Collections.Generic.IEnumerable<int>,System.Func<int,bool>)
		// System.Collections.Generic.IEnumerable<object> System.Linq.Enumerable.Where<object>(System.Collections.Generic.IEnumerable<object>,System.Func<object,bool>)
		// System.Collections.Generic.IEnumerable<int> System.Linq.Enumerable.Iterator<object>.Select<int>(System.Func<object,int>)
		// object UnityEngine.Component.GetComponent<object>()
		// object[] UnityEngine.Component.GetComponents<object>()
		// object[] UnityEngine.Component.GetComponentsInChildren<object>()
		// object[] UnityEngine.Component.GetComponentsInChildren<object>(bool)
		// object UnityEngine.GameObject.AddComponent<object>()
		// object UnityEngine.GameObject.GetComponent<object>()
		// object[] UnityEngine.GameObject.GetComponents<object>()
		// object[] UnityEngine.GameObject.GetComponentsInChildren<object>()
		// object[] UnityEngine.GameObject.GetComponentsInChildren<object>(bool)
		// object UnityEngine.Object.Instantiate<object>(object)
	}
}