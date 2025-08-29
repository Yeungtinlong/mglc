using System;
using System.Timers;
using System.Collections.Generic;
using UnityEngine;

namespace Wb.Extend
{
    class Task
    {
        public int golableTime = 0;
        public Action<int> endFunc = null;
        public string target = "";
        public bool isRecycle = false;

        public int rTimes = 0; //repeat
        public int cTime = 0; //time
        public bool pauseFlag = false;

        /// <summary>
        /// 定时任务
        /// </summary>
        /// <param name="golableTime">单位秒</param>
        /// <param name="endFunc">结束回调</param>
        /// <param name="target">任务名称</param>
        /// <param name="rTimes">循环次数，-1无限次循环、1执行一次</param>
        public Task(int golableTime, Action<int> endFunc, string target, int rTimes = 1)
        {
            cTime = 0;
            pauseFlag = false;
            this.golableTime = golableTime;
            this.endFunc = endFunc;
            this.target = target;
            this.rTimes = rTimes;
            if (rTimes == -1)
            {
                //-1时无限循环
                isRecycle = true;
            } 
            else
            {
                isRecycle = false;
            }
        }

        public void HeartBeat()
        {
            if (pauseFlag) return;
            cTime++;
        }

        public bool IsEnd() { return (cTime >= golableTime) ? true : false; } 

        public void CallEndFunc()
        {
            if (endFunc != null)
            {
                endFunc(rTimes);
            }
        }

        public void Recycle()
        {
            cTime = 0;
        }

        public bool IsRepeat()
        {
            return rTimes > 0 ? true : false;
        }

        public void Repeat()
        {
            rTimes -= 1;
        }

        private void Pause()
        {
            pauseFlag = true;
        }

        private void Resume()
        {
            pauseFlag = false;
        }

        public bool IsRecycle() { return isRecycle; } 
        public string GetTarget() { return target; } 
    }

    static class TimerTask
    {
        public static List<Task> taskList = new List<Task>();

        public static void InitTimer()
        {
            HeartBeat();
        }

        public static void HeartBeat()
        {
            for (int i = taskList.Count - 1; i >= 0; i--)
            {
                var task = taskList[i];
                task.HeartBeat();
                if (task.IsEnd())
                {
                    if (task.IsRecycle())
                    {
                        task.Recycle();
                        task.CallEndFunc();
                    }
                    else if(task.IsRepeat())
                    {
                        task.Recycle();
                        task.Repeat();
                        task.CallEndFunc();
                    }
                    else
                    {
                        taskList.RemoveAt(i);
                    }
                }
            }
        }

        /// <summary>
        /// 添加定时任务
        /// </summary>
        /// <param name="golableTime">单位秒</param>
        /// <param name="endFunc">结束回调</param>
        /// <param name="target">任务名称</param>
        /// <param name="rTimes">循环次数，-1无限次循环、1执行一次</param>
        public static void AddTask(int golableTime, Action<int> endFunc, string target, int rTimes = 1)
        {
            taskList.Add(new Task(golableTime, endFunc, target, rTimes));
        }

        public static void AddTask(Task task)
        {
            taskList.Add(task);
        }

        public static void RemoveTask(Task task)
        {
            for (int i = taskList.Count - 1; i >= 0; i--)
            {
                if (taskList[i] == task)
                {
                    taskList.RemoveAt(i);
                    break;
                }
            }
        }

        public static void RemoveTaskByTarget(string target)
        {
            for (int i = taskList.Count - 1; i >= 0; i--)
            {
                if (taskList[i].GetTarget() == target)
                {
                    taskList.RemoveAt(i);
                    break;
                }
            }
        }

        public static bool HaveTargetTask(string target)
        {
            for (int i = taskList.Count - 1; i >= 0; i--)
            {
                if (taskList[i].GetTarget() == target) return true;
            }
            return false;
        }
    }
}
