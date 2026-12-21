module CyberpunkCodes.Gig05
import CyberpunkCodes.Shared.Gig05.*

public abstract class CCG05Shift {
    public static func CommunityRef() -> String { return "$/mod/cc_g05_cast/#cc_g05_cast_com"; }
    public static func ScavEntries() -> array<CName> {
        return [n"scav1", n"scav2", n"scav3", n"scav4", n"scav5"];
    }
    public static func CrewEntries() -> array<CName> {
        return [n"lead", n"soldier", n"medic"];
    }
    public static func RoofCrewEntries() -> array<CName> {
        return [n"lead_r", n"soldier_r", n"medic_r"];
    }
    public static func ClientEntry() -> CName { return n"client"; }
    public static func CommunityRef2() -> String { return "$/mod/cc_g05_cast2/#cc_g05_cast2_com"; }
    public static func Gang(call: Int32) -> array<CName> {
        if call == 1 {
            return [n"six1", n"six2", n"six3", n"six4", n"six_sn", n"six5", n"six6", n"six7"];
        }
        if call == 2 {
            return [n"ani1", n"ani2", n"ani3", n"ani4", n"ani5"];
        }
        if call == 3 {
            return [n"val1", n"val2", n"val3", n"val4", n"runner"];
        }
        return CCG05Shift.ScavEntries();
    }
    public static func Client2(call: Int32) -> CName {
        if call == 1 { return n"client_a"; }
        if call == 2 { return n"client_b"; }
        return n"client_c";
    }
    public static func MonSeconds(call: Int32) -> Int32 {
        if call > 10 { return call == 11 ? 180 : call == 12 ? 150 : 140; }
        return call == 1 ? 140 : call == 2 ? 60 : 90;
    }
    public static func MonStart(call: Int32) -> Float {
        if call > 10 { return call == 11 ? 75.0 : call == 12 ? 70.0 : 70.0; }
        return call == 1 ? 70.0 : call == 2 ? 60.0 : 65.0;
    }
    public static func LostFact(call: Int32) -> String {
        return call > 10 ? "cc_g05_s1_lost" + IntToString(call - 10) : "cc_g05_s2_lost" + IntToString(call);
    }
    public static func MonFill() -> Float { return 6.0; }
    public static func FirstWave(name: CName) -> Bool {
        return Equals(name, n"six1") || Equals(name, n"six2") || Equals(name, n"six3") || Equals(name, n"six4")
            || Equals(name, n"six_sn");
    }
    public static func IsDown(npc: ref<ScriptedPuppet>) -> Bool {
        if !ScriptedPuppet.IsAlive(npc) || ScriptedPuppet.IsDefeated(npc) || ScriptedPuppet.IsUnconscious(npc) {
            return true;
        }
        let bb: ref<IBlackboard> = npc.GetPuppetStateBlackboard();
        return IsDefined(bb) && bb.GetBool(GetAllBlackboardDefs().PuppetState.IsBodyDisposed);
    }
    public static func GangDown(npc: ref<ScriptedPuppet>) -> Void {
        let agent: ref<AttitudeAgent> = npc.GetAttitudeAgent();
        if !IsDefined(agent) || NotEquals(agent.GetAttitudeGroup(), n"cc_g05_gang") {
            return;
        }
        let sys: ref<TraumaTeamShift> = GameInstance.GetScriptableSystemsContainer(npc.GetGame())
            .Get(n"CyberpunkCodes.Gig05.TraumaTeamShift") as TraumaTeamShift;
        if IsDefined(sys) {
            sys.Poke();
        }
    }
    public static func NearClient() -> Float { return 9.0; }
    public static func MedicNear() -> Float { return 1.5; }
    public static func MedicOut() -> Float { return 2.0; }
    public static func MedicResend() -> Float { return 4.5; }
    public static func Text(key: CName, english: String) -> String {
        let t: String = GetLocalizedTextByKey(key);
        if StrLen(t) == 0 || Equals(t, NameToString(key)) {
            return english;
        }
        return t;
    }
    public static func Card(call: Int32) -> String {
        if call == 11 { return CCG05Shift.Text(n"cc-g05-card-s1-1", "Biomon alarm // Scavs on site"); }
        if call == 12 { return CCG05Shift.Text(n"cc-g05-card-s1-2", "Client down // Scavs on site"); }
        if call == 13 { return CCG05Shift.Text(n"cc-g05-card-s1-3", "Client down // Scavs all around"); }
        if call == 1 { return CCG05Shift.Text(n"cc-g05-card-1", "Gunshot wounds // 6th Street on site"); }
        if call == 2 { return CCG05Shift.Text(n"cc-g05-card-2", "Multiple gunshot wounds // Shooters on site"); }
        return CCG05Shift.Text(n"cc-g05-card-3", "Cardiac arrest // Biomon signal unstable");
    }
    public static func RecruiterEntry() -> CName { return n"recruiter"; }
    public static func Ride() -> TweakDBID { return t"GameplayRestriction.cc_g05_ride"; }
    public static func PoliceLock() -> CName { return n"cc_g05_shift"; }
    // game hours
    public static func RestHours() -> Int32 { return 12; }
    // nisha
    public static func Recruiter() -> Vector4 { return new Vector4(-1344.6, 1745.3, 18.2, 1.0); }
    public static func RecruiterGap() -> Float { return 60.0; }
    public static func LostNear() -> Float { return 25.0; }
    public static func LostOff() -> Float { return 10.0; }
    public static func LostTicks() -> Int32 { return 5; }
    public static func CrewCard() -> TweakDBID { return t"Keycards.cc_g07_crew_card"; }
    public static func Pad() -> Vector4 { return new Vector4(-1362.0, 1793.0, 128.0, 1.0); }
    public static func PadSpots() -> array<Vector4> {
        return [new Vector4(-1361.0, 1787.4, 129.0, 1.0), new Vector4(-1357.0, 1789.6, 129.0, 1.0),
                new Vector4(-1365.0, 1789.6, 129.0, 1.0)];
    }
    public static func RoundV(a: Vector4, b: Vector4, v: Vector4) -> Vector4 {
        let ex: Float = b.X - a.X;
        let ey: Float = b.Y - a.Y;
        let len2: Float = ex * ex + ey * ey;
        if len2 < 0.01 {
            return b;
        }
        let t: Float = ((v.X - a.X) * ex + (v.Y - a.Y) * ey) / len2;
        t = MaxF(0.0, MinF(1.0, t));
        let cx: Float = a.X + ex * t - v.X;
        let cy: Float = a.Y + ey * t - v.Y;
        let d: Float = SqrtF(cx * cx + cy * cy);
        if d >= CCG05Shift.VClear() {
            return b;
        }
        if d < 0.05 {
            let l: Float = SqrtF(len2);
            cx = -ey / l;
            cy = ex / l;
            d = 1.0;
        }
        return new Vector4(v.X + cx / d * CCG05Shift.VRound(), v.Y + cy / d * CCG05Shift.VRound(), b.Z, 1.0);
    }
    public static func VClear() -> Float { return 1.0; }
    public static func VRound() -> Float { return 1.3; }
    public static func PadNear() -> Float { return 40.0; }
    public static func PadOff() -> Float { return 15.0; }
    public static func PadAway() -> Float { return 30.0; }
    public static func AvHover() -> Float { return 0.5; }
    public static func PadTicks() -> Int32 { return 5; }
    public static func PadRest() -> Int32 { return 20; }
    public static func PadMax() -> Int32 { return 2; }
    public static func ClearTicks() -> Int32 { return 3; }
    // 10s
    public static func MinFightTicks() -> Int32 { return 10; }
    // 60s
    public static func NoShowTicks() -> Int32 { return 60; }
    public static func ShieldAfter() -> Float { return 4.0; }
    public static func ShieldCap() -> Float { return 20.0; }
    public static func OrphanTicks() -> Int32 { return 30; }
    public static func EqxWaitTicks() -> Int32 { return 10; }
    public static func WarpStop(i: Int32) -> Float {
        if i == 5 { return 210.0; }
        if i == 6 { return 200.0; }
        if i == 7 { return 210.0; }
        if i == 4 || i == 8 { return 90.0; }
        return 420.0;
    }
    public static func NearReach(i: Int32) -> Float {
        if i == 5 { return 340.0; }
        if i == 6 { return 330.0; }
        if i == 7 { return 250.0; }
        if i == 8 { return 380.0; }
        return CCG05Shift.WarpStop(i) + 150.0;
    }
    public static func SkipSeconds() -> Float { return 3.0; }
    public static func LandSoonReach() -> Float { return 55.0; }
    // x8
    public static func WarpSpeed() -> Float { return 64.0; }
    // 30s
    public static func WarpTicks() -> Int32 { return 120; }
    // 4 = home
    public static func Landing(i: Int32) -> Vector4 {
        // hotel roof
        if i == 1 { return new Vector4(-2148.7, 477.7, 95.8, 1.0); }
        // by the water
        if i == 2 { return new Vector4(-2370.2, 419.2, 8.7, 1.0); }
        // kabuki plaza
        if i == 3 { return new Vector4(-1971.5, 1213.5, 8.9, 1.0); }
        if i == 5 { return new Vector4(-1121.36, -332.56, 55.36, 1.0); }
        if i == 6 { return new Vector4(-1248.78, 68.53, 8.01, 1.0); }
        if i == 7 { return new Vector4(-2431.02, -631.33, 7.32, 1.0); }
        if i == 8 { return new Vector4(-1362.0, 1793.0, 129.0, 1.0); }
        return new Vector4(-1082.6, 1751.1, 129.2, 1.0);
    }
    public static func RoofLine() -> Float { return 128.5; }
    public static func InCenterFrame(p: Vector4) -> Vector4 {
        let dx: Float = p.X + 1334.405;
        let dy: Float = p.Y - 1745.36;
        return new Vector4(dx * 0.9961947 - dy * 0.0871557, dx * 0.0871557 + dy * 0.9961947, p.Z, 1.0);
    }
    public static func InCenter(p: Vector4) -> Bool {
        let c: Vector4 = CCG05Shift.InCenterFrame(p);
        return c.Z > 17.0 && c.Z < 24.0 && c.X > -47.0 && c.X < 8.8 && c.Y > 0.3 && c.Y < 36.0;
    }
    public static func InArmory(p: Vector4) -> Bool {
        let c: Vector4 = CCG05Shift.InCenterFrame(p);
        return CCG05Shift.InCenter(p) && c.X > -38.5 && c.X < -27.0 && c.Y > 25.5 && c.Y < 34.5;
    }
    public static func ArmoryObjectiveOn(game: GameInstance) -> Bool {
        let jm: ref<JournalManager> = GameInstance.GetJournalManager(game);
        if !IsDefined(jm) {
            return false;
        }
        let entry: wref<JournalEntry> = jm.GetEntryByString(
            "quests/street_stories/cc_g05_trauma_team/phase_main/obj_up", "gameJournalQuestObjective");
        return IsDefined(entry) && Equals(jm.GetEntryState(entry), gameJournalEntryState.Active);
    }
    public static func RoofLanding() -> Vector4 { return new Vector4(-1374.4, 1775.96, 129.1, 1.0); }
    public static func OnRoof(p: Vector4) -> Bool {
        return p.Z > CCG05Shift.RoofLine() - 2.0 && p.X > -1396.0 && p.X < -1257.0
            && p.Y > 1739.0 && p.Y < 1826.0;
    }
    public static func StreetLine() -> Float { return 19.5; }
    public static func Outfit() -> TweakDBID { return t"Items.cc_g05_outfit"; }
    public static func Gun() -> TweakDBID { return t"Items.Preset_Dian_Trauma"; }
    public static func SaveLock() -> CName { return n"cc_g05_aboard"; }
}

