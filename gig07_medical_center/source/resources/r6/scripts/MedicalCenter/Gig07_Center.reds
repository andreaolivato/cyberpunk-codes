module CyberpunkCodes.Gig07

public abstract class CCG07Center {
    public static func CrewDoor(at: Vector4) -> Bool {
        return Vector4.Distance(at, new Vector4(-1374.52, 1774.47, 18.43, 1.0)) < 1.5
            || Vector4.Distance(at, new Vector4(-1365.65, 1773.69, 18.43, 1.0)) < 1.5
            || Vector4.Distance(at, new Vector4(-1370.38, 1775.91, 18.43, 1.0)) < 1.5;
    }

    public static func Barred(door: ref<GameObject>, who: ref<GameObject>) -> Bool {
        if !IsDefined(door) || !IsDefined(who) || !who.IsPlayer() || !CCG07Center.CrewDoor(door.GetWorldPosition()) {
            return false;
        }
        let ts: ref<TransactionSystem> = GameInstance.GetTransactionSystem(door.GetGame());
        if !IsDefined(ts) || ts.HasItem(who, ItemID.FromTDBID(t"Keycards.cc_g07_crew_card")) {
            return false;
        }
        let d: Vector4 = CCG07Center.InCenterFrame(door.GetWorldPosition());
        let v: Vector4 = CCG07Center.InCenterFrame(who.GetWorldPosition());
        return d.Y > 26.0 ? v.X < -38.5 : v.Y < 25.5;
    }

    public static func PromptDoor(at: Vector4) -> Bool {
        let c: Vector4 = CCG07Center.InCenterFrame(at);
        return CCG07Center.Near(c, -2.85, 14.5) || CCG07Center.Near(c, -2.85, 22.5)
            || CCG07Center.Near(c, -3.0, 16.6) || CCG07Center.Near(c, -0.5, 16.6)
            || CCG07Center.Near(c, -3.0, 20.4) || CCG07Center.Near(c, -0.5, 20.4)
            || CCG07Center.CheckDoor(at);
    }
    public static func CheckDoor(at: Vector4) -> Bool {
        let c: Vector4 = CCG07Center.InCenterFrame(at);
        return CCG07Center.Near(c, -42.2, 14.5) || CCG07Center.Near(c, -36.5, 18.75)
            || CCG07Center.Near(c, -38.0, 7.0) || CCG07Center.Near(c, -42.2, 11.5);
    }
    public static func CheckPassed(c: ref<BaseSkillCheckContainer>) -> Bool {
        if !IsDefined(c) {
            return false;
        }
        let demo: ref<DemolitionSkillCheck> = c.GetDemolitionSlot();
        let engi: ref<EngineeringSkillCheck> = c.GetEngineeringSlot();
        return (IsDefined(demo) && demo.IsPassed()) || (IsDefined(engi) && engi.IsPassed());
    }
    public static func Near(c: Vector4, x: Float, y: Float) -> Bool {
        return AbsF(c.X - x) < 0.4 && AbsF(c.Y - y) < 0.4 && c.Z > 17.0 && c.Z < 20.0;
    }

    public static func LiftX() -> Float { return -1374.02; }
    public static func LiftY() -> Float { return 1780.25; }
    public static func AtElevator(p: Vector4) -> Bool {
        return AbsF(p.X - CCG07Center.LiftX()) < 6.0 && AbsF(p.Y - CCG07Center.LiftY()) < 6.0;
    }
    public static func RoofLine() -> Float { return 128.5; }
    public static func InCenterFrame(p: Vector4) -> Vector4 {
        let dx: Float = p.X + 1334.405;
        let dy: Float = p.Y - 1745.36;
        return new Vector4(dx * 0.9961947 - dy * 0.0871557, dx * 0.0871557 + dy * 0.9961947, p.Z, 1.0);
    }
    public static func InCenter(p: Vector4) -> Bool {
        let c: Vector4 = CCG07Center.InCenterFrame(p);
        return c.Z > 17.0 && c.Z < 24.0 && c.X > -47.0 && c.X < 8.8 && c.Y > 0.3 && c.Y < 36.0;
    }
    public static func InTeamWing(p: Vector4) -> Bool {
        let c: Vector4 = CCG07Center.InCenterFrame(p);
        return c.X > -47.0 && c.X < -27.0 && c.Y > 25.5 && c.Y < 35.0;
    }
    public static func OnRoof(p: Vector4) -> Bool {
        return p.Z > CCG07Center.RoofLine() - 2.0 && p.X > -1396.0 && p.X < -1257.0
            && p.Y > 1739.0 && p.Y < 1826.0;
    }

