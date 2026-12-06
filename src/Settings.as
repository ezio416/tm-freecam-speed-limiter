[Setting category="General" name="Enabled"]
bool S_Enabled = false;

[Setting category="General" name="Minimum speed" min=0.0f max=1000.0f description="0 would normally mean stopped, but because of how the speed limit works, it just means very slow"]
float S_MinLimit = 0.0f;

[Setting category="General" name="Maximum speed" min=0.0f max=1000.0f description="0 would normally mean stopped, but because of how the speed limit works, it just means very slow"]
float S_MaxLimit = 100.0f;

[Setting category="General" name="Override key" description="When pressed, the set speed limits are ignored, making the camera act as normal"]
VirtualKey S_Key = VirtualKey::C;


[Setting category="Safety" hidden]
string S_OverrideVersion;

[SettingsTab name="Safety" icon="ExclamationTriangle" order=0]
void SettingsTab_Safety() {
    if (Safety::safe) {
        UI::Text("Plugin is safe to run on this game version :)");
        return;
    }

    Safety::runAnyway = UI::Checkbox(
        "\\$fa0Override safety and run plugin anyway",
        Safety::runAnyway
    );

    if (Safety::runAnyway) {
        UI::Indent(30.0f);

        S_OverrideVersion = UI::Checkbox(
            "\\$fa0Remember this game version (" + Safety::gameVersion + ")",
            S_OverrideVersion.Length > 0
        )
            ? Safety::gameVersion
            : ""
        ;

        UI::Indent(-30.0f);

    } else {
        S_OverrideVersion = "";
    }
}
