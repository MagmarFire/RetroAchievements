// The Legend of Zelda: Skyward Sword
// #ID = 202

function SecondsToFrames(value) => value * 30
function SecondsToFormat(value)
{
    leadingZero = ""
    if (value % 60 < 10)
    {
        leadingZero = "0"
    }
    return value / 60 + ":" + leadingZero + value % 60
}

function LMeasured(condition) => measured(repeated(0, condition)) // Legacy `measured` polyfill. measured(A && B) is no longer supported as of v1.10.0.
function Delta(mem) => prev(mem)
function Rshift(left, right)
{
    result = left
    
    for i in range(0, right - 1)
    {
        result = result / 2
    }
    
    return result
}

// $955E56: Sword [8-bit]
//          
//          0x01 = Practice Sword
function practiceSword() => bit0(0x955E56)

function topAdventurePouchItemSlotAddr() => 0x00955c24
class PouchItem
{
    baseAddr = 0
    
    function quantity() => word_be(this.baseAddr)
    function id() => word_be(this.baseAddr + 2)
}

function PouchItemAtSlot(slotId)
{
    baseAddr = topAdventurePouchItemSlotAddr()
    return PouchItem(baseAddr + slotId * 4)
}

function AllPouchItemsWhere(where = item => {})
{
    baseAddr = topAdventurePouchItemSlotAddr()
    trigger = always_false()
    for i in range(0, 7)
    {
        item = PouchItem(baseAddr + i * 4)
        trigger = trigger || where(item)
    }
    
    return trigger
}

function hp() => word_be(0x0095a76a)
function maxHp() => word_be(0x0095a766)

function Hearts() => maxHp() / 4

// $B7A9C4: Stamina [32-bit BE]
function stamina() => dword_be(0xB7A9C4)

function areaIdAddr() => 0x005b51e0
function areaId() => dword_be(areaIdAddr())
function topAreaByte() => byte(areaIdAddr())
function layerId() => byte(0x005b5203)

function lightingState() => byte(0x00593941)

function dialogueIdAddr() => 0x005a88f4

areas = {
0x46303031: { "name": "Knight Academy", "internalName": "", },0x46303039: { "name": "Sparring Hall", "internalName": "", },0x46303030: { "name": "Skyloft", "internalName": "", },0x44303030: { "name": "Waterfall", "internalName": "", },0x46303230: { "name": "The Sky", "internalName": "", },0x46303038: { "name": "Chamber of the Sword", "internalName": "", },0x46303231: { "name": "Sealed Grounds", "internalName": "", },0x46343031: { "name": "Sealed Grounds", "internalName": "SealedGroundsCutscene", },0x46343032: { "name": "Sealed Temple", "internalName": "SealedTemplePresent", },0x46343030: { "name": "Sealed Grounds", "internalName": "BehindTheTemple", },0x46313030: { "name": "Faron Woods", "internalName": "FaronWoods", },0x46313031: { "name": "Deep Woods", "internalName": "", },0x44313030: { "name": "Skyview Temple", "internalName": "SkyviewTemple", },0x42313030: { "name": "Skyview Temple", "internalName": "STBossRoom", },0x00313031: { "name": "Somewhere in the sky...", "internalName": "SaveAndQuitTransition", },0x46303032: { "name": "Beedle's Airshop", "internalName": "", },0x46323030: { "name": "Eldin Volcano", "internalName": "", },0x46323130: { "name": "Eldin Volcano", "internalName": "EldinVolcanoInterior", },0x46323131: { "name": "Eldin Volcano", "internalName": "EldinThrillDigger", },0x44323030: { "name": "Earth Temple", "internalName": "ETMain", },0x00323030: { "name": "Somewhere in the sky...", "internalName": "GameOverTransition", },0x42323030: { "name": "Earth Temple", "internalName": "ETBossRoom", },0x42323130: { "name": "Earth Spring", "internalName": "", },0x46333030: { "name": "Lanayru Desert", "internalName": "", },0x46303034: { "name": "Bazaar", "internalName": "", },0x44333030: { "name": "Lanayru Mining Facility", "internalName": "LMFMain", },0x42333030: { "name": "Lanayru Mining Facility", "internalName": "LMFBossRoom", },0x333030: { "name": "Somewhere in the sky...", "internalName": "SaveAndQuitTransition2", },0x46303037: { "name": "Piper's House", "internalName": "", },0x46303138: { "name": "Peatrice's House", "internalName": "", },0x46303036: { "name": "Kukiel's House", "internalName": "", },0x46303134: { "name": "Bertie's House", "internalName": "", },0x46303135: { "name": "Gondo's House", "internalName": "", },0x46303133: { "name": "Sparrot's House", "internalName": "", },0x46303233: { "name": "Inside the Thunderhead", "internalName": "", },0x46303130: { "name": "Isle of Songs", "internalName": "", },0x53313030: { "name": "Farore's Silent Realm", "internalName": "FaroreSilentRealm", },0x46313032: { "name": "Lake Floria", "internalName": "", },0x44313031: { "name": "Ancient Cistern", "internalName": "ACMain", },0x42313031: { "name": "Ancient Cistern", "internalName": "ACBossRoom", },0x53333030: { "name": "Nayru's Silent Realm", "internalName": "NayruSilentRealm", },0x46333033: { "name": "Lanayru Caves", "internalName": "", },0x46333031: { "name": "Lanayru Sand Sea", "internalName": "", },0x44333031: { "name": "Sandship", "internalName": "SMain", },0x42333031: { "name": "Sandship", "internalName": "SBossRoom", },0x53323030: { "name": "Din's Silent Realm", "internalName": "DinSilentRealm", },0x46323031: { "name": "Volcano Summit", "internalName": "", },0x44323031: { "name": "Fire Sanctuary", "internalName": "FSMain", },0x42323031: { "name": "Fire Sanctuary", "internalName": "FSBossRoom", },0x46343037: { "name": "Sealed Temple", "internalName": "GoTCutscene", },0x46343034: { "name": "Temple of Hylia", "internalName": "", },0x46303131: { "name": "The Lumpy Pumpkin", "internalName": "", },0x46313033: { "name": "Faron Woods", "internalName": "FaronWoodsFlooded", },0x46323032: { "name": "Eldin Volcano", "internalName": "EldinVolcanoStealth", },0x46323231: { "name": "Volcano Summit", "internalName": "VolcanoSummitFarRight", },0x46333032: { "name": "Lanayru Gorge", "internalName": "", },0x53303030: { "name": "The Goddess's Silent Realm", "internalName": "HyliaSilentRealm", },0x44303033: { "name": "Sky Keep", "internalName": "", },0x46343036: { "name": "Sealed Grounds", "internalName": "SealedGroundsTriforceCutscene", },0x46343033: { "name": "Hylia's Realm", "internalName": "SealedGroundsPast", },0x42343030: { "name": "Demise's Battlefield", "internalName": "DemiseBF", },0x44656d6f: { "name": "Credits", "internalName": "Credits", },0x46303132: { "name": "Batreaux's House", "internalName": "", },0x46303035: { "name": "Orielle and Parrow's House", "internalName": "", },0x46303137: { "name": "Rupin's House", "internalName": "", },0x46303139: { "name": "Bamboo Island", "internalName": "", },
}

rpLookup = {}
    
for id in areas
{
    rpLookup[id] = areas[id]["name"]
}

function WasTransitioningFromSaveOrQuit() => prior(topAreaByte()) == 0

function FileIsLoading() => IsInAreaByName("Skyloft") && (layerId() == 0x1c || layerId() == 0x1a)
function UnlessSavingAndQuitting() => always_true()

function WasValueJustChanged(mem, oldValue, newValue, deltaMod = mem => Delta(mem))
{
    return deltaMod(mem) == oldValue && mem == newValue && UnlessSavingAndQuitting() // todo: UnlessSavingAndQuitting() needs to be moved to WasValueChangedInGame() once the RATools bug is fixed.
}

function WasValueJustChangedInGame(mem, oldValue, newValue, deltaMod = mem => Delta(mem))
{
    return WasValueJustChanged(mem, oldValue, newValue, deltaMod) && !FileIsLoading()
}

function WasBitflagJustSet(mem)
{
    return WasValueJustChanged(mem, 0, 1)
}

function WasBitflagJustSetInGame(mem) => WasBitflagJustSet(mem) && !FileIsLoading()

function IsInArea(id) => areaId() == id
function IsInAreaByName(name)
{
    for id in areas
    {
        if (rpLookup[id] == name)
        {
            return areaId() == id
        }
    }
}

function IsInAreaByInternalName(name)
{
    for id in areas
    {
        if (areas[id]["internalName"] == name)
        {
            return areaId() == id
        }
    }
}

function WasInAreaByInternalName(name)
{
    for id in areas
    {
        if (areas[id]["internalName"] == name)
        {
            return prior(areaId()) == id
        }
    }
}

function WasJustInAreaByInternalName(name)
{
    for id in areas
    {
        if (areas[id]["internalName"] == name)
        {
            return Delta(areaId()) == id
        }
    }
}

function sessionPlayTime() => dword_be(0x00577e50) / 600
rich_presence_conditional_display(IsInArea(areaId()), "{0} • {1} ❤️",
    rich_presence_lookup("Locations", areaId(), rpLookup, "Somewhere in the sky..."),
    rich_presence_value("Hearts", Hearts()),
    rich_presence_value("Session", sessionPlayTime(), "SECS")
)

//rich_presence_conditional_display(IsOnTitleScreen(), "On the title screen...")
//rich_presence_conditional_display(IsSelectingFile(), "Selecting a file...")
rich_presence_display("Somewhere in the sky...")

achievement(title = "My Body Is Ready", description = "Obtain the Training Sword.", points = 3, type = "progression",
    trigger = IsInAreaByName("Sparring Hall") && WasBitflagJustSetInGame(practiceSword())
)

function descentToTheSurfaceForTheFirstTime() => bit4(0x00955d94)
achievement(title = "To Forgotten Lands", description = "Descend to the surface for the first time.", points = 3, type = "progression",
    trigger = IsInAreaByName("The Sky") && WasBitflagJustSetInGame(descentToTheSurfaceForTheFirstTime())
)

function slingshot() => bit4(0x00955e4a)
achievement(title = "Less Lethal", description = "Obtain the Slingshot.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(slingshot())
)

function scattershot() => bit7(0x00955e50)
achievement(title = "A Bit More Lethal", description = "Upgrade the Slingshot to the Scattershot.", points = 3,
    trigger = WasBitflagJustSetInGame(scattershot()) && slingshot() == 1
)

