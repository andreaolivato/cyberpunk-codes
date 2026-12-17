module CyberpunkCodes.Gig07

public abstract class CCG07Computer {
    public static func Which(p: Vector4) -> String {
        if !CCG07Center.InCenter(p) {
            return "";
        }
        let c: Vector4 = CCG07Center.InCenterFrame(p);
        if CCG07Computer.Near(c, -11.98, 17.60) { return "exam"; }
        if CCG07Computer.Near(c, 1.40, 19.58) { return "admin"; }
        if CCG07Computer.Near(c, -24.40, 29.82) { return "dispatch"; }
        if CCG07Computer.Near(c, -38.05, 29.70) { return "armory"; }
        if CCG07Computer.Near(c, -1.60, 29.85) { return "lab"; }
        if CCG07Computer.Near(c, 3.75, 26.10) { return "morgue"; }
        return "";
    }
    private static func Near(c: Vector4, x: Float, y: Float) -> Bool {
        return AbsF(c.X - x) < 0.6 && AbsF(c.Y - y) < 0.6;
    }
    public static func Files(which: String) -> Int32 {
        return Equals(which, "admin") || Equals(which, "armory") ? 3 : 2;
    }
    public static func Text(which: String, end: String) -> String {
        return GetLocalizedTextByKey(StringToName("cc-g07-term-" + which + "-" + end));
    }
}

@addMethod(ComputerControllerPS)
public final func CCG07FillFiles() -> Void {
    let owner: ref<GameObject> = this.GetOwnerEntityWeak() as GameObject;
    if !IsDefined(owner) {
        return;
    }
    let which: String = CCG07Computer.Which(owner.GetWorldPosition());
    if Equals(which, "") {
        return;
    }
    let folder: GenericDataContent;
    folder.name = CCG07Computer.Text(which, "folder");
    let i: Int32 = 0;
    while i < CCG07Computer.Files(which) {
        let n: String = IntToString(i);
        let doc: DataElement;
        doc.documentName = StringToName("cc_g07_term_" + which + "_" + n);
        doc.title = CCG07Computer.Text(which, n + "-title");
        doc.owner = CCG07Computer.Text(which, n + "-owner");
        doc.content = CCG07Computer.Text(which, n + "-body");
        doc.isEnabled = true;
        doc.isEncrypted = false;
        doc.wasRead = ArraySize(this.m_computerSetup.m_filesStructure) > 0
            && ArraySize(this.m_computerSetup.m_filesStructure[0].content) > i
            && this.m_computerSetup.m_filesStructure[0].content[i].wasRead;
        ArrayPush(folder.content, doc);
        i += 1;
    }
    let files: array<GenericDataContent>;
    ArrayPush(files, folder);
    this.m_computerSetup.m_filesStructure = files;
    this.m_computerSetup.m_filesMenu = true;
}

@wrapMethod(ComputerControllerPS)
public func RequestFileThumbnailWidgetsUpdate(blackboard: ref<IBlackboard>) -> Void {
    this.CCG07FillFiles();
    wrappedMethod(blackboard);
}

@wrapMethod(ComputerControllerPS)
public func RequestMenuButtonWidgetsUpdate(blackboard: ref<IBlackboard>) -> Void {
    this.CCG07FillFiles();
    wrappedMethod(blackboard);
}

@wrapMethod(ComputerControllerPS)
public func RequestMainMenuButtonWidgetsUpdate(blackboard: ref<IBlackboard>) -> Void {
    this.CCG07FillFiles();
    wrappedMethod(blackboard);
}
