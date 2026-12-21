using System;
using System.IO;
using UnityEngine;

namespace UltimateMathsAdventure
{
    [Serializable] public sealed class LocalGameSave
    {
        public int schemaVersion=1;
        public string profileName="Learner";
        public float playerX,playerY,playerZ;
        public string[] completedActivities=Array.Empty<string>();
    }

    public static class LocalSaveService
    {
        private static string SavePath => Path.Combine(Application.persistentDataPath,"asempadistrict-save.json");
        public static void Save(Transform player,string profileName)
        {
            if(player==null) throw new ArgumentNullException(nameof(player));
            LocalGameSave save=new LocalGameSave { profileName=profileName, playerX=player.position.x, playerY=player.position.y, playerZ=player.position.z };
            string json=JsonUtility.ToJson(save,true);
            string temp=SavePath+".tmp";
            File.WriteAllText(temp,json);
            string backup=SavePath+".bak";
            if(File.Exists(SavePath))
            {
                if(File.Exists(backup)) File.Delete(backup);
                File.Move(SavePath,backup);
            }
            try
            {
                File.Move(temp,SavePath);
                if(File.Exists(backup)) File.Delete(backup);
            }
            catch
            {
                if(!File.Exists(SavePath) && File.Exists(backup)) File.Move(backup,SavePath);
                throw;
            }
        }
        public static bool TryLoad(out LocalGameSave save)
        {
            if (TryRead(SavePath, out save)) return true;
            string backup=SavePath+".bak";
            if (TryRead(backup, out save))
            {
                Debug.LogWarning("Restored the previous known-good local save from backup.");
                return true;
            }
            save=null;
            return false;
        }

        private static bool TryRead(string path,out LocalGameSave save)
        {
            save=null;
            if(!File.Exists(path)) return false;
            try
            {
                LocalGameSave candidate=JsonUtility.FromJson<LocalGameSave>(File.ReadAllText(path));
                if(candidate==null || candidate.schemaVersion!=1) return false;
                save=candidate;
                return true;
            }
            catch(Exception ex)
            {
                Debug.LogError("Save could not be read at "+path+": "+ex.Message);
                return false;
            }
        }
    }
}