function animationId() => word_be(0x00b76966)
function JustClankedGivenNumberOfTimes(times)
{
    clankIds = [
        0xc0,
        0xc2,
        0xc4,
        0xc6,
        0xc8,
        0xca,
        0xcc,
        0xce,
        0xd0,
        0xd2
    ]
    
    triggers = []
    
    for id in clankIds
    {
        array_push(triggers, Delta(animationId()) != id && animationId() == id)
    }
    
    return tally(times, triggers)
}

spinIds = [
    0x4f, // Horizontal, counterclockwise
    0x50, // Horizontal, clockwise
    0x51, // Vertical, downward
    0x52, // Vertical, upward
]
function JustUsedSpinAttack()
{
    trigger = always_false()
    
    for id in spinIds
    {
        trigger = trigger || Delta(animationId()) != id && animationId() == id
    }
    
    return trigger
}

function JustSwungSword()
{
    ids = [
        0xbf, // top-right -> bottom-left
        0xc1, // top -> bottom
        0xc3, // top-left -> bottom-right
        0xc5, // left -> right
        0xc7, // bottom -> top
        0xc9, // bottom-right -> top-left
        0xcb, // right -> left
        0xcf // bottom-left -> top-right
    ]
    
    trigger = always_false()
    
    for id in ids
    {
        trigger = trigger || Delta(animationId()) != id && animationId() == id
    }
    
    return trigger || JustUsedSpinAttack()
}


function CreateChain(permutation, predicate = a => a)
{
    trigger = always_true()
    
    for condition in permutation
    {
        trigger = predicate(trigger && condition)
    }
    
    return trigger
}

function beetleChestAppeared() => bit6(0x00956f78)
function beetle() => bit5(0x00955e4a)
function stalfosSwitch() => bit1(0x00956f78)
function xCoordinate() => float_be(0x005a28b8)
function yCoordinate() => float_be(0x005a28bc)
function zCoordinate() => float_be(0x005a28c0)
function BattleCheckpointStarted(when, neverWhen = always_false()) => once(when) && never(hp() <= 0) && never(neverWhen)
achievement(title = "Deft Strikes", type = "missable", points = 5,
    description = "Defeat the Stalfos in the Skyview Temple without clashing more than three times and without using Spin Attacks (no revives).",
    trigger = BattleCheckpointStarted(CreateChain([ Delta(stalfosSwitch()) == 1 && stalfosSwitch() == 0, animationId() == 0x105 ], x => once(x)),
        neverWhen = !IsInAreaByInternalName("SkyviewTemple"))
        && trigger_when(beetleChestAppeared() == 1)
        && never(beetle() == 1)
        && never(JustClankedGivenNumberOfTimes(4))
        && never(JustUsedSpinAttack())
)

achievement(title = "Droning On", description = "Obtain the Beetle.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(beetle())
)

function DialogueIdIs(id, includeNullTerminator = true, callback = x => x)
{
    offset = 0
    
    if (includeNullTerminator)
    {
        offset = 1
    }
    
    return ascii_string_equals(dialogueIdAddr(), id, length(id) + offset, callback)
}

function DialogueIdChangedTo(id, includeNullTerminator = true)
{
    offset = 0
    
    if (includeNullTerminator)
    {
        offset = 1
    }
    
    return ascii_string_equals(dialogueIdAddr(), id, length(id) + offset)
        && !ascii_string_equals(dialogueIdAddr(), id, length(id) + offset, x => Delta(x))
}

function fieldPointer() => dword_be(0x00ec936c)
function ghirahimIHp() => word_be(0x00b68122)
function activeKunai() => word_be(fieldPointer() - 0x80000000 + 0x29c)
function ghirahimIXCoord() => float_be(0x00b65008)
function ghirahimIZCoord() => float_be(0x00b65010)
function actualXCoord() => float_be(0x00b747c4)
function actualZCoord() => float_be(0x00b747cc)
function GhirahimIBattleCheckpointReached() => BattleCheckpointStarted(once(DialogueIdChangedTo("BOSS_00_caption")),
    neverWhen = !IsInAreaByInternalName("STBossRoom"))
function GhirahimIBattleTriggered() => trigger_when(Delta(activeKunai()) > activeKunai())
        && trigger_when(ghirahimIHp() <= 0 && prior(ghirahimIHp()) > 0)
        && never(repeated(5, GhirahimIBattleCheckpointReached() && ghirahimIHp() == 0)) // His HP drops to zero a frame before his kunai actually disappear from hitting him, so there needs to be
        // a delay to make sure that stray kunai disappearing don't trigger the achievement. And since his HP is at 0 for three frames before the fight starts, we set this to 4 to prevent
        // the achievement from being reset prematurely.
// Limitation: This triggers when his kunai disappear, not just when he's defeated with them. However, the odds of a player finishing him off on the frame that any stray kunai disappear
// are low. But if this ever does become an issue, we can update the description to specify to defeat him right as his kunai disappear, though it'll be a far less elegant description.
achievement(title = "Like a Monk", type = "missable", points = 10,
    description = "Finish off Ghirahim in Skyview Temple with projectiles (no revives).",
    trigger = GhirahimIBattleCheckpointReached()
        && GhirahimIBattleTriggered()
        && never(hp() <= 0)
)

leaderboard(title = "Ghirahim I HP Remaining", description = "This leaderboard is for informative purposes only.",
    start = GhirahimIBattleCheckpointReached(),
    cancel = GhirahimIBattleTriggered(),
    submit = always_false(),
    value = ghirahimIHp()
)

function rubyTablet() => bit2(0x00955e5a)
achievement(title = "Skyview Prayers", type = "progression", description = "Obtain the Ruby Tablet.", points = 3,
    trigger = WasBitflagJustSetInGame(rubyTablet())
)

achievement(title = "Heartthrob", description = "Obtain or complete 12 Heart Containers.", points = 10,
    trigger = measured(maxHp() == 72, format = "percent") && WasValueJustChangedInGame(maxHp(), 68, 72)
)

achievement(title = "Defenestration Shopping", description = "Leave Beedle's Airshop without buying anything.", points = 1,
    trigger = once(DialogueIdIs("TERY_09")) && once(DialogueIdIs("TERY_10")) && IsInAreaByName("Skyloft")
)

function bugNet() => bit0(0x00955e4c)
achievement(title = "Swoosh", description = "Purchase the Bug Net.", points = 3,
    trigger = WasBitflagJustSetInGame(bugNet())
)

function bigBugNet() => bit1(0x00955e56)
achievement(title = "Swooooosh", description = "Upgrade the Bug Net to the Big Bug Net.", points = 3,
    trigger = WasBitflagJustSetInGame(bigBugNet())
)

function moleMitts() => bit6(0x00955e4a)
achievement(title = "Honorary Mole Man", description = "Obtain the Mole Mitts.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(moleMitts())
)

function numberOfPouchUpgrades() => (byte(0x00955eb4) & 0x1c) / 4
achievement(title = "For Every Occasion", description = "Acquire all four Adventure Pouch upgrades.", points = 10,
    trigger = WasValueJustChangedInGame(numberOfPouchUpgrades(), 3, 4)
        && measured(numberOfPouchUpgrades() == 4)
)

achievement(title = "I.O.U.", description = "Pick up a Rupoor.", points = 1,
    trigger = DialogueIdIs("ITEM_034") && IsInAreaByInternalName("EldinThrillDigger")
)

function rupees() => word_be(0x00955ec2)
function thrillDiggerRupeeValueCollected() => dword_be(0x00b6c5cc)
function thrillDiggerRupeesCollected() => byte(0x00b6ffda)
function thrillDiggerTotalCollectableRupees() => byte(0x00b6ffdb)
function thrillDiggerUnpickedBombFlowers() => byte(0x00b6ffdc)
function ThrillDiggerStarted() => once(thrillDiggerRupeesCollected() == 0 && Delta(thrillDiggerTotalCollectableRupees()) != thrillDiggerTotalCollectableRupees())
    && never(!IsInAreaByInternalName("EldinThrillDigger"))
function ThrillDiggerJustRevealedBoard() => Delta(thrillDiggerUnpickedBombFlowers()) == 0 && thrillDiggerUnpickedBombFlowers() > 0
function ThrillDiggerJustEnded() => Delta(thrillDiggerUnpickedBombFlowers()) > 0 && thrillDiggerUnpickedBombFlowers() == 0
function ThrillDiggerChoseBeginner() => once(Delta(rupees()) - rupees() == 30)
function ThrillDiggerChoseIntermediate() => once(Delta(rupees()) - rupees() == 50)
function ThrillDiggerChoseExpert() => once(Delta(rupees()) - rupees() == 70)
achievement(title = "Greenbeard", description = "Win a game of Thrill Digger on Beginner difficulty.", points = 3,
    trigger = ThrillDiggerStarted() && trigger_when(ThrillDiggerJustRevealedBoard() && thrillDiggerRupeesCollected() == thrillDiggerTotalCollectableRupees())
        && ThrillDiggerChoseBeginner()
        && never(ThrillDiggerJustEnded())
)

achievement(title = "Longbeard", description = "Win a game of Thrill Digger on Intermediate difficulty.", points = 5,
    trigger = ThrillDiggerStarted() && trigger_when(ThrillDiggerJustRevealedBoard() && thrillDiggerRupeesCollected() == thrillDiggerTotalCollectableRupees())
        && ThrillDiggerChoseIntermediate()
        && never(ThrillDiggerJustEnded())
)

achievement(title = "Lord of the Deep", description = "Win a game of Thrill Digger on Expert difficulty.", points = 10,
    trigger = ThrillDiggerStarted() && trigger_when(ThrillDiggerJustRevealedBoard() && thrillDiggerRupeesCollected() == thrillDiggerTotalCollectableRupees())
        && ThrillDiggerChoseExpert()
        && never(ThrillDiggerJustEnded())
)

function bombBag() => bit2(0x00955e51)
achievement(title = "One Errant Twitch...", description = "Obtain the Bomb Bag.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(bombBag())
)

