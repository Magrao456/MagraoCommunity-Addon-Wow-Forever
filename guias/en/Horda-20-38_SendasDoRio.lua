-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- ============================================================================
-- Rota Sendas do Rio (Horda 20-38). Autor: Magrão Community Tools.
if UnitFactionGroup("player") ~= "Horde" then return end
-- Sendas do Rio: parte 00
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 00 20–22 Ratchet & Windshear Crag
#version 12
<< Horde
#displayname |cff929aab00|r || |cMC_WARN_20–22|r || Ratchet & Windshear Crag
#groupdisplayname Riverglades · Horde
#next 01 22–24 Camp Taurajo

step
    .goto 1413,63.08,37.16
    >>|cMC_FRIENDLY_Bragok::16227|r
    .fp Ratchet >>Speak to the flight master to learn this flight path.
    .target Bragok::16227

step
    .goto 1413,62.37,37.62
    >>|cMC_PICK_Ratchet|r (62.4, 37.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mebok Mizzyrix::3446|r
    .accept 1069 >>Accept |cMC_WARN_Deepmoss Spider Eggs|r.
    .target Mebok Mizzyrix::3446

step
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Ratchet|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sputtervalve::3442|r
    .accept 1483 >>Accept |cMC_WARN_Ziz Fizziks|r.
    .target Sputtervalve::3442

step
    .goto 1413,51.50,30.34
    >>|cMC_FRIENDLY_Devrak::3615|r
    .fp Crossroads >>Speak to the flight master to learn this flight path.
    .target Devrak::3615

step
    .goto 1413,35.26,27.88
    >>|cMC_PICK_The Barrens|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Stonebreak::4049|r
    .accept 1062 >>Accept |cMC_WARN_Goblin Invaders|r.
    .target Seereth Stonebreak::4049

step
    .goto 1442,71.25,95.02
    >>|cMC_PICK_Stonetalon Mountains|r (71.2, 95.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xen'Zilla::12816|r
    .accept 6461 >>Accept |cMC_WARN_Blood Feeders|r.
    .target Xen'Zilla::12816

step
    .isOnQuest 1069,6461
    .goto 1442,54.73,72.79
    .mob Deepmoss Creeper::4005;Deepmoss Venomspitter::4007 >>Gather egg sacs as you clear the spiders along the ravine.
    .complete -1069,1
    .complete -6461,1
    .complete -6461,2

step
    .isOnQuest 1483
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1483 >>Turn in |cMC_WARN_Ziz Fizziks|r.
    .target Ziz Fizziks::4201

step
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .accept 1093 >>Accept |cMC_WARN_Super Reaper 6000|r.
    .target Ziz Fizziks::4201

step
    .isOnQuest 1093,1062
    .goto 1442,62.63,53.85
    .mob Venture Co. Operator::3988;Venture Co. Logger::3989 >>Targets in this area — |cMC_ENEMY_Venture Co. Operator|r, |cMC_ENEMY_Venture Co. Logger|r.
    .complete -1093,1
    .complete -1062,1

step
    .isOnQuest 1093
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1093 >>Turn in |cMC_WARN_Super Reaper 6000|r.
    .target Ziz Fizziks::4201

step
    .isQuestTurnedIn 1093
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .accept 1094 >>Accept |cMC_WARN_Further Instructions|r.
    .target Ziz Fizziks::4201

step
    .goto 1442,71.30,95.00,35 >>Leave the logging camp by the southern road and return to Malaka'jin.

step
    .isOnQuest 6461
    .goto 1442,71.25,95.02
    >>|cMC_PICK_Stonetalon Mountains|r (71.2, 95.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xen'Zilla::12816|r
    .turnin -6461 >>Turn in |cMC_WARN_Blood Feeders|r.
    .target Xen'Zilla::12816

step
    .isOnQuest 1062
    .goto 1413,35.26,27.88
    >>|cMC_PICK_The Barrens|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Stonebreak::4049|r
    .turnin -1062 >>Turn in |cMC_WARN_Goblin Invaders|r.
    .target Seereth Stonebreak::4049

step
    .isQuestTurnedIn 1062
    .goto 1413,35.26,27.88
    >>|cMC_PICK_The Barrens|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Stonebreak::4049|r
    .accept 1068 >>Accept |cMC_WARN_Shredding Machines|r.
    .target Seereth Stonebreak::4049

step
    .isOnQuest 1094
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Ratchet|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sputtervalve::3442|r
    .turnin -1094 >>Turn in |cMC_WARN_Further Instructions|r.
    .target Sputtervalve::3442

step
    .isOnQuest 1069
    .goto 1413,62.37,37.62
    >>|cMC_PICK_Ratchet|r (62.4, 37.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mebok Mizzyrix::3446|r
    .turnin -1069 >>Turn in |cMC_WARN_Deepmoss Spider Eggs|r.
    .target Mebok Mizzyrix::3446

step
    .isQuestTurnedIn 1094
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Ratchet|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sputtervalve::3442|r
    .accept 1095 >>Accept |cMC_WARN_Further Instructions|r.
    .target Sputtervalve::3442
]===])
-- Sendas do Rio: parte 01
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 01 22–24 Camp Taurajo
#version 12
<< Horde
#displayname |cff929aab01|r || |cMC_WARN_22–24|r || Camp Taurajo
#groupdisplayname Riverglades · Horde
#next 02 24–26 Sun Rock Retreat

step
    .goto 1413,51.95,31.58
    >>|cMC_PICK_The Crossroads|r (52.0, 31.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mankrik::3432|r
    .accept 899 >>Accept |cMC_WARN_Consumed by Hatred|r.
    .target Mankrik::3432

step
    .goto 1413,51.07,29.63
    >>|cMC_PICK_The Crossroads|r (51.1, 29.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Korran::3428|r
    .accept 868 >>Accept |cMC_WARN_Egg Hunt|r.
    .target Korran::3428

step
    .goto 1413,44.45,59.15
    >>|cMC_FRIENDLY_Omusa Thunderhorn::10378|r
    .fp Camp Taurajo >>Speak to the flight master to learn this flight path.
    .target Omusa Thunderhorn::10378

step
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .accept 878 >>Accept |cMC_WARN_Tribes at War|r.
    .target Mangletooth::3430

step
    .goto 1413,45.10,57.68
    >>|cMC_PICK_Camp Taurajo|r (45.1, 57.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tatternack Steelforge::3433|r
    .accept 893 >>Accept |cMC_WARN_Weapons of Choice|r.
    .target Tatternack Steelforge::3433

step
    .isOnQuest 878,899
    .goto 1413,46.42,53.27
    .mob Bristleback Water Seeker::3260;Bristleback Thornweaver::3261;Bristleback Geomancer::3263;Bristleback Hunter::3258 >>Targets in this area — |cMC_ENEMY_Bristleback Water Seeker::3260|r, |cMC_ENEMY_Bristleback Thornweaver::3261|r, |cMC_ENEMY_Bristleback Geomancer::3263|r, |cMC_ENEMY_Bristleback Hunter::3258|r.
    .complete -878,1
    .complete -878,2
    .complete -878,3
    .complete -899,1

step
    .isOnQuest 878
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .turnin -878 >>Turn in |cMC_WARN_Tribes at War|r.
    .target Mangletooth::3430

step
    .isQuestTurnedIn 878
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .accept 5052 >>Accept |cMC_WARN_Blood Shards of Agamaggan|r.
    .target Mangletooth::3430

step
    .isOnQuest 5052
    .goto 1413,46.42,53.27
    .mob Bristleback Water Seeker::3260;Bristleback Thornweaver::3261;Bristleback Geomancer::3263;Bristleback Hunter::3258 >>|cMC_ENEMY_Bristleback Water Seeker::3260|r, |cMC_ENEMY_Bristleback Thornweaver::3261|r, |cMC_ENEMY_Bristleback Geomancer::3263|r, |cMC_ENEMY_Bristleback Hunter::3258|r — loot |cMC_LOOT_Blood Shard|r.
    .complete -5052,1

step
    .isOnQuest 5052
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .turnin -5052 >>Turn in |cMC_WARN_Blood Shards of Agamaggan|r.
    .target Mangletooth::3430

step
    .isQuestTurnedIn 5052
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .accept 879 >>Accept |cMC_WARN_Betrayal from Within|r.
    .target Mangletooth::3430

step
    .isOnQuest 868
    .goto 1413,44.12,72.22
    >>Use the digging claw on the silithid mounds.
    .use 5059
    .complete -868,1

step
    .goto 1413,47.93,77.62
    >>|cMC_PICK_The Barrens|r (47.9, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sulhasa::14242|r
    .accept 98093 >>Accept |cMC_WARN_Field to Clear|r.
    .target Sulhasa::14242

step
    .goto 1413,45.89,77.00
    >>|cMC_PICK_The Barrens|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Stonespire::3341|r
    .accept 843 >>Accept |cMC_WARN_Gann's Reclamation|r.
    .target Gann Stonespire::3341

step
    .isOnQuest 98093
    .goto 1413,46.26,77.23
    .mob Hecklefang Stalker::4128;Stormhide::3238 >>Targets in this area — |cMC_ENEMY_Hecklefang Stalker::4128|r, |cMC_ENEMY_Stormhide::3238|r.
    .complete -98093,1
    .complete -98093,2

step
    .isOnQuest 98093
    .goto 1413,47.93,77.62
    >>|cMC_PICK_The Barrens|r (47.9, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sulhasa::14242|r
    .turnin -98093 >>Turn in |cMC_WARN_Field to Clear|r.
    .target Sulhasa::14242

step
    .isOnQuest 843
    .goto 1413,47.96,84.88
    .mob Bael'dun Excavator::3374;Bael'dun Foreman::3375;Prospector Khazgorm::3392 >>Targets in this area — |cMC_ENEMY_Bael'dun Excavator::3374|r, |cMC_ENEMY_Bael'dun Foreman::3375|r, |cMC_ENEMY_Prospector Khazgorm::3392|r.
    .complete -843,1
    .complete -843,2
    .complete -843,3

step
    .isOnQuest 843
    .goto 1413,45.89,77.00
    >>|cMC_PICK_The Barrens|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Stonespire::3341|r
    .turnin -843 >>Turn in |cMC_WARN_Gann's Reclamation|r.
    .target Gann Stonespire::3341

step
    .isQuestTurnedIn 843
    .goto 1413,45.89,77.00
    >>|cMC_PICK_The Barrens|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Stonespire::3341|r
    .accept 846 >>Accept |cMC_WARN_Revenge of Gann|r.
    .target Gann Stonespire::3341

step
    .isOnQuest 846
    .goto 1413,48.89,84.02
    .mob Bael'dun Soldier::3376;Bael'dun Rifleman::3377;Bael'dun Officer::3378 >>|cMC_ENEMY_Bael'dun Soldier::3376|r, |cMC_ENEMY_Bael'dun Rifleman::3377|r, |cMC_ENEMY_Bael'dun Officer::3378|r — loot |cMC_LOOT_Nitroglycerin|r, |cMC_LOOT_Wood Pulp|r, |cMC_LOOT_Sodium Nitrate|r.
    .complete -846,1
    .complete -846,2
    .complete -846,3

step
    .isOnQuest 846
    .goto 1413,45.89,77.00
    >>|cMC_PICK_The Barrens|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Stonespire::3341|r
    .turnin -846 >>Turn in |cMC_WARN_Revenge of Gann|r.
    .target Gann Stonespire::3341

step
    .isQuestTurnedIn 846
    .goto 1413,45.89,77.00
    >>|cMC_PICK_The Barrens|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Stonespire::3341|r
    .accept 849 >>Accept |cMC_WARN_Revenge of Gann|r.
    .target Gann Stonespire::3341

step
    .isOnQuest 849
    .goto 1413,46.97,85.63
    >>Use Gann's explosive beside the flying machine.
    .use 5021
    .complete -849,1

step
    .isOnQuest 849
    .goto 1413,45.89,77.00
    >>|cMC_PICK_The Barrens|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Stonespire::3341|r
    .turnin -849 >>Turn in |cMC_WARN_Revenge of Gann|r.
    .target Gann Stonespire::3341

step
    .isOnQuest 879
    .goto 1413,45.12,80.07
    .mob Kuz::3436 >>|cMC_ENEMY_Kuz::3436|r — loot |cMC_LOOT_Kuz's Skull|r.
    .complete -879,1

step
    .isOnQuest 879,893
    .goto 1413,43.75,83.26
    .mob Nak::3434;Razormane Pathfinder::3456;Razormane Stalker::3457;Razormane Seer::3458;Razormane Warfrenzy::3459 >>Take Nak’s skull. Collect the three weapons from the Razormane around him.
    .complete -879,2
    .complete -893,1
    .complete -893,2
    .complete -893,3

step
    .isOnQuest 879
    .goto 1413,40.15,80.54
    .mob Lok Orcbane::3435 >>|cMC_ENEMY_Lok Orcbane::3435|r — loot |cMC_LOOT_Lok's Skull|r.
    .complete -879,3

step
    .isOnQuest 879
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .turnin -879 >>Turn in |cMC_WARN_Betrayal from Within|r.
    .target Mangletooth::3430

step
    .isOnQuest 893
    .goto 1413,45.10,57.68
    >>|cMC_PICK_Camp Taurajo|r (45.1, 57.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tatternack Steelforge::3433|r
    .turnin -893 >>Turn in |cMC_WARN_Weapons of Choice|r.
    .target Tatternack Steelforge::3433

step
    .isQuestTurnedIn 879
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Camp Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mangletooth::3430|r
    .accept 906 >>Accept |cMC_WARN_Betrayal from Within|r.
    .target Mangletooth::3430

step
    .isOnQuest 899
    .goto 1413,51.95,31.58
    >>|cMC_PICK_The Crossroads|r (52.0, 31.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mankrik::3432|r
    .turnin -899 >>Turn in |cMC_WARN_Consumed by Hatred|r.
    .target Mankrik::3432

step
    .isOnQuest 868
    .goto 1413,51.07,29.63
    >>|cMC_PICK_The Crossroads|r (51.1, 29.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Korran::3428|r
    .turnin -868 >>Turn in |cMC_WARN_Egg Hunt|r.
    .target Korran::3428

step
    .isOnQuest 906
    .goto 1413,51.50,30.87
    >>|cMC_PICK_The Crossroads|r (51.5, 30.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Thork::3429|r
    .turnin -906 >>Turn in |cMC_WARN_Betrayal from Within|r.
    .target Thork::3429
]===])
-- Sendas do Rio: parte 02
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 02 24–26 Sun Rock Retreat
#version 12
<< Horde
#displayname |cff929aab02|r || |cMC_WARN_24–26|r || Sun Rock Retreat
#groupdisplayname Riverglades · Horde
#next 03 25–26 Splintertree Post

step
    .isOnQuest 1095
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1095 >>Turn in |cMC_WARN_Further Instructions|r.
    .target Ziz Fizziks::4201

step
    .isQuestTurnedIn 1095
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .accept 1096 >>Accept |cMC_WARN_Gerenzo Wrenchwhistle|r.
    .target Ziz Fizziks::4201

step
    .isOnQuest 1068
    .goto 1442,65.00,52.00
    .mob XT:4::4073;XT:9::4074 >>The two shredders patrol the logging camp. Check both sides of the road.
    .complete -1068,1
    .complete -1068,2

step
    .isOnQuest 1096
    .goto 1442,64.49,40.25
    .mob Gerenzo Wrenchwhistle::4202 >>Climb the ramps to the platform above the lake.
    .complete -1096,1

step
    .isOnQuest 1096
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Stonetalon Mountains|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1096 >>Turn in |cMC_WARN_Gerenzo Wrenchwhistle|r.
    .target Ziz Fizziks::4201

step
    .goto 1442,45.12,59.84
    >>|cMC_FRIENDLY_Tharm::4312|r
    .fp Sun Rock Retreat >>Speak to the flight master to learn this flight path.
    .target Tharm::4312

step
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Sun Rock Retreat|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Windfield::11864|r
    .accept 6301 >>Accept |cMC_WARN_Cycle of Rebirth|r.
    .target Tammra Windfield::11864

step
    .goto 1442,45.94,60.42
    >>|cMC_PICK_Sun Rock Retreat|r (45.9, 60.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Braelyn Firehand::4198|r
    .accept 1087 >>Accept |cMC_WARN_Cenarius' Legacy|r.
    .target Braelyn Firehand::4198

step
    .goto 1442,47.20,61.16
    >>|cMC_PICK_Sun Rock Retreat|r (47.2, 61.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Maggran Earthbinder::11860|r
    .accept 6282 >>Accept |cMC_WARN_Harpies Threaten|r.
    .accept 86576 >>Accept |cMC_WARN_Bloodfury Trinkets|r.
    .target Maggran Earthbinder::11860

step
    .goto 1442,47.36,64.25
    >>|cMC_PICK_Sun Rock Retreat|r (47.4, 64.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tsunaman::11862|r
    .accept 6393 >>Accept |cMC_WARN_Elemental War|r.
    .target Tsunaman::11862

step
    .goto 1442,47.47,62.13
    >>|cMC_FRIENDLY_Innkeeper Jayka::7731|r
    .home 460 >>Set your Hearthstone here.
    .target Innkeeper Jayka::7731

step
    .isOnQuest 6301
    .goto 1442,48.05,39.76
    >>Look here for |cMC_LOOT_Gaea Seed|r.
    .complete -6301,1

step
    .isOnQuest 1087
    .goto 1442,37.45,13.14
    .mob Son of Cenarius::4057;Daughter of Cenarius::4053;Cenarion Botanist::4051 >>Targets in this area — |cMC_ENEMY_Son of Cenarius::4057|r, |cMC_ENEMY_Daughter of Cenarius::4053|r, |cMC_ENEMY_Cenarion Botanist::4051|r.
    .complete -1087,1
    .complete -1087,2
    .complete -1087,3

step
    .bindlocation 460,1
    .subzoneskip 460
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use your Hearthstone to return to the inn.

step
    .isOnQuest 1087
    .goto 1442,45.94,60.42
    >>|cMC_PICK_Sun Rock Retreat|r (45.9, 60.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Braelyn Firehand::4198|r
    .turnin -1087 >>Turn in |cMC_WARN_Cenarius' Legacy|r.
    .target Braelyn Firehand::4198

step
    .isOnQuest 6301
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Sun Rock Retreat|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Windfield::11864|r
    .turnin -6301 >>Turn in |cMC_WARN_Cycle of Rebirth|r.
    .target Tammra Windfield::11864

step
    .isQuestTurnedIn 6301
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Sun Rock Retreat|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Windfield::11864|r
    .accept 6381 >>Accept |cMC_WARN_New Life|r.
    .target Tammra Windfield::11864

step
    .isOnQuest 6381,6282,86576,6393
    .goto 1442,33.36,64.99
    .mob Bloodfury Harpy::4022;Bloodfury Ambusher::4025;Bloodfury Slayer::4024;Bloodfury Roguefeather::4023;Rogue Flame Spirit::4036;Burning Ravager::4037;Bloodfury Windcaller::4026;Bloodfury Storm Witch::4027 >>Plant seeds in dirt mounds as you clear the harpies and fire elementals.
    .use 16208
    .complete -6381,1
    .complete -6282,1
    .complete -6282,2
    .complete -6282,3
    .complete -6282,4
    .complete -86576,1
    .complete -6393,1

step
    .isOnQuest 86576
    .goto 1442,47.22,64.04
    >>|cMC_PICK_Sun Rock Retreat|r (47.2, 64.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mor'rogal::11861|r
    .turnin -86576 >>Turn in |cMC_WARN_Bloodfury Trinkets|r.
    .target Mor'rogal::11861

step
    .isOnQuest 6393
    .goto 1442,47.36,64.25
    >>|cMC_PICK_Sun Rock Retreat|r (47.4, 64.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tsunaman::11862|r
    .turnin -6393 >>Turn in |cMC_WARN_Elemental War|r.
    .target Tsunaman::11862

step
    .isOnQuest 6381
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Sun Rock Retreat|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Windfield::11864|r
    .turnin -6381 >>Turn in |cMC_WARN_New Life|r.
    .target Tammra Windfield::11864

step
    .isOnQuest 6282
    .goto 1442,47.20,61.16
    >>|cMC_PICK_Sun Rock Retreat|r (47.2, 61.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Maggran Earthbinder::11860|r
    .turnin -6282 >>Turn in |cMC_WARN_Harpies Threaten|r.
    .target Maggran Earthbinder::11860

step
    .isOnQuest 1068
    .goto 1413,35.26,27.88
    >>|cMC_PICK_The Barrens|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Stonebreak::4049|r
    .turnin -1068 >>Turn in |cMC_WARN_Shredding Machines|r.
    .target Seereth Stonebreak::4049

-- Compatibility ...
]===])
-- Sendas do Rio: parte 03
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 03 25–26 Splintertree Post
#version 12
<< Horde
#displayname |cff929aab03|r || |cMC_WARN_25–26|r || Splintertree Post
#groupdisplayname Riverglades · Horde
#next 04 26–28 Freewind Post

step
    .goto 1413,51.50,30.87
    >>|cMC_PICK_The Crossroads|r (51.5, 30.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Thork::3429|r
    .accept 6541 >>Accept |cMC_WARN_Report to Kadrak|r.
    .target Thork::3429

step
    .isOnQuest 6541
    .goto 1413,48.12,5.42
    >>|cMC_PICK_The Barrens|r (48.1, 5.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kadrak::8582|r
    .turnin -6541 >>Turn in |cMC_WARN_Report to Kadrak|r.
    .target Kadrak::8582

step
    .goto 1440,71.11,68.12
    >>|cMC_PICK_Ashenvale|r (71.1, 68.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kuray'bin::12867|r
    .accept 6503 >>Accept |cMC_WARN_Ashenvale Outrunners|r.
    .target Kuray'bin::12867

step
    .isOnQuest 6503
    .goto 1440,71.80,74.63
    .mob Ashenvale Outrunner::12856 >>Look for stealthed outrunners among the trees south of the outpost.
    .complete -6503,1

step
    .isOnQuest 6503
    .goto 1440,71.11,68.12
    >>|cMC_PICK_Ashenvale|r (71.1, 68.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kuray'bin::12867|r
    .turnin -6503 >>Turn in |cMC_WARN_Ashenvale Outrunners|r.
    .target Kuray'bin::12867

step
    .goto 1440,73.18,61.59
    >>|cMC_FRIENDLY_Vhulgra::12616|r
    .fp Splintertree Post >>Speak to the flight master to learn this flight path.
    .target Vhulgra::12616

step
    .goto 1440,73.67,60.00
    >>|cMC_PICK_Splintertree Post|r (73.7, 60.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mastok Wrilehiss::12737|r
    .accept 25 >>Accept |cMC_WARN_Stonetalon Standstill|r.
    .target Mastok Wrilehiss::12737

step
    .goto 1440,73.06,61.48
    >>|cMC_PICK_Splintertree Post|r (73.1, 61.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pixel::12724|r
    .accept 6441 >>Accept |cMC_WARN_Satyr Horns|r.
    .target Pixel::12724

step
    .isOnQuest 6441
    .goto 1440,66.87,54.45
    .mob Felmusk Satyr::3758;Felmusk Rogue::3759;Felmusk Felsworn::3762;Felmusk Shadowstalker::3763 >>|cMC_ENEMY_Felmusk Satyr::3758|r, |cMC_ENEMY_Felmusk Rogue::3759|r, |cMC_ENEMY_Felmusk Felsworn::3762|r, |cMC_ENEMY_Felmusk Shadowstalker::3763|r — loot |cMC_LOOT_Satyr Horns|r.
    .complete -6441,1

step
    .isOnQuest 25
    .goto 1440,49.36,69.85
    .mob Befouled Water Elemental::3917 >>Clear the water elementals in the lake and step onto the island gazebo for scouting credit.
    .complete -25,1
    .complete -25,2

step
    .goto 1440,49.00,70.00
    .mob Befouled Water Elemental::3917 >>|cMC_ENEMY_Befouled Water Elemental::3917|r
    .xp 25 >>If you still need level 25, hunt here until you reach it.

step
    .isOnQuest 25
    .goto 1440,73.67,60.00
    >>|cMC_PICK_Splintertree Post|r (73.7, 60.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mastok Wrilehiss::12737|r
    .turnin -25 >>Turn in |cMC_WARN_Stonetalon Standstill|r.
    .target Mastok Wrilehiss::12737

step
    .isOnQuest 6441
    .goto 1440,73.06,61.48
    >>|cMC_PICK_Splintertree Post|r (73.1, 61.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pixel::12724|r
    .turnin -6441 >>Turn in |cMC_WARN_Satyr Horns|r.
    .target Pixel::12724

-- Compatibility .
]===])
-- Sendas do Rio: parte 04
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 04 26–28 Freewind Post
#version 12
<< Horde
#displayname |cff929aab04|r || |cMC_WARN_26–28|r || Freewind Post
#groupdisplayname Riverglades · Horde
#next 05 28–31 The Shimmering Flats

step
    .goto 1413,44.45,59.15,35 >>Fly from Splintertree Post to Camp Taurajo, changing at the Crossroads if needed. From camp, follow the Gold Road south to the lift operator.

step
    .goto 1441,32.24,22.17
    >>|cMC_PICK_Thousand Needles|r (32.2, 22.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Brave Moonhorn::10079|r
    .accept 4542 >>Accept |cMC_WARN_Message to Freewind Post|r.
    .target Brave Moonhorn::10079

step
    .goto 1441,45.70,50.70,35 >>Take the Great Lift down. Follow the canyon southeast, then ride the lift up to Freewind Post.

step
    .isOnQuest 4542
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Freewind Post|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cliffwatcher Longhorn::10537|r
    .turnin -4542 >>Turn in |cMC_WARN_Message to Freewind Post|r.
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,45.14,49.11
    >>|cMC_FRIENDLY_Nyse::4317|r
    .fp Freewind Post >>Speak to the flight master to learn this flight path.
    .target Nyse::4317

step
    .goto 1441,46.07,51.52
    >>|cMC_FRIENDLY_Innkeeper Abeqwa::11116|r
    .home 484 >>Set your Hearthstone here.
    .target Innkeeper Abeqwa::11116

step
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Freewind Post|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cliffwatcher Longhorn::10537|r
    .accept 4841 >>Accept |cMC_WARN_Pacify the Centaur|r.
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Freewind Post|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Lightninghoof::10539|r
    .accept 4821 >>Accept |cMC_WARN_Alien Egg|r.
    .target Hagar Lightninghoof::10539

step
    .goto 1441,44.93,48.92
    >>|cMC_PICK_Freewind Post|r (44.9, 48.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Elu::10377|r
    .accept 4767 >>Accept |cMC_WARN_Wind Rider|r.
    .target Elu::10377

step
    .goto 1441,46.00,50.86
    >>|cMC_PICK_Freewind Post|r (46.0, 50.9)
    >>|cMC_PICK_Wanted Poster - Arnak Grimtotem|r
    .accept 5147 >>Accept |cMC_WARN_WANTED: Arnak Grimtotem|r.

step
    .isOnQuest 4841
    .goto 1441,42.06,37.89
    .mob Galak Scout::4094;Galak Wrangler::4093;Galak Windchaser::4096 >>Targets in this area — |cMC_ENEMY_Galak Scout::4094|r, |cMC_ENEMY_Galak Wrangler::4093|r, |cMC_ENEMY_Galak Windchaser::4096|r.
    .complete -4841,1
    .complete -4841,2
    .complete -4841,3

step
    .isOnQuest 4821
    .goto 1441,52.34,55.25
    >>The egg can appear in several nests. Check the ground around the rock spires.
    .complete -4821,1

step
    .isOnQuest 4821
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Freewind Post|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Lightninghoof::10539|r
    .turnin -4821 >>Turn in |cMC_WARN_Alien Egg|r.
    .target Hagar Lightninghoof::10539

step
    .isOnQuest 4841
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Freewind Post|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cliffwatcher Longhorn::10537|r
    .turnin -4841 >>Turn in |cMC_WARN_Pacify the Centaur|r.
    .target Cliffwatcher Longhorn::10537

step
    .isQuestTurnedIn 4821
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Freewind Post|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Lightninghoof::10539|r
    .accept 4865 >>Accept |cMC_WARN_Serpent Wild|r.
    .target Hagar Lightninghoof::10539

step
    .isQuestTurnedIn 4841
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Freewind Post|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cliffwatcher Longhorn::10537|r
    .accept 5064 >>Accept |cMC_WARN_Grimtotem Spying|r.
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,31.50,36.60,35 >>Take the wooden ramps up. Stay on the bridges for all three document chests.

step
    .isOnQuest 5064
    .goto 1441,31.79,32.58
    >>Look here for |cMC_LOOT_Secret Note #1|r.
    .complete -5064,1

step
    .isOnQuest 5064
    .goto 1441,33.76,39.99
    >>Look here for |cMC_LOOT_Secret Note #2|r.
    .complete -5064,2

step
    .isOnQuest 5064
    .goto 1441,39.34,41.53
    >>Look here for |cMC_LOOT_Secret Note #3|r.
    .complete -5064,3

step
    .isOnQuest 5147
    .goto 1441,38.11,26.87
    .mob Arnak Grimtotem::10896 >>|cMC_ENEMY_Arnak Grimtotem::10896|r — loot |cMC_LOOT_Arnak's Hoof|r.
    .complete -5147,1

step
    .isOnQuest 4865
    .goto 1441,21.54,32.35
    >>|cMC_PICK_Thousand Needles|r (21.5, 32.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Motega Firemane::10428|r
    .turnin -4865 >>Turn in |cMC_WARN_Serpent Wild|r.
    .target Motega Firemane::10428

step
    .isOnQuest 4767
    .goto 1441,11.83,33.18
    >>Use the uphill trail into Highperch and look for eggs in the wyvern nests.
    .complete -4767,1

step
    .bindlocation 484,1
    .subzoneskip 484
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use your Hearthstone to return to the inn.

step
    .isOnQuest 5064,5147
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Freewind Post|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cliffwatcher Longhorn::10537|r
    .turnin -5064 >>Turn in |cMC_WARN_Grimtotem Spying|r.
    .turnin -5147 >>Turn in |cMC_WARN_WANTED: Arnak Grimtotem|r.
    .target Cliffwatcher Longhorn::10537

step
    .isOnQuest 4767
    .goto 1441,44.93,48.92
    >>|cMC_PICK_Freewind Post|r (44.9, 48.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Elu::10377|r
    .turnin -4767 >>Turn in |cMC_WARN_Wind Rider|r.
    .target Elu::10377

step
    .goto 1441,28.00,50.00
    .mob Screeching Harpy::4100;Screeching Roguefeather::4101 >>|cMC_ENEMY_Screeching Harpy::4100|r, |cMC_ENEMY_Screeching Roguefeather::4101|r
    .xp 27 >>If you still need level 27, hunt here until you reach it.

step
    .goto 1441,46.21,51.51
    >>|cMC_PICK_Freewind Post|r (46.2, 51.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jandia::4877|r
    .accept 98070 >>Accept |cMC_WARN_Stop the Screeching|r.
    .accept 98069 >>Accept |cMC_WARN_Stolen Freewind Supplies|r.
    .target Jandia::4877

step
    .isOnQuest 98070,98069
    .goto 1441,26.58,53.40
    .mob Screeching Harpy::4100;Screeching Roguefeather::4101;Screeching Windcaller::4104 >>Pick up the stolen supplies on the cave floor as you clear the harpies. Pull small groups at the entrance.
    .complete -98070,1
    .complete -98070,2
    .complete -98070,3
    .complete -98069,1

step
    .isOnQuest 98070,98069
    .goto 1441,46.21,51.51
    >>|cMC_PICK_Freewind Post|r (46.2, 51.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jandia::4877|r
    .turnin -98070 >>Turn in |cMC_WARN_Stop the Screeching|r.
    .turnin -98069 >>Turn in |cMC_WARN_Stolen Freewind Supplies|r.
    .target Jandia::4877

step
    .goto 1441,41.00,37.00
    .mob Galak Scout::4094;Galak Windchaser::4096 >>|cMC_ENEMY_Galak Scout::4094|r, |cMC_ENEMY_Galak Windchaser::4096|r
    .xp 28 >>If you still need level 28, hunt here until you reach it.
]===])
-- Sendas do Rio: parte 05
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 05 28–31 The Shimmering Flats
#version 12
<< Horde
#displayname |cff929aab05|r || |cMC_WARN_28–31|r || The Shimmering Flats
#groupdisplayname Riverglades · Horde
#next 06 29–33 Tarren Mill & the foothills

step
    .goto 1441,77.80,77.30,35 >>Follow the canyon east. Pick up the quests at the racetrack before making a loop around the flats.

step
    .goto 1441,77.79,77.27
    >>|cMC_PICK_The Shimmering Flats|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Koalbeard::4452|r
    .accept 1110 >>Accept |cMC_WARN_Rocket Car Parts|r.
    .target Kravel Koalbeard::4452

step
    .goto 1441,78.06,77.13
    >>|cMC_PICK_The Shimmering Flats|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fizzle Brassbolts::4454|r
    .accept 1104 >>Accept |cMC_WARN_Salt Flat Venom|r.
    .target Fizzle Brassbolts::4454

step
    .goto 1441,78.14,77.12
    >>|cMC_PICK_The Shimmering Flats|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Wizzle Brassbolts::4453|r
    .accept 1105 >>Accept |cMC_WARN_Hardened Shells|r.
    .target Wizzle Brassbolts::4453

step
    .xp <32,1
    .goto 1441,81.63,77.95
    >>|cMC_PICK_The Shimmering Flats|r (81.6, 78.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Trackmaster Zherin::4629|r
    .accept 1175 >>Accept |cMC_WARN_A Bump in the Road|r.
    .target Trackmaster Zherin::4629

step
    .isOnQuest 1105
    .goto 1441,74.67,60.87
    .mob Sparkleshell Tortoise::4142 >>|cMC_ENEMY_Sparkleshell Tortoise::4142|r — loot |cMC_LOOT_Hardened Tortoise Shell|r.
    .complete -1105,1

step
    .isOnQuest 1175
    .goto 1441,75.49,57.37
    .mob Saltstone Basilisk::4147 >>Targets in this area — |cMC_ENEMY_Saltstone Basilisk::4147|r.
    .complete -1175,1

step
    .isOnQuest 1104
    .goto 1441,76.96,67.70
    .mob Scorpid Reaver::4140 >>|cMC_ENEMY_Scorpid Reaver::4140|r — loot |cMC_LOOT_Salty Scorpid Venom|r.
    .complete -1104,1

step
    .isOnQuest 1110
    .goto 1441,76.78,84.21
    >>Look here for |cMC_LOOT_Rocket Car Parts|r.
    .complete -1110,1

step
    .isOnQuest 1104
    .goto 1441,78.06,77.13
    >>|cMC_PICK_The Shimmering Flats|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fizzle Brassbolts::4454|r
    .turnin -1104 >>Turn in |cMC_WARN_Salt Flat Venom|r.
    .target Fizzle Brassbolts::4454

step
    .isOnQuest 1105
    .goto 1441,78.14,77.12
    >>|cMC_PICK_The Shimmering Flats|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Wizzle Brassbolts::4453|r
    .turnin -1105 >>Turn in |cMC_WARN_Hardened Shells|r.
    .target Wizzle Brassbolts::4453

step
    .isOnQuest 1110
    .goto 1441,77.79,77.27
    >>|cMC_PICK_The Shimmering Flats|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Koalbeard::4452|r
    .turnin -1110 >>Turn in |cMC_WARN_Rocket Car Parts|r.
    .target Kravel Koalbeard::4452

step
    .goto 1441,76.00,63.00
    .mob Sparkleshell Tortoise::4142;Saltstone Basilisk::4147 >>|cMC_ENEMY_Sparkleshell Tortoise::4142|r, |cMC_ENEMY_Saltstone Basilisk::4147|r
    .xp 29 >>If you still need level 29, hunt here until you reach it.

step
    .goto 1441,80.18,75.88
    >>|cMC_PICK_The Shimmering Flats|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pozzik::4630|r
    .accept 1176 >>Accept |cMC_WARN_Load Lightening|r.
    .target Pozzik::4630

step
    .isOnQuest 1176
    .goto 1441,84.20,70.73
    .mob Salt Flats Scavenger::4154;Salt Flats Vulture::4158 >>|cMC_ENEMY_Salt Flats Scavenger::4154|r, |cMC_ENEMY_Salt Flats Vulture::4158|r — loot |cMC_LOOT_Hollow Vulture Bone|r.
    .complete -1176,1

step
    .isOnQuest 1175
    .goto 1441,79.00,88.61
    .mob Saltstone Crystalhide::4151;Saltstone Gazer::4150 >>Targets in this area — |cMC_ENEMY_Saltstone Crystalhide::4151|r, |cMC_ENEMY_Saltstone Gazer::4150|r.
    .complete -1175,2
    .complete -1175,3

step
    .isOnQuest 1175
    .goto 1441,81.63,77.95
    >>|cMC_PICK_The Shimmering Flats|r (81.6, 78.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Trackmaster Zherin::4629|r
    .turnin -1175 >>Turn in |cMC_WARN_A Bump in the Road|r.
    .target Trackmaster Zherin::4629

step
    .isOnQuest 1176
    .goto 1441,80.18,75.88
    >>|cMC_PICK_The Shimmering Flats|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pozzik::4630|r
    .turnin -1176 >>Turn in |cMC_WARN_Load Lightening|r.
    .target Pozzik::4630

step
    .isQuestTurnedIn 1176
    .goto 1441,80.18,75.88
    >>|cMC_PICK_The Shimmering Flats|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pozzik::4630|r
    .accept 1178 >>Accept |cMC_WARN_Goblin Sponsorship|r.
    .target Pozzik::4630

step
    .goto 1441,77.79,77.27
    >>|cMC_PICK_The Shimmering Flats|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Koalbeard::4452|r
    .accept 5762 >>Accept |cMC_WARN_Hemet Nesingwary|r.
    .target Kravel Koalbeard::4452

step
    .goto 1446,51.60,25.40,35 >>Ride south through the pass to Gadgetzan. Learn the flight path for the later crossing to Riverglades.

step
    .goto 1446,51.60,25.44
    >>|cMC_FRIENDLY_Bulkrek Ragefist::7824|r
    .fp Gadgetzan >>Speak to the flight master to learn this flight path.
    .target Bulkrek Ragefist::7824

step
    .goto 1413,63.00,37.00,35 >>Fly back to Ratchet. If the direct flight is missing, change at Freewind or the Crossroads.

step
    .isOnQuest 1178
    .goto 1413,62.68,36.23
    >>|cMC_PICK_Ratchet|r (62.7, 36.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gazlowe::3391|r
    .turnin -1178 >>Turn in |cMC_WARN_Goblin Sponsorship|r.
    .target Gazlowe::3391

step
    .isQuestTurnedIn 1178
    .goto 1413,62.68,36.23
    >>|cMC_PICK_Ratchet|r (62.7, 36.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gazlowe::3391|r
    .accept 1180 >>Accept |cMC_WARN_Goblin Sponsorship|r.
    .target Gazlowe::3391
]===])
-- Sendas do Rio: parte 06
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 06 29–33 Tarren Mill & the foothills
#version 12
<< Horde
#displayname |cff929aab06|r || |cMC_WARN_29–33|r || Tarren Mill & the foothills
#groupdisplayname Riverglades · Horde
#next 07 33–34 Hammerfall

step
    .goto 1454,45.10,63.90,35 >>Take the road through Durotar to Orgrimmar, or fly if you know the route.

step
    .goto 1454,45.12,63.89
    >>|cMC_FRIENDLY_Doras::3310|r
    .fp Orgrimmar >>Speak to the flight master to learn this flight path.
    .target Doras::3310
    .target Sorek::3354 >>|cMC_FRIENDLY_Sorek::3354|r (80.4, 32.4) · If stopping to train, check Revenge and Shield Block before you leave. << Warrior
    .target Zevrost::3326 >>|cMC_FRIENDLY_Zevrost::3326|r (48.5, 45.4) · Check your ranks of Corruption and Life Tap while in town. << Warlock
    .target Ormak Grimshot::3352 >>|cMC_FRIENDLY_Ormak Grimshot::3352|r (66.0, 18.5) · Check Aimed Shot if talented, then refill the ammunition your weapon uses. << Hunter

step
    .goto 1411,51.00,13.90,35 >>Outside Orgrimmar take the zeppelin to Tirisfal Glades. Get off at the tower near Undercity.

step
    .goto 1420,61.90,58.90,35 >>Outside Orgrimmar take the zeppelin to Tirisfal Glades. Get off at the tower near Undercity.

step
    .goto 1458,63.25,48.56
    >>|cMC_FRIENDLY_Michael Garrett::4551|r
    .fp Undercity >>Speak to the flight master to learn this flight path.
    .target Michael Garrett::4551

step
    .goto 1421,45.00,42.00,35 >>Follow the road southwest through Silverpine. At the Sepulcher continue south on the main road.

step
    .goto 1421,45.62,42.60
    >>|cMC_FRIENDLY_Karos Razok::2226|r
    .fp The Sepulcher >>Speak to the flight master to learn this flight path.
    .target Karos Razok::2226

step
    .goto 1424,60.00,19.00,35 >>At Hillsbrad, take the road east and turn north to Tarren Mill.

step
    .goto 1424,60.14,18.62
    >>|cMC_FRIENDLY_Zarise::2389|r
    .fp Tarren Mill >>Speak to the flight master to learn this flight path.
    .target Zarise::2389

step
    .goto 1424,62.78,19.03
    >>|cMC_FRIENDLY_Innkeeper Shay::2388|r
    .home 272 >>Set your Hearthstone here.
    .target Innkeeper Shay::2388

step
    .maxlevel 29
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Tarren Mill|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_High Executor Darthalia::2215|r
    .accept 527 >>Accept |cMC_WARN_Battle of Hillsbrad|r.
    .target High Executor Darthalia::2215

step
    .maxlevel 29
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Tarren Mill|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Apothecary Lydon::2216|r
    .accept 501 >>Accept |cMC_WARN_Elixir of Pain|r.
    .target Apothecary Lydon::2216

step
    .isOnQuest 501
    .goto 1424,42.52,40.36
    .mob Starving Mountain Lion::2384 >>|cMC_ENEMY_Starving Mountain Lion::2384|r — loot |cMC_LOOT_Mountain Lion Blood|r.
    .complete -501,1

step
    .isOnQuest 527
    .goto 1424,34.79,38.52
    .mob Hillsbrad Farmer::2266;Hillsbrad Farmhand::2360;Farmer Ray::232;Farmer Getz::2403 >>Targets in this area — |cMC_ENEMY_Hillsbrad Farmer::2266|r, |cMC_ENEMY_Hillsbrad Farmhand::2360|r, |cMC_ENEMY_Farmer Ray::232|r, |cMC_ENEMY_Farmer Getz::2403|r.
    .complete -527,1
    .complete -527,2
    .complete -527,3
    .complete -527,4

step
    .isOnQuest 527
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Tarren Mill|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_High Executor Darthalia::2215|r
    .turnin -527 >>Turn in |cMC_WARN_Battle of Hillsbrad|r.
    .target High Executor Darthalia::2215

step
    .isOnQuest 501
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Tarren Mill|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Apothecary Lydon::2216|r
    .turnin -501 >>Turn in |cMC_WARN_Elixir of Pain|r.
    .target Apothecary Lydon::2216

step
    .maxlevel 29
    .isQuestTurnedIn 527
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Tarren Mill|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_High Executor Darthalia::2215|r
    .accept 528 >>Accept |cMC_WARN_Battle of Hillsbrad|r.
    .target High Executor Darthalia::2215

step
    .isOnQuest 528
    .goto 1424,30.81,41.51
    .mob Hillsbrad Peasant::2267 >>Targets in this area — |cMC_ENEMY_Hillsbrad Peasant::2267|r.
    .complete -528,1

step
    .isOnQuest 528
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Tarren Mill|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_High Executor Darthalia::2215|r
    .turnin -528 >>Turn in |cMC_WARN_Battle of Hillsbrad|r.
    .target High Executor Darthalia::2215

step
    .maxlevel 29
    .isQuestTurnedIn 528
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Tarren Mill|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_High Executor Darthalia::2215|r
    .accept 529 >>Accept |cMC_WARN_Battle of Hillsbrad|r.
    .target High Executor Darthalia::2215

step
    .isOnQuest 529
    .goto 1424,32.11,44.42
    .mob Blacksmith Verringtan::2404;Hillsbrad Apprentice Blacksmith::2265 >>At the town forge, clear the blacksmiths and collect the iron shipment inside.
    .complete -529,1
    .complete -529,2
    .complete -529,3

step
    .isOnQuest 529
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Tarren Mill|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_High Executor Darthalia::2215|r
    .turnin -529 >>Turn in |cMC_WARN_Battle of Hillsbrad|r.
    .target High Executor Darthalia::2215

step
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Tarren Mill|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Apothecary Lydon::2216|r
    .accept 509 >>Accept |cMC_WARN_Elixir of Agony|r.
    .target Apothecary Lydon::2216

step
    .goto 1424,63.88,19.66
    >>|cMC_PICK_Tarren Mill|r (63.9, 19.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Novice Thaivand::2429|r
    .accept 552 >>Accept |cMC_WARN_Helcular's Revenge|r.
    .target Novice Thaivand::2429

step
    .isOnQuest 509
    .goto 1424,63.78,61.69
    >>Look here for |cMC_LOOT_Mudsnout Blossoms|r.
    .complete -509,1

step
    .isOnQuest 509
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Tarren Mill|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Apothecary Lydon::2216|r
    .turnin -509 >>Turn in |cMC_WARN_Elixir of Agony|r.
    .target Apothecary Lydon::2216

step
    .isOnQuest 552
    .goto 1424,43.46,30.59
    .mob Cave Yeti::2248;Ferocious Yeti::2249 >>|cMC_ENEMY_Cave Yeti::2248|r, |cMC_ENEMY_Ferocious Yeti::2249|r — loot |cMC_LOOT_Helcular's Rod|r.
    .complete -552,1

step
    .isOnQuest 552
    .goto 1424,63.88,19.66
    >>|cMC_PICK_Tarren Mill|r (63.9, 19.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Novice Thaivand::2429|r
    .turnin -552 >>Turn in |cMC_WARN_Helcular's Revenge|r.
    .target Novice Thaivand::2429

step
    .goto 1424,44.00,30.00
    .mob Cave Yeti::2248;Ferocious Yeti::2249 >>|cMC_ENEMY_Cave Yeti::2248|r, |cMC_ENEMY_Ferocious Yeti::2249|r
    .xp 30 >>If you still need level 30, hunt here until you reach it.

step
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Tarren Mill|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Keeper Bel'varil::2437|r
    .accept 556 >>Accept |cMC_WARN_Stone Tokens|r.
    .target Keeper Bel'varil::2437

step
    .goto 1424,61.87,19.57
    >>|cMC_PICK_Tarren Mill|r (61.9, 19.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tallow::2770|r
    .accept 676 >>Accept |cMC_WARN_The Hammer May Fall|r.
    .target Tallow::2770

step
    .goto 1424,61.60,20.85
    >>|cMC_PICK_Tarren Mill|r (61.6, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Magus Wordeen Voidglare::2410|r
    .accept 544 >>Accept |cMC_WARN_Prison Break In|r.
    .target Magus Wordeen Voidglare::2410

step
    .isOnQuest 556,544
    .goto 1416,19.00,84.35
    .mob Dalaran Shield Guard::2271;Dalaran Theurgist::2272;Ricter::2411;Alina::2412;Dermot::2413;Kegan Darkmar::2414 >>Search the internment camp buildings for the four prisoners. Collect tokens from Dalaran guards on the way.
    .complete -556,1
    .complete -544,1
    .complete -544,2
    .complete -544,3
    .complete -544,4

step
    .bindlocation 272,1
    .subzoneskip 272
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use your Hearthstone to return to the inn.

step
    .isOnQuest 556
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Tarren Mill|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Keeper Bel'varil::2437|r
    .turnin -556 >>Turn in |cMC_WARN_Stone Tokens|r.
    .target Keeper Bel'varil::2437

step
    .isOnQuest 544
    .goto 1424,61.60,20.85
    >>|cMC_PICK_Tarren Mill|r (61.6, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Magus Wordeen Voidglare::2410|r
    .turnin -544 >>Turn in |cMC_WARN_Prison Break In|r.
    .target Magus Wordeen Voidglare::2410

step
    .isQuestTurnedIn 556
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Tarren Mill|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Keeper Bel'varil::2437|r
    .accept 557 >>Accept |cMC_WARN_Bracers of Binding|r.
    .target Keeper Bel'varil::2437

step
    .isOnQuest 557
    .goto 1416,19.26,73.50
    .mob Elemental Slave::2359 >>|cMC_ENEMY_Elemental Slave::2359|r — loot |cMC_LOOT_Bracers of Earth Binding|r.
    .complete -557,1

step
    .isOnQuest 557
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Tarren Mill|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Keeper Bel'varil::2437|r
    .turnin -557 >>Turn in |cMC_WARN_Bracers of Binding|r.
    .target Keeper Bel'varil::2437

step
    .isOnQuest 676
    .goto 1417,34.55,47.65
    .mob Boulderfist Ogre::2562;Boulderfist Enforcer::2564 >>Targets in this area — |cMC_ENEMY_Boulderfist Ogre::2562|r, |cMC_ENEMY_Boulderfist Enforcer::2564|r.
    .complete -676,1
    .complete -676,2
]===])
-- Sendas do Rio: parte 07
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 07 33–34 Hammerfall
#version 12
<< Horde
#displayname |cff929aab07|r || |cMC_WARN_33–34|r || Hammerfall
#groupdisplayname Riverglades · Horde
#next 08 34–35 Grom'gol & the hunters' camp

step
    .goto 1417,73.02,32.70
    >>|cMC_FRIENDLY_Urda::2851|r
    .fp Hammerfall >>Speak to the flight master to learn this flight path.
    .target Urda::2851

step
    .isOnQuest 676
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Hammerfall|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drum Fel::2771|r
    .turnin -676 >>Turn in |cMC_WARN_The Hammer May Fall|r.
    .target Drum Fel::2771

step
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Hammerfall|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 655 >>Accept |cMC_WARN_Hammerfall|r.
    .target Gor'mul::2792

step
    .isOnQuest 655
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -655 >>Turn in |cMC_WARN_Hammerfall|r.
    .target Tor'gan::2706

step
    .isQuestTurnedIn 655
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 672 >>Accept |cMC_WARN_Raising Spirits|r.
    .target Tor'gan::2706

step
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 671 >>Accept |cMC_WARN_Foul Magics|r.
    .target Tor'gan::2706

step
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Hammerfall|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drum Fel::2771|r
    .accept 677 >>Accept |cMC_WARN_Call to Arms|r.
    .target Drum Fel::2771

step
    .goto 1417,73.41,36.89
    >>|cMC_PICK_Hammerfall|r (73.4, 36.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Doctor Gregory Victor::12920|r
    .accept 97539 >>Accept |cMC_WARN_Silky Sutures|r.
    .target Doctor Gregory Victor::12920

step
    .isOnQuest 672,97539
    .goto 1417,46.56,36.74
    .mob Highland Strider::2559;Highland Thrasher::2560;Plains Creeper::2563;Giant Plains Creeper::2565 >>Collect eyes from raptors and silk from spiders on the same circuit.
    .complete -672,1
    .complete -97539,1

step
    .isOnQuest 671
    .goto 1417,32.11,30.91
    .mob Syndicate Highwayman::2586;Syndicate Pathstalker::2587;Syndicate Mercenary::2589 >>|cMC_ENEMY_Syndicate Highwayman::2586|r, |cMC_ENEMY_Syndicate Pathstalker::2587|r, |cMC_ENEMY_Syndicate Mercenary::2589|r — loot |cMC_LOOT_Bloodstone Amulet|r.
    .complete -671,1

step
    .isOnQuest 672,671
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -672 >>Turn in |cMC_WARN_Raising Spirits|r.
    .turnin -671 >>Turn in |cMC_WARN_Foul Magics|r.
    .target Tor'gan::2706

step
    .isOnQuest 97539
    .goto 1417,73.41,36.89
    >>|cMC_PICK_Hammerfall|r (73.4, 36.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Doctor Gregory Victor::12920|r
    .turnin -97539 >>Turn in |cMC_WARN_Silky Sutures|r.
    .target Doctor Gregory Victor::12920

step
    .isQuestTurnedIn 672
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 674 >>Accept |cMC_WARN_Raising Spirits|r.
    .target Tor'gan::2706

step
    .isOnQuest 674
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Hammerfall|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .turnin -674 >>Turn in |cMC_WARN_Raising Spirits|r.
    .target Gor'mul::2792

step
    .isQuestTurnedIn 674
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Hammerfall|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 675 >>Accept |cMC_WARN_Raising Spirits|r.
    .target Gor'mul::2792

step
    .isOnQuest 675
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -675 >>Turn in |cMC_WARN_Raising Spirits|r.
    .target Tor'gan::2706

step
    .isQuestTurnedIn 675
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 701 >>Accept |cMC_WARN_Guile of the Raptor|r.
    .target Tor'gan::2706

step
    .isOnQuest 701
    .goto 1417,50.38,67.50
    .mob Highland Fleshstalker::2561 >>|cMC_ENEMY_Highland Fleshstalker::2561|r — loot |cMC_LOOT_Raptor Heart|r.
    .complete -701,1

step
    .isOnQuest 677
    .goto 1417,67.08,70.15
    .mob Witherbark Axe Thrower::2554;Witherbark Headhunter::2556;Witherbark Witch Doctor::2555 >>Targets in this area — |cMC_ENEMY_Witherbark Axe Thrower::2554|r, |cMC_ENEMY_Witherbark Headhunter::2556|r, |cMC_ENEMY_Witherbark Witch Doctor::2555|r.
    .complete -677,1
    .complete -677,2
    .complete -677,3

step
    .isOnQuest 701
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -701 >>Turn in |cMC_WARN_Guile of the Raptor|r.
    .target Tor'gan::2706

step
    .isOnQuest 677
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Hammerfall|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drum Fel::2771|r
    .turnin -677 >>Turn in |cMC_WARN_Call to Arms|r.
    .target Drum Fel::2771

step
    .isQuestTurnedIn 701
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 702 >>Accept |cMC_WARN_Guile of the Raptor|r.
    .target Tor'gan::2706

step
    .isOnQuest 702
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Hammerfall|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .turnin -702 >>Turn in |cMC_WARN_Guile of the Raptor|r.
    .target Gor'mul::2792

step
    .isQuestTurnedIn 702
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Hammerfall|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 847 >>Accept |cMC_WARN_Guile of the Raptor|r.
    .target Gor'mul::2792

step
    .isOnQuest 847
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Hammerfall|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -847 >>Turn in |cMC_WARN_Guile of the Raptor|r.
    .target Tor'gan::2706

step
    .goto 1417,55.00,69.00
    .mob Highland Fleshstalker::2561;Witherbark Axe Thrower::2554 >>|cMC_ENEMY_Highland Fleshstalker::2561|r, |cMC_ENEMY_Witherbark Axe Thrower::2554|r
    .xp 33 >>If you still need level 33, hunt here until you reach it.

-- Compatibility .
]===])
-- Sendas do Rio: parte 08
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 08 34–35 Grom'gol & the hunters' camp
#version 12
<< Horde
#displayname |cff929aab08|r || |cMC_WARN_34–35|r || Grom'gol & the hunters' camp
#groupdisplayname Riverglades · Horde
#next 09 35–36 Booty Bay

step
    .goto 1420,61.90,58.90,35 >>Return to the zeppelin tower outside Undercity. Fly as far as your known routes allow.

step
    .goto 1434,32.00,29.00,35 >>Take the Grom'gol zeppelin. Get off in the Horde camp on the west coast of Stranglethorn.

step
    .goto 1434,32.54,29.35
    >>|cMC_FRIENDLY_Thysta::1387|r
    .fp Grom'gol >>Speak to the flight master to learn this flight path.
    .target Thysta::1387

step
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Commander Aggro'gosh::2464|r
    .accept 568 >>Accept |cMC_WARN_The Defense of Grom'gol|r.
    .target Commander Aggro'gosh::2464

step
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .accept 581 >>Accept |cMC_WARN_Hunt for Yenniku|r.
    .target Nimboya::2497

step
    .goto 1434,32.27,27.71
    >>|cMC_PICK_Grom'gol|r (32.3, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kin'weelay::2519|r
    .accept 596 >>Accept |cMC_WARN_Bloody Bone Necklaces|r.
    .target Kin'weelay::2519

step
    .goto 1434,27.00,77.00,35 >>Stay on the main road south to Booty Bay. Enter through the tunnel.

step
    .goto 1434,26.87,77.10
    >>|cMC_FRIENDLY_Gringer::2858|r
    .fp Booty Bay >>Speak to the flight master to learn this flight path.
    .target Gringer::2858

step
    .goto 1434,27.04,77.31
    >>|cMC_FRIENDLY_Innkeeper Skindle::6807|r
    .home 35 >>Set your Hearthstone here.
    .target Innkeeper Skindle::6807

step
    .isOnQuest 1180
    .goto 1434,26.35,73.56
    >>|cMC_PICK_Booty Bay|r (26.4, 73.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Wharfmaster Lozgil::4631|r
    .turnin -1180 >>Turn in |cMC_WARN_Goblin Sponsorship|r.
    .target Wharfmaster Lozgil::4631

step
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Booty Bay|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .accept 189 >>Accept |cMC_WARN_Bloodscalp Ears|r.
    .target Kebok::737

step
    .goto 1434,27.12,77.21
    >>|cMC_PICK_Booty Bay|r (27.1, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Crank Fizzlebub::2498|r
    .accept 605 >>Accept |cMC_WARN_Singing Blue Shards|r.
    .target Crank Fizzlebub::2498

step
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Booty Bay|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .accept 213 >>Accept |cMC_WARN_Hostile Takeover|r.
    .target Kebok::737

step
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Booty Bay|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .accept 575 >>Accept |cMC_WARN_Supply and Demand|r.
    .target Drizzlik::2495

step
    .goto 1434,26.95,77.21
    >>|cMC_PICK_Booty Bay|r (26.9, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krazek::773|r
    .accept 201 >>Accept |cMC_WARN_Investigate the Camp|r.
    .target Krazek::773

step
    .goto 1434,32.00,29.00,35 >>Fly back to Grom'gol and follow the river north to the hunters' camp.

step
    .isOnQuest 201
    .goto 1434,35.65,10.59
    >>Follow the river to the hunters' tents and enter the camp.
    .complete -201,1

step
    .goto 1434,35.66,10.53
    >>|cMC_PICK_Hunters’ camp|r (35.7, 10.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Barnil Stonepot::716|r
    .accept 583 >>Accept |cMC_WARN_Welcome to the Jungle|r.
    .target Barnil Stonepot::716

step
    .isOnQuest 5762,583
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Hunters’ camp|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .turnin -5762 >>Turn in |cMC_WARN_Hemet Nesingwary|r.
    .turnin -583 >>Turn in |cMC_WARN_Welcome to the Jungle|r.
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 583
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Hunters’ camp|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .accept 185 >>Accept |cMC_WARN_Tiger Mastery|r.
    .target Ajeck Rouack::717

step
    .isQuestTurnedIn 583
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Hunters’ camp|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 190 >>Accept |cMC_WARN_Panther Mastery|r.
    .target Sir S. J. Erlgadin::718

step
    .isQuestTurnedIn 583
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Hunters’ camp|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .accept 194 >>Accept |cMC_WARN_Raptor Mastery|r.
    .target Hemet Nesingwary::715

step
    .isOnQuest 185,190
    .goto 1434,34.07,11.33
    .mob Young Stranglethorn Tiger::681;Young Panther::683 >>Targets in this area — |cMC_ENEMY_Young Stranglethorn Tiger::681|r, |cMC_ENEMY_Young Panther::683|r.
    .complete -185,1
    .complete -190,1

step
    .isOnQuest 575
    .goto 1434,38.72,11.32
    .mob River Crocolisk::1150 >>|cMC_ENEMY_River Crocolisk::1150|r — loot |cMC_LOOT_Large River Crocolisk Skin|r.
    .complete -575,1

step
    .isOnQuest 605
    .goto 1434,33.67,6.36
    .mob Stone Maw Basilisk::688 >>|cMC_ENEMY_Stone Maw Basilisk::688|r — loot |cMC_LOOT_Singing Crystal Shard|r.
    .complete -605,1

step
    .isOnQuest 194
    .goto 1434,24.76,16.07
    .mob Stranglethorn Raptor::685 >>Targets in this area — |cMC_ENEMY_Stranglethorn Raptor::685|r.
    .complete -194,1

step
    .isOnQuest 581,596,189
    .goto 1434,28.81,19.95
    .mob Bloodscalp Warrior::587;Bloodscalp Axe Thrower::694;Bloodscalp Shaman::697 >>Loot every troll in this camp for tusks, necklaces and ears.
    .complete -581,1
    .complete -596,1
    .complete -189,1

step
    .isOnQuest 581
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .turnin -581 >>Turn in |cMC_WARN_Hunt for Yenniku|r.
    .target Nimboya::2497

step
    .isOnQuest 596
    .goto 1434,32.27,27.71
    >>|cMC_PICK_Grom'gol|r (32.3, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kin'weelay::2519|r
    .turnin -596 >>Turn in |cMC_WARN_Bloody Bone Necklaces|r.
    .target Kin'weelay::2519

step
    .isQuestTurnedIn 581
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .accept 582 >>Accept |cMC_WARN_Headhunting|r.
    .target Nimboya::2497

step
    .isOnQuest 185
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Hunters’ camp|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .turnin -185 >>Turn in |cMC_WARN_Tiger Mastery|r.
    .target Ajeck Rouack::717

step
    .isOnQuest 190
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Hunters’ camp|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin -190 >>Turn in |cMC_WARN_Panther Mastery|r.
    .target Sir S. J. Erlgadin::718

step
    .isOnQuest 194
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Hunters’ camp|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .turnin -194 >>Turn in |cMC_WARN_Raptor Mastery|r.
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 185
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Hunters’ camp|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .accept 186 >>Accept |cMC_WARN_Tiger Mastery|r.
    .target Ajeck Rouack::717

step
    .isQuestTurnedIn 190
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Hunters’ camp|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 191 >>Accept |cMC_WARN_Panther Mastery|r.
    .target Sir S. J. Erlgadin::718

step
    .isQuestTurnedIn 194
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Hunters’ camp|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .accept 195 >>Accept |cMC_WARN_Raptor Mastery|r.
    .target Hemet Nesingwary::715

step
    .isOnQuest 186,191
    .goto 1434,28.36,13.43
    .mob Stranglethorn Tiger::682;Panther::736 >>Targets in this area — |cMC_ENEMY_Stranglethorn Tiger::682|r, |cMC_ENEMY_Panther::736|r.
    .complete -186,1
    .complete -191,1

step
    .isOnQuest 582
    .goto 1434,23.21,10.85
    .mob Bloodscalp Headhunter::671 >>|cMC_ENEMY_Bloodscalp Headhunter::671|r — loot |cMC_LOOT_Shrunken Head|r.
    .complete -582,1

step
    .isOnQuest 568,195
    .goto 1434,38.10,27.02
    .mob Lashtail Raptor::686 >>Targets in this area — |cMC_ENEMY_Lashtail Raptor::686|r.
    .complete -568,1
    .complete -195,1

step
    .isOnQuest 568
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Commander Aggro'gosh::2464|r
    .turnin -568 >>Turn in |cMC_WARN_The Defense of Grom'gol|r.
    .target Commander Aggro'gosh::2464

step
    .isOnQuest 582
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .turnin -582 >>Turn in |cMC_WARN_Headhunting|r.
    .target Nimboya::2497

step
    .isQuestTurnedIn 568
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Commander Aggro'gosh::2464|r
    .accept 569 >>Accept |cMC_WARN_The Defense of Grom'gol|r.
    .target Commander Aggro'gosh::2464

step
    .goto 1434,32.77,28.43
    >>|cMC_PICK_Grom'gol|r (32.8, 28.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gemmil::269166|r
    .accept 97453 >>Accept |cMC_WARN_Weed Whacked|r.
    .target Gemmil::269166

step
    .isOnQuest 97453
    .goto 1434,34.41,30.73
    .mob Carnivorous Weed::269175 >>Targets in this area — |cMC_ENEMY_Carnivorous Weed::269175|r.
    .complete -97453,1

step
    .isOnQuest 569
    .goto 1434,37.49,31.04
    .mob Mosh'Ogg Brute::1142;Mosh'Ogg Witch Doctor::1144 >>Targets in this area — |cMC_ENEMY_Mosh'Ogg Brute::1142|r, |cMC_ENEMY_Mosh'Ogg Witch Doctor::1144|r.
    .complete -569,1
    .complete -569,2

step
    .isOnQuest 97453
    .goto 1434,32.70,29.23
    >>|cMC_PICK_Grom'gol|r (32.7, 29.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nerrist::1148|r
    .turnin -97453 >>Turn in |cMC_WARN_Weed Whacked|r.
    .target Nerrist::1148

step
    .isOnQuest 569
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Commander Aggro'gosh::2464|r
    .turnin -569 >>Turn in |cMC_WARN_The Defense of Grom'gol|r.
    .target Commander Aggro'gosh::2464

step
    .isOnQuest 186
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Hunters’ camp|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .turnin -186 >>Turn in |cMC_WARN_Tiger Mastery|r.
    .target Ajeck Rouack::717

step
    .isOnQuest 191
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Hunters’ camp|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin -191 >>Turn in |cMC_WARN_Panther Mastery|r.
    .target Sir S. J. Erlgadin::718

step
    .isOnQuest 195
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Hunters’ camp|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .turnin -195 >>Turn in |cMC_WARN_Raptor Mastery|r.
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 186
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Hunters’ camp|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .accept 187 >>Accept |cMC_WARN_Tiger Mastery|r.
    .target Ajeck Rouack::717

step
    .isOnQuest 187
    .goto 1434,35.02,19.20
    .mob Elder Stranglethorn Tiger::1085 >>Targets in this area — |cMC_ENEMY_Elder Stranglethorn Tiger::1085|r.
    .complete -187,1

step
    .isOnQuest 187
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Hunters’ camp|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .turnin -187 >>Turn in |cMC_WARN_Tiger Mastery|r.
    .target Ajeck Rouack::717
]===])
-- Sendas do Rio: parte 09
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 09 35–36 Booty Bay
#version 12
<< Horde
#displayname |cff929aab09|r || |cMC_WARN_35–36|r || Booty Bay
#groupdisplayname Riverglades · Horde
#next 10 36–38 The road to Rog'mar

step
    .isOnQuest 213
    .goto 1434,45.17,20.36
    .mob Venture Co. Geologist::1096 >>|cMC_ENEMY_Venture Co. Geologist|r — loot |cMC_LOOT_Tumbled Crystal|r.
    .complete -213,1

step
    .bindlocation 35,1
    .subzoneskip 35
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use your Hearthstone to return to the inn.

step
    .isOnQuest 575
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Booty Bay|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .turnin -575 >>Turn in |cMC_WARN_Supply and Demand|r.
    .target Drizzlik::2495

step
    .isOnQuest 605
    .goto 1434,27.12,77.21
    >>|cMC_PICK_Booty Bay|r (27.1, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Crank Fizzlebub::2498|r
    .turnin -605 >>Turn in |cMC_WARN_Singing Blue Shards|r.
    .target Crank Fizzlebub::2498

step
    .isOnQuest 213,189
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Booty Bay|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .turnin -213 >>Turn in |cMC_WARN_Hostile Takeover|r.
    .turnin -189 >>Turn in |cMC_WARN_Bloodscalp Ears|r.
    .target Kebok::737

step
    .isOnQuest 201
    .goto 1434,26.95,77.21
    >>|cMC_PICK_Booty Bay|r (26.9, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krazek::773|r
    .turnin -201 >>Turn in |cMC_WARN_Investigate the Camp|r.
    .target Krazek::773

step
    .isQuestTurnedIn 575
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Booty Bay|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .accept 577 >>Accept |cMC_WARN_Some Assembly Required|r.
    .target Drizzlik::2495

step
    .isOnQuest 577
    .goto 1434,38.64,29.79
    .mob Snapjaw Crocolisk::1152 >>|cMC_ENEMY_Snapjaw Crocolisk::1152|r — loot |cMC_LOOT_Snapjaw Crocolisk Skin|r.
    .complete -577,1

step
    .goto 1434,38.00,30.00
    .mob Snapjaw Crocolisk::1152;Lashtail Raptor::686 >>|cMC_ENEMY_Snapjaw Crocolisk::1152|r, |cMC_ENEMY_Lashtail Raptor::686|r
    .xp 36 >>If you still need level 36, hunt here until you reach it.
]===])
-- Sendas do Rio: parte 10
MagraoRegisterGuide("en", [===[#forever
#group Riverglades · Horde enUS
#subgroup 20–38 · Horde
#name 10 36–38 The road to Rog'mar
#version 12
<< Horde
#displayname |cff929aab10|r || |cMC_WARN_36–38|r || The road to Rog'mar
#groupdisplayname Riverglades · Horde

step
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Commander Aggro'gosh::2464|r
    .accept 95141 >>Accept |cMC_WARN_Report to Rog'mar|r.
    .target Commander Aggro'gosh::2464

step
    .bindlocation 35,1
    .subzoneskip 35
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use your Hearthstone to return to the inn.

step
    .isOnQuest 577
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Booty Bay|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .turnin -577 >>Turn in |cMC_WARN_Some Assembly Required|r.
    .target Drizzlik::2495

step
    .goto 1413,63.00,38.00,35 >>Take the ship from Booty Bay to Ratchet. Disembark in the Barrens.

step
    .goto 1446,68.60,23.00,35 >>Fly to Gadgetzan. Follow the road east to Steamwheedle Port and board the ship to Riverglades.

step
    .goto 2548,80.60,54.60,35 >>Step ashore at Powderfuse Port when the ship docks.

step
    .goto 2548,59.60,45.10,35 >>Leave the port on the west road and follow it inland to Rog'mar.

step
    .goto 2548,59.58,45.09
    >>|cMC_FRIENDLY_Grakna::255993|r
    .fp Rog'mar >>Speak to the flight master to learn this flight path.
    .target Grakna::255993

step
    .isOnQuest 95141
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -95141 >>Turn in |cMC_WARN_Report to Rog'mar|r.
    .target Krom'rosh::256418

step
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 93786 >>Accept |cMC_WARN_A Message in Blood|r.
    .accept 93787 >>Accept |cMC_WARN_Food for the Taking|r.
    .target Krom'rosh::256418

step
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Darkthorn::256657|r
    .accept 93788 >>Accept |cMC_WARN_Borrowed Blades|r.
    .target Kreza Darkthorn::256657

step
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .accept 96107 >>Accept |cMC_WARN_Feathers for Fletching|r.
    .target Neza Bloodsnout::258031

step
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .accept 95951 >>Accept |cMC_WARN_Fetch 'n' Fletch|r.
    .target Tan'jani::263190

step
    .isOnQuest 96107
    .goto 2548,65.28,58.14
    .mob Low Plains Buzzard::263343 >>|cMC_ENEMY_Low Plains Buzzard::263343|r — loot |cMC_LOOT_Plains Buzzard Feather|r.
    .complete -96107,1

step
    .goto 2548,61.65,58.82
    >>|cMC_PICK_Riverglades|r (61.6, 58.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Picked Carcass::263316|r
    .accept 96103 >>Accept |cMC_WARN_A Feast for Buzzards|r.
    .target Picked Carcass::263316

step
    .isOnQuest 93786,93787
    .goto 2548,45.98,80.87
    .mob Meadowsbrook Farmhand::256383 >>Gather feed satchels around the farm while you clear the farmhands.
    .complete -93786,1
    .complete -93787,1

step
    .isOnQuest 93788,95951
    .goto 2548,41.19,62.91
    .mob Turner's Mill Lumberjack::256434 >>Take axes from the lumberjacks. Pick up bundles from woodpiles and use them to whittle twenty spears.
    .use 271629
    .complete -93788,1
    .complete -95951,1

step
    .isOnQuest 93786,93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -93786 >>Turn in |cMC_WARN_A Message in Blood|r.
    .turnin -93787 >>Turn in |cMC_WARN_Food for the Taking|r.
    .target Krom'rosh::256418

step
    .isOnQuest 93788
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Darkthorn::256657|r
    .turnin -93788 >>Turn in |cMC_WARN_Borrowed Blades|r.
    .target Kreza Darkthorn::256657

step
    .isOnQuest 96107,96103
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .turnin -96107 >>Turn in |cMC_WARN_Feathers for Fletching|r.
    .turnin -96103 >>Turn in |cMC_WARN_A Feast for Buzzards|r.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 95951
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .turnin -95951 >>Turn in |cMC_WARN_Fetch 'n' Fletch|r.
    .target Tan'jani::263190

step
    .isQuestTurnedIn 93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 94480 >>Accept |cMC_WARN_A Gift From Our Enemies|r.
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 93786
    .isQuestTurnedIn 93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 94483 >>Accept |cMC_WARN_Show Them How It's Done|r.
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 96103
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .accept 96104 >>Accept |cMC_WARN_Song of the Strider|r.
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 96107
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .accept 96108 >>Accept |cMC_WARN_Poison Tips|r.
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 95951
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .accept 95955 >>Accept |cMC_WARN_Stick 'Em|r.
    .target Tan'jani::263190

step
    .isQuestTurnedIn 93788
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Darkthorn::256657|r
    .accept 93976 >>Accept |cMC_WARN_The Goblin Trader|r.
    .target Kreza Darkthorn::256657

step
    .isOnQuest 94480
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .turnin -94480 >>Turn in |cMC_WARN_A Gift From Our Enemies|r.
    .target Gorg::256655

step
    .isQuestTurnedIn 94480
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .accept 94481 >>Accept |cMC_WARN_A Serving of Strength|r.
    .target Gorg::256655

step
    .isOnQuest 94481
    .goto 2548,59.79,29.71
    .target Rog'mar Trainee::256749 >>Target a trainee on the training ground and serve them |cMC_LOOT_Hearty Stew|r.
    .use 265066
    .complete -94481,1

step
    .isOnQuest 94481
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .turnin -94481 >>Turn in |cMC_WARN_A Serving of Strength|r.
    .target Gorg::256655

step
    .isOnQuest 93976
    .goto 2548,77.10,52.90
    >>|cMC_PICK_Powderfuse Port|r (77.1, 52.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Friz Frazzlespark::255897|r
    .turnin -93976 >>Turn in |cMC_WARN_The Goblin Trader|r.
    .target Friz Frazzlespark::255897

step
    .goto 2548,77.10,52.90
    >>|cMC_PICK_Powderfuse Port|r (77.1, 52.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Friz Frazzlespark::255897|r
    .accept 95062 >>Accept |cMC_WARN_Frazzlespark's Crate|r.
    .target Friz Frazzlespark::255897

step
    .goto 2548,79.02,54.20
    >>|cMC_PICK_Powderfuse Port|r (79.0, 54.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fimbo Greasemitz::259962|r
    .accept 95121 >>Accept |cMC_WARN_A Taste of the Sea|r.
    .target Fimbo Greasemitz::259962

step
    .isOnQuest 95121
    .goto 2548,73.22,61.93
    .mob Murloc Oracle::255898;Murloc Tideskimmer::255899;Sand Crawler::255901 >>|cMC_ENEMY_Murloc Oracle::255898|r, |cMC_ENEMY_Murloc Tideskimmer::255899|r, |cMC_ENEMY_Sand Crawler::255901|r — loot |cMC_LOOT_Saltwater Murloc Eye|r, |cMC_LOOT_Sand Crawler Meat|r.
    .complete -95121,1
    .complete -95121,2

step
    .isOnQuest 95121
    .goto 2548,79.02,54.20
    >>|cMC_PICK_Powderfuse Port|r (79.0, 54.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fimbo Greasemitz::259962|r
    .turnin -95121 >>Turn in |cMC_WARN_A Taste of the Sea|r.
    .target Fimbo Greasemitz::259962

step
    .isOnQuest 96104,96108
    .goto 2548,63.91,47.85
    .mob Roving Tallstrider::263348;Glade Viper::263307 >>|cMC_ENEMY_Roving Tallstrider::263348|r, |cMC_ENEMY_Glade Viper::263307|r — loot |cMC_LOOT_Intact Tallstrider Beak|r, |cMC_LOOT_Glade Viper Venom|r.
    .complete -96104,1
    .complete -96108,1

step
    .isOnQuest 96104,96108
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .turnin -96104 >>Turn in |cMC_WARN_Song of the Strider|r.
    .turnin -96108 >>Turn in |cMC_WARN_Poison Tips|r.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 95062
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -95062 >>Turn in |cMC_WARN_Frazzlespark's Crate|r.
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 96108
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .accept 96109 >>Accept |cMC_WARN_A Hunter's Quiver|r.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 96109
    .goto 2548,60.17,54.28
    .mob Wildplains Patriarch::259054;Wildplains Huntress::259055 >>|cMC_ENEMY_Wildplains Patriarch::259054|r, |cMC_ENEMY_Wildplains Huntress::259055|r — loot |cMC_LOOT_Prized Lion Hide|r.
    .complete -96109,1

step
    .isOnQuest 95955
    .goto 2548,52.32,52.83
    .mob Freshwater Crocolisk::259046 >>Target a freshwater crocolisk and use |cMC_LOOT_Makeshift Stickin' Spear|r.
    .use 271639
    .complete -95955,1

step
    .isOnQuest 94483
    .goto 2548,43.56,67.22
    .mob Farholde Priest::270667;Farholde Scout::257926 >>Targets in this area — |cMC_ENEMY_Farholde Priest::270667|r, |cMC_ENEMY_Farholde Scout::257926|r.
    .complete -94483,1
    .complete -94483,2

step
    .isOnQuest 96109
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .turnin -96109 >>Turn in |cMC_WARN_A Hunter's Quiver|r.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 94483
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -94483 >>Turn in |cMC_WARN_Show Them How It's Done|r.
    .target Krom'rosh::256418

step
    .isOnQuest 95955
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .turnin -95955 >>Turn in |cMC_WARN_Stick 'Em|r.
    .target Tan'jani::263190

step
    .isQuestTurnedIn 96109
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .accept 94532 >>Accept |cMC_WARN_Gnoll Infestation|r.
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 96109
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Darkthorn::256657|r
    .accept 94535 >>Accept |cMC_WARN_Bristle Hills Bandits|r.
    .target Kreza Darkthorn::256657

step
    .isOnQuest 94532,94535
    .goto 2548,28.78,58.01
    .mob Redridge Mystic::255770;Redridge Trapper::255772;Redridge Brute::255769;Redridge Scout::255774 >>Loot all the gnolls for ore. Scouts carry ore too; only mystics, trappers and brutes count toward the kills.
    .complete -94532,1
    .complete -94532,2
    .complete -94532,3
    .complete -94535,1

step
    .isOnQuest 94532
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Bloodsnout::258031|r
    .turnin -94532 >>Turn in |cMC_WARN_Gnoll Infestation|r.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 94535
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Darkthorn::256657|r
    .turnin -94535 >>Turn in |cMC_WARN_Bristle Hills Bandits|r.
    .target Kreza Darkthorn::256657

step
    .goto 2548,30.00,58.00
    .mob Redridge Mystic::255770;Redridge Trapper::255772;Redridge Brute::255769 >>|cMC_ENEMY_Redridge Mystic::255770|r, |cMC_ENEMY_Redridge Trapper::255772|r, |cMC_ENEMY_Redridge Brute::255769|r
    .xp 38 >>If you still need level 38, hunt here until you reach it.

-- Compatibility .

-- Bundle compatibility .
]===])