@if(ModuleExists("CyberpunkCodes.Gig07"))
public func CCG05HasCenter() -> Bool { return true; }
@if(!ModuleExists("CyberpunkCodes.Gig07"))
public func CCG05HasCenter() -> Bool { return false; }

public class TraumaTeamShift extends ScriptableSystem {

    private let m_fresh: Bool;
    private let m_tick: Int32;
    private let m_medicSent: Bool;
    private let m_homeVia: array<Vector4>;
    private let m_homeLeft: array<Bool>;
    private let m_medicOutAt: Float;
    private let m_medicLastSend: Float;
    private let m_fightTicks: Int32;
    private let m_emptyTicks: Int32;
    private let m_comTick: Int32;
    private let m_comOk: Bool;
    private let m_comId: EntityID;
    private persistent let m_before: ItemID;
    private persistent let m_gunSlot: Int32;
    private persistent let m_gunBefore: ItemID;
    private let m_locked: Bool;
    private let m_policeOff: Bool;
    private let m_shieldReady: Int32;
    private let m_readyAt: Float;
    private let m_freeAt: Float;
    private let m_loopToken: Int32;
    private let m_loopAt: Float;
    private let m_shieldOn: Bool;
    private let m_orphanTicks: Int32;
    private persistent let m_eqxWasOn: Bool;
    private persistent let m_eqxBack: Bool;
    private let m_eqxWaits: Int32;
    private let m_warping: Bool;
    private let m_warpTicks: Int32;
    private let m_scavsSeen: Bool;
    private let m_helmet: ref<TraumaTeamHelmet>;
    private let m_hudWorn: Bool;
    private let m_visorOpen: Bool;
    private let m_lDown: Bool;
    private let m_lToken: Int32;
    private let m_hudLoop: Bool;
    private let m_changedKnown: Bool;
    private let m_changedWas: Int32;
    private let m_lostTicks: Int32;
    private let m_padTicks: Int32;
    private let m_padRest: Int32;
    private let m_padCount: Int32;
    private let m_padZ: Float;
    private let m_settings: ref<CCG05Settings>;
    private let m_screen: Int32;
    private let m_screenKnown: Bool;
    private let m_screenListener: Uint32;
    private let m_hiredListener: Uint32;

    private func OnAttach() -> Void {
        this.m_settings = new CCG05Settings();
        CCG05RegisterSettings(this.m_settings);
        this.m_fresh = true;
        this.m_comTick = -1;
        this.m_medicOutAt = -1.0;
        this.Schedule(6.0);
    }

    private cb func OnKey(evt: ref<KeyInputEvent>) {
        if NotEquals(evt.GetKey(), EInputKey.IK_L) {
            return;
        }
        if Equals(evt.GetAction(), EInputAction.IACT_Press) {
            if !this.m_lDown {
                this.m_lDown = true;
                this.m_lToken += 1;
                let cb: ref<CCG05VisorHold> = new CCG05VisorHold();
                cb.system = this;
                cb.token = this.m_lToken;
                GameInstance.GetDelaySystem(this.GetGameInstance()).DelayCallback(cb, 0.5, false);
            }
        } else {
            if Equals(evt.GetAction(), EInputAction.IACT_Release) {
                this.m_lDown = false;
                this.m_lToken += 1;
            }
        }
        return;
    }

    public func VisorHeld(token: Int32) -> Void {
        if !this.m_lDown || token != this.m_lToken || !this.m_hudWorn {
            return;
        }
        let game: GameInstance = this.GetGameInstance();
        let ui: ref<IBlackboard> = GameInstance.GetBlackboardSystem(game).Get(GetAllBlackboardDefs().UI_System);
        if IsDefined(ui) && ui.GetBool(GetAllBlackboardDefs().UI_System.IsInMenu) {
            return;
        }
        this.m_visorOpen = !this.m_visorOpen;
        let player: ref<PlayerPuppet> = GameInstance.GetPlayerSystem(game).GetLocalPlayerMainGameObject() as PlayerPuppet;
        let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
        if IsDefined(player) && IsDefined(qs) {
            if !this.m_visorOpen {
                this.m_helmet.HideAll();
                this.m_hudWorn = false;
            }
            this.Helmet(game, qs, player);
        }
    }

    private let m_offDutyKnown: Bool;
    private let m_offDutyWas: Int32;
    private let m_offDutyAt: Float;

    private func ChangingBack(game: GameInstance, qs: ref<QuestsSystem>) -> Bool {
        let now: Float = EngineTime.ToFloat(GameInstance.GetSimTime(game));
        let v: Int32 = qs.GetFactStr("cc_g05_off_duty");
        if this.m_offDutyKnown && this.m_offDutyWas <= 0 && v > 0 {
            this.m_offDutyAt = now;
        }
        this.m_offDutyKnown = true;
        this.m_offDutyWas = v;
        return v > 0 && this.m_offDutyAt > 0.0 && now - this.m_offDutyAt < 3.0;
    }

    public func HelmetLoop() -> Void {
        let game: GameInstance = this.GetGameInstance();
        let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
        let ps: ref<PlayerSystem> = GameInstance.GetPlayerSystem(game);
        if !IsDefined(qs) || !IsDefined(ps) || !IsDefined(this.m_helmet) || !this.m_hudWorn {
            this.m_hudLoop = false;
            return;
        }
        if this.ChangingBack(game, qs) {
            this.m_helmet.HideAll();
            this.m_hudWorn = false;
            this.m_visorOpen = false;
            this.m_hudLoop = false;
            return;
        }
        let player: ref<PlayerPuppet> = ps.GetLocalPlayerMainGameObject() as PlayerPuppet;
        if IsDefined(player) && !this.m_visorOpen && !this.m_helmet.IsShown() {
            this.Helmet(game, qs, player);
        }
        if IsDefined(player) {
            this.m_helmet.Poll(player);
        }
        let cb: ref<CCG05HelmetLoop> = new CCG05HelmetLoop();
        cb.system = this;
        GameInstance.GetDelaySystem(game).DelayCallback(cb, 0.25, false);
    }

    public func Schedule(delay: Float) -> Void {
        let cb: ref<CCG05ShiftTick> = new CCG05ShiftTick();
        cb.system = this;
        GameInstance.GetDelaySystem(this.GetGameInstance()).DelayCallback(cb, delay, false);
    }

    public func Tick() -> Void {
        let game: GameInstance = this.GetGameInstance();
        let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
        let ps: ref<PlayerSystem> = GameInstance.GetPlayerSystem(game);
        if !IsDefined(qs) || !IsDefined(ps) {
            this.Schedule(6.0);
            return;
        }
        let player: ref<PlayerPuppet> = ps.GetLocalPlayerMainGameObject() as PlayerPuppet;
        if !IsDefined(player) {
            this.Schedule(6.0);
            return;
        }
        this.m_tick += 1;

        if this.m_fresh {
            this.m_fresh = false;
            this.AfterLoad(qs, player);
            if !CCG05HasCenter() {
                CCSharedHud.NotifyTyped(game, GetLocalizedTextByKey(n"cc-g05-need-center"), SimpleMessageType.Negative, 12.0);
            }
        }
        this.Card(game, qs, player);
        this.Ad(qs);
        let fighting: Bool = qs.GetFactStr("cc_g05_fight_on") > 0;
        if fighting {
            this.m_monOffAt = 0;
            this.Fight(game, qs, player, true);
        } else {
            this.m_fightTicks = 0;
            this.m_emptyTicks = 0;
            this.m_scavsSeen = false;
            if this.m_monOffAt == 0 {
                this.m_monOffAt = this.m_tick + 5;
            }
            if this.m_tick >= this.m_monOffAt {
                this.MonitorOff(game);
            }
        }
        this.Shift(game, qs, player);
        this.Park(game, qs);
        this.Screen(game, qs);
        this.Regroup(game, qs);
        this.OldBoardWait(game, qs);
        this.MedicRush(game, qs, player);
        this.CrewHome(game, qs, player);
        this.Ready(game, qs, player);
        this.DevDownScavs(game, qs);
        this.Warp(game, qs, player);
        this.NearLanding(qs, player);
        this.LandSoon(game, qs, player);
        this.AtLift(game, qs, player);
        this.NextShift(game, qs, player);
        this.RecruiterWatch(game, qs, player);
        this.PadMoved(game, qs);
        this.PadWatch(game, qs, player);
        this.Helmet(game, qs, player);
        this.RoofTraffic(game, qs, player);
        this.Colleagues(game, qs);

        if this.m_warping {
            this.Schedule(0.25);
        } else {
            if fighting || qs.GetFactStr("cc_g05_on_shift") > 0
                    || qs.GetFactStr("cc_g05_on_roof") > 0
                    || qs.GetFactStr("cc_g05_hired") > 0 && qs.GetFactStr("cc_g05_shift_done") <= 0 {
                this.Schedule(1.0);
            } else {
                // idle
                this.Schedule(3.0);
            }
        }
    }