function dragonSculpture() => bit7(0x00956fab)
function boulderComplete() => bit7(0x00956fa8)
// A "false start" in this case simply means sprinting before the cutscene starts. It's difficult to distinguish between cutscene recovery or Stamina Fruit recovery because both
// fully recover stamina. Therefore, we need the player to jog normally up to the "starting line," so to speak.
achievement(title = "Pace Yourself", description = "Escape the rolling boulder on your first attempt in the Earth Temple without recovering stamina with Stamina Fruit (no revives; no false starts).",
    points = 3, type = "missable",
    trigger = once(dragonSculpture() == 1 && Delta(dragonSculpture()) == 0 && IsInAreaByInternalName("ETMain"))
        && trigger_when(boulderComplete() == 1)
        && never(hp() <= 0)
        && never(stamina() > Delta(stamina()) + 12000)
)

function ScalderaBattleCheckpointReached() => BattleCheckpointStarted(IsInAreaByInternalName("ETBossRoom") && Delta(bossPointer()) == 0 && bossPointer() != 0,
    neverWhen = !IsInAreaByInternalName("ETBossRoom"))
function bossPointer() => tbyte_be(0x005769d9)
function ScalderaHp() => byte(bossPointer() + 0x13)
function bombsInBombBag() => byte(0x00955ec6) * 2 + bit7(0x00955ec7)
// This achievement can be done in as few as five bombs, perhaps fewer. However, hitting Scaldera's weak point can be quite finicky, and it's randomly predetermined what parts of its shell
// will break off first, limiting predictability. May want to consider increasing the point value to 25 to make up for the considerable iteration time, too.
achievement(title = "Handle with Care", type = "missable", description = "Defeat Scaldera without pulling more than six bombs out of your Bomb Bag (no revives).", points = 10,
    trigger = ScalderaBattleCheckpointReached()
        && trigger_when(ScalderaHp() <= 0 && Delta(ScalderaHp()) > 0) && Delta(bossPointer()) != 0
        && never(repeated(7, Delta(bossPointer()) != 0 && bombsInBombBag() < Delta(bombsInBombBag())))
        && never(bossPointer() == 0)
)

function amberTablet() => bit3(0x00955e5a)
achievement(title = "Earth Prayers", type = "progression", description = "Obtain the Amber Tablet.", points = 3,
    trigger = WasBitflagJustSetInGame(amberTablet())
)

function extraWalletsObtained() => byte(0x00955ec6) / 64
function mediumWallet() => bit2(0x00955e53)
function bigWallet() => bit3(0x00955e53)
function giantWallet() => bit4(0x00955e53)
function tycoonWallet() => bit5(0x00955e53)
function totalWalletsObtained() => mediumWallet() + bigWallet() + giantWallet() + tycoonWallet() + extraWalletsObtained()
achievement(title = "I Don't NEED Credit", description = "Obtain a wallet maximum of 9,900 Rupees.", points = 5,
    trigger = measured(totalWalletsObtained() >= 7) && Delta(totalWalletsObtained()) < 7
            && never(FileIsLoading()) && UnlessSavingAndQuitting()
)

function hookBeetle() => bit1(0x00955e4f)
achievement(title = "Death from Above", type = "progression", description = "Upgrade the Beetle into the Hook Beetle.", points = 3,
    trigger = WasBitflagJustSetInGame(hookBeetle())
)

function quickHookBeetle() => bit2(0x00955e4f)
achievement(title = "The Blackbeetle", description = "Upgrade the Hook Beetle into the Quick Beetle.", points = 3,
    trigger = WasBitflagJustSetInGame(quickHookBeetle())
)

function toughHookBeetle() => bit3(0x00955e4f)
achievement(title = "The Little Beetle That Could", description = "Upgrade the Quick Beetle into the Tough Beetle.", points = 3,
    trigger = WasBitflagJustSetInGame(toughHookBeetle())
)

function gustBellows() => bit1(0x00955e4a)
achievement(title = "Wonderful Rush", type = "progression", description = "Obtain the Gust Bellows.", points = 3,
    trigger = WasBitflagJustSetInGame(gustBellows())
)

function shieldSlotIndex() => byte(0x0095a815)
function ShieldIsEquipped() => shieldSlotIndex() != 8
function moldarachHp() => byte(0x00b6d9e5)
achievement(title = "Fleet-footed", description = "Defeat Moldarach in the Lanayru Mining Facility without having a shield equipped and without recovering life energy.", points = 5,
    type = "missable",
    trigger = BattleCheckpointStarted(WasJustInAreaByInternalName("LMFMain") && IsInAreaByInternalName("LMFBossRoom"),
    neverWhen = !IsInAreaByInternalName("LMFBossRoom"))
        && never(Delta(hp()) < hp())
        && never(ShieldIsEquipped())
        && trigger_when(moldarachHp() <= 0 && Delta(moldarachHp()) > 0)
)

function goddessHarp() => bit1(0x00955e58)
achievement(title = "In Harmonia", type = "progression", description = "Obtain the Goddess's Harp.", points = 3,
    trigger = WasBitflagJustSetInGame(goddessHarp())
)

function balladOfTheGoddess() => bit5(0x00955e5f)
achievement(title = "Canon Cancrizans", description = "Learn the Ballad of the Goddess.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(balladOfTheGoddess())
)

function playerSealPromptI() => bit1(0x00956f6b)
function imprisonedBaseAddr() => 0x00b19b65
function imprisonedIHp() => byte(imprisonedBaseAddr())

function ImprisonedToeWasJustAttacked()
{
    trigger = always_false()
    for i in range(1, 8)
    {
        toeHp = byte(imprisonedBaseAddr() + 12 * i)
        trigger = trigger || Delta(toeHp) > toeHp
    }
    
    return trigger
}

function imprisonedIDefeated() => bit1(0x00955d54)
function imprisonedIIDefeated() => bit2(0x00955d54)
function imprisonedIIIDefeated() => bit3(0x00955d54)
function imprisonedIIntro() => bit6(0x00955d54)
function ImprisonedICheckpointReached() => BattleCheckpointStarted(Delta(imprisonedIIntro()) == 0 && imprisonedIIntro() == 1 && imprisonedIDefeated() == 0
    && IsInAreaByInternalName("SealedGroundsCutscene"), neverWhen = !IsInAreaByInternalName("SealedGroundsCutscene") || DialogueIdIs("CF_47")) // Nonstandard game over dialogue
achievement(title = "What Am I, A Podiatrist?", description = "Defeat the Imprisoned I without attacking its toes (no revives).", points = 5, type = "missable",
    trigger = ImprisonedICheckpointReached() && never(playerSealPromptI() == 1)
        && never(ImprisonedToeWasJustAttacked())
        && trigger_when(imprisonedIHp() == 0 && Delta(imprisonedIHp()) == 1)
)

function faroresCourage() => bit6(0x00955e5f)
achievement(title = "The Melody of Valor", description = "Learn Farore's Courage.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(faroresCourage())
)

function tearsCollected() => byte(0x0097bbb3)
function silentRealmTimeRemaining() => dword_be(0x0097b46c)
function SilentRealmFrameElapsed() => silentRealmTimeRemaining() < Delta(silentRealmTimeRemaining())
function SilentRealmFramesElapsed30FPS() => tally(0, [ SilentRealmFrameElapsed(), SilentRealmFrameElapsed() ])
function faroreWiltlessTimeLimit() => 45
function TearsWereReset() => Delta(tearsCollected()) > 0 && tearsCollected() == 0
function SilentRealmCompleted() => tearsCollected() == 15 && (Delta(silentRealmTimeRemaining()) == 0 || Delta(silentRealmTimeRemaining()) == 91000) && silentRealmTimeRemaining() == 1000
function LeftFaroresSilentRealm() => !IsInAreaByInternalName("FaroreSilentRealm")
function FaroresSilentRealmCheckpointReached() => once(Delta(tearsCollected()) == 0 && tearsCollected() == 1)
    && never(LeftFaroresSilentRealm())
    && disable_when(repeated(SecondsToFrames(faroreWiltlessTimeLimit()), SilentRealmFrameElapsed()), TearsWereReset())

leaderboard(title = "Wiltless Courage", description = "Complete Farore's Silent Realm while spending as little Spirit Vessel time as possible.",
    start = FaroresSilentRealmCheckpointReached() && never(LeftFaroresSilentRealm()),
    cancel = LeftFaroresSilentRealm(),
    submit = SilentRealmCompleted(),
    value = SilentRealmFramesElapsed30FPS() && never(TearsWereReset()),
    format = "FRAMES",
    lower_is_better = true
)

achievement(title = "Wiltless Courage", description = "Complete Farore's Silent Realm before a total of " + faroreWiltlessTimeLimit() + " seconds passes from your Spirit Vessel.", points = 25,
    trigger = FaroresSilentRealmCheckpointReached() && trigger_when(SilentRealmCompleted())
)

function waterDragonsScale() => bit5(0x00955e4d)
achievement(title = "Swimming Phenom", description = "Obtain the Water Dragon's Scale.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(waterDragonsScale())
)

function tripleStalfosVictory() => bit0(0x00956f87)
function TripleStalfosCheckpointReached() => BattleCheckpointStarted(once(IsInAreaByInternalName("STBossRoom") && WasJustInAreaByInternalName("SkyviewTemple")) && tripleStalfosVictory() == 0 && waterDragonsScale() == 1,
    neverWhen = !IsInAreaByInternalName("STBossRoom"))
achievement(title = "Respect for the Undead", type = "missable", points = 5,
    description = "Defeat the Stalfos trio in the Skyview Temple without pulling out a bomb (no revives).",
    trigger = TripleStalfosCheckpointReached()
        && trigger_when(tripleStalfosVictory() == 1)
        && never(bombsInBombBag() < Delta(bombsInBombBag()))
)

function guardState() => byte(0x00b7689b)
function ShieldHitboxWasJustActive() => Delta(guardState()) == 0x49
function JustSuccessfullyParried() => ShieldHitboxWasJustActive() && guardState() != Delta(guardState()) && animationId() == 0xe1
function JustUsedAttack(id) => animationId() == id && Delta(animationId()) != animationId()
function always_truthy() => byte(0) == 0x53

neverUsedAttackTrigger = always_false()
attackIds = [
    0xbf, // top-right -> bottom-left
    0xc1, // top -> bottom
    0xc3, // top-left -> bottom-right
    0xc5, // left -> right
    0xc7, // bottom -> top
    0xc9, // bottom-right -> top-left
    0xcb, // right -> left
    0xcf, // bottom-left -> top-right
    0x4f, // Horizontal, counterclockwise
    0x50, // Horizontal, clockwise
    0x51, // Vertical, downward
    0x52, // Vertical, upward
    0xd1 // Stab
]

