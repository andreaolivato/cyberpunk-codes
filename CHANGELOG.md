# Changelog

One section per gig, newest release first within each. The same entries are on
each mod's Nexus Changelog tab.

---

# Negative Balance and Dead Ringer - Cosmopolitan Night City Patch

## 1.0.0 (2026-11-13)

- **Added: with Cosmopolitan Night City, Wakako's eight cut lines in Dead Ringer speak Japanese and Mama Welles's cut line in Negative Balance speaks Spanish.**

---

# Medical Center

## 1.0.7 (2026-12-23)

- **Fixed: improved how we load NPCs to save crowd limits and allow more NPCs outside.** The medical center NPCs now load gradually as you approach instead of all together. 120 m away there's zero effect, then they load as you get nearer. The bulk of them only appear once you're inside the medical center, so the crowd and traffic outside should no longer decrease. They are also removed when you exit. Reported by Wilhelm999, KeeberWEEBER, and 213365.
- **Changed: the AVs and crews on the roof are only spawned during the elevator ride to the roof.**

## 1.0.6 (2026-12-21)

- **Fixed: NPCs were removed or disappeared across the whole city due to too many NPCs being spawned inside the hospital.** Fixed by restricting loading of our NPCs only when much more near the medical center. Reported by m1kem4re, WooopsyDaisy, Noxem117 and nuncaquiseirme.
- **Changed: the interiors keep the same brightness at every hour of the day, and the light no longer turns orange near the street doors.**
- **Changed: the toilet doors open with F, and the doors for ORs open only with Technical Ability 5.** Suggested by adarsops.
- **Added: a railing round the edge of the roof.** Suggested by adarsops.
- **Fixed: the office desks faced the wrong way.** Reported by LiquidBronze.
- **Added: monitor arms under every screen and computer.** Suggested by LiquidBronze.
- **Fixed: floating objects and sinking NPCs (wrong positions on world builder).** Reported by LiquidBronze.
- **Added: weapons cannot be used on the ground floor, except in the Trauma Team armory and at the elevator.** Suggested by LiquidBronze.

## 1.0.5 (2026-12-20)

- **Fixed: missing solid floor between the lobby and the wings.** Reported by Symbiian and Cheeggs.
- **Fixed: the far end of each corridor glowed white in daylight, and the roof looked washed out when the elevator opened.** Reported by rexxyboy67.
- **Fixed: the elevator buttons stood off the wall.**

## 1.0.4 (2026-12-19)

- **Changed: improved the lighting.** Reported by tall70 and rexxyboy67.

## 1.0.3 (2026-12-19)

- **Fixed: the rooms were too bright, washed out in HDR.** The inside is half as bright now. Reported by Punkonomics.

## 1.0.2 (2026-12-18)

- **Fixed: improved the toilets' appearance.** Reported by 3252352356464356.

## 1.0.1 (2026-12-18)

- **Fixed: the narrow windows beside the street doors showed a fake office.** They are clear glass now, onto the real entrance behind them. Reported by Chudron and KeeberWEEBER.
- **Fixed: a red light on the roof stood inside the elevator house.**

## 1.0.0 (2026-12-17)

- **Added: the Medical Center in Little China is open.** 21 rooms on the ground floor, 71 people, 139 things to loot and an elevator to the roof.
- **Added: an access point on top of the elevator on the roof.**
- **Added: the Trauma Team locker room and the elevator open with a crew card.** You get it in Join Trauma Team when you accept the job.

---

# Join Trauma Team

## 1.6.5 (2026-12-23)

- **Fixed: the AVs and crews on the roof only load during the elevator ride to the roof.** Needs Medical Center 1.0.7.

## 1.6.4 (2026-12-21)

- **Fixed: improved roof positioning of AVs and crews.** Needs Medical Center 1.0.6.

## 1.6.3 (2026-12-19)

- **Fixed: V cannot move after "Board the AV" on saves from before 1.5.0.** That old prompt no longer appears. Reported by supergavin12345.

## 1.6.2 (2026-12-19)

- **Fixed: no "Get changed" prompt at the armory lockers on some saves.** Reported by supergavin12345.

## 1.6.1 (2026-12-19)

- **Fixed: AV and crew missing on the roof on a repeated shift or on shift 2.** They are now put back on the pad on every shift. Reported by Xeon006.

## 1.6.0 (2026-12-17)

- **Added: the Medical Center mod is now required.** Without it no new shift starts. The new dedicated mod creates a more immersive and lore-accurate MedCenter with staff, rooms, and more.
- **Changed: the armory is now on the ground floor of the Medical Center.** It replaces the rooms on the roof.
- **Changed: the elevator is now inside the Medical Center.** It replaces the one in the back yard.
- **Added: an objective and a marker for the elevator after you get changed.**
- **Added: an access card for the Trauma Team armory and the elevator.** You get it after the interview, or when you load your save if you had already played the mod.
- **Added: a Trauma Team gun, crafting parts and ammo (some loot basically) in the armory.**
- **Fixed: the recruiter stood in front of the Career Opportunities drop box.** Moved 10 m away. Reported by FabledFire60.