    private func Colleagues(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_hired") <= 0 {
            return;
        }
        let att: ref<AttitudeSystem> = GameInstance.GetAttitudeSystem(game);
        if !IsDefined(att) {
            return;
        }
        let friendly: Bool = !IsDefined(this.m_settings) || this.m_settings.worldFriendly
            || qs.GetFactStr("cc_g05_on_shift") > 0 || qs.GetFactStr("cc_g05_on_roof") > 0;
        let now: EAIAttitude = att.GetAttitudeRelation(n"traumateam", n"player");
        if friendly {
            if NotEquals(now, EAIAttitude.AIA_Friendly) {
                att.SetAttitudeGroupRelationPersistent(n"traumateam", n"player", EAIAttitude.AIA_Friendly);
            }
        } else {
            if Equals(now, EAIAttitude.AIA_Friendly) {
                att.SetAttitudeGroupRelationPersistent(n"traumateam", n"player", EAIAttitude.AIA_Neutral);
            }
        }
    }

    private func AfterLoad(qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        GameInstance.GetCallbackSystem().RegisterCallback(n"Input/Key", this, n"OnKey");
        this.m_screenListener = qs.RegisterListener(n"cc_g05_screen", this, n"OnScreenFact");
        this.m_screenKnown = false;
        this.m_hiredListener = qs.RegisterListener(n"cc_g05_hired", this, n"OnHiredFact");
        qs.SetFactStr("cc_g05_warp", 0);
        this.m_padCount = 0;
        let at: Vector4 = player.GetWorldPosition();
        if at.Z > 25.0 && at.X > -1309.0 && at.X < -1255.0 && at.Y > 1755.0 && at.Y < 1775.0 {
            let face: EulerAngles;
            face.Yaw = 180.0;
            GameInstance.GetTeleportationFacility(this.GetGameInstance()).Teleport(player, CCG05Shift.RoofLanding(), face);
        }
        this.m_shieldReady = 0;
        this.ShieldOn(this.GetGameInstance(), player, false);
        if qs.GetFactStr("cc_g05_on_shift") > 0 {
            StatusEffectHelper.RemoveStatusEffect(player, CCG05Shift.Ride());
        } else {
            this.Police(true);
        }
    }

    private func Police(on: Bool) -> Void {
        let req: ref<TogglePreventionSystem> = new TogglePreventionSystem();
        req.sourceName = CCG05Shift.PoliceLock();
        req.isActive = on;
        let ps: ref<PreventionSystem> = GameInstance.GetScriptableSystemsContainer(this.GetGameInstance()).Get(n"PreventionSystem") as PreventionSystem;
        if IsDefined(ps) {
            ps.QueueRequest(req);
        }
        this.m_policeOff = !on;
    }

    private func CityScenes(qs: ref<QuestsSystem>, onShift: Bool) -> Void {
        let scenes: array<String>;
        // downtown
        ArrayPush(scenes, "cs_cct_dtn_intervention_disabled");
        ArrayPush(scenes, "cs_cct_cpz_intervention_disabled");
        ArrayPush(scenes, "cs_hey_spr_intervention_disabled");
        let i: Int32 = 0;
        while i < ArraySize(scenes) {
            let mine: String = "cc_g05_scene_off_" + IntToString(i);
            if onShift {
                if qs.GetFactStr(scenes[i]) <= 0 {
                    qs.SetFactStr(scenes[i], 1);
                    qs.SetFactStr(mine, 1);
                }
            } else {
                // put back
                if qs.GetFactStr(mine) > 0 {
                    qs.SetFactStr(scenes[i], 0);
                    qs.SetFactStr(mine, 0);
                }
            }
            i += 1;
        }
    }

    private func Shift(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let onShift: Bool = qs.GetFactStr("cc_g05_on_shift") > 0;
        let aboard: Bool = qs.GetFactStr("cc_g05_aboard") > 0;
        if aboard && !this.m_locked {
            SaveLocksManager.RequestSaveLockAdd(game, CCG05Shift.SaveLock());
            this.m_locked = true;
        } else {
            if !aboard && this.m_locked {
                SaveLocksManager.RequestSaveLockRemove(game, CCG05Shift.SaveLock());
                this.m_locked = false;
            }
        }

        if onShift && !this.m_policeOff {
            this.Police(false);
        } else {
            if !onShift && this.m_policeOff {
                this.Police(true);
            }
        }

        this.CityScenes(qs, onShift);

        let changed: Int32 = qs.GetFactStr("cc_g05_changed");
        if this.m_changedKnown && this.m_changedWas <= 0 && changed > 0 {
            qs.SetFactStr("cc_g05_dressed", 0);
        }
        this.m_changedKnown = true;
        this.m_changedWas = changed;

        let wear: Bool = qs.GetFactStr("cc_g05_off_duty") <= 0
            && (onShift || qs.GetFactStr("cc_g05_suit_up") > 0);
        if wear && qs.GetFactStr("cc_g05_dressed") <= 0 {
            qs.SetFactStr("cc_g05_dressed", 1);
            this.Dress(game, player);
        }

        if !wear && qs.GetFactStr("cc_g05_dressed") > 0 {
            qs.SetFactStr("cc_g05_dressed", 0);
            this.Undress(game, player);
        } else {
            this.EqxBack(game, player);
        }
    }

    private func Equipment(game: GameInstance) -> ref<EquipmentSystem> {
        return GameInstance.GetScriptableSystemsContainer(game).Get(n"EquipmentSystem") as EquipmentSystem;
    }

    private func Dress(game: GameInstance, player: ref<PlayerPuppet>) -> Void {
        let ts: ref<TransactionSystem> = GameInstance.GetTransactionSystem(game);
        let eq: ref<EquipmentSystem> = this.Equipment(game);
        if !IsDefined(ts) || !IsDefined(eq) {
            return;
        }
        let outfit: ItemID = this.FindItem(ts, player, CCG05Shift.Outfit());
        if !ItemID.IsValid(outfit) {
            ts.GiveItem(player, ItemID.FromTDBID(CCG05Shift.Outfit()), 1);
            outfit = this.FindItem(ts, player, CCG05Shift.Outfit());
        }
        let data: ref<EquipmentSystemPlayerData> = EquipmentSystem.GetData(player);
        let inUniform: Bool = IsDefined(data)
            && ItemID.GetTDBID(data.GetItemInEquipSlot(gamedataEquipmentArea.Outfit, 0)) == CCG05Shift.Outfit();
        if IsDefined(data) && !inUniform {
            this.m_before = data.GetItemInEquipSlot(gamedataEquipmentArea.Outfit, 0);
            this.m_eqxWasOn = CCG05Eqx.IsActive(game);
            this.m_eqxBack = false;
        }
        let req: ref<EquipRequest> = new EquipRequest();
        req.owner = player;
        req.slotIndex = 0;
        req.itemID = outfit;
        eq.QueueRequest(req);
        this.Arm(ts, eq, data, player);
    }

    private func Arm(ts: ref<TransactionSystem>, eq: ref<EquipmentSystem>,
                     data: ref<EquipmentSystemPlayerData>, player: ref<PlayerPuppet>) -> Void {
        if !IsDefined(data) {
            return;
        }
        let gun: ItemID = this.FindItem(ts, player, CCG05Shift.Gun());
        if !ItemID.IsValid(gun) {
            ts.GiveItem(player, ItemID.FromTDBID(CCG05Shift.Gun()), 1);
            gun = this.FindItem(ts, player, CCG05Shift.Gun());
        }
        if !ItemID.IsValid(gun) {
            return;
        }
        let i: Int32 = 0;
        while i < 3 {
            if data.GetItemInEquipSlot(gamedataEquipmentArea.Weapon, i) == gun {
                this.m_gunSlot = i;
                this.m_gunBefore = ItemID.None();
                return;
            }
            i += 1;
        }
        let slot: Int32 = -1;
        i = 0;
        while i < 3 && slot < 0 {
            if !ItemID.IsValid(data.GetItemInEquipSlot(gamedataEquipmentArea.Weapon, i)) {
                slot = i;
            }
            i += 1;
        }
        this.m_gunBefore = ItemID.None();
        // all full
        if slot < 0 {
            slot = 0;
            this.m_gunBefore = data.GetItemInEquipSlot(gamedataEquipmentArea.Weapon, 0);
        }
        this.m_gunSlot = slot;
        let req: ref<EquipRequest> = new EquipRequest();
        req.owner = player;
        req.slotIndex = slot;
        req.itemID = gun;
        eq.QueueRequest(req);
    }

    private func FindItem(ts: ref<TransactionSystem>, player: ref<PlayerPuppet>, record: TweakDBID) -> ItemID {
        let items: array<wref<gameItemData>>;
        if ts.GetItemList(player, items) {
            for item in items {
                if IsDefined(item) && ItemID.GetTDBID(item.GetID()) == record {
                    return item.GetID();
                }
            }
        }
        return ItemID.None();
    }

    private func GunSlot(player: ref<PlayerPuppet>) -> Int32 {
        let data: ref<EquipmentSystemPlayerData> = EquipmentSystem.GetData(player);
        if !IsDefined(data) {
            return 0;
        }
        let i: Int32 = 0;
        while i < 3 {
            if ItemID.GetTDBID(data.GetItemInEquipSlot(gamedataEquipmentArea.Weapon, i)) == CCG05Shift.Gun() {
                return i;
            }
            i += 1;
        }
        return 0;
    }

    private func Disarm(eq: ref<EquipmentSystem>, player: ref<PlayerPuppet>) -> Void {
        if ItemID.IsValid(this.m_gunBefore) {
            let back: ref<EquipRequest> = new EquipRequest();
            back.owner = player;
            back.slotIndex = this.m_gunSlot;
            back.itemID = this.m_gunBefore;
            eq.QueueRequest(back);
        } else {
            let slot: Int32 = this.GunSlot(player);
            let data: ref<EquipmentSystemPlayerData> = EquipmentSystem.GetData(player);
            if IsDefined(data) && ItemID.GetTDBID(data.GetItemInEquipSlot(gamedataEquipmentArea.Weapon, slot)) == CCG05Shift.Gun() {
                let off: ref<UnequipRequest> = new UnequipRequest();
                off.owner = player;
                off.slotIndex = slot;
                off.areaType = gamedataEquipmentArea.Weapon;
                eq.QueueRequest(off);
            }
        }
        this.m_gunBefore = ItemID.None();
        let away: ref<EquipmentSystemWeaponManipulationRequest> = new EquipmentSystemWeaponManipulationRequest();
        away.owner = player;
        away.requestType = EquipmentManipulationAction.UnequipWeapon;
        eq.QueueRequest(away);
    }

    private func Undress(game: GameInstance, player: ref<PlayerPuppet>) -> Void {
        let eq: ref<EquipmentSystem> = this.Equipment(game);
        if !IsDefined(eq) {
            return;
        }
        if ItemID.IsValid(this.m_before) && ItemID.GetTDBID(this.m_before) != CCG05Shift.Outfit() {
            let back: ref<EquipRequest> = new EquipRequest();
            back.owner = player;
            back.slotIndex = 0;
            back.itemID = this.m_before;
            eq.QueueRequest(back);
        } else {
            let off: ref<UnequipRequest> = new UnequipRequest();
            off.owner = player;
            off.slotIndex = 0;
            off.areaType = gamedataEquipmentArea.Outfit;
            eq.QueueRequest(off);
        }
        this.m_before = ItemID.None();
        this.m_eqxBack = this.m_eqxWasOn;
        this.m_eqxWasOn = false;
        this.m_eqxWaits = 0;
        this.Disarm(eq, player);
    }

    private func EqxBack(game: GameInstance, player: ref<PlayerPuppet>) -> Void {
        if !this.m_eqxBack {
            return;
        }
        let data: ref<EquipmentSystemPlayerData> = EquipmentSystem.GetData(player);
        if !IsDefined(data) {
            return;
        }
        if ItemID.GetTDBID(data.GetItemInEquipSlot(gamedataEquipmentArea.Outfit, 0)) == CCG05Shift.Outfit() {
            this.m_eqxWaits += 1;
            if this.m_eqxWaits >= CCG05Shift.EqxWaitTicks() {
                this.m_eqxBack = false;
                this.m_eqxWaits = 0;
            }
            return;
        }
        this.m_eqxBack = false;
        this.m_eqxWaits = 0;
        CCG05Eqx.Reactivate(game);
    }

    private func Helmet(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        if !IsDefined(this.m_helmet) {
            this.m_helmet = new TraumaTeamHelmet();
        }
        let worn: Bool = false;
        let data: ref<EquipmentSystemPlayerData> = EquipmentSystem.GetData(player);
        if IsDefined(data) && !this.ChangingBack(game, qs) {
            let on: ItemID = data.GetItemInEquipSlot(gamedataEquipmentArea.Outfit, 0);
            worn = ItemID.IsValid(on) && ItemID.GetTDBID(on) == CCG05Shift.Outfit();
        }
        if !worn {
            this.m_helmet.HideAll();
            this.m_hudWorn = false;
            this.m_visorOpen = false;
            return;
        }
        if this.m_visorOpen {
            this.m_helmet.Hide();
            this.m_helmet.ShowNote(game);
            return;
        }
        this.m_helmet.Show(player, !this.m_hudWorn);
        this.m_helmet.Update(game);
        this.m_hudWorn = true;
        if !this.m_hudLoop {
            this.m_hudLoop = true;
            let cb: ref<CCG05HelmetLoop> = new CCG05HelmetLoop();
            cb.system = this;
            GameInstance.GetDelaySystem(game).DelayCallback(cb, 0.25, false);
        }
    }

    private let m_nextFly: array<Float>;
    private let m_wasFlying: array<Bool>;

    private func RoofTraffic(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let now: Float = EngineTime.ToFloat(GameInstance.GetSimTime(game));
        if ArraySize(this.m_nextFly) < 2 {
            this.m_nextFly = [now + RandRangeF(40.0, 90.0), now + RandRangeF(70.0, 150.0)];
            this.m_wasFlying = [false, false];
        }
        let p: Vector4 = player.GetWorldPosition();
        let onRoof: Bool = CCG05Shift.OnRoof(p);
        let k: Int32 = 0;
        while k < 2 {
            let fact: String = "cc_g05_fly_x" + IntToString(k);
            let flying: Bool = qs.GetFactStr(fact) > 0;
            if this.m_wasFlying[k] && !flying {
                this.m_nextFly[k] = now + RandRangeF(60.0, 150.0);
            }
            this.m_wasFlying[k] = flying;
            if !onRoof && !flying {
                this.m_nextFly[k] = MaxF(this.m_nextFly[k], now + RandRangeF(40.0, 90.0));
            }
            if onRoof && !flying && now >= this.m_nextFly[k] {
                qs.SetFactStr(fact, 1);
                this.m_wasFlying[k] = true;
            }
            k += 1;
        }
    }

    private func ShiftTaken(qs: ref<QuestsSystem>) -> Bool {
        let done: Int32 = qs.GetFactStr("cc_g05_shift_done");
        if qs.GetFactStr("cc_g05_posted") < done && qs.GetFactStr("cc_g05_pick") > 0 {
            qs.SetFactStr("cc_g05_pick", 0);
        }
        return qs.GetFactStr("cc_g05_hired") > 0 && qs.GetFactStr("cc_g05_on_shift") <= 0
            && (done <= 0 || qs.GetFactStr("cc_g05_s2_go") > 0
                || qs.GetFactStr("cc_g05_pick") == 1 && qs.GetFactStr("cc_g05_posted") >= done);
    }

    private func AtLift(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let pos: Vector4 = player.GetWorldPosition();
        let inside: Bool = CCG05Shift.InCenter(pos);
        if qs.GetFactStr("cc_g05_on_roof") <= 0
                && (this.ShiftTaken(qs) || CCG05Shift.ArmoryObjectiveOn(game))
                && (CCG05Shift.InArmory(pos) || CCG05Shift.OnRoof(pos)) {
            qs.SetFactStr("cc_g05_on_roof", 1);
            let ts: ref<TransactionSystem> = GameInstance.GetTransactionSystem(game);
            if IsDefined(ts) && ItemID.IsValid(this.FindItem(ts, player, CCG05Shift.Outfit())) {
                qs.SetFactStr("cc_g05_kit", 1);
            }
        }
        if qs.GetFactStr("cc_g05_on_shift") > 0 && qs.GetFactStr("cc_g05_at_street") <= 0
                && pos.Z < CCG05Shift.StreetLine() && !inside {
            qs.SetFactStr("cc_g05_at_street", 1);
        }
    }

    private func NextShift(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        if qs.GetFactStr("cc_g05_shift_done") <= qs.GetFactStr("cc_g05_posted")
                || qs.GetFactStr("cc_g05_next_shift") > 0
                || qs.GetFactStr("q115_point_of_no_return") > 0 {
            return;
        }
        let ts: ref<TimeSystem> = GameInstance.GetTimeSystem(game);
        if !IsDefined(ts) {
            return;
        }
        let hour: Int32 = Cast<Int32>(ts.GetGameTimeStamp() / 3600.0);
        if qs.GetFactStr("cc_g05_rest_start") > 0 {
            qs.SetFactStr("cc_g05_rest_start", 0);
            qs.SetFactStr("cc_g05_rest_from", hour);
            return;
        }
        let began: Int32 = qs.GetFactStr("cc_g05_rest_from");
        if began > 0 && hour - began < CCG05Shift.RestHours() {
            return;
        }
        if Vector4.Distance(player.GetWorldPosition(), CCG05Shift.Recruiter()) < CCG05Shift.RecruiterGap() {
            return;
        }
        qs.SetFactStr("cc_g05_rest_from", 0);
        qs.SetFactStr("cc_g05_next_shift", 1);
    }

    private func RecruiterWatch(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let lost: Int32 = qs.GetFactStr("cc_g05_recruiter_lost");
        let far: Float = Vector4.Distance(player.GetWorldPosition(), CCG05Shift.Recruiter());
        if lost == 2 {
            if far >= CCG05Shift.RecruiterGap() {
                qs.SetFactStr("cc_g05_recruiter_lost", 3);
            }
            return;
        }
        let first: Bool = qs.GetFactStr("cc_g05_ad_go") > 0 && qs.GetFactStr("cc_g05_hired") <= 0;
        let done: Int32 = qs.GetFactStr("cc_g05_shift_done");
        let again: Bool = done > 0 && qs.GetFactStr("cc_g05_posted") >= done
            && qs.GetFactStr("cc_g05_on_shift") <= 0 && qs.GetFactStr("cc_g05_on_roof") <= 0
            && qs.GetFactStr("cc_g05_s2_go") <= 0;
        if !first && !again {
            this.m_lostTicks = 0;
            return;
        }
        let her: ref<ScriptedPuppet> = this.FindInCommunity(game, CCG05Shift.RecruiterEntry());
        let alive: Bool = IsDefined(her) && ScriptedPuppet.IsAlive(her);
        if alive {
            let gms: ref<GodModeSystem> = GameInstance.GetGodModeSystem(game);
            if IsDefined(gms) && !gms.HasGodMode(her.GetEntityID(), gameGodModeType.Invulnerable) {
                gms.AddGodMode(her.GetEntityID(), gameGodModeType.Invulnerable, n"cc_g05_recruiter");
            }
        }
        if lost != 0 || far > CCG05Shift.LostNear() {
            this.m_lostTicks = 0;
            return;
        }
        if alive && Vector4.Distance(her.GetWorldPosition(), CCG05Shift.Recruiter()) < CCG05Shift.LostOff() {
            this.m_lostTicks = 0;
            return;
        }
        this.m_lostTicks += 1;
        if this.m_lostTicks >= CCG05Shift.LostTicks() {
            this.m_lostTicks = 0;
            qs.SetFactStr("cc_g05_recruiter_lost", 1);
        }
    }

    private func PadMoved(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_hired") <= 0 || qs.GetFactStr("cc_g05_aboard") > 0 || !this.ResolveCommunity() {
            return;
        }
        let avs: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
        if ArraySize(avs) == 0 || !IsDefined(avs[0]) {
            return;
        }
        let at: Vector4 = avs[0].GetWorldPosition();
        let pad: Vector4 = CCG05Shift.Pad();
        if AbsF(at.X - pad.X) > 1.5 || AbsF(at.Y - (pad.Y - 8.0)) > 1.5 || AbsF(at.Z - pad.Z) > 4.0 {
            return;
        }
        if qs.GetFactStr("cc_g05_on_shift") <= 0 {
            if qs.GetFactStr("cc_g05_pad_lost") == 0 && this.m_padRest <= 0 {
                this.m_padRest = CCG05Shift.PadRest();
                qs.SetFactStr("cc_g05_pad_lost", 1);
            }
            return;
        }
        let face: EulerAngles;
        face.Yaw = avs[0].GetWorldYaw();
        GameInstance.GetTeleportationFacility(game).Teleport(avs[0], new Vector4(pad.X, pad.Y, at.Z, 1.0), face);
    }

    private func PadWatch(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        if this.m_padRest > 0 {
            this.m_padRest -= 1;
            return;
        }
        if this.m_padCount >= CCG05Shift.PadMax() {
            return;
        }
        let waiting: Bool = qs.GetFactStr("cc_g05_hired") > 0 && qs.GetFactStr("cc_g05_on_roof") > 0
            && qs.GetFactStr("cc_g05_suit_up") > 0
            && qs.GetFactStr("cc_g05_on_shift") <= 0 && qs.GetFactStr("cc_g05_aboard") <= 0
            && qs.GetFactStr("cc_g05_pad_lost") == 0;
        let at: Vector4 = player.GetWorldPosition();
        if !waiting || !CCG05Shift.OnRoof(at) || !this.ResolveCommunity() {
            this.m_padTicks = 0;
            return;
        }
        let rising: Bool = AbsF(at.Z - this.m_padZ) > 0.05;
        this.m_padZ = at.Z;
        if rising {
            this.m_padTicks = 0;
            return;
        }
        let whole: Bool = true;
        let avs: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
        let av: ref<VehicleObject>;
        if ArraySize(avs) > 0 {
            av = avs[0] as VehicleObject;
        }
        if !IsDefined(av) || av.IsDestroyed()
                || Vector4.Distance(av.GetWorldPosition(), CCG05Shift.Pad()) > CCG05Shift.PadOff() {
            whole = false;
        }
        let crew: array<CName> = CCG05Shift.CrewEntries();
        let i: Int32 = 0;
        while whole && i < ArraySize(crew) {
            let man: ref<ScriptedPuppet> = this.FindInCommunity(game, crew[i]);
            if !IsDefined(man) || !ScriptedPuppet.IsAlive(man)
                    || Vector4.Distance(man.GetWorldPosition(), CCG05Shift.Pad()) > CCG05Shift.PadOff() {
                whole = false;
            }
            i += 1;
        }
        if whole {
            this.m_padTicks = 0;
            return;
        }
        this.m_padTicks += 1;
        if this.m_padTicks >= CCG05Shift.PadTicks() {
            this.m_padTicks = 0;
            this.m_padRest = CCG05Shift.PadRest();
            this.m_padCount += 1;
            qs.SetFactStr("cc_g05_pad_lost", 1);
        }
    }

    private func LandSoon(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let n: Int32 = qs.GetFactStr("cc_g05_land_n");
        if n <= 0 || qs.GetFactStr("cc_g05_land_soon") > 0 || this.m_warping {
            return;
        }
        if Vector4.Distance(player.GetWorldPosition(), CCG05Shift.Landing(n)) < CCG05Shift.LandSoonReach() {
            qs.SetFactStr("cc_g05_land_soon", 1);
        }
    }

    private func NearLanding(qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let n: Int32 = qs.GetFactStr("cc_g05_fly_n");
        if n <= 0 || qs.GetFactStr("cc_g05_near_land") > 0 {
            return;
        }
        let p: Vector4 = player.GetWorldPosition();
        let to: Vector4 = CCG05Shift.Landing(n);
        let dx: Float = p.X - to.X;
        let dy: Float = p.Y - to.Y;
        if SqrtF(dx * dx + dy * dy) < CCG05Shift.NearReach(n) {
            qs.SetFactStr("cc_g05_near_land", 1);
        }
    }

    private func Warp(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let i: Int32 = qs.GetFactStr("cc_g05_warp");
        if i <= 0 {
            return;
        }
        let ts: ref<TimeSystem> = GameInstance.GetTimeSystem(game);
        if !IsDefined(ts) {
            return;
        }
        let p: Vector4 = player.GetWorldPosition();
        if !this.m_warping {
            this.m_warping = true;
            this.m_warpTicks = 0;
            let left: Float = CCG05SkipTable.Left(i, p.X, p.Y);
            ts.SetTimeDilation(n"cc_g05_warp", ClampF(left / CCG05Shift.SkipSeconds(), 1.0, CCG05Shift.WarpSpeed()));
        }
        this.m_warpTicks += 1;
        let to: Vector4 = CCG05Shift.Landing(i);
        // flat distance
        p.Z = 0.0;
        to.Z = 0.0;
        if Vector4.Distance(p, to) < CCG05Shift.WarpStop(i) || this.m_warpTicks > CCG05Shift.WarpTicks() {
            ts.UnsetTimeDilation(n"cc_g05_warp");
            this.m_warping = false;
            qs.SetFactStr("cc_g05_warp", 0);
            qs.SetFactStr("cc_g05_warp_done", 1);
        }
    }

    public final func OnHiredFact(value: Int32) -> Void {
        let game: GameInstance = this.GetGameInstance();
        this.Card(game, GameInstance.GetQuestsSystem(game), GetPlayer(game));
    }

    private func Card(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        if !IsDefined(qs) || !IsDefined(player) || !CCG05HasCenter() || qs.GetFactStr("cc_g05_hired") <= 0 {
            return;
        }
        let ts: ref<TransactionSystem> = GameInstance.GetTransactionSystem(game);
        let card: ItemID = ItemID.FromTDBID(CCG05Shift.CrewCard());
        if IsDefined(ts) && !ts.HasItem(player, card) {
            ts.GiveItem(player, card, 1);
        }
    }

    public final func OnScreenFact(value: Int32) -> Void {
        let game: GameInstance = this.GetGameInstance();
        let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
        if IsDefined(qs) {
            this.Screen(game, qs);
        }
    }

    private func Screen(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        let want: Int32 = qs.GetFactStr("cc_g05_screen");
        if this.m_screenKnown && want == this.m_screen {
            return;
        }
        if !this.ResolveCommunity() {
            return;
        }
        let avs: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
        if ArraySize(avs) == 0 || !IsDefined(avs[0]) {
            return;
        }
        let av: ref<GameObject> = avs[0];
        let panel: ref<IComponent> = av.FindComponentByName(n"crystaldome_a");
        let lines: ref<IComponent> = av.FindComponentByName(n"crystaldome_a_transparent");
        if IsDefined(panel) {
            panel.Toggle(want > 0);
        }
        if IsDefined(lines) {
            lines.Toggle(want > 0);
        }
        if want == 2 {
            GameObjectEffectHelper.StartEffectEvent(av, n"crystal_dome_start", false);
        } else {
            if want == 3 && this.m_screenKnown {
                GameObjectEffectHelper.StartEffectEvent(av, n"crystal_dome_stop", false);
            }
        }
        this.m_screen = want;
        this.m_screenKnown = true;
    }

    private func Park(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_park") <= 0 || !this.ResolveCommunity() {
            return;
        }
        qs.SetFactStr("cc_g05_park", 0);
        let avs: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
        if ArraySize(avs) == 0 || !IsDefined(avs[0]) {
            return;
        }
        this.Engines(avs[0], false);
        let at: EulerAngles;
        at.Pitch = 0.0;
        at.Roll = 0.0;
        at.Yaw = avs[0].GetWorldYaw();
        let tf: ref<TeleportationFacility> = GameInstance.GetTeleportationFacility(game);
        if IsDefined(tf) {
            tf.Teleport(avs[0], avs[0].GetWorldPosition(), at);
        }
    }

    private func EnginesAt(game: GameInstance, on: Bool) -> Void {
        if !this.ResolveCommunity() {
            return;
        }
        let avs: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
        if ArraySize(avs) > 0 && IsDefined(avs[0]) {
            this.Engines(avs[0], on);
        }
    }

    private func Engines(av: ref<GameObject>, on: Bool) -> Void {
        if on {
            GameObject.PlaySoundEvent(av, n"q001_sc_00c_trauma_arrives_intro_av_engines_loop");
        } else {
            GameObject.PlaySoundEvent(av, n"q001_sc_00c_trauma_arrives_intro_av_engines_loop_stop");
        }
    }

    private func Ready(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        if qs.GetFactStr("cc_g05_shield") == 1 {
            qs.SetFactStr("cc_g05_shield", 0);
            this.m_shieldReady = 0;
            this.EnginesAt(game, true);
            this.ShieldOn(game, player, true);
        }
        let ready: Int32 = qs.GetFactStr("cc_g05_ready");
        if ready <= 0 {
            this.ShieldWatch(game, qs, player);
            return;
        }
        qs.SetFactStr("cc_g05_ready", 0);
        this.m_shieldReady = ready;
        this.m_readyAt = EngineTime.ToFloat(GameInstance.GetSimTime(game));
        this.m_freeAt = 0.0;
        this.m_orphanTicks = 0;
        this.StartShieldLoop();
        // 2 = pad, no weapon
        if ready != 1 {
            return;
        }
        let eqs: ref<EquipmentSystem> = this.Equipment(game);
        if IsDefined(eqs) {
            let req: ref<EquipmentSystemWeaponManipulationRequest> = new EquipmentSystemWeaponManipulationRequest();
            req.owner = player;
            let slot: Int32 = this.GunSlot(player);
            if slot == 1 {
                req.requestType = EquipmentManipulationAction.RequestWeaponSlot2;
            } else {
                if slot == 2 {
                    req.requestType = EquipmentManipulationAction.RequestWeaponSlot3;
                } else {
                    req.requestType = EquipmentManipulationAction.RequestWeaponSlot1;
                }
            }
            eqs.QueueRequest(req);
        }
    }

    private func ShieldWatch(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let now: Float = EngineTime.ToFloat(GameInstance.GetSimTime(game));
        if this.m_shieldReady > 0 {
            if now < this.m_readyAt {
                this.m_readyAt = now;
                this.m_freeAt = 0.0;
            }
            if now < this.m_loopAt || now - this.m_loopAt > 1.0 {
                this.StartShieldLoop();
            }
            return;
        }
        if qs.GetFactStr("cc_g05_aboard") <= 0 && this.ShieldLeft(game, player) {
            this.m_orphanTicks += 1;
            if this.m_orphanTicks >= CCG05Shift.OrphanTicks() {
                this.ShieldOn(game, player, false);
            }
        } else {
            this.m_orphanTicks = 0;
        }
    }

    private func ShieldLeft(game: GameInstance, player: ref<PlayerPuppet>) -> Bool {
        if this.m_shieldOn || IsDefined(this.m_shieldMod) {
            return true;
        }
        let gms: ref<GodModeSystem> = GameInstance.GetGodModeSystem(game);
        if !IsDefined(gms) {
            return false;
        }
        let sources: array<CName> = gms.GetGodModeSources(player.GetEntityID(), gameGodModeType.Invulnerable);
        return ArrayContains(sources, n"cc_g05_ready");
    }

    private func StartShieldLoop() -> Void {
        this.m_loopToken += 1;
        this.ShieldLoop(this.m_loopToken);
    }

    public func ShieldLoop(token: Int32) -> Void {
        if token != this.m_loopToken || this.m_shieldReady <= 0 {
            return;
        }
        let game: GameInstance = this.GetGameInstance();
        let ps: ref<PlayerSystem> = GameInstance.GetPlayerSystem(game);
        let player: ref<PlayerPuppet> = IsDefined(ps) ? ps.GetLocalPlayerMainGameObject() as PlayerPuppet : null;
        if !IsDefined(player) {
            return;
        }
        let now: Float = EngineTime.ToFloat(GameInstance.GetSimTime(game));
        this.m_loopAt = now;
        if this.m_freeAt <= 0.0 && this.Free(game, player, this.m_shieldReady == 1) {
            this.m_freeAt = now;
            let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
            if IsDefined(qs) {
                qs.SetFactStr("cc_g05_dbg_free_ms", Max(1, Cast<Int32>((now - this.m_readyAt) * 1000.0)));
            }
        }
        if this.m_freeAt > 0.0 && now - this.m_freeAt >= CCG05Shift.ShieldAfter()
                || now - this.m_readyAt >= CCG05Shift.ShieldCap() {
            this.m_shieldReady = 0;
            this.ShieldOn(game, player, false);
            return;
        }
        let cb: ref<CCG05ShieldLoop> = new CCG05ShieldLoop();
        cb.system = this;
        cb.token = token;
        GameInstance.GetDelaySystem(game).DelayCallback(cb, 0.25, false);
    }

    private let m_shieldMod: ref<gameStatModifierData>;

    private func ShieldOn(game: GameInstance, player: ref<PlayerPuppet>, on: Bool) -> Void {
        let gms: ref<GodModeSystem> = GameInstance.GetGodModeSystem(game);
        let stats: ref<StatsSystem> = GameInstance.GetStatsSystem(game);
        let id: StatsObjectID = Cast<StatsObjectID>(player.GetEntityID());
        if IsDefined(stats) && IsDefined(this.m_shieldMod) {
            stats.RemoveModifier(id, this.m_shieldMod);
        }
        this.m_shieldMod = null;
        if IsDefined(gms) {
            let sources: array<CName> = gms.GetGodModeSources(player.GetEntityID(), gameGodModeType.Invulnerable);
            let i: Int32 = 0;
            while i < 8 && ArrayContains(sources, n"cc_g05_ready") {
                gms.RemoveGodMode(player.GetEntityID(), gameGodModeType.Invulnerable, n"cc_g05_ready");
                sources = gms.GetGodModeSources(player.GetEntityID(), gameGodModeType.Invulnerable);
                i += 1;
            }
        }
        this.m_shieldOn = on;
        this.m_orphanTicks = 0;
        if !on {
            return;
        }
        if IsDefined(gms) {
            gms.AddGodMode(player.GetEntityID(), gameGodModeType.Invulnerable, n"cc_g05_ready");
        }
        if IsDefined(stats) {
            this.m_shieldMod = RPGManager.CreateStatModifier(gamedataStatType.IsInvulnerable, gameStatModifierType.Additive, 1.0);
            stats.AddModifier(id, this.m_shieldMod);
        }
    }

    private func Free(game: GameInstance, player: ref<PlayerPuppet>, armed: Bool) -> Bool {
        if VehicleComponent.IsMountedToVehicle(game, player) {
            return false;
        }
        let tier: Int32 = player.GetPlayerStateMachineBlackboard().GetInt(GetAllBlackboardDefs().PlayerStateMachine.HighLevel);
        if tier > EnumInt(gamePSMHighLevel.SceneTier1) {
            return false;
        }
        if armed {
            let ts: ref<TransactionSystem> = GameInstance.GetTransactionSystem(game);
            return IsDefined(ts) && IsDefined(ts.GetItemInSlot(player, t"AttachmentSlots.WeaponRight"));
        }
        return true;
    }

    private func MedicRush(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        if qs.GetFactStr("cc_g05_crew_out") != 1
                || Vector4.Distance(player.GetWorldPosition(), CCG05Shift.Pad()) < CCG05Shift.PadNear() {
            this.m_medicSent = false;
            this.m_medicOutAt = -1.0;
            return;
        }
        let now: Float = EngineTime.ToFloat(GameInstance.GetSimTime(game));
        if this.m_medicOutAt < 0.0 {
            this.m_medicOutAt = now;
        }
        let since: Float = now - this.m_medicOutAt;
        if this.m_medicSent || since < CCG05Shift.MedicOut() || now - this.m_medicLastSend < 0.5
                || !this.ResolveCommunity() {
            return;
        }
        this.m_medicLastSend = now;
        if since > CCG05Shift.MedicOut() + CCG05Shift.MedicResend() {
            this.m_medicSent = true;
        }
        let roof: array<CName> = CCG05Shift.RoofCrewEntries();
        let medic: ref<ScriptedPuppet> = this.FindInCommunity(game, roof[2]);
        let call: Int32 = qs.GetFactStr("cc_g05_s2_call");
        let client: ref<ScriptedPuppet> = call > 0 ? this.FindIn2(game, CCG05Shift.Client2(call))
                                                   : this.FindInCommunity(game, CCG05Shift.ClientEntry());
        if !IsDefined(medic) || !ScriptedPuppet.IsAlive(medic) || !IsDefined(client) {
            return;
        }
        if Vector4.Distance(medic.GetWorldPosition(), client.GetWorldPosition()) < CCG05Shift.MedicNear() + 0.5 {
            this.m_medicSent = true;
            return;
        }
        let target: AIPositionSpec;
        AIPositionSpec.SetEntity(target, client);
        let cmd: ref<AIMoveToCommand> = new AIMoveToCommand();
        cmd.movementTarget = target;
        cmd.movementType = moveMovementType.Sprint;
        cmd.desiredDistanceFromTarget = CCG05Shift.MedicNear();
        cmd.finishWhenDestinationReached = true;
        AIComponent.SendCommand(medic, cmd);
    }

    private func OldBoardWait(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_board_taken") > 0 {
            return;
        }
        let jm: ref<JournalManager> = GameInstance.GetJournalManager(game);
        if !IsDefined(jm) { return; }
        let entry: wref<JournalEntry> = jm.GetEntryByString(
            "quests/street_stories/cc_g05_trauma_team/phase_main/obj_board", "gameJournalQuestObjective");
        if IsDefined(entry) && Equals(jm.GetEntryState(entry), gameJournalEntryState.Active) {
            qs.SetFactStr("cc_g05_board_taken", 1);
        }
    }

    private func Regroup(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_regroup") == 2 && qs.GetFactStr("cc_g05_board_taken") <= 0 {
            qs.SetFactStr("cc_g05_board_taken", 1);
        }
        if qs.GetFactStr("cc_g05_regroup") != 1 || !this.ResolveCommunity() {
            return;
        }
        qs.SetFactStr("cc_g05_regroup", 2);
        let avs: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
        let lead: ref<ScriptedPuppet> = this.FindInCommunity(game, CCG05Shift.RoofCrewEntries()[0]);
        if ArraySize(avs) == 0 || !IsDefined(avs[0]) || !IsDefined(lead) {
            return;
        }
        let target: AIPositionSpec;
        AIPositionSpec.SetEntity(target, avs[0]);
        let cmd: ref<AIMoveToCommand> = new AIMoveToCommand();
        cmd.movementTarget = target;
        cmd.movementType = moveMovementType.Walk;
        cmd.desiredDistanceFromTarget = 3.5;
        cmd.finishWhenDestinationReached = true;
        AIComponent.SendCommand(lead, cmd);
    }

    private func CrewHome(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>) -> Void {
        let state: Int32 = qs.GetFactStr("cc_g05_crew_home");
        if state < 1 || state > 2 || !this.ResolveCommunity() {
            return;
        }
        if state == 2 {
            this.HomeLegs(game);
            if Vector4.Distance(player.GetWorldPosition(), CCG05Shift.Pad()) < CCG05Shift.PadAway() {
                return;
            }
            qs.SetFactStr("cc_g05_crew_home", 3);
            let avs: array<ref<GameObject>>;
            GetGameObjectsFromSpawnerEntityID(this.m_comId, [n"av"], game, avs);
            if ArraySize(avs) > 0 && IsDefined(avs[0]) {
                let at: EulerAngles;
                at.Yaw = avs[0].GetWorldYaw();
                let down: Vector4 = avs[0].GetWorldPosition();
                down.Z -= CCG05Shift.AvHover();
                GameInstance.GetTeleportationFacility(game).Teleport(avs[0], down, at);
            }
            return;
        }
        qs.SetFactStr("cc_g05_crew_home", 2);
        let crew: array<CName> = CCG05Shift.CrewEntries();
        let spots: array<Vector4> = CCG05Shift.PadSpots();
        let v: Vector4 = player.GetWorldPosition();
        ArrayClear(this.m_homeVia);
        ArrayClear(this.m_homeLeft);
        let i: Int32 = 0;
        while i < ArraySize(crew) {
            let man: ref<ScriptedPuppet> = this.FindInCommunity(game, crew[i]);
            let via: Vector4 = spots[i];
            let left: Bool = false;
            if IsDefined(man) && ScriptedPuppet.IsAlive(man) {
                via = CCG05Shift.RoundV(man.GetWorldPosition(), spots[i], v);
                left = Vector4.Distance(via, spots[i]) > 0.01;
                this.HomeWalk(man, via);
            }
            ArrayPush(this.m_homeVia, via);
            ArrayPush(this.m_homeLeft, left);
            i += 1;
        }
    }

    private func HomeLegs(game: GameInstance) -> Void {
        let crew: array<CName> = CCG05Shift.CrewEntries();
        let spots: array<Vector4> = CCG05Shift.PadSpots();
        let i: Int32 = 0;
        while i < ArraySize(this.m_homeLeft) {
            if this.m_homeLeft[i] {
                let man: ref<ScriptedPuppet> = this.FindInCommunity(game, crew[i]);
                if !IsDefined(man) || !ScriptedPuppet.IsAlive(man) {
                    this.m_homeLeft[i] = false;
                } else {
                    let p: Vector4 = man.GetWorldPosition();
                    let dx: Float = p.X - this.m_homeVia[i].X;
                    let dy: Float = p.Y - this.m_homeVia[i].Y;
                    if SqrtF(dx * dx + dy * dy) < 0.5 {
                        this.m_homeLeft[i] = false;
                        this.HomeWalk(man, spots[i]);
                    }
                }
            }
            i += 1;
        }
    }

    private func HomeWalk(man: ref<ScriptedPuppet>, to: Vector4) -> Void {
        let wp: WorldPosition;
        WorldPosition.SetVector4(wp, to);
        let target: AIPositionSpec;
        AIPositionSpec.SetWorldPosition(target, wp);
        let cmd: ref<AIMoveToCommand> = new AIMoveToCommand();
        cmd.movementTarget = target;
        cmd.movementType = moveMovementType.Walk;
        cmd.desiredDistanceFromTarget = 0.3;
        cmd.finishWhenDestinationReached = true;
        cmd.ignoreNavigation = true;
        AIComponent.SendCommand(man, cmd);
    }

    private func DevDownScavs(game: GameInstance, qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_dev_down") <= 0 {
            return;
        }
        qs.SetFactStr("cc_g05_dev_down", 0);
        let call: Int32 = qs.GetFactStr("cc_g05_s2_call");
        let scavs: array<CName> = CCG05Shift.Gang(call);
        let i: Int32 = 0;
        while i < ArraySize(scavs) {
            let s: ref<ScriptedPuppet> = call > 0 ? this.FindIn2(game, scavs[i]) : this.FindInCommunity(game, scavs[i]);
            if IsDefined(s) && ScriptedPuppet.IsAlive(s) {
                StatusEffectHelper.ApplyStatusEffect(s, t"BaseStatusEffect.ForceKill");
            }
            i += 1;
        }
    }

    private func Ad(qs: ref<QuestsSystem>) -> Void {
        if qs.GetFactStr("cc_g05_ad_go") > 0 || !CCG05HasCenter() {
            return;
        }
        if qs.GetFactStr("q101_enable_side_content") <= 0 {
            return;
        }
        // before the end
        if qs.GetFactStr("q115_point_of_no_return") > 0 {
            return;
        }
        qs.SetFactStr("cc_g05_ad_go", 1);
    }

    private func Fight(game: GameInstance, qs: ref<QuestsSystem>, player: ref<PlayerPuppet>, step: Bool) -> Void {
        if step {
            this.m_fightTicks += 1;
        }
        let crew: array<ref<ScriptedPuppet>>;
        let names: array<CName> = CCG05Shift.RoofCrewEntries();
        let i: Int32 = 0;
        let lead: ref<ScriptedPuppet> = this.FindInCommunity(game, names[0]);
        if IsDefined(lead) && ScriptedPuppet.IsAlive(lead) {
            ArrayPush(crew, lead);
        }
        let soldier: ref<ScriptedPuppet> = this.FindInCommunity(game, names[1]);
        if IsDefined(soldier) && ScriptedPuppet.IsAlive(soldier) {
            ArrayPush(crew, soldier);
        }
        let call: Int32 = qs.GetFactStr("cc_g05_s2_call");
        let client: ref<ScriptedPuppet> = call > 0 ? this.FindIn2(game, CCG05Shift.Client2(call))
                                                   : this.FindInCommunity(game, CCG05Shift.ClientEntry());

        let standing: Int32 = 0;
        let firstWave: Int32 = 0;
        let near: Bool = false;
        let runnerUp: Bool = false;
        let scavs: array<CName> = CCG05Shift.Gang(call);
        i = 0;
        while i < ArraySize(scavs) {
            let scav: ref<ScriptedPuppet> = call > 0 ? this.FindIn2(game, scavs[i]) : this.FindInCommunity(game, scavs[i]);
            if call > 0 && IsDefined(scav) {
                this.m_scavsSeen = true;
            }
            let up: Bool = call > 0 ? IsDefined(scav) && !CCG05Shift.IsDown(scav)
                                    : IsDefined(scav) && ScriptedPuppet.IsAlive(scav) && !ScriptedPuppet.IsDefeated(scav);
            if up {
                standing += 1;
                this.m_scavsSeen = true;
                if call == 1 && CCG05Shift.FirstWave(scavs[i]) {
                    firstWave += 1;
                }
                if IsDefined(client) && Vector4.Distance(scav.GetWorldPosition(), client.GetWorldPosition()) < CCG05Shift.NearClient() {
                    near = true;
                }
                if Equals(scavs[i], n"runner") {
                    runnerUp = true;
                    if step && this.m_fightTicks >= 8 && this.m_fightTicks % 6 == 0 {
                        GameObject.SendForceRevealObjectEvent(scav, true, n"cc_g05_trace", player.GetEntityID(), 3.0);
                    }
                } else {
                    if step {
                        this.Wake(scav, player);
                        let j: Int32 = 0;
                        while j < ArraySize(crew) {
                            this.Quarrel(scav, crew[j]);
                            j += 1;
                        }
                        if IsDefined(client) && ScriptedPuppet.IsAlive(client) {
                            this.Quarrel(scav, client);
                        }
                    }
                }
            }
            i += 1;
        }

        if step {
            if standing == 0 {
                this.m_emptyTicks += 1;
            } else {
                this.m_emptyTicks = 0;
            }
            let due: Int32 = this.m_scavsSeen ? CCG05Shift.MinFightTicks() : CCG05Shift.NoShowTicks();
            if this.m_emptyTicks >= CCG05Shift.ClearTicks() && this.m_fightTicks >= due
                    && qs.GetFactStr("cc_g05_site_clear") <= 0 {
                qs.SetFactStr("cc_g05_site_clear", 1);
            }
        }
        let s1: Int32 = qs.GetFactStr("cc_g05_s1_call");
        let mon: Int32 = call > 0 ? call : s1 > 0 ? 10 + s1 : 0;
        if mon > 0 {
            this.Monitor(game, qs, mon, client, standing, firstWave, near || runnerUp, step);
        }
    }

    public func Poke() -> Void {
        let game: GameInstance = this.GetGameInstance();
        let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
        let player: ref<PlayerPuppet> = GameInstance.GetPlayerSystem(game).GetLocalPlayerMainGameObject() as PlayerPuppet;
        if IsDefined(qs) && IsDefined(player) && qs.GetFactStr("cc_g05_fight_on") > 0
                && (qs.GetFactStr("cc_g05_s2_call") > 0 || qs.GetFactStr("cc_g05_s1_call") > 0) {
            this.Fight(game, qs, player, false);
        }
    }

    private let m_wave2At: Int32;
    private let m_monOffAt: Int32;

    private func Monitor(game: GameInstance, qs: ref<QuestsSystem>, call: Int32, client: ref<ScriptedPuppet>,
                         standing: Int32, firstWave: Int32, critical: Bool, step: Bool) -> Void {
        if qs.GetFactStr("cc_g05_call_over") > 0 {
            return;
        }
        let lostFact: String = CCG05Shift.LostFact(call);
        let total: Int32 = CCG05Shift.MonSeconds(call);
        if qs.GetFactStr("cc_g05_mon_on") != call {
            qs.SetFactStr("cc_g05_mon_on", call);
            qs.SetFactStr(lostFact, 0);
            qs.SetFactStr("cc_g05_mon_left", total);
            qs.SetFactStr("cc_g05_mon_state", 0);
            qs.SetFactStr("cc_g05_mon_hp", Cast<Int32>(CCG05Shift.MonStart(call) * 10.0));
            this.m_wave2At = 0;
        }
        let left: Int32 = qs.GetFactStr("cc_g05_mon_left");
        let state: Int32 = qs.GetFactStr("cc_g05_mon_state");
        let hp: Float = Cast<Float>(qs.GetFactStr("cc_g05_mon_hp")) / 10.0;

        if call == 1 && qs.GetFactStr("cc_g05_wave2") <= 0 && this.m_fightTicks >= 6
                && (firstWave <= 2 || left * 2 < total) {
            qs.SetFactStr("cc_g05_wave2", 1);
            this.m_wave2At = this.m_tick;
        }
        let wavesDone: Bool = call != 1
            || qs.GetFactStr("cc_g05_wave2") > 0 && (this.m_wave2At == 0 || this.m_tick - this.m_wave2At >= 6);
        let clear: Bool = standing == 0 && wavesDone
            && (this.m_scavsSeen || this.m_fightTicks >= CCG05Shift.NoShowTicks());

        if state == 0 {
            if clear {
                state = 1;
            } else {
                if step {
                    left -= critical ? 2 : 1;
                }
                if left <= 0 {
                    left = 0;
                    state = 3;
                    qs.SetFactStr(lostFact, 1);
                    this.KillClient(game, client);
                }
                hp = CCG05Shift.MonStart(call) * Cast<Float>(left) / Cast<Float>(total);
            }
        }
        if state == 1 && step {
            hp = MinF(100.0, hp + CCG05Shift.MonFill());
            if hp >= 100.0 {
                state = 2;
            }
        }
        if state == 2 && clear {
            qs.SetFactStr("cc_g05_call_over", 1);
        }
        if state == 3 && clear {
            qs.SetFactStr("cc_g05_call_over", 2);
        }
        qs.SetFactStr("cc_g05_mon_left", Max(0, left));
        qs.SetFactStr("cc_g05_mon_state", state);
        qs.SetFactStr("cc_g05_mon_hp", Cast<Int32>(hp * 10.0));

        if IsDefined(this.m_helmet) {
            let card: String = CCG05Shift.Card(call);
            if call == 3 && critical && state == 0 && standing > 0 && this.m_fightTicks >= 6 {
                card = CCG05Shift.Text(n"cc-g05-card-trace", "Biomon interference // Tracing source");
            }
            this.m_helmet.SetMonitor(state, hp, left, critical && state == 0, standing, card);
            this.m_helmet.Update(game);
        }
    }

    private func KillClient(game: GameInstance, client: ref<ScriptedPuppet>) -> Void {
        if !IsDefined(client) {
            return;
        }
        let gms: ref<GodModeSystem> = GameInstance.GetGodModeSystem(game);
        if IsDefined(gms) {
            gms.RemoveGodMode(client.GetEntityID(), gameGodModeType.Immortal, n"cc_g05_client");
        }
        StatusEffectHelper.ApplyStatusEffect(client, t"BaseStatusEffect.ForceKill");
    }

    private func MonitorOff(game: GameInstance) -> Void {
        if IsDefined(this.m_helmet) {
            this.m_helmet.SetMonitor(-1, 0.0, 0, false, 0, "");
        }
    }

    public func DebugPeople() -> String {
        let game: GameInstance = this.GetGameInstance();
        let player: ref<PlayerPuppet> = GameInstance.GetPlayerSystem(game).GetLocalPlayerMainGameObject() as PlayerPuppet;
        let out: String = "";
        let names: array<CName> = [n"client_a", n"client_b", n"client_c"];
        let k: Int32 = 1;
        while k <= 3 {
            for g in CCG05Shift.Gang(k) {
                ArrayPush(names, g);
            }
            k += 1;
        }
        for name in names {
            let e: ref<ScriptedPuppet> = this.FindIn2(game, name);
            if IsDefined(e) {
                let p: Vector4 = e.GetWorldPosition();
                out += NameToString(name) + (CCG05Shift.IsDown(e) ? " down " : " up ")
                    + FloatToStringPrec(p.X, 1) + " " + FloatToStringPrec(p.Y, 1) + " " + FloatToStringPrec(p.Z, 1)
                    + (IsDefined(player) ? " " + FloatToStringPrec(Vector4.Distance(p, player.GetWorldPosition()), 0) : "") + "\n";
            }
        }
        return StrLen(out) == 0 ? "nobody" : out;
    }

    private func Wake(npc: ref<ScriptedPuppet>, player: ref<PlayerPuppet>) -> Void {
        let agent: ref<AttitudeAgent> = npc.GetAttitudeAgent();
        if IsDefined(agent) {
            agent.SetAttitudeTowards(player.GetAttitudeAgent(), EAIAttitude.AIA_Hostile);
        }
        let senses: ref<SenseComponent> = npc.GetSensesComponent();
        if IsDefined(senses) {
            senses.Toggle(true);
        }
        TargetTrackingExtension.InjectThreat(npc, player, 1.0, -1.0);
        NPCPuppet.ChangeHighLevelState(npc, gamedataNPCHighLevelState.Combat);
    }

    private func Quarrel(scav: ref<ScriptedPuppet>, other: ref<ScriptedPuppet>) -> Void {
        let a: ref<AttitudeAgent> = scav.GetAttitudeAgent();
        let b: ref<AttitudeAgent> = other.GetAttitudeAgent();
        if IsDefined(a) && IsDefined(b) {
            a.SetAttitudeTowards(b, EAIAttitude.AIA_Hostile);
            b.SetAttitudeTowards(a, EAIAttitude.AIA_Hostile);
        }
        let senses: ref<SenseComponent> = other.GetSensesComponent();
        if IsDefined(senses) {
            senses.Toggle(true);
        }
        TargetTrackingExtension.InjectThreat(scav, other, 1.0, -1.0);
        TargetTrackingExtension.InjectThreat(other, scav, 1.0, -1.0);
        NPCPuppet.ChangeHighLevelState(other, gamedataNPCHighLevelState.Combat);
    }

    private func ResolveCommunity() -> Bool {
        if this.m_comTick != this.m_tick {
            let nref: NodeRef = CreateNodeRef(CCG05Shift.CommunityRef());
            let root: GlobalNodeRef;
            let g: GlobalNodeRef = ResolveNodeRef(nref, root);
            this.m_comOk = GlobalNodeRef.IsDefined(g);
            this.m_comId = Cast<EntityID>(g);
            this.m_comTick = this.m_tick;
        }
        return this.m_comOk;
    }

    private func FindInCommunity(game: GameInstance, entry: CName) -> ref<ScriptedPuppet> {
        let dead: ref<ScriptedPuppet>;
        if !this.ResolveCommunity() {
            return null;
        }
        let objects: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_comId, [entry], game, objects);
        let i: Int32 = 0;
        while i < ArraySize(objects) {
            let puppet: ref<ScriptedPuppet> = objects[i] as ScriptedPuppet;
            if IsDefined(puppet) {
                if ScriptedPuppet.IsAlive(puppet) {
                    return puppet;
                }
                if !IsDefined(dead) {
                    dead = puppet;
                }
            }
            i += 1;
        }
        return dead;
    }

    private let m_com2Tick: Int32;
    private let m_com2Ok: Bool;
    private let m_com2Id: EntityID;

    private func ResolveCommunity2() -> Bool {
        if this.m_com2Tick != this.m_tick || !this.m_com2Ok {
            let nref: NodeRef = CreateNodeRef(CCG05Shift.CommunityRef2());
            let root: GlobalNodeRef;
            let g: GlobalNodeRef = ResolveNodeRef(nref, root);
            this.m_com2Ok = GlobalNodeRef.IsDefined(g);
            this.m_com2Id = Cast<EntityID>(g);
            this.m_com2Tick = this.m_tick;
        }
        return this.m_com2Ok;
    }

    private func FindIn2(game: GameInstance, entry: CName) -> ref<ScriptedPuppet> {
        let dead: ref<ScriptedPuppet>;
        if !this.ResolveCommunity2() {
            return null;
        }
        let objects: array<ref<GameObject>>;
        GetGameObjectsFromSpawnerEntityID(this.m_com2Id, [entry], game, objects);
        let i: Int32 = 0;
        while i < ArraySize(objects) {
            let puppet: ref<ScriptedPuppet> = objects[i] as ScriptedPuppet;
            if IsDefined(puppet) {
                if ScriptedPuppet.IsAlive(puppet) {
                    return puppet;
                }
                if !IsDefined(dead) {
                    dead = puppet;
                }
            }
            i += 1;
        }
        return dead;
    }

}