for id in attackIds
{
    neverUsedAttackTrigger = neverUsedAttackTrigger || never(CreateChain([ repeated(90, always_truthy() && never(JustSuccessfullyParried())), JustUsedAttack(id), always_true() ]))
}

function stalmasterVictoryAncientCistern() => bit1(0x00956f94)
achievement(title = "Stunlocked in Combat", points = 10,
    description = "Defeat the Stalmaster in the Ancient Cistern using only follow-up attacks within three seconds of a parry (no revives).", type = "missable",
    trigger = BattleCheckpointStarted(once(Delta(yCoordinate()) >= -2000.0 && yCoordinate() < -2000.0) && stalmasterVictoryAncientCistern() == 0,
            neverWhen = !IsInAreaByInternalName("ACMain"))
        && trigger_when(stalmasterVictoryAncientCistern() == 1)
        && neverUsedAttackTrigger
)

function whip() => bit4(0x00955e57)
achievement(title = "You Can Whip It!", description = "Obtain the Whip.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(whip())
)

function koloktosVictory() => bit4(0x00956f90)
function JustUsedTheWhip()
{
    trigger = always_false()
    drawIds = [
        0xf7,
        0xf8, // From top
        0xf9, // From top-left
        0xfa, // From left
        0xfb, // From bottom
        0xfc,
        0xfd
    ]
    
    for id in drawIds
    {
        trigger = trigger || Delta(animationId()) == id && animationId() != Delta(animationId())
    }
    
    return trigger
}

achievement(title = "Getting Right to the Stabbing", type = "missable", description = "Defeat Koloktos without whipping more than eight times (no revives).", points = 5,
    trigger = BattleCheckpointStarted(IsInAreaByInternalName("ACBossRoom") && Delta(bossPointer()) == 0 && bossPointer() != 0 && koloktosVictory() == 0,
            neverWhen = !IsInAreaByInternalName("ACBossRoom"))
        && trigger_when(koloktosVictory() == 1)
        && never(repeated(9, JustUsedTheWhip()))
)

function goddessLongsword() => bit1(0x00955e48)
achievement(title = "Towards Mastery", type = "progression", points = 3, description = "Forge the Goddess Longsword.",
    trigger = WasBitflagJustSetInGame(goddessLongsword())
)

function nayrusWisdom() => bit7(0x00955e5f)
achievement(title = "The Melody of Percipience", description = "Learn Nayru's Wisdom.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(nayrusWisdom())
)

// My record: 1:42.50
function LeftNayrusSilentRealm() => !IsInAreaByInternalName("NayruSilentRealm")
function nayruWiltlessTimeLimit() => 110
function NayrusSilentRealmCheckpointReached() => once(Delta(tearsCollected()) == 0 && tearsCollected() == 1)
    && never(LeftNayrusSilentRealm())
    && disable_when(repeated(SecondsToFrames(nayruWiltlessTimeLimit()), SilentRealmFrameElapsed()), TearsWereReset())

leaderboard(title = "Wiltless Wisdom", description = "Complete Nayru's Silent Realm while spending as little Spirit Vessel time as possible.",
    start = NayrusSilentRealmCheckpointReached() && never(LeftNayrusSilentRealm()),
    cancel = LeftNayrusSilentRealm(),
    submit = SilentRealmCompleted(),
    value = SilentRealmFramesElapsed30FPS() && never(TearsWereReset()),
    format = "FRAMES",
    lower_is_better = true
)

achievement(title = "Wiltless Wisdom", description = "Complete Nayru's Silent Realm before a total of " + SecondsToFormat(nayruWiltlessTimeLimit())
    + " passes from your Spirit Vessel.", points = 25,
    trigger = NayrusSilentRealmCheckpointReached() && trigger_when(SilentRealmCompleted())
)

function clawshots() => bit5(0x00955e48)
achievement(title = "Skulltula-Man", description = "Obtain the Clawshots.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(clawshots())
)

function scervoVictory() => bit1(0x00956fef)
achievement(title = "Three Strikes, And...", description = "Defeat LD-002G Scervo without getting hit more than twice (no revives).", type = "missable", points = 10,
    trigger = BattleCheckpointStarted(prior(animationId()) == 0x10c && animationId() == 0x26 && scervoVictory() == 0,
            neverWhen = !IsInAreaByInternalName("SMain"))
        && trigger_when(scervoVictory() == 1)
        && never(repeated(3, Delta(hp()) > hp()))
)

function bow() => bit4(0x00955e48)
achievement(title = "Piercer", description = "Obtain the Bow.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(bow())
)

function ironBow() => bit0(0x00955e51)
achievement(title = "Perforator", description = "Upgrade the Bow into the Iron Bow.", points = 3,
    trigger = WasBitflagJustSetInGame(ironBow())
)

function sacredBow() => bit1(0x00955e51)
achievement(title = "Smiter", description = "Upgrade the Iron Bow into the Sacred Bow.", points = 3,
    trigger = WasBitflagJustSetInGame(sacredBow())
)

function arrowsInQuiver() => byte(0x00955ec7) & 0x7f
function tentalusVictory() => bit2(0x00956ff3)
achievement(title = "Eyecupuncture", description = "Defeat Tentalus using ten arrows or fewer (no revives).", type = "missable", points = 10,
    trigger = BattleCheckpointStarted(Delta(animationId()) != 0xe && animationId() == 0xe && tentalusVictory() == 0,
            neverWhen = !IsInAreaByInternalName("SBossRoom"))
        && trigger_when(tentalusVictory() == 1)
        && never(repeated(11, Delta(arrowsInQuiver()) > arrowsInQuiver()))
)

function goddessWhiteSword() => bit4(0x00955e5f)
achievement(title = "Glistening Ivory", type = "progression", points = 3, description = "Forge the Goddess White Sword.",
    trigger = WasBitflagJustSetInGame(goddessWhiteSword())
)

function dinsPower() => bit0(0x00955e5e)
achievement(title = "The Melody of Might", description = "Learn Din's Power.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(dinsPower())
)

// My record: 1:42.26
function LeftDinsSilentRealm() => !IsInAreaByInternalName("DinSilentRealm")
function dinWiltlessTimeLimit() => 125
function DinsSilentRealmCheckpointReached() => once(Delta(tearsCollected()) == 0 && tearsCollected() == 1)
    && never(LeftDinsSilentRealm())
    && disable_when(repeated(SecondsToFrames(dinWiltlessTimeLimit()), SilentRealmFrameElapsed()), TearsWereReset())

leaderboard(title = "Wiltless Power", description = "Complete Din's Silent Realm while spending as little Spirit Vessel time as possible.",
    start = DinsSilentRealmCheckpointReached() && never(LeftDinsSilentRealm()),
    cancel = LeftDinsSilentRealm(),
    submit = SilentRealmCompleted(),
    value = SilentRealmFramesElapsed30FPS() && never(TearsWereReset()),
    format = "FRAMES",
    lower_is_better = true
)

achievement(title = "Wiltless Power", description = "Complete Din's Silent Realm before a total of " + SecondsToFormat(dinWiltlessTimeLimit())
    + " passes from your Spirit Vessel.", points = 25,
    trigger = DinsSilentRealmCheckpointReached() && trigger_when(SilentRealmCompleted())
)

function fireshieldEarrings() => bit5(0x00955e57)
achievement(title = "Fireproof", description = "Obtain the Fireshield Earrings.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(fireshieldEarrings())
)

function mogmaMitts() => bit1(0x00955e50)
achievement(title = "Tunnel Rat", description = "Obtain the Mogma Mitts.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(mogmaMitts())
)

function guardianPotionTimeLeft() => word_be(0x0095a760)
function guardianPotionPlusTimeLeft() => word_be(0x0095a762)
function AnyGuardianPotionEffectIsActive() => guardianPotionTimeLeft() > 0 || guardianPotionPlusTimeLeft() > 0
function ghirahimIIDefeated() => bit5(0x00956fc6)
function ghirahimIIHp() => word_be(0x00b6c10a)
function HeroModeActive() => bit3(0x00955d62) == 1
achievement(title = "Bee Stings", type = "missable", points = 5,
    description = "Defeat Ghirahim in the Fire Sanctuary without getting hit by his swords (no revives; no Guardian Potions).",
    trigger = BattleCheckpointStarted(once(DialogueIdChangedTo("BOSS_06_caption")),
            neverWhen = !IsInAreaByInternalName("FSBossRoom"))
        && trigger_when(ghirahimIIDefeated() == 1)
        && never(Delta(hp()) - hp() > 2 && !HeroModeActive())
        && never(Delta(hp()) - hp() > 4 && HeroModeActive())
        && never(Delta(ghirahimIIDefeated()) == 1)
        && never(AnyGuardianPotionEffectIsActive())
)

function masterSword() => bit2(0x00955e48)
achievement(title = "The Predecessor", type = "progression", points = 3,
    description = "Forge the Master Sword.",
    trigger = WasBitflagJustSetInGame(masterSword())
)

function imprisonedIIHp() => byte(0x00b18f35)
function groosenatorState() => byte(0x00b69db3)
function playerSealPromptII() => bit2(0x00956f6b)
function ImprisonedIICheckpointReached() => BattleCheckpointStarted(Delta(imprisonedIIntro()) == 0 && imprisonedIIntro() == 1 && imprisonedIDefeated() == 1 && imprisonedIIDefeated() == 0
    && IsInAreaByInternalName("SealedGroundsCutscene"), neverWhen = !IsInAreaByInternalName("SealedGroundsCutscene") || DialogueIdIs("CF_47")) // Nonstandard game over dialogue
achievement(title = "Nice Paperweight, Groose", description = "Defeat the Imprisoned II without firing more than two shots from the Groosenator (no revives).", points = 25, type = "missable",
    trigger = ImprisonedIICheckpointReached() && never(playerSealPromptII() == 1)
        && never(repeated(3, Delta(groosenatorState()) == 1 && groosenatorState() == 2))
        && trigger_when(imprisonedIIHp() == 0 && Delta(imprisonedIIHp()) == 1)
)

function trueMasterSword() => bit7(0x00955e57)
achievement(title = "Hylia's Chosen", type = "progression", points = 3,
    description = "Forge the True Master Sword.",
    trigger = WasBitflagJustSetInGame(trueMasterSword())
)

