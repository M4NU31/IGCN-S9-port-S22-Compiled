# Changelog

What changed in each release, newest first.

## 2026-12-22

### New

- Link your game account to Discord: use `/vincular` in the Discord server to get a code, then type `/discord <code>` in the game. Your Discord nickname is then set to your character, with its level and resets.
- Discord commands for linked players: `/micuenta`, `/personaje`, `/personaje-principal` and `/desvincular`.
- Elite monsters with their own drops in Ignis, Swamp of Destruction, Aquila's Temple and Kardamahal Underground Temple.
- Muun 380 (Gun Crusher) is available.
- `/reset` is enabled from level 400, for a fixed cost of 1,000,000 zen.

### Changed

- Trophies of Battle reward lists rebalanced.
- Moss Merchant rates rebalanced: the boxes give more mid-tier rewards.
- Monsters that were stuck inside walls were moved to the nearest open ground.
- MU Helper Plus hunt areas match the client: a duplicate area that was skipped now loads, and the zone names are fixed.
- Sword Blow requires Fire Blow, and the Slayer agility stat limits match the client.
- Atlans and Kanturu Ruins have no minimum level to enter.
- The level-based warp list adds Debenter, Urk Mountain and Nars. The Ice Wind Valley event is enabled.
- Moving between map servers takes about 1 second instead of 5.
- Shop prices shown now match what is charged.
- Arca Battle test: the war can start with 1 guild member (was 10).

### Fixed

- Dark Lord, Magic Gladiator, Rage Fighter and Grow Lancer keep their skill tree after changing map.
- Chaos Castle and Blood Castle countdown messages appear once, not twice.
- The server could freeze and logins time out when several game servers connected at the same time.
- Restore-item lists are saved for characters that did not have a saved row yet.
- New characters see their names until their options are saved.
- The Trophies of Battle combination no longer freezes the window.
- Mana on the bar is refilled correctly after a level-up during a skill.
- The Premium Pass status shows right away instead of at the next login.
- Trading with the AC_Trader bot no longer leaves the trade open.
- The Gens reward message only appears when you can claim a reward.
- Fixed rare crashes with empty chaos boxes and out-of-range settings.

## 2026-12-09

### Fixed

- Ruud skill beads, orbs and scrolls now work for every class, including the Elf's Dex Booster Bead.
- Contract Stones and Contracts now apply their buff when you right-click them, and the MU Helper can use them both online and offline.
- Only one Contract Stone buff can be active at a time, and a stone is only used up if its buff is applied.
- Dex Booster's movement speed bonus no longer applies in towns (Lorencia, Noria, Devias). Outside towns the bonus works as before.
- Each level-up gave the class HP and MP bonus twice. It is counted once now.
- Event notices (the countdown before an event starts) appeared every second. They are announced once when the notice period opens, then once per minute.

## 2026-12-08

### Fixed

- Class evolution happens right away: after an evolution quest the character gets the new class, model and animation without logging out.
- A new character no longer has the same skill in every slot of the skill bar.

### Changed

- Boss Battle Together can be entered 10 times a day (was once) and Imperial Fort 12 times.
- The news ticker has 6 messages.
- New season pass from December 1, 2026 to December 31, 2027.

## 2026-12-07: first release

### New

- Ready-to-play game client and the Sephirot Core Client Editor, a tool to set the server IP and other client options without editing files (both on Google Drive, see the README).
- Friend chat rooms: you can open a chat window with your friends from the friend list.
- Up to 4 inventory expansions (the default is 2).
- Discord status: your character, level, resets and map can show in Discord.
- New GM commands to set a character's zen, ruud, level, master level and stats.

### Events

- Blood Castle and Chaos Castle can be entered from the event window (Ctrl+T).
- Blood Castle has its monsters again.
- The Enter button of the event window no longer says the castle is full when it is empty.
- Crywolf is now fully elemental, as in Season 22: every attacker, not only Balgass, has the element of the week. The element changes every Thursday.
- Boss Battle Together: the bosses stay down after they are killed, so killing both ends the event with the result and the rewards instead of the failed notice.

### Fixed

- Moving to Siege, Market and the instanced maps (Labyrinth of Dimensions, quests) no longer sends you back.
- The warehouse shows your items, and it opens on Event Square and on the Market server.
- Normal chat is shown.
- Cash shop purchases work.
- Items from the newer seasons, such as Crusader cloaks, can be moved and equipped.
- Using one jewel from a stack uses only one, not the whole stack, and the stack no longer disappears from view.
- Quests are saved per character, not shared by every character of the account.
- Enhanced skills from the skill tree work.
- Errtels load and keep their options.
- The server list shows up right away.

### Known issues

- Arca and BattleCore servers are not set up.
- The chaos machine may show the wrong items.
