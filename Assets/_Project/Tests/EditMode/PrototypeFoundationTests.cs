using System.Collections.Generic;
using NUnit.Framework;
using UnityEngine;

namespace UltimateMathsAdventure.Tests
{
    public sealed class PrototypeFoundationTests
    {
        [Test]
        public void CanonicalNpcRoster_HasThirtyUniqueStableIds()
        {
            Assert.AreEqual(30,NpcRosterCatalog.All.Length);
            var ids=new HashSet<string>();
            foreach(NpcDefinition npc in NpcRosterCatalog.All)
            {
                Assert.IsNotEmpty(npc.id);
                Assert.IsNotEmpty(npc.fullName);
                Assert.IsNotEmpty(npc.occupation);
                Assert.IsTrue(ids.Add(npc.id),"Duplicate NPC ID: "+npc.id);
            }
        }

        [Test]
        public void MarketActivity_AcceptsCorrectAnswerAndCompletesOnce()
        {
            GameObject go=new GameObject("Test market activity");
            try
            {
                Interactable activity=go.AddComponent<Interactable>();
                Assert.IsTrue(activity.TrySubmitAnswer("24",out string feedback));
                Assert.IsTrue(activity.Completed);
                Assert.IsTrue(feedback.Contains("Correct"));
                Assert.IsTrue(activity.TrySubmitAnswer("wrong",out _));
            }
            finally { Object.DestroyImmediate(go); }
        }

        [Test]
        public void MarketActivity_RejectsWrongAnswerWithoutCompleting()
        {
            GameObject go=new GameObject("Test market activity");
            try
            {
                Interactable activity=go.AddComponent<Interactable>();
                Assert.IsFalse(activity.TrySubmitAnswer("25",out _));
                Assert.IsFalse(activity.Completed);
            }
            finally { Object.DestroyImmediate(go); }
        }
    }
}
