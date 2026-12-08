using KSL.API;
using UnityEngine;

namespace Serene
{
    [KSLMeta("serene", "0.1.0", "Serene")]
    public class SereneMod : BaseMod
    {
        private bool enabled_ = true;
        private bool vehicleTools_ = false;
        private bool visualTools_ = false;
        private float testValue_ = 50.0f;

        private void Start()
        {
            Kino.Log.Info("[Serene] Native KSL mod started successfully.");
        }

        public override void OnUIDraw()
        {
            Kino.UI.Label("SERENE");
            Kino.UI.Label("Native KSL test build - v0.1.0");
            Kino.UI.HorizontalLine();

            if (Kino.UI.Toggle("Enable Serene", ref enabled_))
                Kino.Log.Info("[Serene] Enabled: " + enabled_);

            if (Kino.UI.Toggle("Vehicle tools (test)", ref vehicleTools_))
                Kino.Log.Info("[Serene] Vehicle tools: " + vehicleTools_);

            if (Kino.UI.Toggle("Visual tools (test)", ref visualTools_))
                Kino.Log.Info("[Serene] Visual tools: " + visualTools_);

            if (Kino.UI.Slider(ref testValue_, 0.0f, 100.0f, "Test slider: " + testValue_.ToString("F0")))
                Kino.Log.Info("[Serene] Test slider: " + testValue_.ToString("F0"));

            Kino.UI.HorizontalLine();
            Kino.UI.Label("If this panel appears, Serene is running as a native KSL mod.");
        }

        public override void OnAdditionalAboutUIDraw()
        {
            Kino.UI.Label("Serene native KSL test build.");
        }
    }
}