function timerPointer() => tbyte_be(0x005772b9)
function TimeElapsedInMinigame() => dword_be(timerPointer() + 0x7d8)
function SpiralChargeMinigameTimeLeft() => dword_be(timerPointer() + 0x7dc)
function targetsScore() => byte(timerPointer() - 0x3ad)
achievement(title = "Certified Pilot", type = "missable", description = "Complete Instructor Owlan's Spiral Charge test within 90 seconds.", points = 10,
    trigger = once(DialogueIdIs("SHINA_30"))
        && trigger_when(Delta(targetsScore()) == 9 && targetsScore() == 10) && SpiralChargeMinigameTimeLeft() >= 30
        && never(!IsInAreaByName("The Sky"))
)

function bilocyteHp() => word_be(0x00b66c6e)
usedAttackDuringPhase3Trigger = always_false()

for id in attackIds
{
    usedAttackDuringPhase3Trigger = usedAttackDuringPhase3Trigger || once(bilocyteHp() == 0x124) && JustUsedAttack(id)
}

for id in spinIds
{
    usedAttackDuringPhase3Trigger = usedAttackDuringPhase3Trigger || once(bilocyteHp() == 0x124) && JustUsedAttack(id)
}

achievement(title = "So Uncivilized", type = "missable", description = "Defeat Bilocyte without using your sword during its third phase (no revives).", points = 10,
    trigger = BattleCheckpointStarted(once(DialogueIdIs("BOSS_08_", false) && !DialogueIdIs("BOSS_08_", false, x => Delta(x))) && IsInAreaByName("Inside the Thunderhead"),
            neverWhen = !IsInAreaByName("Inside the Thunderhead"))
        && trigger_when(CreateChain([ bilocyteHp() == 0x124, bilocyteHp() == 0 ], x => once(x)))
        && never(usedAttackDuringPhase3Trigger)
)

function imprisonedIIIHp() => byte(0x00b16c3d)
function groosenatorState() => byte(0x00b69db3)
function playerSealPromptIII() => bit3(0x00956f6b)
function ImprisonedIIICheckpointReached() => BattleCheckpointStarted(Delta(imprisonedIIntro()) == 0 && imprisonedIIntro() == 1 && imprisonedIDefeated() == 1 && imprisonedIIDefeated() == 1
    && imprisonedIIIDefeated() == 0
    && IsInAreaByInternalName("SealedGroundsCutscene"), neverWhen = !IsInAreaByInternalName("SealedGroundsCutscene") || DialogueIdIs("CF_47")) // Nonstandard game over dialogue
achievement(title = "For Display Only", description = "Defeat the Imprisoned III without firing a single bomb from the Groosenator (no revives).",
    points = 10, type = "missable",
    trigger = ImprisonedIIICheckpointReached() && never(playerSealPromptIII() == 1)
        && never(Delta(groosenatorState()) == 1 && groosenatorState() == 2)
        && trigger_when(imprisonedIIIHp() == 0 && Delta(imprisonedIIIHp()) == 1)
)

function songOfTheHero() => bit4(0x00955e5e)
achievement(title = "The Melody of Legend", description = "Learn the Song of the Hero.", type = "progression", points = 3,
    trigger = WasBitflagJustSetInGame(songOfTheHero())
)

// My record: 0:53.06
function LeftHyliasSilentRealm() => !IsInAreaByInternalName("HyliaSilentRealm")
function hyliaWiltlessTimeLimit() => 63
function HyliasSilentRealmCheckpointReached() => once(Delta(tearsCollected()) == 0 && tearsCollected() == 1)
    && never(LeftHyliasSilentRealm())
    && disable_when(repeated(SecondsToFrames(hyliaWiltlessTimeLimit()), SilentRealmFrameElapsed()), TearsWereReset())

leaderboard(title = "Wiltless Light", description = "Complete the Goddess's Silent Realm while spending as little Spirit Vessel time as possible.",
    start = HyliasSilentRealmCheckpointReached() && never(LeftHyliasSilentRealm()),
    cancel = LeftHyliasSilentRealm(),
    submit = SilentRealmCompleted(),
    value = SilentRealmFramesElapsed30FPS() && never(TearsWereReset()),
    format = "FRAMES",
    lower_is_better = true
)

achievement(title = "Wiltless Light", description = "Complete the Goddess's Silent Realm before a total of " + SecondsToFormat(hyliaWiltlessTimeLimit())
    + " passes from your Spirit Vessel.", points = 25,
    trigger = HyliasSilentRealmCheckpointReached() && trigger_when(SilentRealmCompleted())
)

function stoneOfTrials() => bit4(0x00955e5a)
achievement(title = "The Key to Divinity", description = "Obtain the Stone of Trials.", points = 3, type = "progression",
    trigger = WasBitflagJustSetInGame(stoneOfTrials())
)

function triforceOfPower() => bit6(0x00955e51)
function triforceOfWisdom() => bit7(0x00955e51)
function triforceOfCourage() => bit5(0x00955e51)
function TriforcePiecesEarned(number) => tally(number, [once(triforceOfPower() == 1), once(triforceOfWisdom() == 1), once(triforceOfCourage() == 1)])
achievement(title = "The Old Gods' Favor", description = "Claim the Triforce.", points = 3, type = "progression",
    trigger = measured(TriforcePiecesEarned(3), IsInAreaByName("Sky Keep")) && never(FileIsLoading())
        && (WasBitflagJustSetInGame(triforceOfPower()) || WasBitflagJustSetInGame(triforceOfWisdom()) || WasBitflagJustSetInGame(triforceOfCourage()))
)

function timeIsFrozen() => bit4(0x00576a03)
function IsPaused() => timeIsFrozen() == 1
function kumiteTimeLimit() => 240
function TimeElapsedInFrames(frames, when = always_true()) => repeated(frames, when)
function kumiteStarted() => bit1(0x00955d71)
function kumiteVictory() => bit4(0x00955d54)
function FrameAdvancedDuringKumite() => kumiteStarted() == 1 && !IsPaused()
function KumiteCheckpointReached() => BattleCheckpointStarted(Delta(kumiteStarted()) == 0 && kumiteStarted() == 1)
function staminaPotionTimeRemaining() => word_be(0x0095a75c)
function staminaPotionPlusTimeRemaining() => word_be(0x0095a75e)
function KumiteIsInvalid() => !IsInAreaByInternalName("SealedGroundsPast") || staminaPotionTimeRemaining() > 0 || staminaPotionPlusTimeRemaining() > 0
achievement(title = "Cold Efficiency", description = "Interrupt Ghirahim's resurrection ritual within " + SecondsToFormat(kumiteTimeLimit()) + " (no Stamina Potions).",
    points = 5, type = "missable",
    trigger = KumiteCheckpointReached() && never(TimeElapsedInFrames(SecondsToFrames(kumiteTimeLimit() * 2), FrameAdvancedDuringKumite()))
        && trigger_when(kumiteVictory() == 1)
        && never(KumiteIsInvalid())
)

leaderboard(title = "Cold Efficiency", description = "Interrupt Ghirahim's resurrection ritual as quickly as you can (no Stamina Potions).",
    start = KumiteCheckpointReached() && never(!IsInAreaByInternalName("SealedGroundsPast")),
    cancel = KumiteIsInvalid(),
    submit = kumiteVictory() == 1,
    value = tally(0, FrameAdvancedDuringKumite()),
    format = "FRAMES",
    lower_is_better = true
)

function hitsOnGhirahimIIIPhase1() => byte(0x00b6b42d)
function cameraLeftRightYaw() => float_be(0x00590b38)
function cameraForwardBackwardYaw() => float_be(0x00590b40)
function FinishedGhirahimIIIPhase1() => hitsOnGhirahimIIIPhase1() == 3 && Delta(hitsOnGhirahimIIIPhase1()) == 2
achievement(title = "Impenetrable", type = "missable", description = "Finish Ghirahim III's first phase without a shield and without him slipping behind you (no revives).", points = 5,
    trigger = BattleCheckpointStarted(once(DialogueIdIs("BOSS_10_", false) && !DialogueIdIs("BOSS_10_", false, x => Delta(x))) && IsInAreaByName("Hylia's Realm"),
            neverWhen = !IsInAreaByName("Hylia's Realm"))
        && trigger_when(FinishedGhirahimIIIPhase1())
        && never(ShieldIsEquipped())
        && never(animationId() == 0x167)
)

function hylianShieldId() => 0x7d
function ShieldDamageWasJustTaken() => AllPouchItemsWhere(item => item.id() >= 0x74 && item.id() < hylianShieldId() && Delta(item.quantity()) > item.quantity())
function ghirahimIIIPhase2HP() => word_be(0x00b670fe)
function ghirahimIIIPhase3HP() => word_be(0x00b6578a)
function ghirahimIIIDefeated() => bit4(0x955d80)
achievement(title = "Skilled Sentinel", type = "missable", description = "Defeat Ghirahim III's post-first phases without taking shield damage (no revives; no Hylian Shield).", points = 5,
    trigger = BattleCheckpointStarted(FinishedGhirahimIIIPhase1() && IsInAreaByName("Hylia's Realm"),
            neverWhen = !IsInAreaByName("Hylia's Realm"))
        && never(ShieldDamageWasJustTaken())
        && never(PouchItemAtSlot(shieldSlotIndex()).id() == hylianShieldId())
        && trigger_when(ghirahimIIIPhase2HP() == 0 && ghirahimIIIPhase3HP() == 0 && Delta(ghirahimIIIPhase3HP()) > 0)
)

achievement(title = "The Agahnim Gambit", description = "Defeat Demise without preparing a Skyward Strike (no revives).", points = 5,
    trigger = BattleCheckpointStarted(once(DialogueIdIs("BOSS_11_", false) && !DialogueIdIs("BOSS_11_", false, x => Delta(x))) && IsInAreaByName("Demise's Battlefield"),
            neverWhen = !IsInAreaByName("Demise's Battlefield"))
        && never(animationId() == 0x195)
        && trigger_when(repeated(330, animationId() == 0x11f && never(animationId() == 0x120)))
)

achievement(title = "By Your Own Hand", type = "win_condition", description = "Defeat Demise and restore peace to the sky and the surface.", points = 25,
    trigger = repeated(270, once(WasJustInAreaByInternalName("SealedTemplePresent")) && IsInAreaByName("Credits"))
        && never(!IsInAreaByName("Credits"))
)

achievement(title = "Ward of the Sky", description = "Complete the game on Hero Mode.", points = 25, type = "missable",
    trigger = repeated(270, once(WasJustInAreaByInternalName("SealedTemplePresent")) && IsInAreaByName("Credits")) && HeroModeActive()
        && never(!IsInAreaByName("Credits"))
)

// BEGINNING OF BITFLAG AGGREGATION REGION