## 1.5.2 (2026-12-07)

- **Added: ammo at the locker.** When you get changed before every shift (repeated ones too) you get 300 rounds of ammo for the SMG. Suggested by KingRooke.

## 1.5.1 (2026-12-07)

- **Fixed: AV and crew missing in the roof.** Increased the radius used by the script that checks and puts them back if missing. Reported by VyrByhere.

## 1.5.0 (2026-12-01)

- **Changed: a brand new AV flight experience.** In the AV, V is seated with the crew instead of standing at the door. The door closes during the flight and becomes a screen showing the outside, exactly like Hanako's AV.
- **Changed: a brand new landing animation.** The TT crew and V get up and jump out of the AV at every landing. No fade or black screen: a direct landing-to-fight experience.
- **Changed: Raman runs to the client as soon as the AV lands.**
- **Changed: immediate fighting on the first shift.** The first shift gets the same fighting experience as the second one, meaning that the enemies start shooting while the AV lands.
- **Added: a Mod Settings option to make Trauma Team neutral to V between shifts.** Needs Mod Settings. Suggested by Maxpower2277 for better compatibility with Trauma Team Elite and Trauma Team Corpo.

## 1.4.2 (2026-11-22)

- **Fixed: missing AV and crew on the roof.** Added a check that puts them back. Reported by AZZG2022.

## 1.4.1 (2026-11-20)

- **Fixed: V could die right after landing before even being able to return fire.** Added safeguard to make V take damage only after the animation has completed. Reported by HarryX10.
- **Fixed: with Equipment-EX, V remained without clothes after changing back from the uniform.** Added support for Equipment-EX. Reported by gidziigidzii.

## 1.4.0 (2026-11-18)

- **Added: a second shift with three new calls and new enemies.**
- **Added: Brekke's VO on the second shift, thanks again to CinematicTactics.**
- **Added: the recruiter now asks which shift V wants to replay, and the player can
  choose freely.**
- **Added: on the second shift the AV takes off without a mission, and Brekke gets
  the first call while on board.**
- **Added: on the second shift the enemies open fire while the AV approaches, making
  the whole scene more immersive.**
- **Added: a timer for the client's biomon.** The helmet HUD now shows the client's
  state, stability and the time left to kill every hostile before they flatline.
- **Added: a client dies if the timer runs out.** This has consequences for the
  payout and the outcome.
- **Changed: faster flights, and faster flight skips.**
- **Fixed: gang members could walk into the AV during the fight scene.**

## 1.3.1 (2026-11-15)

- **Fixed: it was possible for the recruiter to be killed and never spawned again.** If you still don't see her, walk away for about a block then come back and she'll be there. Reported by WongChonSilver.

## 1.3.0 (2026-11-12)

- **Fixed: walking away from the recruiter before the conversation ended didn't allow for the scene to move to the next objective.** Reported by michael280188 and yeetskeet1243234.
- **Added: red gloves on the Trauma Team uniform.** Suggested by RevampedRandom.
- **Added: Trauma Team squads around the city are friendly after V joins the quest.** Suggested by RevampedRandom.
- **Added: the Trauma Team landing red warning hologram.** Shows at every landing. Suggested by RevampedRandom.
- **Changed: Wrona fights.** Still covering the AV (no walking) but shoots. Suggested by RevampedRandom.

## 1.2.4 (2026-11-11)

- **Changed: minor improvements to speech lines.**

## 1.2.3 (2026-11-09)

- **Fixed: the office chairs faced away from their desks.** Reported by Shalopoot.
- **Fixed: you could walk through the bench in the armory, and could not walk between the
  office desks.** Reported by Shalopoot.
- **Fixed: you could walk through the chairs, the filing cabinets, the coffee table and
  one end of the sofa.**
- **Fixed: the office counter stood partly inside the wall, and the break room counters
  stood away from it.**
- **Fixed: the office filing cabinets had drawers but no cabinet.**
- **Fixed: the office monitors were empty frames with no screen.**
- **Fixed: sunlight came in along the walls of the rooms on the roof.**
- **Removed: the empty planters in the corners of the office and the break room.**

## 1.2.2 (2026-11-09)

- **Fixed: with They Will Remember installed, the crew could turn hostile and could not
  be killed, and the shift got stuck.** Reported by Reins00 and accher.

## 1.2.1 (2026-11-09)

- **Fixed: the vest was missing on saves that started before 1.1.1.** Get changed in
  the armory to receive the new uniform. Reported by EbonTusk: thanks for testing it
  again and again, and for the detailed reports.
- **Changed: the uniform is now named Trauma Team Crew Uniform, with its own picture
  showing the vest.** It can be told apart from the game's Trauma Team Outfit.

