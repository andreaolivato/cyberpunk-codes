module CyberpunkCodes.Gig05

@if(ModuleExists("ModSettingsModule"))
import ModSettingsModule.*

public class CCG05Settings extends IScriptable {
    @runtimeProperty("ModSettings.mod", "Join Trauma Team")
    @runtimeProperty("ModSettings.displayName", "Trauma Team on your side in the city")
    @runtimeProperty("ModSettings.description", "Once you are hired, the Trauma Team crews you meet in the city do not turn on you. Off: they treat you as the game does. Your own crew and the people on the roof are on your side either way.")
    public let worldFriendly: Bool = true;
}

@if(ModuleExists("ModSettingsModule"))
public func CCG05RegisterSettings(settings: ref<CCG05Settings>) -> Void {
    ModSettings.RegisterListenerToClass(settings);
}

@if(!ModuleExists("ModSettingsModule"))
public func CCG05RegisterSettings(settings: ref<CCG05Settings>) -> Void {}