// Dictionary elements must have "addr" and "bit" fields.
// Returns a result like the following:
// {
//    <address>: [ <bit indices> ]
// }
function AggregateBitsFromAddressBits(dict)
{
    ret = {}
    for i in dict
    {
        element = dict[i]
        
        if (element["addr"] != -1)
        {
            if (dictionary_contains_key(ret, element["addr"]))
            {
                arr = ret[element["addr"]]
                array_push(arr, element["bit"])
                ret[element["addr"]] = arr
            }
            else
            {
                ret[element["addr"]] = [ element["bit"] ]
            }
        }
    }
    
    return ret
}

// Converts an aggregate dictionary to an array of objects like the following:
// {
//    "type": "bitX"/"byte"
//    "mem": <memory accessor>
//    "address": <memory address>
// }
function ConvertBitAggregatesToBitCountableMemoryAccessors(aggregates)
{
    accessors = []
    for address in aggregates
    {
        agg = aggregates[address]
        if (length(agg) == 8)
        {
            array_push(accessors, { "type": "byte", "mem": byte(address), "address": address })
        }
        else
        {
            // Simply return each bit instead, since we can't use bitcount() on anything but bytes.
            for bit in agg
            {
                if (bit != -1 && address != -1)
                {
                    array_push(accessors, { "type": "bit", "mem": bit(bit, address), "address": address })
                }
            }
        }
    }
    
    return accessors
}

function GetCountableAccessorArrayFromAddressBits(dict)
{
    return ConvertBitAggregatesToBitCountableMemoryAccessors(AggregateBitsFromAddressBits(dict))
}

function GenerateBitcountFromCountableObjects(addresses)
{
    finalBitcount = 0
    for address in addresses
    {
        if (address["type"] == "byte")
        {
            finalBitcount = finalBitcount + bitcount(address["address"])
        }
        else
        {
            finalBitcount = finalBitcount + address["mem"]
        }
    }
    return finalBitcount
}

function BitcountOfAddressBits(dict)
{
    return GenerateBitcountFromCountableObjects(GetCountableAccessorArrayFromAddressBits(dict))
}

// END OF BITFLAG AGGREGATION REGION

function ToKeyedDict(array)
{
    ret = {}
    for i in range(0, length(array) - 1)
    {
        ret[i] = array[i]
    }
    
    return ret
}

goddessCubes = ToKeyedDict([
    { "addr": 0x955D62, "bit": 5 }, // First Goddess Cube (Unlocks ability to skyward strike Goddess Cubes)
    { "addr": 0x955D62, "bit": 6 }, // Goddess Cube near Skyview Entrance
    { "addr": 0x955D62, "bit": 7 }, // Goddess Cube near Volcano Entry Statue
    { "addr": 0x955D64, "bit": 0 }, // Goddess Cube in Skipper's Retreat
    { "addr": 0x955D64, "bit": 1 }, // Goddess Cube near Life Tree in Lanayru Gorge
    { "addr": 0x955D64, "bit": 2 }, // Goddess Cube inside Volcano Summit
    { "addr": 0x955D64, "bit": 3 }, // Goddess Cube on Branch in Faron
    { "addr": 0x955D64, "bit": 4 }, // Goddess Cube on Sand Slide
    { "addr": 0x955D64, "bit": 5 }, // Goddess Cube in Pirate Stronghold
    { "addr": 0x955D64, "bit": 6 }, // Goddess Cube on top of Skyview Temple
    { "addr": 0x955D64, "bit": 7 }, // Goddess Cube behind boulder near Eldin Temple Entrance
    { "addr": 0x955D65, "bit": 0 }, // Goddess Cube in Sand Oasis in Lanayru
    { "addr": 0x955D65, "bit": 1 }, // Goddess Cube near clawshot target in Faron Woods
    { "addr": 0x955D65, "bit": 4 }, // Goddess Cube near Digging Mitts Cave entrance
    { "addr": 0x955D65, "bit": 5 }, // Goddess Cube in Lanayru Mines behind Tower
    { "addr": 0x955D65, "bit": 6 }, // Goddess Cube near Faron Trial
    { "addr": 0x955D65, "bit": 7 }, // Goddess Cube near Eldin Temple Entrance
    { "addr": 0x955D66, "bit": 0 }, // Goddess Cube in Lake Floria
    { "addr": 0x955D66, "bit": 1 }, // Goddess Cube inside Digging Mitts Cave
    { "addr": 0x955D66, "bit": 2 }, // Goddess Cube in Ancient Harbour
    { "addr": 0x955D67, "bit": 0 }, // Goddess Cube on clawshot target ledge in Lanayru Desert
    { "addr": 0x955D67, "bit": 1 }, // Goddess Cube near Hook Beetle cage
    { "addr": 0x955D67, "bit": 2 }, // Goddess Cube near Fire Sanctuary Entrance
    { "addr": 0x955D67, "bit": 3 }, // Goddess Cube outside Ancient Cistern
    { "addr": 0x955D67, "bit": 4 }, // Goddess Cube in Skyview Spring
    { "addr": 0x955D67, "bit": 5 }, // Goddess Cube in Waterfall Area in Volcano Summit
    { "addr": 0x955D67, "bit": 6 }, // Goddess Cube in ToT area Minekart Ride in Lanayru
])
goddessCubeAchievements = [
    { "title": "Rookie Cubist", "points": 3, "threshold": 3 },
    { "title": "Regular Cubist", "points": 5, "threshold": 7 },
    { "title": "Veteran Cubist", "points": 10, "threshold": 14 },
    { "title": "Legendary Cubist", "points": 25, "threshold": 27 },
]

for i in goddessCubeAchievements
{
    achievement(title = i["title"], points = i["points"], description = "Activate " + i["threshold"] + " Goddess Cubes.",
        trigger = measured(BitcountOfAddressBits(goddessCubes) >= i["threshold"]) && Delta(BitcountOfAddressBits(goddessCubes)) < i["threshold"]    
            && never(FileIsLoading()) && UnlessSavingAndQuitting()
    )
}

function goddessChestsOpened(modifier = x => x) => modifier(byte(0x0955DF0) & 0x7) * 4 + modifier(byte(0x0955DF1)) / 64

goddessChestAchievements = [
    { "title": "Rookie Rogue", "points": 3, "threshold": 3 },
    { "title": "Regular Rogue", "points": 5, "threshold": 7 },
    { "title": "Veteran Rogue", "points": 10, "threshold": 14 },
    { "title": "Legendary Rogue", "points": 25, "threshold": 27 },
]

for i in goddessChestAchievements
{
    achievement(title = i["title"], points = i["points"], description = "Open " + i["threshold"] + " Goddess Chests.",
        trigger = measured(goddessChestsOpened() >= i["threshold"]) && goddessChestsOpened(x => Delta(x)) < i["threshold"]
            && never(FileIsLoading()) && UnlessSavingAndQuitting()
    )
}

function gratitudeCrystals(modifier = x => x) => modifier(byte(0x00955eb4) & 0x3) * 32 + modifier(byte(0x00955eb5)) / 8

gratitudeCrystalAchievements = [
    { "title": "Rookie Altruist", "points": 3, "threshold": 10 },
    { "title": "Regular Altruist", "points": 5, "threshold": 25 },
    { "title": "Veteran Altruist", "points": 10, "threshold": 40 },
    { "title": "Legendary Altruist", "points": 25, "threshold": 80 },
]

for i in gratitudeCrystalAchievements
{
    achievement(title = i["title"], points = i["points"], description = "Collect " + i["threshold"] + " Gratitude Crystals.",
        trigger = measured(gratitudeCrystals() >= i["threshold"]) && gratitudeCrystals(x => Delta(x)) < i["threshold"]
            && never(FileIsLoading()) && UnlessSavingAndQuitting()
    )
}

function highDiverWinnings() => dword_be(0x00af64a0)
function highDiverRings() => byte(0x00afc8e1)
function highDiverMultiplier() => byte(0x00afc8e0)
function linkLaunchedInHighDive() => byte(0x00afc8dc)
function linkInFreefallInHighDive() => byte(0x00afc8dd)
achievement(title = "Let's Go Gambling!", description = "Land on the 50-Rupee space in Dodoh's High Dive without going through any rings.", points = 25,
    trigger = once(linkLaunchedInHighDive() == 1 && linkInFreefallInHighDive() == 1 && Delta(linkInFreefallInHighDive()) == 0)
        && trigger_when(highDiverWinnings() == 50 && linkInFreefallInHighDive() == 0 && Delta(linkInFreefallInHighDive()) == 1)
        && never(highDiverMultiplier() != 1)
        && never(highDiverRings() > 0)
        && never(highDiverWinnings() != 50 && highDiverWinnings() != 0)
)

function dialogueIndex() => byte(0x0097e69f)
function cameraLeftRightYawBinary() => dword_be(0x00590b38)
achievement(title = "Golden Thoughts", description = "Read Zelda's journal.", points = 1,
    trigger = once(DialogueIdIs("ZEL_14_0", false) && dialogueIndex() == 4 && Delta(cameraLeftRightYawBinary()) == 0xbf20f98c) && cameraLeftRightYawBinary() != 0xbf20f98c
        && never(!IsInAreaByName("Knight Academy"))
)

function letterGivenToKarane() => bit4(0x955D86)
function letterGivenToGhost() => bit1(0x955D86)
function cawlinRanAwayLikeALittleSissyBaby() => bit3(0x955D86) // Thank you, Gamechamp.
achievement(title = "Best Served Wet", description = "Give Cawlin's Letter to the ghost in the toilet and see his reaction.", points = 1, type = "missable",
    trigger = letterGivenToGhost() == 1 && WasBitflagJustSetInGame(cawlinRanAwayLikeALittleSissyBaby())
)

achievement(title = "I Object!", description = "Give Cawlin's Letter to Karane and see the outcome.", points = 1, type = "missable",
    trigger = letterGivenToKarane() == 1 && WasBitflagJustSetInGame(cawlinRanAwayLikeALittleSissyBaby())
)

function peatriceSidequestComplete() => bit5(0x00955d8a)
function acceptedPeatrice() => bit6(0x00955d8a)
function talkedToPeaterAfterPeatrice() => bit1(0x00955d8d)
achievement(title = "The Thousand-Year Itch", description = "Accept Peatrice's affections and see Fi's reaction.", points = 1, type = "missable",
    trigger = acceptedPeatrice() == 1 && !DialogueIdIs("KEN5_208_2", false) && DialogueIdIs("KEN5_208_2", false, x => Delta(x))
)

