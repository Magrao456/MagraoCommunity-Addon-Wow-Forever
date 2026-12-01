-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- ============================================================================
-- Rota Sendas do Rio (Horda 20-38). Autor: Magrão Community Tools.
if UnitFactionGroup("player") ~= "Horde" then return end
-- Sendas do Rio: parte 00
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 00 20–22 Trinquete y Risco Cortaviento
#version 12
<< Horde
#displayname |cff929aab00|r || |cMC_WARN_20–22|r || Trinquete y Risco Cortaviento
#groupdisplayname Clarofluvial · Horda
#next 01 22–24 Campamento Taurajo

step
    .goto 1413,63.08,37.16
    >>|cMC_FRIENDLY_Bragok::16227|r
    .fp Ratchet >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Bragok::16227

step
    .goto 1413,62.37,37.62
    >>|cMC_PICK_Trinquete|r (62.4, 37.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mebok Mizzyrix::3446|r
    .accept 1069 >>Acepta «|cMC_WARN_Huevos de arañas musgondo|r».
    .target Mebok Mizzyrix::3446

step
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Trinquete|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Petardol::3442|r
    .accept 1483 >>Acepta «|cMC_WARN_Ziz Fizziks|r».
    .target Sputtervalve::3442

step
    .goto 1413,51.50,30.34
    >>|cMC_FRIENDLY_Devrak::3615|r
    .fp Crossroads >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Devrak::3615

step
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Los Baldíos|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Rompepedras::4049|r
    .accept 1062 >>Acepta «|cMC_WARN_Los invasores goblin|r».
    .target Seereth Stonebreak::4049

step
    .goto 1442,71.25,95.02
    >>|cMC_PICK_Sierra Espolón|r (71.2, 95.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xen'Zilla::12816|r
    .accept 6461 >>Acepta «|cMC_WARN_Chupasangres|r».
    .target Xen'Zilla::12816

step
    .isOnQuest 1069,6461
    .goto 1442,54.73,72.79
    .mob Deepmoss Creeper::4005;Deepmoss Venomspitter::4007 >>Recoge las puestas de huevos mientras acabas con las arañas del barranco.
    .complete -1069,1
    .complete -6461,1
    .complete -6461,2

step
    .isOnQuest 1483
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1483 >>Entrega «|cMC_WARN_Ziz Fizziks|r».
    .target Ziz Fizziks::4201

step
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .accept 1093 >>Acepta «|cMC_WARN_Súper Leñadora 6000|r».
    .target Ziz Fizziks::4201

step
    .isOnQuest 1093,1062
    .goto 1442,62.63,53.85
    .mob Venture Co. Operator::3988;Venture Co. Logger::3989 >>Objetivos en esta zona — |cMC_ENEMY_Operador de Ventura y Cía.|r, |cMC_ENEMY_Leñero de Ventura y Cía.|r.
    .complete -1093,1
    .complete -1062,1

step
    .isOnQuest 1093
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1093 >>Entrega «|cMC_WARN_Súper Leñadora 6000|r».
    .target Ziz Fizziks::4201

step
    .isQuestTurnedIn 1093
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .accept 1094 >>Acepta «|cMC_WARN_Más instrucciones|r».
    .target Ziz Fizziks::4201

step
    .goto 1442,71.30,95.00,35 >>Sal del aserradero por el camino del sur y vuelve a Malaka'jin.

step
    .isOnQuest 6461
    .goto 1442,71.25,95.02
    >>|cMC_PICK_Sierra Espolón|r (71.2, 95.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xen'Zilla::12816|r
    .turnin -6461 >>Entrega «|cMC_WARN_Chupasangres|r».
    .target Xen'Zilla::12816

step
    .isOnQuest 1062
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Los Baldíos|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Rompepedras::4049|r
    .turnin -1062 >>Entrega «|cMC_WARN_Los invasores goblin|r».
    .target Seereth Stonebreak::4049

step
    .isQuestTurnedIn 1062
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Los Baldíos|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Rompepedras::4049|r
    .accept 1068 >>Acepta «|cMC_WARN_Las sierras XT:4 y XT:9|r».
    .target Seereth Stonebreak::4049

step
    .isOnQuest 1094
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Trinquete|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Petardol::3442|r
    .turnin -1094 >>Entrega «|cMC_WARN_Más instrucciones|r».
    .target Sputtervalve::3442

step
    .isOnQuest 1069
    .goto 1413,62.37,37.62
    >>|cMC_PICK_Trinquete|r (62.4, 37.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mebok Mizzyrix::3446|r
    .turnin -1069 >>Entrega «|cMC_WARN_Huevos de arañas musgondo|r».
    .target Mebok Mizzyrix::3446

step
    .isQuestTurnedIn 1094
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Trinquete|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Petardol::3442|r
    .accept 1095 >>Acepta «|cMC_WARN_Más instrucciones|r».
    .target Sputtervalve::3442

-- Compatibility .
]===])
-- Sendas do Rio: parte 01
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 01 22–24 Campamento Taurajo
#version 12
<< Horde
#displayname |cff929aab01|r || |cMC_WARN_22–24|r || Campamento Taurajo
#groupdisplayname Clarofluvial · Horda
#next 02 24–26 Refugio Roca del Sol

step
    .goto 1413,51.95,31.58
    >>|cMC_PICK_El Cruce|r (52.0, 31.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mankrik::3432|r
    .accept 899 >>Acepta «|cMC_WARN_Consumido por el odio|r».
    .target Mankrik::3432

step
    .goto 1413,51.07,29.63
    >>|cMC_PICK_El Cruce|r (51.1, 29.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Korran::3428|r
    .accept 868 >>Acepta «|cMC_WARN_¡A cazar huevos!|r».
    .target Korran::3428

step
    .goto 1413,44.45,59.15
    >>|cMC_FRIENDLY_Omusa Tronacuerno::10378|r
    .fp Camp Taurajo >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Omusa Thunderhorn::10378

step
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .accept 878 >>Acepta «|cMC_WARN_Tribus en guerra|r».
    .target Mangletooth::3430

step
    .goto 1413,45.10,57.68
    >>|cMC_PICK_Campamento Taurajo|r (45.1, 57.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tatternack Forjacero::3433|r
    .accept 893 >>Acepta «|cMC_WARN_Una selección de armas|r».
    .target Tatternack Steelforge::3433

step
    .isOnQuest 878,899
    .goto 1413,46.42,53.27
    .mob Bristleback Water Seeker::3260;Bristleback Thornweaver::3261;Bristleback Geomancer::3263;Bristleback Hunter::3258 >>Objetivos en esta zona — |cMC_ENEMY_Buscaqua Lomopelo::3260|r, |cMC_ENEMY_Tejespina Lomopelo::3261|r, |cMC_ENEMY_Geomántico Lomopelo::3263|r, |cMC_ENEMY_Cazador Lomopelo::3258|r.
    .complete -878,1
    .complete -878,2
    .complete -878,3
    .complete -899,1

step
    .isOnQuest 878
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .turnin -878 >>Entrega «|cMC_WARN_Tribus en guerra|r».
    .target Mangletooth::3430

step
    .isQuestTurnedIn 878
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .accept 5052 >>Acepta «|cMC_WARN_Fragmentos ensangrentados de Agamaggan|r».
    .target Mangletooth::3430

step
    .isOnQuest 5052
    .goto 1413,46.42,53.27
    .mob Bristleback Water Seeker::3260;Bristleback Thornweaver::3261;Bristleback Geomancer::3263;Bristleback Hunter::3258 >>|cMC_ENEMY_Buscaqua Lomopelo::3260|r, |cMC_ENEMY_Tejespina Lomopelo::3261|r, |cMC_ENEMY_Geomántico Lomopelo::3263|r, |cMC_ENEMY_Cazador Lomopelo::3258|r — botín: |cMC_LOOT_Fragmento de sangre|r.
    .complete -5052,1

step
    .isOnQuest 5052
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .turnin -5052 >>Entrega «|cMC_WARN_Fragmentos ensangrentados de Agamaggan|r».
    .target Mangletooth::3430

step
    .isQuestTurnedIn 5052
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .accept 879 >>Acepta «|cMC_WARN_Traidores|r».
    .target Mangletooth::3430

step
    .isOnQuest 868
    .goto 1413,44.12,72.22
    >>Usa la garra excavadora en los montículos de silítidos.
    .use 5059
    .complete -868,1

step
    .goto 1413,47.93,77.62
    >>|cMC_PICK_Los Baldíos|r (47.9, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sulhasa::14242|r
    .accept 98093 >>Acepta «|cMC_WARN_Un campo que despejar|r».
    .target Sulhasa::14242

step
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Los Baldíos|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Picopiedra::3341|r
    .accept 843 >>Acepta «|cMC_WARN_La reclamación de Gann|r».
    .target Gann Stonespire::3341

step
    .isOnQuest 98093
    .goto 1413,46.26,77.23
    .mob Hecklefang Stalker::4128;Stormhide::3238 >>Objetivos en esta zona — |cMC_ENEMY_Acechador Dentecenado::4128|r, |cMC_ENEMY_Tormentero::3238|r.
    .complete -98093,1
    .complete -98093,2

step
    .isOnQuest 98093
    .goto 1413,47.93,77.62
    >>|cMC_PICK_Los Baldíos|r (47.9, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sulhasa::14242|r
    .turnin -98093 >>Entrega «|cMC_WARN_Un campo que despejar|r».
    .target Sulhasa::14242

step
    .isOnQuest 843
    .goto 1413,47.96,84.88
    .mob Bael'dun Excavator::3374;Bael'dun Foreman::3375;Prospector Khazgorm::3392 >>Objetivos en esta zona — |cMC_ENEMY_Excavador Bael'dun::3374|r, |cMC_ENEMY_Supervisor de Bael'Dun::3375|r, |cMC_ENEMY_Prospector Khazgorm::3392|r.
    .complete -843,1
    .complete -843,2
    .complete -843,3

step
    .isOnQuest 843
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Los Baldíos|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Picopiedra::3341|r
    .turnin -843 >>Entrega «|cMC_WARN_La reclamación de Gann|r».
    .target Gann Stonespire::3341

step
    .isQuestTurnedIn 843
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Los Baldíos|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Picopiedra::3341|r
    .accept 846 >>Acepta «|cMC_WARN_La venganza de Gann|r».
    .target Gann Stonespire::3341

step
    .isOnQuest 846
    .goto 1413,48.89,84.02
    .mob Bael'dun Soldier::3376;Bael'dun Rifleman::3377;Bael'dun Officer::3378 >>|cMC_ENEMY_Soldado Bael'dun::3376|r, |cMC_ENEMY_Fusilero Bael'dun::3377|r, |cMC_ENEMY_Oficial Bael'Dun::3378|r — botín: |cMC_LOOT_Nitroglicerina|r, |cMC_LOOT_Pulpa de madera|r, |cMC_LOOT_Nitrato sódico|r.
    .complete -846,1
    .complete -846,2
    .complete -846,3

step
    .isOnQuest 846
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Los Baldíos|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Picopiedra::3341|r
    .turnin -846 >>Entrega «|cMC_WARN_La venganza de Gann|r».
    .target Gann Stonespire::3341

step
    .isQuestTurnedIn 846
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Los Baldíos|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Picopiedra::3341|r
    .accept 849 >>Acepta «|cMC_WARN_La venganza de Gann|r».
    .target Gann Stonespire::3341

step
    .isOnQuest 849
    .goto 1413,46.97,85.63
    >>Usa la carga de Gann junto a la máquina voladora.
    .use 5021
    .complete -849,1

step
    .isOnQuest 849
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Los Baldíos|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Picopiedra::3341|r
    .turnin -849 >>Entrega «|cMC_WARN_La venganza de Gann|r».
    .target Gann Stonespire::3341

step
    .isOnQuest 879
    .goto 1413,45.12,80.07
    .mob Kuz::3436 >>|cMC_ENEMY_Kuz::3436|r — botín: |cMC_LOOT_Calavera de Kuz|r.
    .complete -879,1

step
    .isOnQuest 879,893
    .goto 1413,43.75,83.26
    .mob Nak::3434;Razormane Pathfinder::3456;Razormane Stalker::3457;Razormane Seer::3458;Razormane Warfrenzy::3459 >>Recoge el cráneo de Nak. Consigue las tres armas de los Crines de Acero que lo rodean.
    .complete -879,2
    .complete -893,1
    .complete -893,2
    .complete -893,3

step
    .isOnQuest 879
    .goto 1413,40.15,80.54
    .mob Lok Orcbane::3435 >>|cMC_ENEMY_Lok Aterraorcos::3435|r — botín: |cMC_LOOT_Calavera de Lok|r.
    .complete -879,3

step
    .isOnQuest 879
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .turnin -879 >>Entrega «|cMC_WARN_Traidores|r».
    .target Mangletooth::3430

step
    .isOnQuest 893
    .goto 1413,45.10,57.68
    >>|cMC_PICK_Campamento Taurajo|r (45.1, 57.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tatternack Forjacero::3433|r
    .turnin -893 >>Entrega «|cMC_WARN_Una selección de armas|r».
    .target Tatternack Steelforge::3433

step
    .isQuestTurnedIn 879
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Campamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Quebrantadientes::3430|r
    .accept 906 >>Acepta «|cMC_WARN_Traidores|r».
    .target Mangletooth::3430

step
    .isOnQuest 899
    .goto 1413,51.95,31.58
    >>|cMC_PICK_El Cruce|r (52.0, 31.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mankrik::3432|r
    .turnin -899 >>Entrega «|cMC_WARN_Consumido por el odio|r».
    .target Mankrik::3432

step
    .isOnQuest 868
    .goto 1413,51.07,29.63
    >>|cMC_PICK_El Cruce|r (51.1, 29.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Korran::3428|r
    .turnin -868 >>Entrega «|cMC_WARN_¡A cazar huevos!|r».
    .target Korran::3428

step
    .isOnQuest 906
    .goto 1413,51.50,30.87
    >>|cMC_PICK_El Cruce|r (51.5, 30.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Thork::3429|r
    .turnin -906 >>Entrega «|cMC_WARN_Traidores|r».
    .target Thork::3429
]===])
-- Sendas do Rio: parte 02
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 02 24–26 Refugio Roca del Sol
#version 12
<< Horde
#displayname |cff929aab02|r || |cMC_WARN_24–26|r || Refugio Roca del Sol
#groupdisplayname Clarofluvial · Horda
#next 03 25–26 Puesto del Hachazo

step
    .isOnQuest 1095
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1095 >>Entrega «|cMC_WARN_Más instrucciones|r».
    .target Ziz Fizziks::4201

step
    .isQuestTurnedIn 1095
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .accept 1096 >>Acepta «|cMC_WARN_Gerenzo Silbillave|r».
    .target Ziz Fizziks::4201

step
    .isOnQuest 1068
    .goto 1442,65.00,52.00
    .mob XT:4::4073;XT:9::4074 >>Las dos trituradoras patrullan el aserradero. Busca a ambos lados del camino.
    .complete -1068,1
    .complete -1068,2

step
    .isOnQuest 1096
    .goto 1442,64.49,40.25
    .mob Gerenzo Wrenchwhistle::4202 >>Sube por las rampas hasta la plataforma sobre el lago.
    .complete -1096,1

step
    .isOnQuest 1096
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Sierra Espolón|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ziz Fizziks::4201|r
    .turnin -1096 >>Entrega «|cMC_WARN_Gerenzo Silbillave|r».
    .target Ziz Fizziks::4201

step
    .goto 1442,45.12,59.84
    >>|cMC_FRIENDLY_Tharm::4312|r
    .fp Sun Rock Retreat >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Tharm::4312

step
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Refugio Roca del Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campovento::11864|r
    .accept 6301 >>Acepta «|cMC_WARN_El ciclo del renacimiento|r».
    .target Tammra Windfield::11864

step
    .goto 1442,45.94,60.42
    >>|cMC_PICK_Refugio Roca del Sol|r (45.9, 60.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Braelyn Manofuego::4198|r
    .accept 1087 >>Acepta «|cMC_WARN_El legado de Cenarius|r».
    .target Braelyn Firehand::4198

step
    .goto 1442,47.20,61.16
    >>|cMC_PICK_Refugio Roca del Sol|r (47.2, 61.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ligaterra Maggram::11860|r
    .accept 6282 >>Acepta «|cMC_WARN_La ameneza de la arpías|r».
    .accept 86576 >>Acepta «|cMC_WARN_Los dijes Furia sangrienta|r».
    .target Maggran Earthbinder::11860

step
    .goto 1442,47.36,64.25
    >>|cMC_PICK_Refugio Roca del Sol|r (47.4, 64.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tsunaman::11862|r
    .accept 6393 >>Acepta «|cMC_WARN_Guerra elemental|r».
    .target Tsunaman::11862

step
    .goto 1442,47.47,62.13
    >>|cMC_FRIENDLY_Tabernero Jayka::7731|r
    .home 460 >>Fija aquí tu piedra de hogar.
    .target Innkeeper Jayka::7731

step
    .isOnQuest 6301
    .goto 1442,48.05,39.76
    >>Busca aquí: |cMC_LOOT_Semilla de Gaia|r.
    .complete -6301,1

step
    .isOnQuest 1087
    .goto 1442,37.45,13.14
    .mob Son of Cenarius::4057;Daughter of Cenarius::4053;Cenarion Botanist::4051 >>Objetivos en esta zona — |cMC_ENEMY_Hijo de Cenarius::4057|r, |cMC_ENEMY_Hija de Cenario::4053|r, |cMC_ENEMY_Botánico Cenarion::4051|r.
    .complete -1087,1
    .complete -1087,2
    .complete -1087,3

step
    .bindlocation 460,1
    .subzoneskip 460
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Usa la piedra de hogar para volver a la posada.

step
    .isOnQuest 1087
    .goto 1442,45.94,60.42
    >>|cMC_PICK_Refugio Roca del Sol|r (45.9, 60.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Braelyn Manofuego::4198|r
    .turnin -1087 >>Entrega «|cMC_WARN_El legado de Cenarius|r».
    .target Braelyn Firehand::4198

step
    .isOnQuest 6301
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Refugio Roca del Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campovento::11864|r
    .turnin -6301 >>Entrega «|cMC_WARN_El ciclo del renacimiento|r».
    .target Tammra Windfield::11864

step
    .isQuestTurnedIn 6301
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Refugio Roca del Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campovento::11864|r
    .accept 6381 >>Acepta «|cMC_WARN_Nueva vida|r».
    .target Tammra Windfield::11864

step
    .isOnQuest 6381,6282,86576,6393
    .goto 1442,33.36,64.99
    .mob Bloodfury Harpy::4022;Bloodfury Ambusher::4025;Bloodfury Slayer::4024;Bloodfury Roguefeather::4023;Rogue Flame Spirit::4036;Burning Ravager::4037;Bloodfury Windcaller::4026;Bloodfury Storm Witch::4027 >>Planta semillas en los montículos mientras eliminas arpías y elementales de fuego.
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
    >>|cMC_PICK_Refugio Roca del Sol|r (47.2, 64.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mor'rogal::11861|r
    .turnin -86576 >>Entrega «|cMC_WARN_Los dijes Furia sangrienta|r».
    .target Mor'rogal::11861

step
    .isOnQuest 6393
    .goto 1442,47.36,64.25
    >>|cMC_PICK_Refugio Roca del Sol|r (47.4, 64.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tsunaman::11862|r
    .turnin -6393 >>Entrega «|cMC_WARN_Guerra elemental|r».
    .target Tsunaman::11862

step
    .isOnQuest 6381
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Refugio Roca del Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campovento::11864|r
    .turnin -6381 >>Entrega «|cMC_WARN_Nueva vida|r».
    .target Tammra Windfield::11864

step
    .isOnQuest 6282
    .goto 1442,47.20,61.16
    >>|cMC_PICK_Refugio Roca del Sol|r (47.2, 61.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ligaterra Maggram::11860|r
    .turnin -6282 >>Entrega «|cMC_WARN_La ameneza de la arpías|r».
    .target Maggran Earthbinder::11860

step
    .isOnQuest 1068
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Los Baldíos|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Rompepedras::4049|r
    .turnin -1068 >>Entrega «|cMC_WARN_Las sierras XT:4 y XT:9|r».
    .target Seereth Stonebreak::4049
]===])
-- Sendas do Rio: parte 03
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 03 25–26 Puesto del Hachazo
#version 12
<< Horde
#displayname |cff929aab03|r || |cMC_WARN_25–26|r || Puesto del Hachazo
#groupdisplayname Clarofluvial · Horda
#next 04 26–28 Poblado Viento Libre

step
    .goto 1413,51.50,30.87
    >>|cMC_PICK_El Cruce|r (51.5, 30.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Thork::3429|r
    .accept 6541 >>Acepta «|cMC_WARN_Preséntate ante Kadrak|r».
    .target Thork::3429

step
    .isOnQuest 6541
    .goto 1413,48.12,5.42
    >>|cMC_PICK_Los Baldíos|r (48.1, 5.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kadrak::8582|r
    .turnin -6541 >>Entrega «|cMC_WARN_Preséntate ante Kadrak|r».
    .target Kadrak::8582

step
    .goto 1440,71.11,68.12
    >>|cMC_PICK_Vallefresno|r (71.1, 68.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kuray'bin::12867|r
    .accept 6503 >>Acepta «|cMC_WARN_Avanzada de Vallefresno|r».
    .target Kuray'bin::12867

step
    .isOnQuest 6503
    .goto 1440,71.80,74.63
    .mob Ashenvale Outrunner::12856 >>Busca a las exploradoras ocultas entre los árboles al sur del puesto.
    .complete -6503,1

step
    .isOnQuest 6503
    .goto 1440,71.11,68.12
    >>|cMC_PICK_Vallefresno|r (71.1, 68.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kuray'bin::12867|r
    .turnin -6503 >>Entrega «|cMC_WARN_Avanzada de Vallefresno|r».
    .target Kuray'bin::12867

step
    .goto 1440,73.18,61.59
    >>|cMC_FRIENDLY_Vhulgra::12616|r
    .fp Splintertree Post >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Vhulgra::12616

step
    .goto 1440,73.67,60.00
    >>|cMC_PICK_Puesto del Hachazo|r (73.7, 60.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mastok Sibilante::12737|r
    .accept 25 >>Acepta «|cMC_WARN_Paso del Espolón bloqueado|r».
    .target Mastok Wrilehiss::12737

step
    .goto 1440,73.06,61.48
    >>|cMC_PICK_Puesto del Hachazo|r (73.1, 61.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pixie::12724|r
    .accept 6441 >>Acepta «|cMC_WARN_Los cuernos de sátiro|r».
    .target Pixel::12724

step
    .isOnQuest 6441
    .goto 1440,66.87,54.45
    .mob Felmusk Satyr::3758;Felmusk Rogue::3759;Felmusk Felsworn::3762;Felmusk Shadowstalker::3763 >>|cMC_ENEMY_Sátiro Putredor::3758|r, |cMC_ENEMY_Pícaro Putredor::3759|r, |cMC_ENEMY_Jurapenas Putredor::3762|r, |cMC_ENEMY_Acechasombras Putredor::3763|r — botín: |cMC_LOOT_Cuernos de sátiro|r.
    .complete -6441,1

step
    .isOnQuest 25
    .goto 1440,49.36,69.85
    .mob Befouled Water Elemental::3917 >>Acaba con los elementales del lago y entra en el cenador de la isla para completar el reconocimiento.
    .complete -25,1
    .complete -25,2

step
    .goto 1440,49.00,70.00
    .mob Befouled Water Elemental::3917 >>|cMC_ENEMY_Elemental de agua podrida::3917|r
    .xp 25 >>Si aún no has llegado al nivel 25, consigue aquí la experiencia que te falte.

step
    .isOnQuest 25
    .goto 1440,73.67,60.00
    >>|cMC_PICK_Puesto del Hachazo|r (73.7, 60.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mastok Sibilante::12737|r
    .turnin -25 >>Entrega «|cMC_WARN_Paso del Espolón bloqueado|r».
    .target Mastok Wrilehiss::12737

step
    .isOnQuest 6441
    .goto 1440,73.06,61.48
    >>|cMC_PICK_Puesto del Hachazo|r (73.1, 61.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pixie::12724|r
    .turnin -6441 >>Entrega «|cMC_WARN_Los cuernos de sátiro|r».
    .target Pixel::12724

-- Compatibility ..
]===])
-- Sendas do Rio: parte 04
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 04 26–28 Poblado Viento Libre
#version 12
<< Horde
#displayname |cff929aab04|r || |cMC_WARN_26–28|r || Poblado Viento Libre
#groupdisplayname Clarofluvial · Horda
#next 05 28–31 El Desierto de Sal

step
    .goto 1413,44.45,59.15,35 >>Vuela desde el Puesto del Hachazo al Campamento Taurajo, vía El Cruce si hace falta. Sigue el Camino del Oro al sur hasta el elevador.

step
    .goto 1441,32.24,22.17
    >>|cMC_PICK_Las Mil Agujas|r (32.2, 22.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Valiente Lunasta::10079|r
    .accept 4542 >>Acepta «|cMC_WARN_Mensaje para el Poblado Viento Libre|r».
    .target Brave Moonhorn::10079

step
    .goto 1441,45.70,50.70,35 >>Baja en el Gran Elevador. Sigue el cañón hacia el sureste y sube en el elevador al Poblado Viento Libre.

step
    .isOnQuest 4542
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Poblado Viento Libre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigiarrisco Cuernolargo::10537|r
    .turnin -4542 >>Entrega «|cMC_WARN_Mensaje para el Poblado Viento Libre|r».
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,45.14,49.11
    >>|cMC_FRIENDLY_Nyse::4317|r
    .fp Freewind Post >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Nyse::4317

step
    .goto 1441,46.07,51.52
    >>|cMC_FRIENDLY_Tabernero Abeqwa::11116|r
    .home 484 >>Fija aquí tu piedra de hogar.
    .target Innkeeper Abeqwa::11116

step
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Poblado Viento Libre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigiarrisco Cuernolargo::10537|r
    .accept 4841 >>Acepta «|cMC_WARN_Apaciguar al centauro|r».
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Poblado Viento Libre|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Relampafauce::10539|r
    .accept 4821 >>Acepta «|cMC_WARN_Un huevo extraño|r».
    .target Hagar Lightninghoof::10539

step
    .goto 1441,44.93,48.92
    >>|cMC_PICK_Poblado Viento Libre|r (44.9, 48.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Elu::10377|r
    .accept 4767 >>Acepta «|cMC_WARN_Jinete del viento|r».
    .target Elu::10377

step
    .goto 1441,46.00,50.86
    >>|cMC_PICK_Poblado Viento Libre|r (46.0, 50.9)
    >>|cMC_PICK_Cartel de Se busca: Arnak Tótem Siniestro|r
    .accept 5147 >>Acepta «|cMC_WARN_SE BUSCA: Arnak Tótem Siniestro|r».

step
    .isOnQuest 4841
    .goto 1441,42.06,37.89
    .mob Galak Scout::4094;Galak Wrangler::4093;Galak Windchaser::4096 >>Objetivos en esta zona — |cMC_ENEMY_Explorador Galak::4094|r, |cMC_ENEMY_Vaquero Galak::4093|r, |cMC_ENEMY_Cazavientos Galak::4096|r.
    .complete -4841,1
    .complete -4841,2
    .complete -4841,3

step
    .isOnQuest 4821
    .goto 1441,52.34,55.25
    >>El huevo puede aparecer en varios nidos. Revisa el suelo junto a las agujas de roca.
    .complete -4821,1

step
    .isOnQuest 4821
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Poblado Viento Libre|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Relampafauce::10539|r
    .turnin -4821 >>Entrega «|cMC_WARN_Un huevo extraño|r».
    .target Hagar Lightninghoof::10539

step
    .isOnQuest 4841
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Poblado Viento Libre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigiarrisco Cuernolargo::10537|r
    .turnin -4841 >>Entrega «|cMC_WARN_Apaciguar al centauro|r».
    .target Cliffwatcher Longhorn::10537

step
    .isQuestTurnedIn 4821
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Poblado Viento Libre|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Relampafauce::10539|r
    .accept 4865 >>Acepta «|cMC_WARN_Venganza|r».
    .target Hagar Lightninghoof::10539

step
    .isQuestTurnedIn 4841
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Poblado Viento Libre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigiarrisco Cuernolargo::10537|r
    .accept 5064 >>Acepta «|cMC_WARN_Espiando a Tótem Siniestro|r».
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,31.50,36.60,35 >>Sube por las rampas de madera. Los puentes unen los tres cofres con documentos.

step
    .isOnQuest 5064
    .goto 1441,31.79,32.58
    >>Busca aquí: |cMC_LOOT_Nota secreta #1|r.
    .complete -5064,1

step
    .isOnQuest 5064
    .goto 1441,33.76,39.99
    >>Busca aquí: |cMC_LOOT_Nota secreta #2|r.
    .complete -5064,2

step
    .isOnQuest 5064
    .goto 1441,39.34,41.53
    >>Busca aquí: |cMC_LOOT_Nota secreta #3|r.
    .complete -5064,3

step
    .isOnQuest 5147
    .goto 1441,38.11,26.87
    .mob Arnak Grimtotem::10896 >>|cMC_ENEMY_Arnak Tótem Siniestro::10896|r — botín: |cMC_LOOT_Pezuña de Arnak|r.
    .complete -5147,1

step
    .isOnQuest 4865
    .goto 1441,21.54,32.35
    >>|cMC_PICK_Las Mil Agujas|r (21.5, 32.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Motega Pirocabello::10428|r
    .turnin -4865 >>Entrega «|cMC_WARN_Venganza|r».
    .target Motega Firemane::10428

step
    .isOnQuest 4767
    .goto 1441,11.83,33.18
    >>Sube por la senda a Nido Alto y busca huevos en los nidos de dracoleón.
    .complete -4767,1

step
    .bindlocation 484,1
    .subzoneskip 484
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Usa la piedra de hogar para volver a la posada.

step
    .isOnQuest 5064,5147
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Poblado Viento Libre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigiarrisco Cuernolargo::10537|r
    .turnin -5064 >>Entrega «|cMC_WARN_Espiando a Tótem Siniestro|r».
    .turnin -5147 >>Entrega «|cMC_WARN_SE BUSCA: Arnak Tótem Siniestro|r».
    .target Cliffwatcher Longhorn::10537

step
    .isOnQuest 4767
    .goto 1441,44.93,48.92
    >>|cMC_PICK_Poblado Viento Libre|r (44.9, 48.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Elu::10377|r
    .turnin -4767 >>Entrega «|cMC_WARN_Jinete del viento|r».
    .target Elu::10377

step
    .goto 1441,28.00,50.00
    .mob Screeching Harpy::4100;Screeching Roguefeather::4101 >>|cMC_ENEMY_Arpía estridente::4100|r, |cMC_ENEMY_Malapluma estridente::4101|r
    .xp 27 >>Si aún no has llegado al nivel 27, consigue aquí la experiencia que te falte.

step
    .goto 1441,46.21,51.51
    >>|cMC_PICK_Poblado Viento Libre|r (46.2, 51.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jandia::4877|r
    .accept 98070 >>Acepta «|cMC_WARN_Silenciar el chirrido|r».
    .accept 98069 >>Acepta «|cMC_WARN_Los suministros de Viento Libre robados|r».
    .target Jandia::4877

step
    .isOnQuest 98070,98069
    .goto 1441,26.58,53.40
    .mob Screeching Harpy::4100;Screeching Roguefeather::4101;Screeching Windcaller::4104 >>Recoge los suministros del suelo de la cueva mientras eliminas arpías. Atráelas en grupos pequeños desde la entrada.
    .complete -98070,1
    .complete -98070,2
    .complete -98070,3
    .complete -98069,1

step
    .isOnQuest 98070,98069
    .goto 1441,46.21,51.51
    >>|cMC_PICK_Poblado Viento Libre|r (46.2, 51.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jandia::4877|r
    .turnin -98070 >>Entrega «|cMC_WARN_Silenciar el chirrido|r».
    .turnin -98069 >>Entrega «|cMC_WARN_Los suministros de Viento Libre robados|r».
    .target Jandia::4877

step
    .goto 1441,41.00,37.00
    .mob Galak Scout::4094;Galak Windchaser::4096 >>|cMC_ENEMY_Explorador Galak::4094|r, |cMC_ENEMY_Cazavientos Galak::4096|r
    .xp 28 >>Si aún no has llegado al nivel 28, consigue aquí la experiencia que te falte.
]===])
-- Sendas do Rio: parte 05
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 05 28–31 El Desierto de Sal
#version 12
<< Horde
#displayname |cff929aab05|r || |cMC_WARN_28–31|r || El Desierto de Sal
#groupdisplayname Clarofluvial · Horda
#next 06 29–33 Molino Tarren y las laderas

step
    .goto 1441,77.80,77.30,35 >>Sigue el cañón hacia el este. Recoge las misiones del circuito antes de rodear el salar.

step
    .goto 1441,77.79,77.27
    >>|cMC_PICK_El Desierto de Sal|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Karbarbán::4452|r
    .accept 1110 >>Acepta «|cMC_WARN_Piezas de coches cohete|r».
    .target Kravel Koalbeard::4452

step
    .goto 1441,78.06,77.13
    >>|cMC_PICK_El Desierto de Sal|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fizzle Pernolatón::4454|r
    .accept 1104 >>Acepta «|cMC_WARN_Veneno de escórpidos salados|r».
    .target Fizzle Brassbolts::4454

step
    .goto 1441,78.14,77.12
    >>|cMC_PICK_El Desierto de Sal|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Wizzle Pernolatón::4453|r
    .accept 1105 >>Acepta «|cMC_WARN_Caparazones endurecidos|r».
    .target Wizzle Brassbolts::4453

step
    .xp <32,1
    .goto 1441,81.63,77.95
    >>|cMC_PICK_El Desierto de Sal|r (81.6, 78.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Maestro rastreador Zherin::4629|r
    .accept 1175 >>Acepta «|cMC_WARN_Un bache en la carretera|r».
    .target Trackmaster Zherin::4629

step
    .isOnQuest 1105
    .goto 1441,74.67,60.87
    .mob Sparkleshell Tortoise::4142 >>|cMC_ENEMY_Tortuga caparallante::4142|r — botín: |cMC_LOOT_Caparazón de tortuga endurecido|r.
    .complete -1105,1

step
    .isOnQuest 1175
    .goto 1441,75.49,57.37
    .mob Saltstone Basilisk::4147 >>Objetivos en esta zona — |cMC_ENEMY_Basilisco Gapo Salino::4147|r.
    .complete -1175,1

step
    .isOnQuest 1104
    .goto 1441,76.96,67.70
    .mob Scorpid Reaver::4140 >>|cMC_ENEMY_Atracador escórpido::4140|r — botín: |cMC_LOOT_Veneno de escórpido salado|r.
    .complete -1104,1

step
    .isOnQuest 1110
    .goto 1441,76.78,84.21
    >>Busca aquí: |cMC_LOOT_Partes de coche cohete|r.
    .complete -1110,1

step
    .isOnQuest 1104
    .goto 1441,78.06,77.13
    >>|cMC_PICK_El Desierto de Sal|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fizzle Pernolatón::4454|r
    .turnin -1104 >>Entrega «|cMC_WARN_Veneno de escórpidos salados|r».
    .target Fizzle Brassbolts::4454

step
    .isOnQuest 1105
    .goto 1441,78.14,77.12
    >>|cMC_PICK_El Desierto de Sal|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Wizzle Pernolatón::4453|r
    .turnin -1105 >>Entrega «|cMC_WARN_Caparazones endurecidos|r».
    .target Wizzle Brassbolts::4453

step
    .isOnQuest 1110
    .goto 1441,77.79,77.27
    >>|cMC_PICK_El Desierto de Sal|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Karbarbán::4452|r
    .turnin -1110 >>Entrega «|cMC_WARN_Piezas de coches cohete|r».
    .target Kravel Koalbeard::4452

step
    .goto 1441,76.00,63.00
    .mob Sparkleshell Tortoise::4142;Saltstone Basilisk::4147 >>|cMC_ENEMY_Tortuga caparallante::4142|r, |cMC_ENEMY_Basilisco Gapo Salino::4147|r
    .xp 29 >>Si aún no has llegado al nivel 29, consigue aquí la experiencia que te falte.

step
    .goto 1441,80.18,75.88
    >>|cMC_PICK_El Desierto de Sal|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pozík::4630|r
    .accept 1176 >>Acepta «|cMC_WARN_Menos peso|r».
    .target Pozzik::4630

step
    .isOnQuest 1176
    .goto 1441,84.20,70.73
    .mob Salt Flats Scavenger::4154;Salt Flats Vulture::4158 >>|cMC_ENEMY_Carroñero de los Llanos de Sal::4154|r, |cMC_ENEMY_Buitre de los Llanos de Sal::4158|r — botín: |cMC_LOOT_Hueso hueco de buitre|r.
    .complete -1176,1

step
    .isOnQuest 1175
    .goto 1441,79.00,88.61
    .mob Saltstone Crystalhide::4151;Saltstone Gazer::4150 >>Objetivos en esta zona — |cMC_ENEMY_Vitropiel Gapo Salino::4151|r, |cMC_ENEMY_Observador Gapo Salino::4150|r.
    .complete -1175,2
    .complete -1175,3

step
    .isOnQuest 1175
    .goto 1441,81.63,77.95
    >>|cMC_PICK_El Desierto de Sal|r (81.6, 78.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Maestro rastreador Zherin::4629|r
    .turnin -1175 >>Entrega «|cMC_WARN_Un bache en la carretera|r».
    .target Trackmaster Zherin::4629

step
    .isOnQuest 1176
    .goto 1441,80.18,75.88
    >>|cMC_PICK_El Desierto de Sal|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pozík::4630|r
    .turnin -1176 >>Entrega «|cMC_WARN_Menos peso|r».
    .target Pozzik::4630

step
    .isQuestTurnedIn 1176
    .goto 1441,80.18,75.88
    >>|cMC_PICK_El Desierto de Sal|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pozík::4630|r
    .accept 1178 >>Acepta «|cMC_WARN_Patrocinio goblin|r».
    .target Pozzik::4630

step
    .goto 1441,77.79,77.27
    >>|cMC_PICK_El Desierto de Sal|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Karbarbán::4452|r
    .accept 5762 >>Acepta «|cMC_WARN_Hemet Nesingwary|r».
    .target Kravel Koalbeard::4452

step
    .goto 1446,51.60,25.40,35 >>Cruza el paso del sur hasta Gadgetzan. Descubre el vuelo para el viaje posterior a Clarofluvial.

step
    .goto 1446,51.60,25.44
    >>|cMC_FRIENDLY_Bulkrek Puñofuria::7824|r
    .fp Gadgetzan >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Bulkrek Ragefist::7824

step
    .goto 1413,63.00,37.00,35 >>Vuela a Trinquete. Si falta la ruta directa, haz escala en Viento Libre o El Cruce.

step
    .isOnQuest 1178
    .goto 1413,62.68,36.23
    >>|cMC_PICK_Trinquete|r (62.7, 36.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gazlowe::3391|r
    .turnin -1178 >>Entrega «|cMC_WARN_Patrocinio goblin|r».
    .target Gazlowe::3391

step
    .isQuestTurnedIn 1178
    .goto 1413,62.68,36.23
    >>|cMC_PICK_Trinquete|r (62.7, 36.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gazlowe::3391|r
    .accept 1180 >>Acepta «|cMC_WARN_Apoyo al goblin|r».
    .target Gazlowe::3391
]===])
-- Sendas do Rio: parte 06
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 06 29–33 Molino Tarren y las laderas
#version 12
<< Horde
#displayname |cff929aab06|r || |cMC_WARN_29–33|r || Molino Tarren y las laderas
#groupdisplayname Clarofluvial · Horda
#next 07 33–34 Sentencia

step
    .goto 1454,45.10,63.90,35 >>Ve a Orgrimmar por Durotar o vuela si conoces la ruta.

step
    .goto 1454,45.12,63.89
    >>|cMC_FRIENDLY_Doras::3310|r
    .fp Orgrimmar >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Doras::3310
    .target Sorek::3354 >>|cMC_FRIENDLY_Sorek::3354|r (80.4, 32.4) · Si pasas por el instructor, revisa Revancha y Bloquear con escudo. << Warrior
    .target Zevrost::3326 >>|cMC_FRIENDLY_Zevrost::3326|r (48.5, 45.4) · Aprovecha para revisar Corrupción y Transfusión de vida. << Warlock
    .target Ormak Grimshot::3352 >>|cMC_FRIENDLY_Ormak Tirosiniestro::3352|r (66.0, 18.5) · Si tienes Disparo de puntería, revisa su rango y repón la munición de tu arma. << Hunter

step
    .goto 1411,51.00,13.90,35 >>A las afueras de Orgrimmar toma el zepelín a los Claros de Tirisfal y baja en la torre de Entrañas.

step
    .goto 1420,61.90,58.90,35 >>A las afueras de Orgrimmar toma el zepelín a los Claros de Tirisfal y baja en la torre de Entrañas.

step
    .goto 1458,63.25,48.56
    >>|cMC_FRIENDLY_Michael Garrett::4551|r
    .fp Undercity >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Michael Garrett::4551

step
    .goto 1421,45.00,42.00,35 >>Sigue la carretera al suroeste por Argénteos. En El Sepulcro, continúa hacia el sur.

step
    .goto 1421,45.62,42.60
    >>|cMC_FRIENDLY_Karos Razok::2226|r
    .fp The Sepulcher >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Karos Razok::2226

step
    .goto 1424,60.00,19.00,35 >>En Trabalomas, sigue la carretera al este y gira al norte hacia Molino Tarren.

step
    .goto 1424,60.14,18.62
    >>|cMC_FRIENDLY_Zarise::2389|r
    .fp Tarren Mill >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Zarise::2389

step
    .goto 1424,62.78,19.03
    >>|cMC_FRIENDLY_Tabernero Shay::2388|r
    .home 272 >>Fija aquí tu piedra de hogar.
    .target Innkeeper Shay::2388

step
    .maxlevel 29
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Molino Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Suma Ejecutora Darthalia::2215|r
    .accept 527 >>Acepta «|cMC_WARN_La batalla de Trabalomas|r».
    .target High Executor Darthalia::2215

step
    .maxlevel 29
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Molino Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticario Lydon::2216|r
    .accept 501 >>Acepta «|cMC_WARN_Elixir del dolor|r».
    .target Apothecary Lydon::2216

step
    .isOnQuest 501
    .goto 1424,42.52,40.36
    .mob Starving Mountain Lion::2384 >>|cMC_ENEMY_León montés hambriento::2384|r — botín: |cMC_LOOT_Sangre de león montés|r.
    .complete -501,1

step
    .isOnQuest 527
    .goto 1424,34.79,38.52
    .mob Hillsbrad Farmer::2266;Hillsbrad Farmhand::2360;Farmer Ray::232;Farmer Getz::2403 >>Objetivos en esta zona — |cMC_ENEMY_Granjero de Trabalomas::2266|r, |cMC_ENEMY_Mozo de labranza de Trabalomas::2360|r, |cMC_ENEMY_Granjero Ray::232|r, |cMC_ENEMY_Granjero Getz::2403|r.
    .complete -527,1
    .complete -527,2
    .complete -527,3
    .complete -527,4

step
    .isOnQuest 527
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Molino Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Suma Ejecutora Darthalia::2215|r
    .turnin -527 >>Entrega «|cMC_WARN_La batalla de Trabalomas|r».
    .target High Executor Darthalia::2215

step
    .isOnQuest 501
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Molino Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticario Lydon::2216|r
    .turnin -501 >>Entrega «|cMC_WARN_Elixir del dolor|r».
    .target Apothecary Lydon::2216

step
    .maxlevel 29
    .isQuestTurnedIn 527
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Molino Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Suma Ejecutora Darthalia::2215|r
    .accept 528 >>Acepta «|cMC_WARN_La batalla de Trabalomas|r».
    .target High Executor Darthalia::2215

step
    .isOnQuest 528
    .goto 1424,30.81,41.51
    .mob Hillsbrad Peasant::2267 >>Objetivos en esta zona — |cMC_ENEMY_Campesino de Trabalomas::2267|r.
    .complete -528,1

step
    .isOnQuest 528
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Molino Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Suma Ejecutora Darthalia::2215|r
    .turnin -528 >>Entrega «|cMC_WARN_La batalla de Trabalomas|r».
    .target High Executor Darthalia::2215

step
    .maxlevel 29
    .isQuestTurnedIn 528
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Molino Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Suma Ejecutora Darthalia::2215|r
    .accept 529 >>Acepta «|cMC_WARN_La batalla de Trabalomas|r».
    .target High Executor Darthalia::2215

step
    .isOnQuest 529
    .goto 1424,32.11,44.42
    .mob Blacksmith Verringtan::2404;Hillsbrad Apprentice Blacksmith::2265 >>Elimina a los herreros y recoge el cargamento de hierro dentro de la forja.
    .complete -529,1
    .complete -529,2
    .complete -529,3

step
    .isOnQuest 529
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Molino Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Suma Ejecutora Darthalia::2215|r
    .turnin -529 >>Entrega «|cMC_WARN_La batalla de Trabalomas|r».
    .target High Executor Darthalia::2215

step
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Molino Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticario Lydon::2216|r
    .accept 509 >>Acepta «|cMC_WARN_Elixir de agonía|r».
    .target Apothecary Lydon::2216

step
    .goto 1424,63.88,19.66
    >>|cMC_PICK_Molino Tarren|r (63.9, 19.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Novicio Thaivand::2429|r
    .accept 552 >>Acepta «|cMC_WARN_La venganza de Helcular|r».
    .target Novice Thaivand::2429

step
    .isOnQuest 509
    .goto 1424,63.78,61.69
    >>Busca aquí: |cMC_LOOT_Flores de Morrobarro|r.
    .complete -509,1

step
    .isOnQuest 509
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Molino Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticario Lydon::2216|r
    .turnin -509 >>Entrega «|cMC_WARN_Elixir de agonía|r».
    .target Apothecary Lydon::2216

step
    .isOnQuest 552
    .goto 1424,43.46,30.59
    .mob Cave Yeti::2248;Ferocious Yeti::2249 >>|cMC_ENEMY_Yeti de cuevas::2248|r, |cMC_ENEMY_Yeti feroz::2249|r — botín: |cMC_LOOT_Vara de Helcular|r.
    .complete -552,1

step
    .isOnQuest 552
    .goto 1424,63.88,19.66
    >>|cMC_PICK_Molino Tarren|r (63.9, 19.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Novicio Thaivand::2429|r
    .turnin -552 >>Entrega «|cMC_WARN_La venganza de Helcular|r».
    .target Novice Thaivand::2429

step
    .goto 1424,44.00,30.00
    .mob Cave Yeti::2248;Ferocious Yeti::2249 >>|cMC_ENEMY_Yeti de cuevas::2248|r, |cMC_ENEMY_Yeti feroz::2249|r
    .xp 30 >>Si aún no has llegado al nivel 30, consigue aquí la experiencia que te falte.

step
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Molino Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigilante Bel'varil::2437|r
    .accept 556 >>Acepta «|cMC_WARN_Muestras de piedra|r».
    .target Keeper Bel'varil::2437

step
    .goto 1424,61.87,19.57
    >>|cMC_PICK_Molino Tarren|r (61.9, 19.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tallow::2770|r
    .accept 676 >>Acepta «|cMC_WARN_La Sentencia|r».
    .target Tallow::2770

step
    .goto 1424,61.60,20.85
    >>|cMC_PICK_Molino Tarren|r (61.6, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Magus Wordeen Vacuamirada::2410|r
    .accept 544 >>Acepta «|cMC_WARN_Colarse en la cárcel|r».
    .target Magus Wordeen Voidglare::2410

step
    .isOnQuest 556,544
    .goto 1416,19.00,84.35
    .mob Dalaran Shield Guard::2271;Dalaran Theurgist::2272;Ricter::2411;Alina::2412;Dermot::2413;Kegan Darkmar::2414 >>Busca a los cuatro prisioneros en los edificios del campo. Recoge las fichas de los guardias de Dalaran por el camino.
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
    .hs >>Usa la piedra de hogar para volver a la posada.

step
    .isOnQuest 556
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Molino Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigilante Bel'varil::2437|r
    .turnin -556 >>Entrega «|cMC_WARN_Muestras de piedra|r».
    .target Keeper Bel'varil::2437

step
    .isOnQuest 544
    .goto 1424,61.60,20.85
    >>|cMC_PICK_Molino Tarren|r (61.6, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Magus Wordeen Vacuamirada::2410|r
    .turnin -544 >>Entrega «|cMC_WARN_Colarse en la cárcel|r».
    .target Magus Wordeen Voidglare::2410

step
    .isQuestTurnedIn 556
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Molino Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigilante Bel'varil::2437|r
    .accept 557 >>Acepta «|cMC_WARN_Brazales de vínculo|r».
    .target Keeper Bel'varil::2437

step
    .isOnQuest 557
    .goto 1416,19.26,73.50
    .mob Elemental Slave::2359 >>|cMC_ENEMY_Esclavo elemental::2359|r — botín: |cMC_LOOT_Brazales de Vínculo de Tierra|r.
    .complete -557,1

step
    .isOnQuest 557
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Molino Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigilante Bel'varil::2437|r
    .turnin -557 >>Entrega «|cMC_WARN_Brazales de vínculo|r».
    .target Keeper Bel'varil::2437

step
    .isOnQuest 676
    .goto 1417,34.55,47.65
    .mob Boulderfist Ogre::2562;Boulderfist Enforcer::2564 >>Objetivos en esta zona — |cMC_ENEMY_Ogro Puño de Roca::2562|r, |cMC_ENEMY_Déspota Puño de Roca::2564|r.
    .complete -676,1
    .complete -676,2
]===])
-- Sendas do Rio: parte 07
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 07 33–34 Sentencia
#version 12
<< Horde
#displayname |cff929aab07|r || |cMC_WARN_33–34|r || Sentencia
#groupdisplayname Clarofluvial · Horda
#next 08 34–35 Grom'gol y el campamento de cazadores

step
    .goto 1417,73.02,32.70
    >>|cMC_FRIENDLY_Urda::2851|r
    .fp Hammerfall >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Urda::2851

step
    .isOnQuest 676
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Sentencia|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Bombo Vil::2771|r
    .turnin -676 >>Entrega «|cMC_WARN_La Sentencia|r».
    .target Drum Fel::2771

step
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Sentencia|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 655 >>Acepta «|cMC_WARN_Sentencia|r».
    .target Gor'mul::2792

step
    .isOnQuest 655
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -655 >>Entrega «|cMC_WARN_Sentencia|r».
    .target Tor'gan::2706

step
    .isQuestTurnedIn 655
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 672 >>Acepta «|cMC_WARN_El despertar de los espíritus|r».
    .target Tor'gan::2706

step
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 671 >>Acepta «|cMC_WARN_Magia demoníaca|r».
    .target Tor'gan::2706

step
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Sentencia|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Bombo Vil::2771|r
    .accept 677 >>Acepta «|cMC_WARN_Un llamamiento a las armas|r».
    .target Drum Fel::2771

step
    .goto 1417,73.41,36.89
    >>|cMC_PICK_Sentencia|r (73.4, 36.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Doctor Gregory Víctor::12920|r
    .accept 97539 >>Acepta «|cMC_WARN_Suturas sedosas|r».
    .target Doctor Gregory Victor::12920

step
    .isOnQuest 672,97539
    .goto 1417,46.56,36.74
    .mob Highland Strider::2559;Highland Thrasher::2560;Plains Creeper::2563;Giant Plains Creeper::2565 >>Recoge ojos de raptor y seda de araña en la misma vuelta.
    .complete -672,1
    .complete -97539,1

step
    .isOnQuest 671
    .goto 1417,32.11,30.91
    .mob Syndicate Highwayman::2586;Syndicate Pathstalker::2587;Syndicate Mercenary::2589 >>|cMC_ENEMY_Bandolero del Sindicato::2586|r, |cMC_ENEMY_Acechacaminos de la Hermandad::2587|r, |cMC_ENEMY_Mercenario de la Hermandad::2589|r — botín: |cMC_LOOT_Amuleto de Petrosangre|r.
    .complete -671,1

step
    .isOnQuest 672,671
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -672 >>Entrega «|cMC_WARN_El despertar de los espíritus|r».
    .turnin -671 >>Entrega «|cMC_WARN_Magia demoníaca|r».
    .target Tor'gan::2706

step
    .isOnQuest 97539
    .goto 1417,73.41,36.89
    >>|cMC_PICK_Sentencia|r (73.4, 36.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Doctor Gregory Víctor::12920|r
    .turnin -97539 >>Entrega «|cMC_WARN_Suturas sedosas|r».
    .target Doctor Gregory Victor::12920

step
    .isQuestTurnedIn 672
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 674 >>Acepta «|cMC_WARN_El despertar de los espíritus|r».
    .target Tor'gan::2706

step
    .isOnQuest 674
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Sentencia|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .turnin -674 >>Entrega «|cMC_WARN_El despertar de los espíritus|r».
    .target Gor'mul::2792

step
    .isQuestTurnedIn 674
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Sentencia|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 675 >>Acepta «|cMC_WARN_El despertar de los espíritus|r».
    .target Gor'mul::2792

step
    .isOnQuest 675
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -675 >>Entrega «|cMC_WARN_El despertar de los espíritus|r».
    .target Tor'gan::2706

step
    .isQuestTurnedIn 675
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 701 >>Acepta «|cMC_WARN_La astucia del raptor|r».
    .target Tor'gan::2706

step
    .isOnQuest 701
    .goto 1417,50.38,67.50
    .mob Highland Fleshstalker::2561 >>|cMC_ENEMY_Acechacarne de las Tierras Altas::2561|r — botín: |cMC_LOOT_Corazón de raptor|r.
    .complete -701,1

step
    .isOnQuest 677
    .goto 1417,67.08,70.15
    .mob Witherbark Axe Thrower::2554;Witherbark Headhunter::2556;Witherbark Witch Doctor::2555 >>Objetivos en esta zona — |cMC_ENEMY_Lanzahachas Secacorteza::2554|r, |cMC_ENEMY_Rebanacabezas Secacorteza::2556|r, |cMC_ENEMY_Médico brujo Secacorteza::2555|r.
    .complete -677,1
    .complete -677,2
    .complete -677,3

step
    .isOnQuest 701
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -701 >>Entrega «|cMC_WARN_La astucia del raptor|r».
    .target Tor'gan::2706

step
    .isOnQuest 677
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Sentencia|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Bombo Vil::2771|r
    .turnin -677 >>Entrega «|cMC_WARN_Un llamamiento a las armas|r».
    .target Drum Fel::2771

step
    .isQuestTurnedIn 701
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 702 >>Acepta «|cMC_WARN_La astucia del raptor|r».
    .target Tor'gan::2706

step
    .isOnQuest 702
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Sentencia|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .turnin -702 >>Entrega «|cMC_WARN_La astucia del raptor|r».
    .target Gor'mul::2792

step
    .isQuestTurnedIn 702
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Sentencia|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 847 >>Acepta «|cMC_WARN_La astucia del raptor|r».
    .target Gor'mul::2792

step
    .isOnQuest 847
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Sentencia|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -847 >>Entrega «|cMC_WARN_La astucia del raptor|r».
    .target Tor'gan::2706

step
    .goto 1417,55.00,69.00
    .mob Highland Fleshstalker::2561;Witherbark Axe Thrower::2554 >>|cMC_ENEMY_Acechacarne de las Tierras Altas::2561|r, |cMC_ENEMY_Lanzahachas Secacorteza::2554|r
    .xp 33 >>Si aún no has llegado al nivel 33, consigue aquí la experiencia que te falte.

-- Compatibility ..
]===])
-- Sendas do Rio: parte 08
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 08 34–35 Grom'gol y el campamento de cazadores
#version 12
<< Horde
#displayname |cff929aab08|r || |cMC_WARN_34–35|r || Grom'gol y el campamento de cazadores
#groupdisplayname Clarofluvial · Horda
#next 09 35–36 Bahía del Botín

step
    .goto 1420,61.90,58.90,35 >>Regresa a la torre de zepelines de Entrañas. Aprovecha los vuelos que conozcas.

step
    .goto 1434,32.00,29.00,35 >>Toma el zepelín a Grom'gol y baja en el campamento de la Horda en la costa occidental de Tuercespina.

step
    .goto 1434,32.54,29.35
    >>|cMC_FRIENDLY_Thysta::1387|r
    .fp Grom'gol >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Thysta::1387

step
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .accept 568 >>Acepta «|cMC_WARN_La defensa de Grom'gol|r».
    .target Commander Aggro'gosh::2464

step
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .accept 581 >>Acepta «|cMC_WARN_Caza para Yenniku|r».
    .target Nimboya::2497

step
    .goto 1434,32.27,27.71
    >>|cMC_PICK_Grom'gol|r (32.3, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kin'weelay::2519|r
    .accept 596 >>Acepta «|cMC_WARN_Collares de huesos sangrientos|r».
    .target Kin'weelay::2519

step
    .goto 1434,27.00,77.00,35 >>Sigue la carretera principal al sur hasta Bahía del Botín y entra por el túnel.

step
    .goto 1434,26.87,77.10
    >>|cMC_FRIENDLY_Gringer::2858|r
    .fp Booty Bay >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Gringer::2858

step
    .goto 1434,27.04,77.31
    >>|cMC_FRIENDLY_Tabernero Skindle::6807|r
    .home 35 >>Fija aquí tu piedra de hogar.
    .target Innkeeper Skindle::6807

step
    .isOnQuest 1180
    .goto 1434,26.35,73.56
    >>|cMC_PICK_Bahía del Botín|r (26.4, 73.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jefe de embarcadero Lozgil::4631|r
    .turnin -1180 >>Entrega «|cMC_WARN_Apoyo al goblin|r».
    .target Wharfmaster Lozgil::4631

step
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Bahía del Botín|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .accept 189 >>Acepta «|cMC_WARN_Orejas de Sangrapellejo|r».
    .target Kebok::737

step
    .goto 1434,27.12,77.21
    >>|cMC_PICK_Bahía del Botín|r (27.1, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Loquillo Pinchabujas::2498|r
    .accept 605 >>Acepta «|cMC_WARN_Fragmentos de cristales canto azules|r».
    .target Crank Fizzlebub::2498

step
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Bahía del Botín|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .accept 213 >>Acepta «|cMC_WARN_OPA hostil|r».
    .target Kebok::737

step
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Bahía del Botín|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .accept 575 >>Acepta «|cMC_WARN_La oferta y la demanda|r».
    .target Drizzlik::2495

step
    .goto 1434,26.95,77.21
    >>|cMC_PICK_Bahía del Botín|r (26.9, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krazek::773|r
    .accept 201 >>Acepta «|cMC_WARN_Investiga el campamento|r».
    .target Krazek::773

step
    .goto 1434,32.00,29.00,35 >>Vuela a Grom'gol y sigue el río hacia el norte hasta el campamento de cazadores.

step
    .isOnQuest 201
    .goto 1434,35.65,10.59
    >>Sigue el río hasta las tiendas de los cazadores y entra en el campamento.
    .complete -201,1

step
    .goto 1434,35.66,10.53
    >>|cMC_PICK_Campamento de cazadores|r (35.7, 10.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Barnil Jarropetra::716|r
    .accept 583 >>Acepta «|cMC_WARN_Bienvenido a la jungla|r».
    .target Barnil Stonepot::716

step
    .isOnQuest 5762,583
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Campamento de cazadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .turnin -5762 >>Entrega «|cMC_WARN_Hemet Nesingwary|r».
    .turnin -583 >>Entrega «|cMC_WARN_Bienvenido a la jungla|r».
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 583
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Campamento de cazadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .accept 185 >>Acepta «|cMC_WARN_Domina el tigre|r».
    .target Ajeck Rouack::717

step
    .isQuestTurnedIn 583
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Campamento de cazadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 190 >>Acepta «|cMC_WARN_Domina la pantera|r».
    .target Sir S. J. Erlgadin::718

step
    .isQuestTurnedIn 583
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Campamento de cazadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .accept 194 >>Acepta «|cMC_WARN_Domina el raptor|r».
    .target Hemet Nesingwary::715

step
    .isOnQuest 185,190
    .goto 1434,34.07,11.33
    .mob Young Stranglethorn Tiger::681;Young Panther::683 >>Objetivos en esta zona — |cMC_ENEMY_Tigre joven de Tuercespina::681|r, |cMC_ENEMY_Pantera joven::683|r.
    .complete -185,1
    .complete -190,1

step
    .isOnQuest 575
    .goto 1434,38.72,11.32
    .mob River Crocolisk::1150 >>|cMC_ENEMY_Crocolisco fluvial::1150|r — botín: |cMC_LOOT_Piel de crocolisco de río grande|r.
    .complete -575,1

step
    .isOnQuest 605
    .goto 1434,33.67,6.36
    .mob Stone Maw Basilisk::688 >>|cMC_ENEMY_Basilisco Morropietra::688|r — botín: |cMC_LOOT_Fragmento de cristal canto|r.
    .complete -605,1

step
    .isOnQuest 194
    .goto 1434,24.76,16.07
    .mob Stranglethorn Raptor::685 >>Objetivos en esta zona — |cMC_ENEMY_Raptor de Tuercespina::685|r.
    .complete -194,1

step
    .isOnQuest 581,596,189
    .goto 1434,28.81,19.95
    .mob Bloodscalp Warrior::587;Bloodscalp Axe Thrower::694;Bloodscalp Shaman::697 >>Despoja a cada trol del campamento para reunir colmillos, collares y orejas.
    .complete -581,1
    .complete -596,1
    .complete -189,1

step
    .isOnQuest 581
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .turnin -581 >>Entrega «|cMC_WARN_Caza para Yenniku|r».
    .target Nimboya::2497

step
    .isOnQuest 596
    .goto 1434,32.27,27.71
    >>|cMC_PICK_Grom'gol|r (32.3, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kin'weelay::2519|r
    .turnin -596 >>Entrega «|cMC_WARN_Collares de huesos sangrientos|r».
    .target Kin'weelay::2519

step
    .isQuestTurnedIn 581
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .accept 582 >>Acepta «|cMC_WARN_Caza cabezas|r».
    .target Nimboya::2497

step
    .isOnQuest 185
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Campamento de cazadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .turnin -185 >>Entrega «|cMC_WARN_Domina el tigre|r».
    .target Ajeck Rouack::717

step
    .isOnQuest 190
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Campamento de cazadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin -190 >>Entrega «|cMC_WARN_Domina la pantera|r».
    .target Sir S. J. Erlgadin::718

step
    .isOnQuest 194
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Campamento de cazadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .turnin -194 >>Entrega «|cMC_WARN_Domina el raptor|r».
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 185
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Campamento de cazadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .accept 186 >>Acepta «|cMC_WARN_Domina el tigre|r».
    .target Ajeck Rouack::717

step
    .isQuestTurnedIn 190
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Campamento de cazadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .accept 191 >>Acepta «|cMC_WARN_Domina la pantera|r».
    .target Sir S. J. Erlgadin::718

step
    .isQuestTurnedIn 194
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Campamento de cazadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .accept 195 >>Acepta «|cMC_WARN_Domina el raptor|r».
    .target Hemet Nesingwary::715

step
    .isOnQuest 186,191
    .goto 1434,28.36,13.43
    .mob Stranglethorn Tiger::682;Panther::736 >>Objetivos en esta zona — |cMC_ENEMY_Tigre de Tuercespina::682|r, |cMC_ENEMY_Pantera::736|r.
    .complete -186,1
    .complete -191,1

step
    .isOnQuest 582
    .goto 1434,23.21,10.85
    .mob Bloodscalp Headhunter::671 >>|cMC_ENEMY_Rebanacabezas Cabellesangre::671|r — botín: |cMC_LOOT_Cabeza reducida|r.
    .complete -582,1

step
    .isOnQuest 568,195
    .goto 1434,38.10,27.02
    .mob Lashtail Raptor::686 >>Objetivos en esta zona — |cMC_ENEMY_Raptor colazote::686|r.
    .complete -568,1
    .complete -195,1

step
    .isOnQuest 568
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .turnin -568 >>Entrega «|cMC_WARN_La defensa de Grom'gol|r».
    .target Commander Aggro'gosh::2464

step
    .isOnQuest 582
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .turnin -582 >>Entrega «|cMC_WARN_Caza cabezas|r».
    .target Nimboya::2497

step
    .isQuestTurnedIn 568
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .accept 569 >>Acepta «|cMC_WARN_La defensa de Grom'gol|r».
    .target Commander Aggro'gosh::2464

step
    .goto 1434,32.77,28.43
    >>|cMC_PICK_Grom'gol|r (32.8, 28.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gemmil::269166|r
    .accept 97453 >>Acepta «|cMC_WARN_Mala hierba segada|r».
    .target Gemmil::269166

step
    .isOnQuest 97453
    .goto 1434,34.41,30.73
    .mob Carnivorous Weed::269175 >>Objetivos en esta zona — |cMC_ENEMY_Hierba carnívora::269175|r.
    .complete -97453,1

step
    .isOnQuest 569
    .goto 1434,37.49,31.04
    .mob Mosh'Ogg Brute::1142;Mosh'Ogg Witch Doctor::1144 >>Objetivos en esta zona — |cMC_ENEMY_Tosco Mosh'Ogg::1142|r, |cMC_ENEMY_Médico brujo Mosh'Ogg::1144|r.
    .complete -569,1
    .complete -569,2

step
    .isOnQuest 97453
    .goto 1434,32.70,29.23
    >>|cMC_PICK_Grom'gol|r (32.7, 29.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nerrist::1148|r
    .turnin -97453 >>Entrega «|cMC_WARN_Mala hierba segada|r».
    .target Nerrist::1148

step
    .isOnQuest 569
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .turnin -569 >>Entrega «|cMC_WARN_La defensa de Grom'gol|r».
    .target Commander Aggro'gosh::2464

step
    .isOnQuest 186
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Campamento de cazadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .turnin -186 >>Entrega «|cMC_WARN_Domina el tigre|r».
    .target Ajeck Rouack::717

step
    .isOnQuest 191
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Campamento de cazadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .turnin -191 >>Entrega «|cMC_WARN_Domina la pantera|r».
    .target Sir S. J. Erlgadin::718

step
    .isOnQuest 195
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Campamento de cazadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hemet Nesingwary::715|r
    .turnin -195 >>Entrega «|cMC_WARN_Domina el raptor|r».
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 186
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Campamento de cazadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .accept 187 >>Acepta «|cMC_WARN_Domina el tigre|r».
    .target Ajeck Rouack::717

step
    .isOnQuest 187
    .goto 1434,35.02,19.20
    .mob Elder Stranglethorn Tiger::1085 >>Objetivos en esta zona — |cMC_ENEMY_Tigre de Tuercespina mayor::1085|r.
    .complete -187,1

step
    .isOnQuest 187
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Campamento de cazadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Ajeck Rouack::717|r
    .turnin -187 >>Entrega «|cMC_WARN_Domina el tigre|r».
    .target Ajeck Rouack::717

-- Compatibility ..
]===])
-- Sendas do Rio: parte 09
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 09 35–36 Bahía del Botín
#version 12
<< Horde
#displayname |cff929aab09|r || |cMC_WARN_35–36|r || Bahía del Botín
#groupdisplayname Clarofluvial · Horda
#next 10 36–38 Camino a Rog'mar

step
    .isOnQuest 213
    .goto 1434,45.17,20.36
    .mob Venture Co. Geologist::1096 >>|cMC_ENEMY_Geólogo de Ventura y Cía.|r — botín: |cMC_LOOT_Cristal caído|r.
    .complete -213,1

step
    .bindlocation 35,1
    .subzoneskip 35
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Usa la piedra de hogar para volver a la posada.

step
    .isOnQuest 575
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Bahía del Botín|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .turnin -575 >>Entrega «|cMC_WARN_La oferta y la demanda|r».
    .target Drizzlik::2495

step
    .isOnQuest 605
    .goto 1434,27.12,77.21
    >>|cMC_PICK_Bahía del Botín|r (27.1, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Loquillo Pinchabujas::2498|r
    .turnin -605 >>Entrega «|cMC_WARN_Fragmentos de cristales canto azules|r».
    .target Crank Fizzlebub::2498

step
    .isOnQuest 213,189
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Bahía del Botín|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .turnin -213 >>Entrega «|cMC_WARN_OPA hostil|r».
    .turnin -189 >>Entrega «|cMC_WARN_Orejas de Sangrapellejo|r».
    .target Kebok::737

step
    .isOnQuest 201
    .goto 1434,26.95,77.21
    >>|cMC_PICK_Bahía del Botín|r (26.9, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krazek::773|r
    .turnin -201 >>Entrega «|cMC_WARN_Investiga el campamento|r».
    .target Krazek::773

step
    .isQuestTurnedIn 575
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Bahía del Botín|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .accept 577 >>Acepta «|cMC_WARN_Hay que ensamblar|r».
    .target Drizzlik::2495

step
    .isOnQuest 577
    .goto 1434,38.64,29.79
    .mob Snapjaw Crocolisk::1152 >>|cMC_ENEMY_Crocolisco Quijaforte::1152|r — botín: |cMC_LOOT_Piel de crocolisco Quijaforte|r.
    .complete -577,1

step
    .goto 1434,38.00,30.00
    .mob Snapjaw Crocolisk::1152;Lashtail Raptor::686 >>|cMC_ENEMY_Crocolisco Quijaforte::1152|r, |cMC_ENEMY_Raptor colazote::686|r
    .xp 36 >>Si aún no has llegado al nivel 36, consigue aquí la experiencia que te falte.
]===])
-- Sendas do Rio: parte 10
MagraoRegisterGuide("es", [===[#forever
#group Clarofluvial · Horda esES
#subgroup 20–38 · Horda
#name 10 36–38 Camino a Rog'mar
#version 12
<< Horde
#displayname |cff929aab10|r || |cMC_WARN_36–38|r || Camino a Rog'mar
#groupdisplayname Clarofluvial · Horda

step
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .accept 95141 >>Acepta «|cMC_WARN_Informar en Rog'mar|r».
    .target Commander Aggro'gosh::2464

step
    .bindlocation 35,1
    .subzoneskip 35
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Usa la piedra de hogar para volver a la posada.

step
    .isOnQuest 577
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Bahía del Botín|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .turnin -577 >>Entrega «|cMC_WARN_Hay que ensamblar|r».
    .target Drizzlik::2495

step
    .goto 1413,63.00,38.00,35 >>Toma el barco de Bahía del Botín a Trinquete. Desembarca en Los Baldíos.

step
    .goto 1446,68.60,23.00,35 >>Vuela a Gadgetzan. Sigue el camino al este hasta Puerto Bonvapor y embarca hacia Clarofluvial.

step
    .goto 2548,80.60,54.60,35 >>Desembarca cuando el barco atraque en Puerto Polvofusil.

step
    .goto 2548,59.60,45.10,35 >>Sal del puerto por la carretera oeste y síguela hasta Rog'mar.

step
    .goto 2548,59.58,45.09
    >>|cMC_FRIENDLY_Grakna::255993|r
    .fp Rog'mar >>Habla con el maestro de vuelo para descubrir la ruta.
    .target Grakna::255993

step
    .isOnQuest 95141
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -95141 >>Entrega «|cMC_WARN_Informar en Rog'mar|r».
    .target Krom'rosh::256418

step
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 93786 >>Acepta «|cMC_WARN_Un mensaje sangriento|r».
    .accept 93787 >>Acepta «|cMC_WARN_Botín en la granja|r».
    .target Krom'rosh::256418

step
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinoscura::256657|r
    .accept 93788 >>Acepta «|cMC_WARN_Hojas prestadas|r».
    .target Kreza Darkthorn::256657

step
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .accept 96107 >>Acepta «|cMC_WARN_Plumas letales|r».
    .target Neza Bloodsnout::258031

step
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .accept 95951 >>Acepta «|cMC_WARN_Afila y afloja|r».
    .target Tan'jani::263190

step
    .isOnQuest 96107
    .goto 2548,65.28,58.14
    .mob Low Plains Buzzard::263343 >>|cMC_ENEMY_Águila ratonera de las llanuras bajas::263343|r — botín: |cMC_LOOT_Pluma de águila ratonera de las llanuras|r.
    .complete -96107,1

step
    .goto 2548,61.65,58.82
    >>|cMC_PICK_Clarofluvial|r (61.6, 58.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cadáver picoteado::263316|r
    .accept 96103 >>Acepta «|cMC_WARN_Un festín para los buitres|r».
    .target Picked Carcass::263316

step
    .isOnQuest 93786,93787
    .goto 2548,45.98,80.87
    .mob Meadowsbrook Farmhand::256383 >>Recoge sacos de pienso en la granja mientras acabas con los jornaleros.
    .complete -93786,1
    .complete -93787,1

step
    .isOnQuest 93788,95951
    .goto 2548,41.19,62.91
    .mob Turner's Mill Lumberjack::256434 >>Quítales las hachas a los leñadores. Recoge haces de madera de las pilas y úsalos para tallar veinte lanzas.
    .use 271629
    .complete -93788,1
    .complete -95951,1

step
    .isOnQuest 93786,93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -93786 >>Entrega «|cMC_WARN_Un mensaje sangriento|r».
    .turnin -93787 >>Entrega «|cMC_WARN_Botín en la granja|r».
    .target Krom'rosh::256418

step
    .isOnQuest 93788
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinoscura::256657|r
    .turnin -93788 >>Entrega «|cMC_WARN_Hojas prestadas|r».
    .target Kreza Darkthorn::256657

step
    .isOnQuest 96107,96103
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .turnin -96107 >>Entrega «|cMC_WARN_Plumas letales|r».
    .turnin -96103 >>Entrega «|cMC_WARN_Un festín para los buitres|r».
    .target Neza Bloodsnout::258031

step
    .isOnQuest 95951
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .turnin -95951 >>Entrega «|cMC_WARN_Afila y afloja|r».
    .target Tan'jani::263190

step
    .isQuestTurnedIn 93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 94480 >>Acepta «|cMC_WARN_Un regalo de nuestros enemigos|r».
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 93786
    .isQuestTurnedIn 93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 94483 >>Acepta «|cMC_WARN_Que vean cómo se hace|r».
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 96103
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .accept 96104 >>Acepta «|cMC_WARN_La canción del zancaalta|r».
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 96107
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .accept 96108 >>Acepta «|cMC_WARN_Puntas envenenadas|r».
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 95951
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .accept 95955 >>Acepta «|cMC_WARN_Pínchaloh|r».
    .target Tan'jani::263190

step
    .isQuestTurnedIn 93788
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinoscura::256657|r
    .accept 93976 >>Acepta «|cMC_WARN_La comerciante goblin|r».
    .target Kreza Darkthorn::256657

step
    .isOnQuest 94480
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .turnin -94480 >>Entrega «|cMC_WARN_Un regalo de nuestros enemigos|r».
    .target Gorg::256655

step
    .isQuestTurnedIn 94480
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .accept 94481 >>Acepta «|cMC_WARN_Un chute de energía|r».
    .target Gorg::256655

step
    .isOnQuest 94481
    .goto 2548,59.79,29.71
    .target Rog'mar Trainee::256749 >>Selecciona a un recluta en el campo de instrucción y sírvele el plato «|cMC_LOOT_Estofado suculento|r».
    .use 265066
    .complete -94481,1

step
    .isOnQuest 94481
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .turnin -94481 >>Entrega «|cMC_WARN_Un chute de energía|r».
    .target Gorg::256655

step
    .isOnQuest 93976
    .goto 2548,77.10,52.90
    >>|cMC_PICK_Puerto Polvofusil|r (77.1, 52.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Friz Chispachás::255897|r
    .turnin -93976 >>Entrega «|cMC_WARN_La comerciante goblin|r».
    .target Friz Frazzlespark::255897

step
    .goto 2548,77.10,52.90
    >>|cMC_PICK_Puerto Polvofusil|r (77.1, 52.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Friz Chispachás::255897|r
    .accept 95062 >>Acepta «|cMC_WARN_La caja de Friz Chispachás|r».
    .target Friz Frazzlespark::255897

step
    .goto 2548,79.02,54.20
    >>|cMC_PICK_Puerto Polvofusil|r (79.0, 54.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fimbo Grasas::259962|r
    .accept 95121 >>Acepta «|cMC_WARN_El sabor del mar|r».
    .target Fimbo Greasemitz::259962

step
    .isOnQuest 95121
    .goto 2548,73.22,61.93
    .mob Murloc Oracle::255898;Murloc Tideskimmer::255899;Sand Crawler::255901 >>|cMC_ENEMY_Oráculo múrloc::255898|r, |cMC_ENEMY_Flotamareas múrloc::255899|r, |cMC_ENEMY_Reptador de la arena::255901|r — botín: |cMC_LOOT_Ojo de múrloc Aguasalada|r, |cMC_LOOT_Carne de reptador de la arena|r.
    .complete -95121,1
    .complete -95121,2

step
    .isOnQuest 95121
    .goto 2548,79.02,54.20
    >>|cMC_PICK_Puerto Polvofusil|r (79.0, 54.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fimbo Grasas::259962|r
    .turnin -95121 >>Entrega «|cMC_WARN_El sabor del mar|r».
    .target Fimbo Greasemitz::259962

step
    .isOnQuest 96104,96108
    .goto 2548,63.91,47.85
    .mob Roving Tallstrider::263348;Glade Viper::263307 >>|cMC_ENEMY_Zancaalta itinerante::263348|r, |cMC_ENEMY_Víbora del claro::263307|r — botín: |cMC_LOOT_Pico de zancudo intacto|r, |cMC_LOOT_Veneno de víbora del claro|r.
    .complete -96104,1
    .complete -96108,1

step
    .isOnQuest 96104,96108
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .turnin -96104 >>Entrega «|cMC_WARN_La canción del zancaalta|r».
    .turnin -96108 >>Entrega «|cMC_WARN_Puntas envenenadas|r».
    .target Neza Bloodsnout::258031

step
    .isOnQuest 95062
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -95062 >>Entrega «|cMC_WARN_La caja de Friz Chispachás|r».
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 96108
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .accept 96109 >>Acepta «|cMC_WARN_El carcaj de un cazador|r».
    .target Neza Bloodsnout::258031

step
    .isOnQuest 96109
    .goto 2548,60.17,54.28
    .mob Wildplains Patriarch::259054;Wildplains Huntress::259055 >>|cMC_ENEMY_Patriarca de las llanuras salvajes::259054|r, |cMC_ENEMY_Cazadora de las llanuras salvajes::259055|r — botín: |cMC_LOOT_Piel de león preciada|r.
    .complete -96109,1

step
    .isOnQuest 95955
    .goto 2548,52.32,52.83
    .mob Freshwater Crocolisk::259046 >>Selecciona un crocolisco de agua dulce y usa «|cMC_LOOT_Lanza trinchadora improvisada|r».
    .use 271639
    .complete -95955,1

step
    .isOnQuest 94483
    .goto 2548,43.56,67.22
    .mob Farholde Priest::270667;Farholde Scout::257926 >>Objetivos en esta zona — |cMC_ENEMY_Sacerdote de Farholde::270667|r, |cMC_ENEMY_Exploradora de Farholde::257926|r.
    .complete -94483,1
    .complete -94483,2

step
    .isOnQuest 96109
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .turnin -96109 >>Entrega «|cMC_WARN_El carcaj de un cazador|r».
    .target Neza Bloodsnout::258031

step
    .isOnQuest 94483
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -94483 >>Entrega «|cMC_WARN_Que vean cómo se hace|r».
    .target Krom'rosh::256418

step
    .isOnQuest 95955
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .turnin -95955 >>Entrega «|cMC_WARN_Pínchaloh|r».
    .target Tan'jani::263190

step
    .isQuestTurnedIn 96109
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .accept 94532 >>Acepta «|cMC_WARN_Plaga de gnolls|r».
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 96109
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinoscura::256657|r
    .accept 94535 >>Acepta «|cMC_WARN_Los bandidos de las Colinas Erizadas|r».
    .target Kreza Darkthorn::256657

step
    .isOnQuest 94532,94535
    .goto 2548,28.78,58.01
    .mob Redridge Mystic::255770;Redridge Trapper::255772;Redridge Brute::255769;Redridge Scout::255774 >>Recoge mena de todos los gnolls, incluidos los exploradores. Para las bajas cuentan los místicos, tramperos y brutos.
    .complete -94532,1
    .complete -94532,2
    .complete -94532,3
    .complete -94535,1

step
    .isOnQuest 94532
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Sangrocico::258031|r
    .turnin -94532 >>Entrega «|cMC_WARN_Plaga de gnolls|r».
    .target Neza Bloodsnout::258031

step
    .isOnQuest 94535
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinoscura::256657|r
    .turnin -94535 >>Entrega «|cMC_WARN_Los bandidos de las Colinas Erizadas|r».
    .target Kreza Darkthorn::256657

step
    .goto 2548,30.00,58.00
    .mob Redridge Mystic::255770;Redridge Trapper::255772;Redridge Brute::255769 >>|cMC_ENEMY_Místico de Crestagrana::255770|r, |cMC_ENEMY_Trampero de Crestagrana::255772|r, |cMC_ENEMY_Tosco de Crestagrana::255769|r
    .xp 38 >>Si aún no has llegado al nivel 38, consigue aquí la experiencia que te falte.

-- Compatibility .

-- Bundle compatibility ......
]===])