public class CCG05VisorHold extends DelayCallback {
    public let system: wref<TraumaTeamShift>;
    public let token: Int32;

    public func Call() -> Void {
        if IsDefined(this.system) {
            this.system.VisorHeld(this.token);
        }
    }
}

public class CCG05HelmetLoop extends DelayCallback {
    public let system: wref<TraumaTeamShift>;

    public func Call() -> Void {
        if IsDefined(this.system) {
            this.system.HelmetLoop();
        }
    }
}

public abstract class CCG05Eqx {
    public static func Call(game: GameInstance, fn: CName) -> Variant {
        let sys: ref<ScriptableSystem> = GameInstance.GetScriptableSystemsContainer(game).Get(n"EquipmentEx.OutfitSystem");
        if !IsDefined(sys) {
            return ToVariant(false);
        }
        let cls: ref<ReflectionClass> = Reflection.GetClassOf(sys);
        if !IsDefined(cls) {
            return ToVariant(false);
        }
        let f: ref<ReflectionMemberFunc> = cls.GetFunction(fn);
        if !IsDefined(f) {
            return ToVariant(false);
        }
        return f.Call(sys);
    }

    public static func IsActive(game: GameInstance) -> Bool {
        return FromVariant<Bool>(CCG05Eqx.Call(game, n"IsActive"));
    }

    public static func Reactivate(game: GameInstance) -> Void {
        CCG05Eqx.Call(game, n"Reactivate");
    }
}

public class CCG05ShieldLoop extends DelayCallback {
    public let system: wref<TraumaTeamShift>;
    public let token: Int32;

    public func Call() -> Void {
        if IsDefined(this.system) {
            this.system.ShieldLoop(this.token);
        }
    }
}

public class CCG05ShiftTick extends DelayCallback {
    public let system: wref<TraumaTeamShift>;

    public func Call() -> Void {
        if IsDefined(this.system) {
            this.system.Tick();
        }
    }
}

@wrapMethod(NPCPuppet)
protected cb func OnDeath(evt: ref<gameDeathEvent>) -> Bool {
    let r: Bool = wrappedMethod(evt);
    CCG05Shift.GangDown(this);
    return r;
}

@wrapMethod(ScriptedPuppet)
protected cb func OnDefeated(evt: ref<DefeatedEvent>) -> Bool {
    let r: Bool = wrappedMethod(evt);
    CCG05Shift.GangDown(this);
    return r;
}