## 1.2.0 (2026-11-09)

- **Changed: Brekke is now recorded by a professional voice actor: CinematicTactics.**
- **Added: a helmet HUD display while you wear the uniform.** REC LIVE, the team feed,
  the clock and a heart trace, all done in Trauma Team's colours. Hold L to turn it off and on. 
  Suggested by 7DeadlyJinxs.
- **Added: an office and a break room on the roof.** Staff at work,
  Trauma Team logos on the walls, and various interior decor. 
  Suggested by sdn-v5p, dura0210, Kinertia, xxSlazy and Marchello2077.
- **Added: the Trauma Drama arcade cabinet in the break room.** You can play it.
  Suggested by sdn-v5p.
- **Added: two crewmen off duty in the armory.** Suggested by 7DeadlyJinxs.
- **Added: two more pads on the roof, each with an AV and crew.** While you are on the
  roof the AVs take off, fly a circuit and land again. Suggested by 7DeadlyJinxs.
- **Added: landing lights on every pad.** Suggested by 7DeadlyJinxs.
- **Added: windows along the walkway.** Suggested by Kinertia.
- **Fixed: the uniform's inventory picture was blank.** Reported by Kinertia.
- **Fixed: a parked car could block the elevator at street level.** Reported by Kinertia.

## 1.1.1 (2026-11-07)

- **Changed: Nisha Rao is recorded by a professional voice actor: Patti Knox.**
- **Changed: The uniform you receive now includes the armored vest.** It is a new item,
  given at the armory on your next shift. Suggested by EbonTusk.
- **Changed: Added body animations to Nisha and Brekke while they talk, to make it
  feel more natural.**
- **Changed: clients are no longer Platinum or Gold.** They'd require a much faster
  response time and wouldn't employ a rookie. Many people pointed out this lore error
  on my part on Reddit, Instagram, and TikTok. Clients are now indicated as Silver.
- **Added: the AV's engine sound during the flight, and its landing sounds.** From the
  Trauma Team landing in The Rescue.
  Suggested by Shibataa11 and Marchello2077.

## 1.1.0 (2026-11-06)

- **Added: repeat the shift.** 12 game hours after a shift, the recruiter is back
  outside the Medical Center and can put you on the same shift again. On a save
  that finished the shift on 1.0.0 she is back at once. Suggested by xxSlazy, and
  by Hykeus on Reddit.
- **Fixed: the hotel roof at the first call.** If Dino's last gig is unfinished, its
  guards no longer join the fight and its cameras no longer raise the alarm. Reported
  by KateShae.
- **Fixed: Scavs behind a wall at the third call.** Reported by Marchello2077.
- **Fixed: a gap under the walkway on the Medical Center roof.**
- **Changed: the staff elevator is faster.** The ride takes 32 seconds, down from 44.

## 1.0.0 (2026-11-05)

- **Added: the first shift.** Three calls across Night City, flown in the Trauma Team AV with your crew.

---

# Return Ticket

## 1.1.0 (2026-11-20)

- **Changed: Hodan's calls are rewritten and recorded again.**

## 1.0.2 (2026-11-11)

- **Changed: minor improvements to speech lines.**

## 1.0.1 (2026-11-02)

- **Added: game 2.31 support.** It needs the helper mods' last versions
  before game 2.5, listed on the mod page.
- **Changed: Phantom Liberty is no longer required.** Without it, corporate
  security comes for Reynaldo instead of Orbital Air's own guards.

Needs the Hodan Warsame mod. On game 2.5, ArchiveXL 1.28.2 or newer.

## 1.0.0 (2026-11-01)

- **Added: Return Ticket, a full side gig.** Hodan Warsame sends you to find
  Reynaldo Manalo, a runaway Orbital Air janitor the Tyger Claws have taken,
  and get him out of Night City.
- **Added: every line is spoken and subtitled.** Hodan, Maricel, Stamps and
  Reynaldo are recorded by voice actors. V and Johnny use the game's own
  voice lines.
- **Added: four ways to make Stamps talk.** Body, Intelligence, 1,000 eddies,
  or a fight.
- **Added: a clue hunt at the Claws' van and a new building to break into
  in Little China.**
- **Added: a waiting spot.** Lean on the railing to skip the wait for
  Hodan's last call.

Needs the Hodan Warsame mod, game 2.5 with Phantom Liberty, and ArchiveXL
1.28.2 or newer.

---

# Hodan Warsame

## 1.1.0 (2026-11-20)

- **Changed: Hodan's introduction call and the story she tells are rewritten and recorded again.**
- **Added: a new line in her introduction call.**

## 1.0.1 (2026-11-11)

- **Changed: minor improvements to speech lines.**

## 1.0.0 (2026-11-01)

- **Added: Hodan Warsame, a new fixer in Charter Hill.** She calls you the
  first time you're in Charter Hill after the prologue, and you can visit her
  couch or call her any time after.