    public static func Hurry(ps: ref<LiftControllerPS>, game: GameInstance) -> Void {
        let quick: ref<QuestSetLiftSpeed> = ps.ActionQuestSetLiftSpeed();
        // 32s ride
        quick.SetProperties(3.5);
        GameInstance.GetPersistencySystem(game).QueuePSEvent(ps.GetID(), ps.GetClassName(), quick);
    }

    public static func CallPanelPress(owner: wref<GameObject>) -> Bool {
        let panel: ref<ElevatorFloorTerminal> = owner as ElevatorFloorTerminal;
        if !IsDefined(panel) {
            return false;
        }
        let at: Vector4 = panel.GetWorldPosition();
        if AbsF(at.X - CCG07Center.LiftX()) > 10.0 || AbsF(at.Y - CCG07Center.LiftY()) > 10.0 {
            return false;
        }
        let parents: array<ref<DeviceComponentPS>>;
        let panelPS: ref<ElevatorFloorTerminalControllerPS> = panel.GetDevicePS();
        if !IsDefined(panelPS) {
            return false;
        }
        panelPS.GetParents(parents);
        let i: Int32 = 0;
        while i < ArraySize(parents) {
            let ps: ref<LiftControllerPS> = parents[i] as LiftControllerPS;
            if IsDefined(ps) {
                if !ps.IsMoving() {
                    CCG07Center.Hurry(ps, panel.GetGame());
                    let move: ref<QuestGoToFloor> = ps.ActionQuestGoToFloor();
                    // 1 = top
                    move.SetProperties(at.Z > 100.0 ? 1 : 0);
                    GameInstance.GetPersistencySystem(panel.GetGame()).QueuePSEvent(ps.GetID(), ps.GetClassName(), move);
                }
                return true;
            }
            i += 1;
        }
        return false;
    }

    public static func KeypadPress(owner: wref<GameObject>) -> Bool {
        let lift: ref<LiftDevice> = owner as LiftDevice;
        if !IsDefined(lift) {
            return CCG07Center.CallPanelPress(owner);
        }
        let at: Vector4 = lift.GetWorldPosition();
        if AbsF(at.X - CCG07Center.LiftX()) > 1.0 || AbsF(at.Y - CCG07Center.LiftY()) > 1.0 {
            return false;
        }
        let ps: ref<LiftControllerPS> = lift.GetDevicePS();
        if IsDefined(ps) && !ps.IsMoving() {
            CCG07Center.Hurry(ps, lift.GetGame());
            let move: ref<QuestGoToFloor> = ps.ActionQuestGoToFloor();
            move.SetProperties(ps.GetActiveFloor() == 0 ? 1 : 0);
            if ps.GetActiveFloor() == 0 {
                GameInstance.GetQuestsSystem(lift.GetGame()).SetFactStr("cc_g07_lift_up", 1);
            }
            GameInstance.GetPersistencySystem(lift.GetGame()).QueuePSEvent(ps.GetID(), ps.GetClassName(), move);
        }
        return true;
    }
}

@if(ModuleExists("CyberpunkCodes.Gig05"))
public func CCG07Alone() -> Int32 { return 0; }
@if(!ModuleExists("CyberpunkCodes.Gig05"))
public func CCG07Alone() -> Int32 { return 1; }