achievement(title = "The Virtue of Fidelity", description = "Reject Peatrice's affections and inform her father.", points = 1, type = "missable",
    trigger = talkedToPeaterAfterPeatrice() == 1 && WasBitflagJustSetInGame(talkedToPeaterAfterPeatrice()) && acceptedPeatrice() == 0
)

function batreauxIsHuman() => bit6(0x00955d70)
achievement(title = "I'm a Real Boy!", description = "Give 80 Gratitude Crystals to Batreaux.", points = 5,
    trigger = WasBitflagJustSetInGame(batreauxIsHuman())
)

function BugHeavenChoseBeginner() => once(Delta(rupees()) - rupees() == 20)
function BugHeavenChoseWrangler() => ThrillDiggerChoseIntermediate()
function BugHeavenStarted() => bugHeavenStartState() == 1 && never(!IsInAreaByName("Inside the Thunderhead"))
function PumpkinShootingStarted() => bugHeavenStartState() == 1 && IsInAreaByName("Skyloft")
function bugHeavenStartState() => bit3(0x955D6C) // This value is used for both Bug Heaven and the pumpkin shooting minigame.
function bugHeavenFinishState() => bit4(0x955D6C)
function BugHeavenFinished() => Delta(bugHeavenFinishState()) == 0 && bugHeavenFinishState() == 1
function BugHeavenCanceled() => bit5(0x955D6C) == 1
function BugHeavenCleanedUp() => Delta(bugHeavenFinishState()) == 1 && bugHeavenFinishState() == 0
function BugHeavenTime() => dword_be(0x00af0240) / 10 - 7 // The timer is off by approximately 70ms
achievement(title = "Overachieving Bug Catcher", description = "Complete the Bug Beginner level in Bug Heaven within two minutes.", points = 5,
    trigger = BugHeavenStarted() && trigger_when(BugHeavenFinished()) && BugHeavenTime() <= 12000
        && BugHeavenChoseBeginner()
        && never(BugHeavenCanceled())
)

achievement(title = "Professional Bug Catcher", description = "Complete the Bug Beginner level in Bug Heaven within one minute.", points = 10,
    trigger = BugHeavenStarted() && trigger_when(BugHeavenFinished()) && BugHeavenTime() <= 6000
        && BugHeavenChoseBeginner()
        && never(BugHeavenCanceled())
)

achievement(title = "Overachieving Bug Wrangler", description = "Complete the Bug Wrangler level in Bug Heaven within two minutes.", points = 10,
    trigger = BugHeavenStarted() && trigger_when(BugHeavenFinished()) && BugHeavenTime() <= 12000
        && BugHeavenChoseWrangler()
        && never(BugHeavenCanceled())
)

function wranglerTimeLimit() => 105
achievement(title = "Professional Bug Wrangler", description = "Complete the Bug Wrangler level in Bug Heaven within " + SecondsToFormat(wranglerTimeLimit()) + ".", points = 25,
    trigger = BugHeavenStarted() && trigger_when(BugHeavenFinished()) && BugHeavenTime() <= wranglerTimeLimit() * 100
        && BugHeavenChoseWrangler()
        && never(BugHeavenCanceled())
)

leaderboard(title = "Bug Heaven - Beginner", description = "Complete the Bug Beginner course for Bug Heaven as quickly as you can.",
    start = BugHeavenStarted() && BugHeavenChoseBeginner() && never(BugHeavenCanceled()) && never(BugHeavenCleanedUp()),
    cancel = BugHeavenCanceled(),
    submit = BugHeavenFinished() && never(BugHeavenCleanedUp()),
    value = max_of(BugHeavenTime(), 0),
    lower_is_better = true,
    format = "MILLISECS"
)

leaderboard(title = "Bug Heaven - Wrangler", description = "Complete the Bug Wrangler course for Bug Heaven as quickly as you can.",
    start = BugHeavenStarted() && BugHeavenChoseWrangler() && never(BugHeavenCanceled()) && never(BugHeavenCleanedUp()),
    cancel = BugHeavenCanceled(),
    submit = BugHeavenFinished() && never(BugHeavenCleanedUp()),
    value = max_of(BugHeavenTime(), 0),
    lower_is_better = true,
    format = "MILLISECS"
)

function cleanCutScore() => dword_be(0x00972aac)
function cleanCutState() => bit1(0x955D63)
function CleanCutStarted() => cleanCutState() == 1
function CleanCutFinished() => bit2(0x955D63) == 1
function FinishedCleanCutWithScoreOfAtLeast(threshold) =>
    once(CleanCutStarted()) && trigger_when(CleanCutFinished() && cleanCutScore() >= threshold)
        && never(!IsInAreaByName("Bamboo Island"))
        && never(Delta(cleanCutState()) == 0 && CleanCutStarted())
        && never(Delta(cleanCutState()) == 0 && CleanCutFinished())
achievement(title = "Overachieving Shizansha", description = "Get a score of 20 or higher in Clean Cut.", points = 3,
    trigger = FinishedCleanCutWithScoreOfAtLeast(20)
)

achievement(title = "Professional Shizansha", description = "Get a score of 28 or higher in Clean Cut.", points = 5,
    trigger = FinishedCleanCutWithScoreOfAtLeast(28)
)

function rcScaryTimeLimit() => 30
function rcHeartPoundingTimeLimit() => 65
function CoasterStarted() => once(ricketyCoasterStartState() == 1 && Delta(ricketyCoasterStartState()) == 0)
function ricketyCoasterStartState() => bit3(0x955D82)
function ricketyCoasterFinishState() => bit4(0x955D82)
function ricketyCoasterDifficulty() => bit6(0x955D84)
function RicketyCoasterChoseScary() => ricketyCoasterDifficulty() == 0
function RicketyCoasterChoseHeartStopping() => ricketyCoasterDifficulty() == 1
function RicketyCoasterFinished() => Delta(ricketyCoasterFinishState()) == 0 && ricketyCoasterFinishState() == 1
function RicketyCoasterCanceled() => bit4(0x00955d8c) == 1
function RicketyCoasterCleanedUp() => Delta(ricketyCoasterFinishState()) == 1 && ricketyCoasterFinishState() == 0

// My record: 0:29.53
achievement(title = "Overachieving Karter", description = "Complete the Scary track in Rickety Coaster within " + SecondsToFormat(rcScaryTimeLimit()) + ".", points = 5,
    trigger = CoasterStarted() && trigger_when(RicketyCoasterFinished()) && TimeElapsedInMinigame() <= rcScaryTimeLimit() * 1000
        && RicketyCoasterChoseScary()
        && never(RicketyCoasterCanceled())
        && never(RicketyCoasterCleanedUp())
        && never(!IsInAreaByName("Lanayru Sand Sea"))
)

leaderboard(title = "Overachieving Karter", description = "Complete the Scary track for Rickety Coaster as quickly as you can.",
    start = CoasterStarted() && RicketyCoasterChoseScary() && never(RicketyCoasterCanceled()) && never(RicketyCoasterCleanedUp()) && never(!IsInAreaByName("Lanayru Sand Sea")),
    cancel = RicketyCoasterCanceled(),
    submit = RicketyCoasterFinished() && never(RicketyCoasterCleanedUp()),
    value = TimeElapsedInMinigame() / 10,
    lower_is_better = true,
    format = "MILLISECS"
)

achievement(title = "Professional Karter", description = "Complete the Heart-stopping track in Rickety Coaster within " + SecondsToFormat(rcHeartPoundingTimeLimit()) + ".", points = 10,
    trigger = CoasterStarted() && trigger_when(RicketyCoasterFinished()) && TimeElapsedInMinigame() <= rcHeartPoundingTimeLimit() * 1000
        && RicketyCoasterChoseHeartStopping()
        && never(RicketyCoasterCanceled())
        && never(RicketyCoasterCleanedUp())
        && never(!IsInAreaByName("Lanayru Sand Sea"))
)

leaderboard(title = "Professional Karter", description = "Complete the Heart-pounding track for Rickety Coaster as quickly as you can.",
    start = CoasterStarted() && RicketyCoasterChoseHeartStopping() && never(RicketyCoasterCanceled()) && never(RicketyCoasterCleanedUp()) && never(!IsInAreaByName("Lanayru Sand Sea")),
    cancel = RicketyCoasterCanceled(),
    submit = RicketyCoasterFinished() && never(RicketyCoasterCleanedUp()),
    value = TimeElapsedInMinigame() / 10,
    lower_is_better = true,
    format = "MILLISECS"
)

achievement(title = "Orphean Charm", description = "Earn 50 Rupees from a duet with Kina.", points = 5,
    trigger = IsInAreaByName("The Lumpy Pumpkin") && Delta(rupees()) + 50 == rupees()
)

achievement(title = "The Great Pumpkin Shooter", description = "Earn 750 points or more in Pumpkin Pull.", points = 25,
    trigger = PumpkinShootingStarted() && trigger_when(BugHeavenFinished() && cleanCutScore() >= 750)
        && never(BugHeavenCanceled())
)

function silentRealmTimeTrialState() => bit0(0x955D87)
function SilentRealmTimeTrialStarted() => once(Delta(silentRealmTimeTrialState()) == 0 && silentRealmTimeTrialState() == 1 && IsInAreaByName("Lanayru Gorge"))
function SilentRealmTimeTrialJustEnded() => Delta(silentRealmTimeTrialState()) == 1 && silentRealmTimeTrialState() == 0
function WonSilentRealmWithinTimeInSeconds(silentRealmInternalName, timeLimit) => SilentRealmTimeTrialStarted()
        && trigger_when(SilentRealmCompleted() && TimeElapsedInMinigame() <= timeLimit * 1000)
        && IsInAreaByInternalName(silentRealmInternalName)
        && never(SilentRealmTimeTrialJustEnded())

function CreateSilentRealmTimeTrialAchievement(title, points, areaInternalName, timeLimit, areaDisplayName)
{
    achievement(title = title, description = format("Get a time of {0} or lower in {1} for the Thunder Dragon's Lightning Round.", SecondsToFormat(timeLimit), areaDisplayName), points = points,
        trigger = WonSilentRealmWithinTimeInSeconds(areaInternalName, timeLimit)
    )
}