- **Added: the fixer icon on the map with a gig counter.** Each gig mod of
  hers you install adds one to the total.
- **Added: her conversation, fully voiced.** Who she is, what's going on in
  the building, work and business, in person or on the phone.
- **Added: a way for other modders to write gigs for her.** The description
  explains how.

---

# Acceptable Loss

## 1.2.1 (2026-11-11)

- **Changed: minor improvements to speech lines.**

## 1.2.0 (2026-10-27)

- **Changed: mouths now move with the words on every line.** The lines cut
  from Johnny's and Dino's recordings get lipsync made from their own audio
  with
  [cyberpunk2077-lipsync-animator](https://github.com/andreaolivato/cyberpunk2077-lipsync-animator).
- **Fixed: the security-room door could only be opened with enough Technical
  Ability.** The keycard on the desk beside it now opens it too. Reported by
  Sergentegatto.

## 1.1.2 (2026-09-25)

- **Fixed: with Codeware 1.17 (the last version for game 2.30), every script
  mod failed to load.** Reported by saturnfcb.

## 1.1.1 (2026-09-20)

- **Fixed: two Dinos at his bar.** The default Dino (with the default
  dialogue choices) appeared together with the one we spawn for this gig.
  Reported by AbsoluteDakka.

## 1.1.0 (2026-09-19)

- **Added: support for translations.** Dino, V and Johnny are now
  automatically translated in your language, both voice and subtitles,
  thanks to reusing vanilla lines that are already translated.
  Texts (journal, messages, shard, terminal) stay English until
  someone makes a translation mod. A new translation kit is available to
  help translators make their own translation mod with all the required
  files: `mods/gig-03-acceptable-loss/translation-kit/README.md`.

## 1.0.0 (2026-09-15)

- **Added: Acceptable Loss, a full side gig.** Dino Dinovic sends you to
  steal Militech's combat evaluation data from a training site in the
  Badlands. One compound, a chase, a choice by text, two endings.
- **Added: every line is spoken and subtitled.** Dino, V and Johnny use the
  game's own voice lines. No new characters.
- **Added: it cannot be done quietly.** Opening the security room gets you
  traced. The compound turns on you and a 3-star wanted level holds until you
  leave the Badlands.
- **Added: the bar you have to leave is drawn on the minimap**, the way the
  game draws its own.
- **Added: two payouts.** Bring the data for half the fee, or wipe it and pay
  the client's advance out of your own pocket.

---

# Dead Ringer

## 1.3.3 (2026-12-07)

- **Fixed: Toji and the Claws did not appear if you came over the roofs.** Reported by xxSlazy and laptop.
- **Fixed: killing the merc with a quickhack could leave the objective stuck.** Reported by kreatur00.
- **Fixed: the merc could die by himself right after you chose to kill him.**

## 1.3.2 (2026-11-13)

- **Fixed: Improved position for leaning near the rail while waiting for Char.** Reported by sattyre.
- **Fixed: the access point in Wakako's parlor now has its own glowing effect to stand out in the scanner.** Reported by sattyre.

## 1.3.1 (2026-11-11)

- **Changed: minor improvements to speech lines.**

## 1.3.0 (2026-10-27)

- **Changed: mouths now move with the words on every line.** The merc, Char
  and the lines cut from Wakako's recordings get lipsync made from their own
  audio with
  [cyberpunk2077-lipsync-animator](https://github.com/andreaolivato/cyberpunk2077-lipsync-animator).

## 1.2.3 (2026-10-24)

- **Fixed: Toji left on the ground by a lethal hit did not count as dead.**
  With some Reflexes perks the game keeps him alive for a finisher, and the
  objective stayed on "Kill Toji". Reported by Maraudine.

## 1.2.2 (2026-10-24)

- **Fixed: the merc outside Afterlife could not be attacked on some characters.**
  It depended on your level. Reported by J4dziaDax and Cleyghaan.
- **Changed: the merc shoots back once you hit him.**
- **Fixed: knocking Toji out left the objective stuck on "Kill Toji".** It now
  changes to "Finish Toji off", and hiding him unconscious in a container
  counts as a kill. Reported by Maraudine.

## 1.2.1 (2026-09-25)

- **Fixed: with Codeware 1.17 (the last version for game 2.30), every script
  mod failed to load.**

## 1.2.0 (2026-09-19)

- **Added: support for translations.** Wakako, V, Johnny and Yoko are now
  automatically translated in your language, both voice and subtitles,
  thanks to reusing vanilla lines that are already translated.
  Char and the merc stay English. Texts (journal, messages, shard, camera log) stay English until
  someone makes a translation mod. A new translation kit is available to
  help translators make their own translation mod with all the required
  files: `mods/gig-02-dead-ringer/translation-kit/README.md`.

## 1.1.0 (2026-09-17)

- **Changed: Char and the merc are recorded by professional voice actors.**
  Char is played by Sarah Fish, the merc by fronterawave.
- **Added: the merc says more.** A "Pow!" in his brag outside Afterlife, a
  grunt as he goes down, and "Look for yourself" when he hands over the proof.
- **Changed: two of the merc's subtitles follow his new recording**, which
  rewords them.
- **Fixed: Yoko and Wakako look at your face while they speak**, not at the
  floor.

## 1.0.6 (2026-09-15)

- **Fixed: crash outside Afterlife when playing with companion mods.** A
  police car around the location could do the same. Reported by Renderman11.

## 1.0.5 (2026-09-12)

- **Fixed: killing Toji from a roof, from the street above him or with a
  quickhack from range could leave the objective on "Kill Toji" for good.**
  Reloading did not clear it. Reported by HardyPilgrim, LostAcc21 and 3DTrees.
- **Fixed: loading a save made after Toji's death left the gig unable to
  finish.** It sat on "Leave the area" however far you walked.

## 1.0.4 (2026-09-10)

- **Fixed: the access point on the pachinko parlor wall asked for Intelligence
  10.** It asks for 3 now, which every character has from the start. Reported
  by JRainor, lmprezzion and MercCommander1.

## 1.0.3 (2026-09-08)

- **Added: somewhere to wait out both of Char's waits.** A railing outside
  Yoko's stall and a chair outside the pachinko parlor, marked on your map as
  Waiting Spot. Lean or sit and the time passes. Suggested by 1RuggedGamer.
- **Changed: Wakako pays more.** 15,000 eddies at the top instead of 9,300,
  and the other three endings scale with it. Suggested by 1RuggedGamer.

## 1.0.2 (2026-09-08)

- **Fixed: the merc outside Afterlife could become impossible to attack.** He
  turned back into a bystander three minutes after the gig asked you to take
  him out, and loading a save was the only way back. Reported by brahmanax and
  saturnfcb.
- **Fixed: the merc could also drop to the ground, or stop being a target, the
  moment the order was given.** This one struck at random and a reload did not
  clear it.

## 1.0.1 (2026-09-07)

- **Fixed: video calls could connect to an empty frame, with nobody in it.**
  It happened whenever the holocall studio had not been used yet on that save,
  which is most of the time early in a playthrough.
- **Fixed: people on a video call now sit facing you and hold your eye.**
  Wakako and Char stood side-on to the camera, barely lit, looking past you.
  Reported by porkhammer.
- **Fixed: Wakako, Char and Yoko now look at you when they talk to you in
  person.**
- **Changed: Char's video call is framed differently from Wakako's**, instead
  of using the same chair and the same pose.
- **Fixed: the Tyger Claws and Toji no longer vanish in front of you when the
  gig ends.** They are removed once you are clear of the staircase. Reported
  by porkhammer.
- **Fixed: the crowd outside Afterlife no longer changes after talking with
  Johnny.** It reverts to the default one only after you leave the area for
  good.
- **Changed: the merc outside Afterlife has swapped places with the two people
  listening to him**, so you see his face as you walk up rather than his back.
- **Changed: the wait after you send Char the relay dump is 20 minutes instead
  of 30.** Reported by porkhammer.
- **Changed: the message shown when the gig is not ready yet now correctly
  mentions the quest *Playing for Time*.** It used to say "finish the
  prologue", which is way too early: the gig opens when the city's fixers are
  ready. Reported by Petzman.

## 1.0.0 (2026-09-06)

- **Added: Dead Ringer, a full side gig.** Somebody is issuing kill orders in
  Wakako Okada's name. Five places, sixteen conversations, two endings.
- **Added: every line is spoken and subtitled.** Wakako, V, Johnny and Yoko use
  the game's own voice lines. Char and the merc are new characters, so real
  people recorded them.
- **Added: a breach on the pachinko parlor's wall.** The game's own code grid,
  on an access point the mod ships.
- **Added: the area you have to leave is drawn on the minimap**, the way the
  game draws its own.
- **Added: four payouts**, by what the merc got and by whether you were seen.

---

# Negative Balance

Releases are on the [Nexus page](https://www.nexusmods.com/cyberpunk2077/mods/32694).

## 2.4.1 (2026-11-11)

- **Changed: minor improvements to speech lines.**

## 2.4.0 (2026-10-27)

- **Changed: mouths now move with the words on every line.** Hoshino's lines
  and the lines cut from Nix's and Mama Welles's recordings get lipsync made
  from their own audio with
  [cyberpunk2077-lipsync-animator](https://github.com/andreaolivato/cyberpunk2077-lipsync-animator).

## 2.3.0 (2026-09-20)

- **Added: fewer guards based on installed mods.** If Dark Future (or Dark
  Future Core) or Much Better AI is installed, the gig spawns fewer guards
  around the objectives at the industrial complex and the residence. Full
  stealth is achievable even with these mods. Reported by ErwintheGerman,
  EyeGodZA, Arixson and sadday.

## 2.2.0 (2026-09-19)

- **Added: support for translations.** V, Johnny, Mama Welles and Nix are now
  automatically translated in your language, both voice and subtitles,
  thanks to reusing vanilla lines that are already translated.
  Elena and Hoshino stay English. Texts (journal, messages, shard, terminal) stay English until
  someone makes a translation mod. A new translation kit is available to
  help translators make their own translation mod with all the required
  files: `mods/gig-01-negative-balance/translation-kit/README.md`.

## 2.1.0 (2026-09-07)

- **Changed: Elena and Hoshino are recorded by professional voice actors.**
  Elena Ortega is played by Patti Knox, Hoshino by Lykeness.
- **Changed: five of Elena's subtitles follow her new recording**, which
  rewords them.
- **Fixed: Hoshino looks at you while he speaks.**
- **Fixed: Nix looks into the camera on his video call.**

## 2.0.0 (2026-09-05)

- **Changed: V, Johnny, Mama Welles and Nix now use the game's own voice
  lines.** Whole lines, or lines cut short at a pause. Nothing new was made
  for them: no generation, no new recordings, just the game's own audio,
  repurposed.
- **Changed: Elena and Hoshino are recorded by real people**, with only the
  pitch and tone adjusted.
- **Changed: subtitles follow the new recordings**, which reword most lines.
- **Changed: the terminal, Nix's brief, the estate and the ending are
  rewritten.** The plot is now laid out on the terminal screen and in your
  journal instead of in dialogue. It has to be: V, Johnny and Nix can only
  say lines the game already recorded, and none of those explains a plot
  like this one.
- **Added: the gig has a briefing in your journal**, in the layout the game's
  own street stories use.
- **Changed: Nix's second call is now a text conversation.** You have to open
  and read it before the estate appears on your map.
- **Changed: Nix now takes four hours instead of two**, which is what he says
  on the call.
- **Changed: V pays Nix 15,000 when the location arrives.** The malware skims
  12,500 back off Hoshino's network at the estate, so the gig ends 2,500 down
  and pays 300 Street Cred.
- **Fixed: Hoshino ignored V after their conversation** instead of turning on
  him.
- **Removed: unused voice files.** The download is about a quarter of the size
  it was.

## 1.4.0 (2026-08-28)

- **Changed: every voice line is a new recording.**
- **Changed: subtitles follow the new recordings**, which reword many lines.
- **Added: Nix explains the malware he is sending** during his callback, before
  V asks where Hoshino is.
- **Fixed: the first line of a call could play as silence** when the call was
  answered before its screen had finished loading. Reported by fronterawave.

## 1.3.1 (2026-08-26)

- **Fixed: New Game Plus compatibility.** The gig can now be played in a
  playthrough started with New Game Plus - Native. Reported by ukg3no.

## 1.3.0 (2026-08-25)

Install before starting the gig. A save already inside either Arasaka location
may behave oddly; a save from before the gig is fine.

- **Fixed: Hoshino's mouth moves while he speaks**, and he waits sitting on the
  couch rather than standing at his terminal.
- **Changed: the guards at the Arasaka compound and the Arasaka estate in North
  Oak are spread across each site** instead of gathering in one corner, and they
  now hold the upper floors, the loading deck and the estate roof.
- **Changed: guards are placed by a "community"**, the game's own system for
  standing NPCs at authored posts. It is what makes the placement above
  possible, and it lets each site be switched on and off as one group.
- **Fixed: the gig could stall at the Arasaka estate with the objective still
  reading "Get to the Arasaka estate in North Oak".** Parts of the estate,
  including the upper terraces, fell outside the boundary the gig treated as
  the grounds, and arriving there advanced nothing: no security, no Hoshino and
  no objective. Reported by Chernogor7 and sadday.
- **Changed: reaching Hoshino completes the objectives that lead to him**, by
  whatever route V got in and even if the way-in marker was never touched.
- **Fixed: Hoshino's conversation started from the floor below him.** Standing
  underneath him counted as standing in front of him, so it played through the
  ceiling.
- **Changed: nothing in the gig is spawned by script any more.** Reloading a
  checkpoint after dying at the estate could crash the game to desktop, reported
  by Petrowsky88 on 1.2.6; the guard spawning that re-ran on every reload is
  what the community above replaces. Whether that removes the crash is not
  confirmed.

---

## 1.2.6 (2026-08-23)

Safe to install mid-save. Nothing to restart.

- **Changed: Nix appears on the phone as a live video image at both of his
  calls.** He was a static contact portrait; he is now rendered in real time in
  the game's own holocall studio, speaking, with his mouth moving.

---

## 1.2.5 (2026-08-22)

Safe to install mid-save. Nothing to restart.

- **Changed: the data shard on the Arasaka office desk is picked up and read
  like any other shard.** It carries a Take and Read prompt instead of opening
  its own reader when V walks within two metres of it.
- **Fixed: the office desk carried two shards.** The gig placed its own beside
  the one the base game puts there. The base game's is now removed from that
  desk, so there is one.
- **Changed: the shard reads "Internal Financial Note" in the loot list and on
  the scanner**, rather than the base game's "The Flowers of Silence".
- **Changed: "Search the office desk" is now "Search the desks".** The shard is
  on a different desk from the terminal, and the old wording pointed at the one
  V had just finished with.
- **Added: "Read the shard" is its own objective**, from the moment the shard is
  found until it has been read. Taking it with Take rather than reading it in
  place leaves the objective up until it is read from the inventory.

---

## 1.2.4 (2026-08-22)

Safe to install mid-save. Nothing to restart. A save in which Hoshino has
already been spoken to is handled.

- **Fixed: the Arasaka security at the North Oak estate did not fight.** None of
  them treated V as an enemy, so V could walk in among them and stand in front
  of a guard without being challenged. The office detail was unaffected.
- **Fixed: the estate security appeared while the player was watching.** They
  now start arriving 120 m from the gate rather than 45 m, which covers the
  North Oak fast travel point, so the grounds are held by the time anyone looks.
- **Fixed: Hoshino left his desk and crossed the estate to join a firefight.**
  He was being treated as a combatant at war with the estate's own security. He
  now waits where the marker says he is, and his marker stays right.
- **Added: Hoshino cannot be killed before he has been spoken to.** No lock-on
  and no damage until his conversation has finished, so a shot from the garden
  can no longer skip the meeting he exists for.
- **Changed: Hoshino turns on V when their conversation ends**, rather than
  standing there until shot.
- **Fixed: Hoshino's name read "Hoshino Soldier" on the scanner.**
- **Fixed: the Arasaka compound repopulated with security after a reload.**
  Returning to the industrial park later in the gig spawned the whole office
  detail again, on a leg the player had finished hours before.

---

## 1.2.3 (2026-08-21)

Safe to install mid-save. Nothing to restart.

- **Fixed: Johnny no longer talks to you from somewhere you have already
  driven past.** He is staged beside V at the moment his scene starts, so
  answering a call at speed left him behind within a second. Calls now wait
  until V is on foot, and V cannot get into a vehicle between a call starting
  and the beat after it finishing. Affects the three beats that can happen
  anywhere: after Elena's call, on the crosswalk, and after Nix gives up the
  address.
- **Added: the game says why a vehicle cannot be entered.** "ACTION BLOCKED"
  while one of those beats is pending, and a prompt to get off your vehicle
  when a call to Nix is waiting on it.

---

## 1.2.2 (2026-08-19)

Safe to install mid-save. Nothing to restart.

- **Changed: callers now sound like they are on the phone.** Elena's and Nix's
  holocall lines get the same treatment the base game gives its own calls,
  instead of playing as the flat studio take used for a line spoken in the room.
  17 lines.

---

## 1.2.1 (2026-08-18)

Safe to install mid-save. Nothing to restart.

- **Fixed: the gig could dead-end at El Coyote Cojo.** The base game keeps that
  bar locked until *Heroes* is finished. Elena's call now waits for it and says
  so once on screen, instead of starting a gig that cannot be completed.
- **Removed: dead code and data.** The stand-in Mama Welles, the spawner behind
  her, the second epilogue built around her, and three record properties the
  game had been discarding since they were written. One scene, six subtitles and
  four voiceover entries gone.
- **Changed: the mod's world sector no longer covers the map.** Its streaming
  box was 10,000 m a side and its grid cell was another mod's, so the sector
  stayed resident for the whole session. Both are now derived from the shard's
  position.

---

## 1.2.0 (2026-08-17)

Safe to install mid-save. Nothing to restart.

The headline is a new proven way to spawn Johnny directly on scene without doubles.
One complete change on how we spawn him and it fixes the T-pose, 
the mid-air arrival and a clash with other mods all at once.

- **Fixed: Johnny no longer T-poses or arrives in mid-air.** When we didn't
  have a fixed anchor (e.g. while V was walking), he used to be
  assembled in two halves, one of them buried under the floor, and moving him
  between them is what flashed the T pose and bad placements. 
  Each appearance is now staged entirely by its own scene, so he arrives already 
  standing, already facing you, on the ground. *(Reported by Petrowsky88).*
- **Fixed: Johnny could be the wrong Johnny.** The old approach searched a 40 m
  radius for a Silverhand and used whatever it found, which on a large load
  order can be another mod's copy. Nothing searches any more.
- **Added: Johnny glitches out when he leaves**, instead of blinking out of
  existence.
- **Fixed: the Arasaka office guards could be missing, then appear on top of
  you.** Two separate bugs. The trigger was a circle drawn around the gate
  that did not quite reach the office, so a route that avoided the gate found an
  empty building; and every guard was requested in a single instant at the
  moment you arrived, so they streamed in behind you. Guards are now triggered
  from the whole compound, by any route, and arrive over a few seconds while you
  walk in. *(Reported by Petrowsky88).*
- **Fixed: the North Oak estate guards, the same way.** Approach the estate from
  any direction, including over the wall, and the grounds are populated. Guards
  whose part of the estate has not loaded yet are placed as you get there,
  rather than being quietly dropped.  *(Reported by ProTacos and dubzilla).*
- **Fixed: a second Hoshino appearing indoors, then vanishing.** His voice came
  from a hidden stand-in body, tucked below the terrace where you meet him. On
  the villa that spot is not under the ground, it is the room downstairs, so the
  stand-in could be seen standing in it and then disappeared the moment the
  conversation ended. He no longer has a body anywhere near the estate: he
  sounds exactly the same, and the only Hoshino in the house is the one you came
  for. *(Reported by ProTacos).*
- **Fixed: guards could ignore you.** The gig gave up
  waiting for an enemy to finish loading before telling it you are a target. It
  now waits six times as long in case anything is slow for other mods or hw.
- **Fixed: fast travel could be blocked for minutes at a time.** Ignoring the
  phone a few times could leave every fast travel point unavailable, because the
  block meant to cover the eight seconds of ringing was covering the whole gap
  until the next call. It now covers the ringing and nothing else.
- **Fixed: declining a call with a long press.** The call was declined and then
  immediately answered anyway. Decline now hangs up at once, and the caller
  tries again later, as a missed call always has.
- **Changed: the gig switches itself off when it is over.** Once the eddies are
  in, nothing of the gig runs again on that save: no timers, no checks on doors, no
  checks on computers. This was investigated after a report of the game turning
  choppy. To be straight about it, the idle cost that was measured is too small to obviously explain that, so this is more good practice rather than a proven fix for it.   *(Reported by  florinabelmont).*

Still open, and not forgotten: a report of save reloads crashing on a 400+ mod
install. No cause has been found, and the mod contains no native code that could
fault directly. The spawning work above reduces the heaviest thing it does, so
it may help. *(Reported by Petrowsky88).*

## 1.1.3 (2026-08-16)

Safe to install mid-save. Nothing to restart.

- **Fixed: the Arasaka office could be impossible to enter.** Until you have
  played Gimme Danger, the main-story mission that goes into the Arasaka
  Industrial Park with Takemura, the base game keeps the office doors switched
  off, with no prompt at all, so the gig sent you to a building you could not
  get into. The gig now switches those doors on once it is under way, and
  leaves them on. Only the five doors of that one building are touched; the
  vehicle gates are not. *(Reported by pharazon001 and HardyPilgrim, who
  pinned it to that mission).*

## 1.1.2 (2026-08-15)

Safe to install mid-save.

- **Fixed: the call to Nix can be skipped**, like every other call in the gig.
- **Smaller download.** An early version delivered the opening as text messages
  before it became phone calls, and the unused message system was still
  shipping. It is gone; the mod's journal data is about a quarter smaller.

## 1.1.1 (2026-08-15)

- **Fast travel is blocked while the phone is ringing**, the way the base game
  does it. A call can no longer be cut short by a loading screen you started
  after it began. *(Suggested by anygoodname).*

## 1.1.0 (2026-08-15)

Fixes for everything reported after launch. Safe to install mid-save.

- **Fixed: the way into the North Oak estate.** The way in is a climb up the
  rocks below the gate, and the gig used to drop a single marker at the bottom
  and leave you to it. Six markers now lead you up, one at a time. However you
  get over the wall, being inside the grounds now counts. *(Reported by
  anygoodname and PanPacifico).*
- **Fixed: Hoshino no longer talks after you have killed him.** Take him out
  before he speaks, from anywhere you like, and the gig skips straight to the
  next objective.
- **Fixed: Mama Welles talks about the job on the first approach.** Her usual
  bar chat could get in first. *(Reported by PanPacifico).*
- **Fixed: "ghost" phone calls after loading a save.** Calls you had already
  taken could ring again and hang up before you could answer. *(Reported by
  anygoodname, who also pointed at the fix, and by PanPacifico and
  florinabelmont).*
- **Fixed: calls no longer ring over a fast-travel loading screen.** A call
  that was already ringing when you set off hangs up and tries again once you
  have landed. *(Reported by anygoodname).*
- **Changed: Nix takes about two in-game hours to dig through the ledger**
  before he calls back with a name. Go do something else, he will ring.
  *(Pacing noted by anygoodname).*

The North Oak markers draw no GPS route on purpose: there is no road to the way
in, so the game's navigation would route you around the wrong side of the hill.
Hoshino's marker is the same, for the same reason: he is indoors.

## 1.0.0 (2026-08-14)

First release: the full gig, adapted from the comic. Map pins, objectives and a
payout, fully voiced with lip sync, Johnny along for the ride and talking back.
Starts on its own once the prologue is behind you.