@wrapMethod(LiftDevice)
protected final func ToggleOccluders(toggle: Bool) -> Void {
    if toggle && CCG07Center.AtElevator(this.GetWorldPosition()) {
        if IsDefined(this.m_frontDoorOccluder) {
            this.m_frontDoorOccluder.Toggle(false);
        }
        if IsDefined(this.m_backDoorOccluder) {
            this.m_backDoorOccluder.Toggle(false);
        }
        return;
    }
    wrappedMethod(toggle);
}

@wrapMethod(LiftDevice)
private final func UpdateAnimState(isOpenFront: Bool, isOpenLeft: Bool, isOpenRight: Bool) -> Void {
    if !isOpenFront && !isOpenLeft && !isOpenRight && CCG07Center.AtElevator(this.GetWorldPosition()) {
        this.m_wasAnimationFastForwarded = true;
    }
    wrappedMethod(isOpenFront, isOpenLeft, isOpenRight);
}

@wrapMethod(Door)
protected cb func OnApproachingAreaResponseEvent(evt: ref<AIApproachingAreaResponseEvent>) -> Bool {
    if CCG07Center.CrewDoor(this.GetWorldPosition()) {
        return false;
    }
    return wrappedMethod(evt);
}

@wrapMethod(Door)
private final func ToggleDoorOpeningState(activator: ref<GameObject>) -> Void {
    if this.GetDevicePS().IsLogicallyClosed() && CCG07Center.Barred(this, activator) {
        return;
    }
    wrappedMethod(activator);
}

@wrapMethod(Door)
protected cb func OnGameAttached() -> Bool {
    let r: Bool = wrappedMethod();
    let ps: ref<DoorControllerPS> = this.GetDevicePS();
    if IsDefined(ps) && NotEquals(ps.GetDoorType(), EDoorType.INTERACTIVE) && CCG07Center.PromptDoor(this.GetWorldPosition()) {
        let e: ref<SetDoorType> = new SetDoorType();
        e.doorTypeSideOne = EDoorType.INTERACTIVE;
        e.doorTypeSideTwo = EDoorType.INTERACTIVE;
        ps.SetNewDoorType(e);
    }
    if IsDefined(ps) && CCG07Center.CheckDoor(this.GetWorldPosition()) && !ps.IsLocked() && !ps.IsOpen()
        && !CCG07Center.CheckPassed(ps.GetSkillCheckContainer()) {
        ps.SetIsLocked(true);
    }
    return r;
}

@wrapMethod(Door)
protected func ResolveGameplayState() -> Void {
    wrappedMethod();
    let ps: ref<DoorControllerPS> = this.GetDevicePS();
    if IsDefined(ps) && CCG07Center.CheckDoor(this.GetWorldPosition()) {
        let c: ref<BaseSkillCheckContainer> = ps.GetSkillCheckContainer();
        let engi: ref<EngineeringSkillCheck> = IsDefined(c) ? c.GetEngineeringSlot() : null;
        let check: ref<GameplaySkillCondition> = IsDefined(engi) ? engi.GetBaseSkill() : null;
        if IsDefined(check) {
            check.TrySetRequiredLevel(5);
        }
    }
}

@wrapMethod(Door)
protected final func EnableOccluderInstanly() -> Void {
    if CCG07Center.AtElevator(this.GetWorldPosition()) {
        this.DisableOccluder();
        return;
    }
    wrappedMethod();
}

public class MedicalCenter extends ScriptableSystem {

    private let unarmed: Bool;
    private let unarmedKnown: Bool;

    private func OnAttach() -> Void {
        this.Schedule(4.0);
    }

    public func Schedule(delay: Float) -> Void {
        let cb: ref<CCG07Tick> = new CCG07Tick();
        cb.system = this;
        GameInstance.GetDelaySystem(this.GetGameInstance()).DelayCallback(cb, delay, false);
    }