CreateSilentRealmTimeTrialAchievement(title = "Silver Runner - Farore", points = 5, timeLimit = 180, areaInternalName = "FaroreSilentRealm", areaDisplayName = "Farore's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Gold Runner - Farore", points = 10, timeLimit = 165, areaInternalName = "FaroreSilentRealm", areaDisplayName = "Farore's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Silver Runner - Nayru", points = 5, timeLimit = 255, areaInternalName = "NayruSilentRealm", areaDisplayName = "Nayru's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Gold Runner - Nayru", points = 10, timeLimit = 225, areaInternalName = "NayruSilentRealm", areaDisplayName = "Nayru's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Silver Runner - Din", points = 5, timeLimit = 360, areaInternalName = "DinSilentRealm", areaDisplayName = "Din's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Gold Runner - Din", points = 10, timeLimit = 290, areaInternalName = "DinSilentRealm", areaDisplayName = "Din's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Silver Runner - Hylia", points = 5, timeLimit = 240, areaInternalName = "HyliaSilentRealm", areaDisplayName = "the Goddess's Silent Realm")

CreateSilentRealmTimeTrialAchievement(title = "Gold Runner - Hylia", points = 10, timeLimit = 205, areaInternalName = "HyliaSilentRealm", areaDisplayName = "the Goddess's Silent Realm")

// My record: 2:39.43
leaderboard(title = "Farore's Silent Realm Time Trial", description = "Complete Farore's Silent Realm in the Thunder Dragon's Lightning Round as quickly as you can.",
    start = SilentRealmTimeTrialStarted() && never(SilentRealmTimeTrialJustEnded()) && IsInAreaByInternalName("FaroreSilentRealm"),
    cancel = SilentRealmTimeTrialJustEnded(),
    submit = SilentRealmCompleted(),
    value = TimeElapsedInMinigame() / 10,
    format = "MILLISECS",
    lower_is_better = true
)

// My record: 3:25.46
leaderboard(title = "Nayru's Silent Realm Time Trial", description = "Complete Nayru's Silent Realm in the Thunder Dragon's Lightning Round as quickly as you can.",
    start = SilentRealmTimeTrialStarted() && never(SilentRealmTimeTrialJustEnded()) && IsInAreaByInternalName("NayruSilentRealm"),
    cancel = SilentRealmTimeTrialJustEnded(),
    submit = SilentRealmCompleted(),
    value = TimeElapsedInMinigame() / 10,
    format = "MILLISECS",
    lower_is_better = true
)

// My record: 4:29.79
leaderboard(title = "Din's Silent Realm Time Trial", description = "Complete Din's Silent Realm in the Thunder Dragon's Lightning Round as quickly as you can.",
    start = SilentRealmTimeTrialStarted() && never(SilentRealmTimeTrialJustEnded()) && IsInAreaByInternalName("DinSilentRealm"),
    cancel = SilentRealmTimeTrialJustEnded(),
    submit = SilentRealmCompleted(),
    value = TimeElapsedInMinigame() / 10,
    format = "MILLISECS",
    lower_is_better = true
)

// My record: 3:09.13
leaderboard(title = "The Goddess's Silent Realm Time Trial", description = "Complete the Goddess's Silent Realm in the Thunder Dragon's Lightning Round as quickly as you can.",
    start = SilentRealmTimeTrialStarted() && never(SilentRealmTimeTrialJustEnded()) && IsInAreaByInternalName("HyliaSilentRealm"),
    cancel = SilentRealmTimeTrialJustEnded(),
    submit = SilentRealmCompleted(),
    value = TimeElapsedInMinigame() / 10,
    format = "MILLISECS",
    lower_is_better = true
)

function obtainedHylianShield() => bit6(0x955D85)
achievement(title = "The Dragons' Aegis", description = "Obtain the Hylian Shield.", points = 10,
    trigger = WasBitflagJustSetInGame(obtainedHylianShield())
)

function currentRoundInBossRush() => byte(0x0097ce4b)
function numberOfBossRushBattlesRemaining() => byte(0x0097ce4f)
function BossRushStarted() => once(DialogueIdIs("BATTLE_08", false) && !DialogueIdIs("BATTLE_08", false, x => Delta(x)))
function BossRushCanceled() => DialogueIdIs("BATTLE_21", false)
function WonBossRush() => IsInAreaByName("Lanayru Gorge") && currentRoundInBossRush() == 13 && numberOfBossRushBattlesRemaining() == 0
achievement(title = "The One They Fear", description = "Complete all 12 battle events in the Thunder Dragon's Lightning Round.", points = 50, type = "missable",
    trigger = once(BossRushStarted()) && trigger_when(WonBossRush()) && never(hp() <= 0) && never(BossRushCanceled())
        && never(DialogueIdIs("CF_47")) // Cover the non-standard game over from letting the Imprisoned reach the temple
)

achievement(title = "Scars of War", description = "Complete all 12 battle events in the Thunder Dragon's Lightning Round without potion effects ever being active at any point.", points = 100, type = "missable",
    trigger = once(BossRushStarted()) && trigger_when(WonBossRush()) && never(hp() <= 0) && never(BossRushCanceled())
        && never(AnyGuardianPotionEffectIsActive())
        && never(word_be(0x0095a75c) > 0) && never(word_be(0x0095a75e) > 0) // Stamina Potion variants
        && never(word_be(0x0095a758) > 0) && never(word_be(0x0095a75a) > 0) // Air Potion variants
        && never(DialogueIdIs("CF_47")) // Cover the non-standard game over from letting the Imprisoned reach the temple
)

function isDoingBossTimeTrial() => bit7(0x955D84)
function defeatedBossInBossRush() => bit3(0x00955d88)
function BossTimeTrialStarted(prereq) => once(isDoingBossTimeTrial() == 1 && IsInAreaByName("Lanayru Gorge") && prereq)
function BossJustDefeatedInBossRush() => Delta(defeatedBossInBossRush()) == 0 && defeatedBossInBossRush() == 1
function BossTimeTrialCompleted(prereq) => BattleCheckpointStarted(BossTimeTrialStarted(prereq) && IsInAreaByName("Lanayru Gorge")) && BossJustDefeatedInBossRush()
function WonBossTimeTrialWithinTimeInSeconds(areaInternalName, timeLimit, prereq) => BossTimeTrialStarted(prereq)
        && trigger_when(BossTimeTrialCompleted(prereq)) && TimeElapsedInMinigame() <= timeLimit * 1000
        && IsInAreaByInternalName(areaInternalName) && never(hp() <= 0)
        && never(WasJustInAreaByInternalName(areaInternalName) && IsInAreaByName("Lanayru Gorge"))

function CreateBossRushTimeTrialAchievementAndLeaderboard(title, points, areaInternalName, timeLimit, bossDisplayName, prereq = always_true(), alsoOnce = always_true(), type = "", neverWhen = always_false())
{   
    achievement(title = title, description = format("Defeat {0} within {1} in the Thunder Dragon's Lightning Round.", bossDisplayName, SecondsToFormat(timeLimit)), points = points,
        type = type,
        trigger = WonBossTimeTrialWithinTimeInSeconds(areaInternalName, timeLimit, prereq) && once(alsoOnce) && never(isDoingBossTimeTrial() == 0) && never(hp() <= 0) && never(neverWhen)
    )
    
    leaderboard(title = title, description = format("Defeat {0} in the Thunder Dragon's Lightning Round as quickly as you can.", bossDisplayName),
        start = BossTimeTrialStarted(prereq) && never(BossJustDefeatedInBossRush()) && once(alsoOnce) && never(hp() <= 0) && IsInAreaByInternalName(areaInternalName) && never(neverWhen),
        cancel = hp() <= 0 || neverWhen,
        submit = BossTimeTrialCompleted(prereq),
        value = TimeElapsedInMinigame() / 10,
        format = "MILLISECS",
        lower_is_better = true
    )
}

// My record: 0:41.23
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Ghirahim I", points = 10, areaInternalName = "STBossRoom", timeLimit = 50, bossDisplayName = "Ghirahim I")

// My record: 0:51.53
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Scaldera", points = 10, areaInternalName = "ETBossRoom", timeLimit = 80, bossDisplayName = "Scaldera")

// My record: 1:06.93
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Moldarach", points = 10, areaInternalName = "LMFBossRoom", timeLimit = 90, bossDisplayName = "Moldarach")

// My record: 1:30.89
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Imprisoned I", points = 10, areaInternalName = "SealedGroundsCutscene", timeLimit = 120, bossDisplayName = "the Imprisoned I",
    prereq = imprisonedIDefeated() == 0 && Delta(imprisonedIDefeated()) == 1, neverWhen = DialogueIdIs("CF_47"))

// My record: 2:28.59
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Koloktos", points = 10, areaInternalName = "ACBossRoom", timeLimit = 165, bossDisplayName = "Koloktos")

// My record: 2:58.36
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Tentalus", points = 10, areaInternalName = "SBossRoom", timeLimit = 210, bossDisplayName = "Tentalus")

// My record: 2:02.06
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Imprisoned II", points = 25, areaInternalName = "SealedGroundsCutscene", timeLimit = 150,
    bossDisplayName = "the Imprisoned II", prereq = imprisonedIIDefeated() == 0 && Delta(imprisonedIIDefeated()) == 1, neverWhen = DialogueIdIs("CF_47"))
    
// My record: 0:33.49
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Ghirahim II", points = 10, areaInternalName = "FSBossRoom", timeLimit = 55, bossDisplayName = "Ghirahim II")

// My record: 1:26.43
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Imprisoned III", points = 25, areaInternalName = "SealedGroundsCutscene", timeLimit = 130,
    bossDisplayName = "the Imprisoned III", prereq = imprisonedIIIDefeated() == 0 && Delta(imprisonedIIIDefeated()) == 1, neverWhen = DialogueIdIs("CF_47"))

// My record: 2:41.09
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Horde", points = 10, areaInternalName = "SealedGroundsPast", timeLimit = 180, bossDisplayName = "the horde",
    alsoOnce = yCoordinate() >= 7750.375 && yCoordinate() <= 7750.4 && TimeElapsedInMinigame() == 0)

// My record: 2:05.99
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Ghirahim III", points = 10, areaInternalName = "SealedGroundsPast", timeLimit = 160, bossDisplayName = "Ghirahim III",
alsoOnce = yCoordinate() == 4650.0 && TimeElapsedInMinigame() == 0, type = "missable")

// My record: 1:17.83
CreateBossRushTimeTrialAchievementAndLeaderboard(title = "Evil's Bane - Demise", points = 25, areaInternalName = "DemiseBF", timeLimit = 90, bossDisplayName = "Demise", type = "missable")
