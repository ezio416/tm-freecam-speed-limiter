const string  PLUGIN_COLOR = "\\$fa0";
const string  PLUGIN_ICON  = Icons::Kenney::Forward;
Meta::Plugin@ PLUGIN_META  = Meta::ExecutingPlugin();
const string  PLUGIN_TITLE = PLUGIN_COLOR + PLUGIN_ICON + "\\$g " + PLUGIN_META.Name;

bool g_overrideKey = false;

void Main() {
    Safety::Check();

    if (S_OverrideVersion.Length > 0) {
        if (S_OverrideVersion == GetApp().SystemPlatform.ExeVersion) {
            Safety::runAnyway = true;
        } else {
            S_OverrideVersion = "";
        }
    }

    if (!Safety::ShouldRun()) {
        Safety::NotifyUnsafe();
    }

    while (true) {
        yield();

        if (S_Enabled) {
            CGameControlCameraFree@ Cam = GetFreeCamControls();

            if (false
                or g_overrideKey
                or Cam is null
            ) {
                continue;
            }

            if (Cam.m_MoveSpeed < S_MinLimit) {
                Cam.m_MoveSpeed = S_MinLimit;
            }

            if (Cam.m_MoveSpeed > S_MaxLimit) {
                Cam.m_MoveSpeed = S_MaxLimit;
            }
        }
    }
}

void OnKeyPress(bool down, VirtualKey key) {
    g_overrideKey = true
        and down
        and key == S_Key
    ;
}

void OnSettingsChanged() {
    if (S_MinLimit < 0.0f) {
        S_MinLimit = 0.0f;
    }

    if (S_MaxLimit < 0.0f) {
        S_MaxLimit = 0.0f;
    }

    if (S_MinLimit > S_MaxLimit) {
        float min = S_MinLimit;
        S_MinLimit = S_MaxLimit;
        S_MaxLimit = min;
    }
}

void RenderMenu() {
    if (UI::MenuItem(
        PLUGIN_TITLE + (Safety::ShouldRun() ? "" : "\\$aaa (disabled)"),
        "",
        S_Enabled,
        Safety::ShouldRun()
    )) {
        S_Enabled = !S_Enabled;
    }
}