    public func Tick() -> Void {
        let game: GameInstance = this.GetGameInstance();
        let qs: ref<QuestsSystem> = GameInstance.GetQuestsSystem(game);
        let ps: ref<PlayerSystem> = GameInstance.GetPlayerSystem(game);
        if !IsDefined(qs) || !IsDefined(ps) {
            this.Schedule(5.0);
            return;
        }
        let player: ref<PlayerPuppet> = ps.GetLocalPlayerMainGameObject() as PlayerPuppet;
        if !IsDefined(player) {
            this.Schedule(5.0);
            return;
        }
        this.Set(qs, "cc_g07_alone", CCG07Alone());
        let pos: Vector4 = player.GetWorldPosition();
        this.Set(qs, "cc_g07_inside", CCG07Center.InCenter(pos) ? 1 : 0);
        this.NoWeapons(player, CCG07Center.InCenter(pos) && !CCG07Center.InTeamWing(pos));
        if CCG07Center.OnRoof(pos) {
            this.Set(qs, "cc_g07_lift_up", 1);
        }
        let c: Vector4 = CCG07Center.InCenterFrame(pos);
        let far: Float = MaxF(AbsF(c.X), AbsF(c.Y));
        if far < 120.0 {
            this.Set(qs, "cc_g07_near", 1);
        } else {
            if far > 150.0 {
                this.Set(qs, "cc_g07_near", 0);
            }
        }
        this.Rooms(qs, c, far);
        if far > 400.0 {
            this.Schedule(5.0);
            return;
        }
        this.Schedule(1.0);
    }

    private func Rooms(qs: ref<QuestsSystem>, c: Vector4, far: Float) -> Void {
        let wide: Bool = c.X > -47.0 && c.X < 8.8 && c.Y < 36.0;
        let building: Bool = wide && c.Y > 0.3;
        if building && c.Z < 60.0 {
            this.Set(qs, "cc_g07_within", 1);
        } else {
            if !(wide && c.Y > -1.0 && c.Z < 70.0) {
                this.Set(qs, "cc_g07_within", 0);
            }
        }
        if (building && c.Z < 60.0) || (c.X > -75.0 && c.X < 35.0 && c.Y > -40.0 && c.Y <= 0.3 && c.Z < 40.0) {
            this.Set(qs, "cc_g07_door", 1);
        } else {
            if !(building && c.Z < 70.0) && !(c.X > -85.0 && c.X < 45.0 && c.Y > -50.0 && c.Y <= 0.3 && c.Z < 45.0) {
                this.Set(qs, "cc_g07_door", 0);
            }
        }
        if c.Z > 50.0 && far < 300.0 {
            this.Set(qs, "cc_g07_high", 1);
        } else {
            if c.Z < 40.0 || far > 400.0 {
                this.Set(qs, "cc_g07_high", 0);
            }
        }
    }

    private func NoWeapons(player: ref<PlayerPuppet>, on: Bool) -> Void {
        if this.unarmedKnown && Equals(on, this.unarmed) {
            return;
        }
        this.unarmedKnown = true;
        this.unarmed = on;
        if on {
            StatusEffectHelper.ApplyStatusEffect(player, t"GameplayRestriction.cc_g07_no_weapons");
        } else {
            StatusEffectHelper.RemoveStatusEffect(player, t"GameplayRestriction.cc_g07_no_weapons");
        }
    }

    private func Set(qs: ref<QuestsSystem>, fact: String, value: Int32) -> Void {
        if qs.GetFactStr(fact) != value {
            qs.SetFactStr(fact, value);
        }
    }
}

public class CCG07Tick extends DelayCallback {
    public let system: wref<MedicalCenter>;

    public func Call() -> Void {
        if IsDefined(this.system) {
            this.system.Tick();
        }
    }
}

@wrapMethod(DeviceInkGameControllerBase)
protected cb func OnDeviceActionCallback(e: ref<inkPointerEvent>) -> Bool {
    if e.IsAction(n"click") && CCG07Center.KeypadPress(this.GetOwnerEntity() as GameObject) {
        return true;
    }
    return wrappedMethod(e);
}

@wrapMethod(DeviceInkGameControllerBase)
protected cb func OnExecuteButtonAction(widget: wref<inkWidget>) -> Bool {
    if CCG07Center.KeypadPress(this.GetOwnerEntity() as GameObject) {
        return true;
    }
    return wrappedMethod(widget);
}
