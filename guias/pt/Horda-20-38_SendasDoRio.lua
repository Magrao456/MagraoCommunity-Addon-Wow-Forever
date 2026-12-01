-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- ============================================================================
-- Rota Sendas do Rio (Horda 20-38). Autor: Magrão Community Tools.
if UnitFactionGroup("player") ~= "Horde" then return end
-- Sendas do Rio: parte 00
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 00 20–22 Vila Catraca e Penhasco Cortavento
#version 12
<< Horde
#displayname |cff929aab00|r || |cMC_WARN_20–22|r || Vila Catraca e Rochedo Cortavento
#groupdisplayname Sendas do Rio · Horda
#next 01 22–24 Acampamento Taurajo

step
    .goto 1413,63.08,37.16
    >>|cMC_FRIENDLY_Bragok::16227|r
    .fp Ratchet >>Fale com o mestre de voo para aprender a rota.
    .target Bragok::16227

step
    .goto 1413,62.37,37.62
    >>|cMC_PICK_Vila Catraca|r (62.4, 37.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cáliper Porcatraca::3446|r
    .accept 1069 >>Aceite “|cMC_WARN_Ovos de Aranha de Fundolimo|r”.
    .target Mebok Mizzyrix::3446

step
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Vila Catraca|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cobogó::3442|r
    .accept 1483 >>Aceite “|cMC_WARN_Zé Fízzica|r”.
    .target Sputtervalve::3442

step
    .goto 1413,51.50,30.34
    >>|cMC_FRIENDLY_Devrak::3615|r
    .fp Crossroads >>Fale com o mestre de voo para aprender a rota.
    .target Devrak::3615

step
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Sertões|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Quebra-pedra|r
    .accept 1062 >>Aceite “|cMC_WARN_Invasores goblins|r”.
    .target Seereth Stonebreak::4049

step
    .goto 1442,71.25,95.02
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (71.2, 95.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xen'Zilla::12816|r
    .accept 6461 >>Aceite “|cMC_WARN_Fome sangrenta|r”.
    .target Xen'Zilla::12816

step
    .isOnQuest 1069,6461
    .goto 1442,54.73,72.79
    .mob Deepmoss Creeper::4005;Deepmoss Venomspitter::4007 >>Recolha os ovos enquanto elimina as aranhas da ravina.
    .complete -1069,1
    .complete -6461,1
    .complete -6461,2

step
    .isOnQuest 1483
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .turnin -1483 >>Entregue “|cMC_WARN_Zé Fízzica|r”.
    .target Ziz Fizziks::4201

step
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .accept 1093 >>Aceite “|cMC_WARN_Super Ceifador 6000|r”.
    .target Ziz Fizziks::4201

step
    .isOnQuest 1093,1062
    .goto 1442,62.63,53.85
    .mob Venture Co. Operator::3988;Venture Co. Logger::3989 >>Alvos nesta área — |cMC_ENEMY_Operador da Empreendimentos S.A.|r, |cMC_ENEMY_Madeireiro da Empreendimentos S.A.|r.
    .complete -1093,1
    .complete -1062,1

step
    .isOnQuest 1093
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .turnin -1093 >>Entregue “|cMC_WARN_Super Ceifador 6000|r”.
    .target Ziz Fizziks::4201

step
    .isQuestTurnedIn 1093
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .accept 1094 >>Aceite “|cMC_WARN_Instruções adicionais|r”.
    .target Ziz Fizziks::4201

step
    .goto 1442,71.30,95.00,35 >>Saia da madeireira pela estrada ao sul e volte a Malaka'jin.

step
    .isOnQuest 6461
    .goto 1442,71.25,95.02
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (71.2, 95.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xen'Zilla::12816|r
    .turnin -6461 >>Entregue “|cMC_WARN_Fome sangrenta|r”.
    .target Xen'Zilla::12816

step
    .isOnQuest 1062
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Sertões|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Quebra-pedra|r
    .turnin -1062 >>Entregue “|cMC_WARN_Invasores goblins|r”.
    .target Seereth Stonebreak::4049

step
    .isQuestTurnedIn 1062
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Sertões|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Quebra-pedra|r
    .accept 1068 >>Aceite “|cMC_WARN_Retalhando as máquinas retalhadoras|r”.
    .target Seereth Stonebreak::4049

step
    .isOnQuest 1094
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Vila Catraca|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cobogó::3442|r
    .turnin -1094 >>Entregue “|cMC_WARN_Instruções adicionais|r”.
    .target Sputtervalve::3442

step
    .isOnQuest 1069
    .goto 1413,62.37,37.62
    >>|cMC_PICK_Vila Catraca|r (62.4, 37.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cáliper Porcatraca::3446|r
    .turnin -1069 >>Entregue “|cMC_WARN_Ovos de Aranha de Fundolimo|r”.
    .target Mebok Mizzyrix::3446

step
    .isQuestTurnedIn 1094
    .goto 1413,62.98,37.22
    >>|cMC_PICK_Vila Catraca|r (63.0, 37.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cobogó::3442|r
    .accept 1095 >>Aceite “|cMC_WARN_Instruções adicionais|r”.
    .target Sputtervalve::3442

-- Compatibility ..
]===])
-- Sendas do Rio: parte 01
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 01 22–24 Acampamento Taurajo
#version 12
<< Horde
#displayname |cff929aab01|r || |cMC_WARN_22–24|r || Acampamento Taurajo
#groupdisplayname Sendas do Rio · Horda
#next 02 24–26 Retiro Rocha do Sol

step
    .goto 1413,51.95,31.58
    >>|cMC_PICK_A Encruzilhada|r (52.0, 31.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mankrik::3432|r
    .accept 899 >>Aceite “|cMC_WARN_Consumido pelo ódio|r”.
    .target Mankrik::3432

step
    .goto 1413,51.07,29.63
    >>|cMC_PICK_A Encruzilhada|r (51.1, 29.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Korran::3428|r
    .accept 868 >>Aceite “|cMC_WARN_Ovo tipo extra|r”.
    .target Korran::3428

step
    .goto 1413,44.45,59.15
    >>|cMC_FRIENDLY_Omusa Chifre Troante::10378|r
    .fp Camp Taurajo >>Fale com o mestre de voo para aprender a rota.
    .target Omusa Thunderhorn::10378

step
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .accept 878 >>Aceite “|cMC_WARN_Tribos em guerra|r”.
    .target Mangletooth::3430

step
    .goto 1413,45.10,57.68
    >>|cMC_PICK_Acampamento Taurajo|r (45.1, 57.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Trapista Forjaço::3433|r
    .accept 893 >>Aceite “|cMC_WARN_Armas preferidas|r”.
    .target Tatternack Steelforge::3433

step
    .isOnQuest 878,899
    .goto 1413,46.42,53.27
    .mob Bristleback Water Seeker::3260;Bristleback Thornweaver::3261;Bristleback Geomancer::3263;Bristleback Hunter::3258 >>Alvos nesta área — |cMC_ENEMY_Rabdomante Costagulha::3260|r, |cMC_ENEMY_Tecespinho Costagulha::3261|r, |cMC_ENEMY_Geomante Costagulha::3263|r, |cMC_ENEMY_Caçador Costagulha::3258|r.
    .complete -878,1
    .complete -878,2
    .complete -878,3
    .complete -899,1

step
    .isOnQuest 878
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .turnin -878 >>Entregue “|cMC_WARN_Tribos em guerra|r”.
    .target Mangletooth::3430

step
    .isQuestTurnedIn 878
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .accept 5052 >>Aceite “|cMC_WARN_Estilhaços de Sangue de Agamaggan|r”.
    .target Mangletooth::3430

step
    .isOnQuest 5052
    .goto 1413,46.42,53.27
    .mob Bristleback Water Seeker::3260;Bristleback Thornweaver::3261;Bristleback Geomancer::3263;Bristleback Hunter::3258 >>|cMC_ENEMY_Rabdomante Costagulha::3260|r, |cMC_ENEMY_Tecespinho Costagulha::3261|r, |cMC_ENEMY_Geomante Costagulha::3263|r, |cMC_ENEMY_Caçador Costagulha::3258|r — saque: |cMC_LOOT_Estilhaço de Sangue|r.
    .complete -5052,1

step
    .isOnQuest 5052
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .turnin -5052 >>Entregue “|cMC_WARN_Estilhaços de Sangue de Agamaggan|r”.
    .target Mangletooth::3430

step
    .isQuestTurnedIn 5052
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .accept 879 >>Aceite “|cMC_WARN_Traição fatal|r”.
    .target Mangletooth::3430

step
    .isOnQuest 868
    .goto 1413,44.12,72.22
    >>Use a garra escavadora nos montes dos silitídeos.
    .use 5059
    .complete -868,1

step
    .goto 1413,47.93,77.62
    >>|cMC_PICK_Sertões|r (47.9, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sulhasa::14242|r
    .accept 98093 >>Aceite “|cMC_WARN_Trabalho de campo|r”.
    .target Sulhasa::14242

step
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Sertões|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Agulha de Pedra::3341|r
    .accept 843 >>Aceite “|cMC_WARN_Reivindicação de Gann|r”.
    .target Gann Stonespire::3341

step
    .isOnQuest 98093
    .goto 1413,46.26,77.23
    .mob Hecklefang Stalker::4128;Stormhide::3238 >>Alvos nesta área — |cMC_ENEMY_Espreitador Presavaia::4128|r, |cMC_ENEMY_Borrascouro::3238|r.
    .complete -98093,1
    .complete -98093,2

step
    .isOnQuest 98093
    .goto 1413,47.93,77.62
    >>|cMC_PICK_Sertões|r (47.9, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sulhasa::14242|r
    .turnin -98093 >>Entregue “|cMC_WARN_Trabalho de campo|r”.
    .target Sulhasa::14242

step
    .isOnQuest 843
    .goto 1413,47.96,84.88
    .mob Bael'dun Excavator::3374;Bael'dun Foreman::3375;Prospector Khazgorm::3392 >>Alvos nesta área — |cMC_ENEMY_Escavador de Bael'Dun::3374|r, |cMC_ENEMY_Encarregado de Bael'Dun::3375|r, |cMC_ENEMY_Prospector Khazgorm::3392|r.
    .complete -843,1
    .complete -843,2
    .complete -843,3

step
    .isOnQuest 843
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Sertões|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Agulha de Pedra::3341|r
    .turnin -843 >>Entregue “|cMC_WARN_Reivindicação de Gann|r”.
    .target Gann Stonespire::3341

step
    .isQuestTurnedIn 843
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Sertões|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Agulha de Pedra::3341|r
    .accept 846 >>Aceite “|cMC_WARN_A vingança de Gann|r”.
    .target Gann Stonespire::3341

step
    .isOnQuest 846
    .goto 1413,48.89,84.02
    .mob Bael'dun Soldier::3376;Bael'dun Rifleman::3377;Bael'dun Officer::3378 >>|cMC_ENEMY_Soldado de Bael'dun::3376|r, |cMC_ENEMY_Carabineiro de Bael'dun::3377|r, |cMC_ENEMY_Oficial de Bael'dun::3378|r — saque: |cMC_LOOT_Nitroglicerina|r, |cMC_LOOT_Polpa de Madeira|r, |cMC_LOOT_Nitrato de Sódio|r.
    .complete -846,1
    .complete -846,2
    .complete -846,3

step
    .isOnQuest 846
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Sertões|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Agulha de Pedra::3341|r
    .turnin -846 >>Entregue “|cMC_WARN_A vingança de Gann|r”.
    .target Gann Stonespire::3341

step
    .isQuestTurnedIn 846
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Sertões|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Agulha de Pedra::3341|r
    .accept 849 >>Aceite “|cMC_WARN_A vingança de Gann|r”.
    .target Gann Stonespire::3341

step
    .isOnQuest 849
    .goto 1413,46.97,85.63
    >>Use o explosivo de Gann ao lado da máquina voadora.
    .use 5021
    .complete -849,1

step
    .isOnQuest 849
    .goto 1413,45.89,77.00
    >>|cMC_PICK_Sertões|r (45.9, 77.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gann Agulha de Pedra::3341|r
    .turnin -849 >>Entregue “|cMC_WARN_A vingança de Gann|r”.
    .target Gann Stonespire::3341

step
    .isOnQuest 879
    .goto 1413,45.12,80.07
    .mob Kuz::3436 >>|cMC_ENEMY_Kâz::3436|r — saque: |cMC_LOOT_Crânio de Kaz|r.
    .complete -879,1

step
    .isOnQuest 879,893
    .goto 1413,43.75,83.26
    .mob Nak::3434;Razormane Pathfinder::3456;Razormane Stalker::3457;Razormane Seer::3458;Razormane Warfrenzy::3459 >>Pegue o crânio de Nak. Recolha as três armas dos Crinavalhas próximos.
    .complete -879,2
    .complete -893,1
    .complete -893,2
    .complete -893,3

step
    .isOnQuest 879
    .goto 1413,40.15,80.54
    .mob Lok Orcbane::3435 >>|cMC_ENEMY_Lok Mataorc::3435|r — saque: |cMC_LOOT_Crânio de Lok|r.
    .complete -879,3

step
    .isOnQuest 879
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .turnin -879 >>Entregue “|cMC_WARN_Traição fatal|r”.
    .target Mangletooth::3430

step
    .isOnQuest 893
    .goto 1413,45.10,57.68
    >>|cMC_PICK_Acampamento Taurajo|r (45.1, 57.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Trapista Forjaço::3433|r
    .turnin -893 >>Entregue “|cMC_WARN_Armas preferidas|r”.
    .target Tatternack Steelforge::3433

step
    .isQuestTurnedIn 879
    .goto 1413,44.55,59.26
    >>|cMC_PICK_Acampamento Taurajo|r (44.5, 59.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Denterroto::3430|r
    .accept 906 >>Aceite “|cMC_WARN_Traição intestina|r”.
    .target Mangletooth::3430

step
    .isOnQuest 899
    .goto 1413,51.95,31.58
    >>|cMC_PICK_A Encruzilhada|r (52.0, 31.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mankrik::3432|r
    .turnin -899 >>Entregue “|cMC_WARN_Consumido pelo ódio|r”.
    .target Mankrik::3432

step
    .isOnQuest 868
    .goto 1413,51.07,29.63
    >>|cMC_PICK_A Encruzilhada|r (51.1, 29.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Korran::3428|r
    .turnin -868 >>Entregue “|cMC_WARN_Ovo tipo extra|r”.
    .target Korran::3428

step
    .isOnQuest 906
    .goto 1413,51.50,30.87
    >>|cMC_PICK_A Encruzilhada|r (51.5, 30.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Thork::3429|r
    .turnin -906 >>Entregue “|cMC_WARN_Traição intestina|r”.
    .target Thork::3429
]===])
-- Sendas do Rio: parte 02
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 02 24–26 Retiro Rocha do Sol
#version 12
<< Horde
#displayname |cff929aab02|r || |cMC_WARN_24–26|r || Retiro Rocha do Sol
#groupdisplayname Sendas do Rio · Horda
#next 03 25–26 Posto Machadada

step
    .isOnQuest 1095
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .turnin -1095 >>Entregue “|cMC_WARN_Instruções adicionais|r”.
    .target Ziz Fizziks::4201

step
    .isQuestTurnedIn 1095
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .accept 1096 >>Aceite “|cMC_WARN_Hanfritz Schaventorck|r”.
    .target Ziz Fizziks::4201

step
    .isOnQuest 1068
    .goto 1442,65.00,52.00
    .mob XT:4::4073;XT:9::4074 >>Os dois retalhadores patrulham a madeireira. Procure dos dois lados da estrada.
    .complete -1068,1
    .complete -1068,2

step
    .isOnQuest 1096
    .goto 1442,64.49,40.25
    .mob Gerenzo Wrenchwhistle::4202 >>Suba pelas rampas até a plataforma acima do lago.
    .complete -1096,1

step
    .isOnQuest 1096
    .goto 1442,58.99,62.60
    >>|cMC_PICK_Cordilheira das Torres de Pedra|r (59.0, 62.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Zé Fízzica::4201|r
    .turnin -1096 >>Entregue “|cMC_WARN_Hanfritz Schaventorck|r”.
    .target Ziz Fizziks::4201

step
    .goto 1442,45.12,59.84
    >>|cMC_FRIENDLY_Tharm::4312|r
    .fp Sun Rock Retreat >>Fale com o mestre de voo para aprender a rota.
    .target Tharm::4312

step
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campo de Vento::11864|r
    .accept 6301 >>Aceite “|cMC_WARN_Ciclo de renascimento|r”.
    .target Tammra Windfield::11864

step
    .goto 1442,45.94,60.42
    >>|cMC_PICK_Retiro Rocha do Sol|r (45.9, 60.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Braelyn Manígnea::4198|r
    .accept 1087 >>Aceite “|cMC_WARN_O legado de Cenarius|r”.
    .target Braelyn Firehand::4198

step
    .goto 1442,47.20,61.16
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.2, 61.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Maggran Ata Terra::11860|r
    .accept 6282 >>Aceite “|cMC_WARN_Harpias ameaçadoras|r”.
    .accept 86576 >>Aceite “|cMC_WARN_Berloques Furissangue|r”.
    .target Maggran Earthbinder::11860

step
    .goto 1442,47.36,64.25
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.4, 64.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tsunomem::11862|r
    .accept 6393 >>Aceite “|cMC_WARN_Guerra elemental|r”.
    .target Tsunaman::11862

step
    .goto 1442,47.47,62.13
    >>|cMC_FRIENDLY_Estalajadeira Jayka::7731|r
    .home 460 >>Vincule sua Pedra de Regresso a esta estalagem.
    .target Innkeeper Jayka::7731

step
    .isOnQuest 6301
    .goto 1442,48.05,39.76
    >>Procure aqui: |cMC_LOOT_Semente de Gaia|r.
    .complete -6301,1

step
    .isOnQuest 1087
    .goto 1442,37.45,13.14
    .mob Son of Cenarius::4057;Daughter of Cenarius::4053;Cenarion Botanist::4051 >>Alvos nesta área — |cMC_ENEMY_Filho de Cenarius::4057|r, |cMC_ENEMY_Filha de Cenarius::4053|r, |cMC_ENEMY_Botânico Cenariano::4051|r.
    .complete -1087,1
    .complete -1087,2
    .complete -1087,3

step
    .bindlocation 460,1
    .subzoneskip 460
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use a Pedra de Regresso para voltar à estalagem.

step
    .isOnQuest 1087
    .goto 1442,45.94,60.42
    >>|cMC_PICK_Retiro Rocha do Sol|r (45.9, 60.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Braelyn Manígnea::4198|r
    .turnin -1087 >>Entregue “|cMC_WARN_O legado de Cenarius|r”.
    .target Braelyn Firehand::4198

step
    .isOnQuest 6301
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campo de Vento::11864|r
    .turnin -6301 >>Entregue “|cMC_WARN_Ciclo de renascimento|r”.
    .target Tammra Windfield::11864

step
    .isQuestTurnedIn 6301
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campo de Vento::11864|r
    .accept 6381 >>Aceite “|cMC_WARN_Vida nova|r”.
    .target Tammra Windfield::11864

step
    .isOnQuest 6381,6282,86576,6393
    .goto 1442,33.36,64.99
    .mob Bloodfury Harpy::4022;Bloodfury Ambusher::4025;Bloodfury Slayer::4024;Bloodfury Roguefeather::4023;Rogue Flame Spirit::4036;Burning Ravager::4037;Bloodfury Windcaller::4026;Bloodfury Storm Witch::4027 >>Plante as sementes nos montes de terra enquanto elimina harpias e elementais de fogo.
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
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.2, 64.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mor'rogal::11861|r
    .turnin -86576 >>Entregue “|cMC_WARN_Berloques Furissangue|r”.
    .target Mor'rogal::11861

step
    .isOnQuest 6393
    .goto 1442,47.36,64.25
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.4, 64.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tsunomem::11862|r
    .turnin -6393 >>Entregue “|cMC_WARN_Guerra elemental|r”.
    .target Tsunaman::11862

step
    .isOnQuest 6381
    .goto 1442,47.46,58.38
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.5, 58.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tammra Campo de Vento::11864|r
    .turnin -6381 >>Entregue “|cMC_WARN_Vida nova|r”.
    .target Tammra Windfield::11864

step
    .isOnQuest 6282
    .goto 1442,47.20,61.16
    >>|cMC_PICK_Retiro Rocha do Sol|r (47.2, 61.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Maggran Ata Terra::11860|r
    .turnin -6282 >>Entregue “|cMC_WARN_Harpias ameaçadoras|r”.
    .target Maggran Earthbinder::11860

step
    .isOnQuest 1068
    .goto 1413,35.26,27.88
    >>|cMC_PICK_Sertões|r (35.3, 27.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Seereth Quebra-pedra|r
    .turnin -1068 >>Entregue “|cMC_WARN_Retalhando as máquinas retalhadoras|r”.
    .target Seereth Stonebreak::4049

-- Compatibility .
]===])
-- Sendas do Rio: parte 03
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 03 25–26 Posto Machadada
#version 12
<< Horde
#displayname |cff929aab03|r || |cMC_WARN_25–26|r || Posto Machadada
#groupdisplayname Sendas do Rio · Horda
#next 04 26–28 Aldeia Vento Livre

step
    .goto 1413,51.50,30.87
    >>|cMC_PICK_A Encruzilhada|r (51.5, 30.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Thork::3429|r
    .accept 6541 >>Aceite “|cMC_WARN_Apresente-se a Kadrak|r”.
    .target Thork::3429

step
    .isOnQuest 6541
    .goto 1413,48.12,5.42
    >>|cMC_PICK_Sertões|r (48.1, 5.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kadrak::8582|r
    .turnin -6541 >>Entregue “|cMC_WARN_Apresente-se a Kadrak|r”.
    .target Kadrak::8582

step
    .goto 1440,71.11,68.12
    >>|cMC_PICK_Vale Gris|r (71.1, 68.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Koray'bin::12867|r
    .accept 6503 >>Aceite “|cMC_WARN_Vanguardeiros do Vale Gris|r”.
    .target Kuray'bin::12867

step
    .isOnQuest 6503
    .goto 1440,71.80,74.63
    .mob Ashenvale Outrunner::12856 >>Procure as batedoras furtivas entre as árvores ao sul do posto.
    .complete -6503,1

step
    .isOnQuest 6503
    .goto 1440,71.11,68.12
    >>|cMC_PICK_Vale Gris|r (71.1, 68.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Koray'bin::12867|r
    .turnin -6503 >>Entregue “|cMC_WARN_Vanguardeiros do Vale Gris|r”.
    .target Kuray'bin::12867

step
    .goto 1440,73.18,61.59
    >>|cMC_FRIENDLY_Vhulgra::12616|r
    .fp Splintertree Post >>Fale com o mestre de voo para aprender a rota.
    .target Vhulgra::12616

step
    .goto 1440,73.67,60.00
    >>|cMC_PICK_Posto Machadada|r (73.7, 60.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mastok Wrilehiss::12737|r
    .accept 25 >>Aceite “|cMC_WARN_Paralisação nas Torres de Pedra|r”.
    .target Mastok Wrilehiss::12737

step
    .goto 1440,73.06,61.48
    >>|cMC_PICK_Posto Machadada|r (73.1, 61.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pixel::12724|r
    .accept 6441 >>Aceite “|cMC_WARN_Chifres de Sátiro|r”.
    .target Pixel::12724

step
    .isOnQuest 6441
    .goto 1440,66.87,54.45
    .mob Felmusk Satyr::3758;Felmusk Rogue::3759;Felmusk Felsworn::3762;Felmusk Shadowstalker::3763 >>|cMC_ENEMY_Sátiro Malmíscar::3758|r, |cMC_ENEMY_Ladino Malmíscar::3759|r, |cMC_ENEMY_Devoto Vil Malmíscar::3762|r, |cMC_ENEMY_Assombrante Malmíscar::3763|r — saque: |cMC_LOOT_Chifres de Sátiro|r.
    .complete -6441,1

step
    .isOnQuest 25
    .goto 1440,49.36,69.85
    .mob Befouled Water Elemental::3917 >>Elimine os elementais no lago e entre no pavilhão da ilha para concluir o reconhecimento.
    .complete -25,1
    .complete -25,2

step
    .goto 1440,49.00,70.00
    .mob Befouled Water Elemental::3917 >>|cMC_ENEMY_Elemental da Água Contaminado::3917|r
    .xp 25 >>Se ainda faltar experiência para o nível 25, continue caçando aqui.

step
    .isOnQuest 25
    .goto 1440,73.67,60.00
    >>|cMC_PICK_Posto Machadada|r (73.7, 60.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mastok Wrilehiss::12737|r
    .turnin -25 >>Entregue “|cMC_WARN_Paralisação nas Torres de Pedra|r”.
    .target Mastok Wrilehiss::12737

step
    .isOnQuest 6441
    .goto 1440,73.06,61.48
    >>|cMC_PICK_Posto Machadada|r (73.1, 61.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Pixel::12724|r
    .turnin -6441 >>Entregue “|cMC_WARN_Chifres de Sátiro|r”.
    .target Pixel::12724
]===])
-- Sendas do Rio: parte 04
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 04 26–28 Aldeia Vento Livre
#version 12
<< Horde
#displayname |cff929aab04|r || |cMC_WARN_26–28|r || Aldeia Vento Livre
#groupdisplayname Sendas do Rio · Horda
#next 05 28–31 Planície Cintilante

step
    .goto 1413,44.45,59.15,35 >>Voe do Posto Machadada ao Acampamento Taurajo, via Encruzilhada se precisar. Siga a Estrada do Ouro ao sul até o elevador.

step
    .goto 1441,32.24,22.17
    >>|cMC_PICK_Mil Agulhas|r (32.2, 22.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Valente Chifre da Lua::10079|r
    .accept 4542 >>Aceite “|cMC_WARN_Mensagem para a Aldeia Vento Livre|r”.
    .target Brave Moonhorn::10079

step
    .goto 1441,45.70,50.70,35 >>Desça pelo Grande Elevador. Siga o cânion a sudeste e pegue o elevador que sobe até a Aldeia Vento Livre.

step
    .isOnQuest 4542
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Aldeia Vento Livre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigia do Rochedo Chifre Longo::10537|r
    .turnin -4542 >>Entregue “|cMC_WARN_Mensagem para a Aldeia Vento Livre|r”.
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,45.14,49.11
    >>|cMC_FRIENDLY_Nyse::4317|r
    .fp Freewind Post >>Fale com o mestre de voo para aprender a rota.
    .target Nyse::4317

step
    .goto 1441,46.07,51.52
    >>|cMC_FRIENDLY_Estalajadeiro Abeqwa::11116|r
    .home 484 >>Vincule sua Pedra de Regresso a esta estalagem.
    .target Innkeeper Abeqwa::11116

step
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Aldeia Vento Livre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigia do Rochedo Chifre Longo::10537|r
    .accept 4841 >>Aceite “|cMC_WARN_Pacifique o Centauro|r”.
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Aldeia Vento Livre|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Casco de Raio::10539|r
    .accept 4821 >>Aceite “|cMC_WARN_Ovo alienígena|r”.
    .target Hagar Lightninghoof::10539

step
    .goto 1441,44.93,48.92
    >>|cMC_PICK_Aldeia Vento Livre|r (44.9, 48.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Elu::10377|r
    .accept 4767 >>Aceite “|cMC_WARN_Mantícora|r”.
    .target Elu::10377

step
    .goto 1441,46.00,50.86
    >>|cMC_PICK_Aldeia Vento Livre|r (46.0, 50.9)
    >>|cMC_PICK_Pôster de Procura-se – Arnak Temível Totem|r
    .accept 5147 >>Aceite “|cMC_WARN_PROCURA-SE: Arnak Temível Totem|r”.

step
    .isOnQuest 4841
    .goto 1441,42.06,37.89
    .mob Galak Scout::4094;Galak Wrangler::4093;Galak Windchaser::4096 >>Alvos nesta área — |cMC_ENEMY_Batedor Galath::4094|r, |cMC_ENEMY_Cavalgante Galath::4093|r, |cMC_ENEMY_Ventilhã Galath::4096|r.
    .complete -4841,1
    .complete -4841,2
    .complete -4841,3

step
    .isOnQuest 4821
    .goto 1441,52.34,55.25
    >>O ovo pode aparecer em vários ninhos. Procure no chão ao redor dos pináculos.
    .complete -4821,1

step
    .isOnQuest 4821
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Aldeia Vento Livre|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Casco de Raio::10539|r
    .turnin -4821 >>Entregue “|cMC_WARN_Ovo alienígena|r”.
    .target Hagar Lightninghoof::10539

step
    .isOnQuest 4841
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Aldeia Vento Livre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigia do Rochedo Chifre Longo::10537|r
    .turnin -4841 >>Entregue “|cMC_WARN_Pacifique o Centauro|r”.
    .target Cliffwatcher Longhorn::10537

step
    .isQuestTurnedIn 4821
    .goto 1441,44.64,50.29
    >>|cMC_PICK_Aldeia Vento Livre|r (44.6, 50.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Hagar Casco de Raio::10539|r
    .accept 4865 >>Aceite “|cMC_WARN_Selva da serpente|r”.
    .target Hagar Lightninghoof::10539

step
    .isQuestTurnedIn 4841
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Aldeia Vento Livre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigia do Rochedo Chifre Longo::10537|r
    .accept 5064 >>Aceite “|cMC_WARN_Espiando os Temível Totem|r”.
    .target Cliffwatcher Longhorn::10537

step
    .goto 1441,31.50,36.60,35 >>Suba pelas rampas de madeira. As pontes ligam os três baús de documentos.

step
    .isOnQuest 5064
    .goto 1441,31.79,32.58
    >>Procure aqui: |cMC_LOOT_Bilhete Secreto Nº 1|r.
    .complete -5064,1

step
    .isOnQuest 5064
    .goto 1441,33.76,39.99
    >>Procure aqui: |cMC_LOOT_Bilhete Secreto Nº 2|r.
    .complete -5064,2

step
    .isOnQuest 5064
    .goto 1441,39.34,41.53
    >>Procure aqui: |cMC_LOOT_Bilhete Secreto Nº 3|r.
    .complete -5064,3

step
    .isOnQuest 5147
    .goto 1441,38.11,26.87
    .mob Arnak Grimtotem::10896 >>|cMC_ENEMY_Arnak Temível Totem::10896|r — saque: |cMC_LOOT_Casco de Arnak|r.
    .complete -5147,1

step
    .isOnQuest 4865
    .goto 1441,21.54,32.35
    >>|cMC_PICK_Mil Agulhas|r (21.5, 32.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Motega Barba de Fogo::10428|r
    .turnin -4865 >>Entregue “|cMC_WARN_Selva da serpente|r”.
    .target Motega Firemane::10428

step
    .isOnQuest 4767
    .goto 1441,11.83,33.18
    >>Suba a trilha até Alcândora e procure ovos nos ninhos das mantícoras.
    .complete -4767,1

step
    .bindlocation 484,1
    .subzoneskip 484
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use a Pedra de Regresso para voltar à estalagem.

step
    .isOnQuest 5064,5147
    .goto 1441,45.67,50.74
    >>|cMC_PICK_Aldeia Vento Livre|r (45.7, 50.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Vigia do Rochedo Chifre Longo::10537|r
    .turnin -5064 >>Entregue “|cMC_WARN_Espiando os Temível Totem|r”.
    .turnin -5147 >>Entregue “|cMC_WARN_PROCURA-SE: Arnak Temível Totem|r”.
    .target Cliffwatcher Longhorn::10537

step
    .isOnQuest 4767
    .goto 1441,44.93,48.92
    >>|cMC_PICK_Aldeia Vento Livre|r (44.9, 48.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Elu::10377|r
    .turnin -4767 >>Entregue “|cMC_WARN_Mantícora|r”.
    .target Elu::10377

step
    .goto 1441,28.00,50.00
    .mob Screeching Harpy::4100;Screeching Roguefeather::4101 >>|cMC_ENEMY_Harpia Guinchadora::4100|r, |cMC_ENEMY_Plumerrante Guinchadora::4101|r
    .xp 27 >>Se ainda faltar experiência para o nível 27, continue caçando aqui.

step
    .goto 1441,46.21,51.51
    >>|cMC_PICK_Aldeia Vento Livre|r (46.2, 51.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jandia::4877|r
    .accept 98070 >>Aceite “|cMC_WARN_Um fim para as guinchadoras|r”.
    .accept 98069 >>Aceite “|cMC_WARN_Suprimentos de Vento Livre Roubados|r”.
    .target Jandia::4877

step
    .isOnQuest 98070,98069
    .goto 1441,26.58,53.40
    .mob Screeching Harpy::4100;Screeching Roguefeather::4101;Screeching Windcaller::4104 >>Recolha os suprimentos no chão da caverna. Atraia as harpias em pequenos grupos na entrada.
    .complete -98070,1
    .complete -98070,2
    .complete -98070,3
    .complete -98069,1

step
    .isOnQuest 98070,98069
    .goto 1441,46.21,51.51
    >>|cMC_PICK_Aldeia Vento Livre|r (46.2, 51.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Jandia::4877|r
    .turnin -98070 >>Entregue “|cMC_WARN_Um fim para as guinchadoras|r”.
    .turnin -98069 >>Entregue “|cMC_WARN_Suprimentos de Vento Livre Roubados|r”.
    .target Jandia::4877

step
    .goto 1441,41.00,37.00
    .mob Galak Scout::4094;Galak Windchaser::4096 >>|cMC_ENEMY_Batedor Galath::4094|r, |cMC_ENEMY_Ventilhã Galath::4096|r
    .xp 28 >>Se ainda faltar experiência para o nível 28, continue caçando aqui.

-- Compatibility .
]===])
-- Sendas do Rio: parte 05
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 05 28–31 Planície Cintilante
#version 12
<< Horde
#displayname |cff929aab05|r || |cMC_WARN_28–31|r || Chapada Cintilante
#groupdisplayname Sendas do Rio · Horda
#next 06 29–33 Serraria Tarren e os contrafortes

step
    .goto 1441,77.80,77.30,35 >>Siga o cânion para leste. Pegue as missões da pista antes de dar a volta pela planície.

step
    .goto 1441,77.79,77.27
    >>|cMC_PICK_Chapada Cintilante|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Barbakarvão::4452|r
    .accept 1110 >>Aceite “|cMC_WARN_Peças de carro-foguete|r”.
    .target Kravel Koalbeard::4452

step
    .goto 1441,78.06,77.13
    >>|cMC_PICK_Chapada Cintilante|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xabu Latafuso::4454|r
    .accept 1104 >>Aceite “|cMC_WARN_Peçonha do salar|r”.
    .target Fizzle Brassbolts::4454

step
    .goto 1441,78.14,77.12
    >>|cMC_PICK_Chapada Cintilante|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Capu Latafuso::4453|r
    .accept 1105 >>Aceite “|cMC_WARN_Cascos endurecidos|r”.
    .target Wizzle Brassbolts::4453

step
    .xp <32,1
    .goto 1441,81.63,77.95
    >>|cMC_PICK_Chapada Cintilante|r (81.6, 78.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mestre de Pistas Zheran::4629|r
    .accept 1175 >>Aceite “|cMC_WARN_Tinha um calombo no meio do caminho|r”.
    .target Trackmaster Zherin::4629

step
    .isOnQuest 1105
    .goto 1441,74.67,60.87
    .mob Sparkleshell Tortoise::4142 >>|cMC_ENEMY_Tartaruga Quelobrilho::4142|r — saque: |cMC_LOOT_Casco Endurecido de Tartaruga|r.
    .complete -1105,1

step
    .isOnQuest 1175
    .goto 1441,75.49,57.37
    .mob Saltstone Basilisk::4147 >>Alvos nesta área — |cMC_ENEMY_Basilisco Sal-gema|r.
    .complete -1175,1

step
    .isOnQuest 1104
    .goto 1441,76.96,67.70
    .mob Scorpid Reaver::4140 >>|cMC_ENEMY_Aniquilador Escorpídeo::4140|r — saque: |cMC_LOOT_Peçonha Salgada de Escorpídeo|r.
    .complete -1104,1

step
    .isOnQuest 1110
    .goto 1441,76.78,84.21
    >>Procure aqui: |cMC_LOOT_Peças de Carro-foguete|r.
    .complete -1110,1

step
    .isOnQuest 1104
    .goto 1441,78.06,77.13
    >>|cMC_PICK_Chapada Cintilante|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Xabu Latafuso::4454|r
    .turnin -1104 >>Entregue “|cMC_WARN_Peçonha do salar|r”.
    .target Fizzle Brassbolts::4454

step
    .isOnQuest 1105
    .goto 1441,78.14,77.12
    >>|cMC_PICK_Chapada Cintilante|r (78.1, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Capu Latafuso::4453|r
    .turnin -1105 >>Entregue “|cMC_WARN_Cascos endurecidos|r”.
    .target Wizzle Brassbolts::4453

step
    .isOnQuest 1110
    .goto 1441,77.79,77.27
    >>|cMC_PICK_Chapada Cintilante|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Barbakarvão::4452|r
    .turnin -1110 >>Entregue “|cMC_WARN_Peças de carro-foguete|r”.
    .target Kravel Koalbeard::4452

step
    .goto 1441,76.00,63.00
    .mob Sparkleshell Tortoise::4142;Saltstone Basilisk::4147 >>|cMC_ENEMY_Tartaruga Quelobrilho::4142|r, |cMC_ENEMY_Basilisco Sal-gema|r
    .xp 29 >>Se ainda faltar experiência para o nível 29, continue caçando aqui.

step
    .goto 1441,80.18,75.88
    >>|cMC_PICK_Chapada Cintilante|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Relé::4630|r
    .accept 1176 >>Aceite “|cMC_WARN_Peso pena|r”.
    .target Pozzik::4630

step
    .isOnQuest 1176
    .goto 1441,84.20,70.73
    .mob Salt Flats Scavenger::4154;Salt Flats Vulture::4158 >>|cMC_ENEMY_Catador da Planície Salgada::4154|r, |cMC_ENEMY_Abutre da Planície Salgada::4158|r — saque: |cMC_LOOT_Osso Oco de Abutre|r.
    .complete -1176,1

step
    .isOnQuest 1175
    .goto 1441,79.00,88.61
    .mob Saltstone Crystalhide::4151;Saltstone Gazer::4150 >>Alvos nesta área — |cMC_ENEMY_Cristalderme Sal-gema|r, |cMC_ENEMY_Observador Sal-gema|r.
    .complete -1175,2
    .complete -1175,3

step
    .isOnQuest 1175
    .goto 1441,81.63,77.95
    >>|cMC_PICK_Chapada Cintilante|r (81.6, 78.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mestre de Pistas Zheran::4629|r
    .turnin -1175 >>Entregue “|cMC_WARN_Tinha um calombo no meio do caminho|r”.
    .target Trackmaster Zherin::4629

step
    .isOnQuest 1176
    .goto 1441,80.18,75.88
    >>|cMC_PICK_Chapada Cintilante|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Relé::4630|r
    .turnin -1176 >>Entregue “|cMC_WARN_Peso pena|r”.
    .target Pozzik::4630

step
    .isQuestTurnedIn 1176
    .goto 1441,80.18,75.88
    >>|cMC_PICK_Chapada Cintilante|r (80.2, 75.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Relé::4630|r
    .accept 1178 >>Aceite “|cMC_WARN_Patrocínio goblínico|r”.
    .target Pozzik::4630

step
    .goto 1441,77.79,77.27
    >>|cMC_PICK_Chapada Cintilante|r (77.8, 77.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kravel Barbakarvão::4452|r
    .accept 5762 >>Aceite “|cMC_WARN_Rosarães Guima|r”.
    .target Kravel Koalbeard::4452

step
    .goto 1446,51.60,25.40,35 >>Atravesse o desfiladeiro ao sul até Geringontzan. Aprenda a rota para a viagem às Sendas do Rio.

step
    .goto 1446,51.60,25.44
    >>|cMC_FRIENDLY_Bulkrek Iracarpos::7824|r
    .fp Gadgetzan >>Fale com o mestre de voo para aprender a rota.
    .target Bulkrek Ragefist::7824

step
    .goto 1413,63.00,37.00,35 >>Voe de volta para Vila Catraca. Se precisar, faça escala na Aldeia Vento Livre ou na Encruzilhada.

step
    .isOnQuest 1178
    .goto 1413,62.68,36.23
    >>|cMC_PICK_Vila Catraca|r (62.7, 36.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gasganete::3391|r
    .turnin -1178 >>Entregue “|cMC_WARN_Patrocínio goblínico|r”.
    .target Gazlowe::3391

step
    .isQuestTurnedIn 1178
    .goto 1413,62.68,36.23
    >>|cMC_PICK_Vila Catraca|r (62.7, 36.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gasganete::3391|r
    .accept 1180 >>Aceite “|cMC_WARN_Patrocínio goblínico|r”.
    .target Gazlowe::3391
]===])
-- Sendas do Rio: parte 06
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 06 29–33 Serraria Tarren e os contrafortes
#version 12
<< Horde
#displayname |cff929aab06|r || |cMC_WARN_29–33|r || Serraria Tarren e os contrafortes
#groupdisplayname Sendas do Rio · Horda
#next 07 33–34 Ruína do Martelo

step
    .goto 1454,45.10,63.90,35 >>Vá a Orgrimmar por Durotar ou voe se já tiver a rota.

step
    .goto 1454,45.12,63.89
    >>|cMC_FRIENDLY_Doraso::3310|r
    .fp Orgrimmar >>Fale com o mestre de voo para aprender a rota.
    .target Doras::3310
    .target Sorek::3354 >>|cMC_FRIENDLY_Sorek::3354|r (80.4, 32.4) · Se visitar o treinador, confira Revanche e Bloqueio com Escudo. << Warrior
    .target Zevrost::3326 >>|cMC_FRIENDLY_Zevrost::3326|r (48.5, 45.4) · Na cidade, confira os níveis de Corrupção e Conversão de Vida. << Warlock
    .target Ormak Grimshot::3352 >>|cMC_FRIENDLY_Ormak Tiroatroz::3352|r (66.0, 18.5) · Se aprendeu Tiro Certo, confira o nível e reponha a munição adequada à sua arma. << Hunter

step
    .goto 1411,51.00,13.90,35 >>Fora de Orgrimmar, pegue o zepelim para as Clareiras de Tirisfal e desembarque perto da Cidade Baixa.

step
    .goto 1420,61.90,58.90,35 >>Fora de Orgrimmar, pegue o zepelim para as Clareiras de Tirisfal e desembarque perto da Cidade Baixa.

step
    .goto 1458,63.25,48.56
    >>|cMC_FRIENDLY_Miguel Garreta::4551|r
    .fp Undercity >>Fale com o mestre de voo para aprender a rota.
    .target Michael Garrett::4551

step
    .goto 1421,45.00,42.00,35 >>Siga a estrada a sudoeste por Pinhaprata. No Sepulcro, continue para o sul pela estrada principal.

step
    .goto 1421,45.62,42.60
    >>|cMC_FRIENDLY_Carlos Razok::2226|r
    .fp The Sepulcher >>Fale com o mestre de voo para aprender a rota.
    .target Karos Razok::2226

step
    .goto 1424,60.00,19.00,35 >>Em Eira dos Montes, siga para leste e vire ao norte até a Serraria Tarren.

step
    .goto 1424,60.14,18.62
    >>|cMC_FRIENDLY_Clarissa::2389|r
    .fp Tarren Mill >>Fale com o mestre de voo para aprender a rota.
    .target Zarise::2389

step
    .goto 1424,62.78,19.03
    >>|cMC_FRIENDLY_Estalajadeiro Chê::2388|r
    .home 272 >>Vincule sua Pedra de Regresso a esta estalagem.
    .target Innkeeper Shay::2388

step
    .maxlevel 29
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Serraria Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Alta-executora Darthalia|r
    .accept 527 >>Aceite “|cMC_WARN_A batalha de Eira dos Montes|r”.
    .target High Executor Darthalia::2215

step
    .maxlevel 29
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Serraria Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticário Lindolfo::2216|r
    .accept 501 >>Aceite “|cMC_WARN_Elixir da dor|r”.
    .target Apothecary Lydon::2216

step
    .isOnQuest 501
    .goto 1424,42.52,40.36
    .mob Starving Mountain Lion::2384 >>|cMC_ENEMY_Leão da Montanha Esfomeado::2384|r — saque: |cMC_LOOT_Sangue de Leão da Montanha|r.
    .complete -501,1

step
    .isOnQuest 527
    .goto 1424,34.79,38.52
    .mob Hillsbrad Farmer::2266;Hillsbrad Farmhand::2360;Farmer Ray::232;Farmer Getz::2403 >>Alvos nesta área — |cMC_ENEMY_Fazendeiro de Eira dos Montes::2266|r, |cMC_ENEMY_Lavrador de Eira dos Montes::2360|r, |cMC_ENEMY_Fazendeiro Raí::232|r, |cMC_ENEMY_Fazendeiro Pegaz::2403|r.
    .complete -527,1
    .complete -527,2
    .complete -527,3
    .complete -527,4

step
    .isOnQuest 527
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Serraria Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Alta-executora Darthalia|r
    .turnin -527 >>Entregue “|cMC_WARN_A batalha de Eira dos Montes|r”.
    .target High Executor Darthalia::2215

step
    .isOnQuest 501
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Serraria Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticário Lindolfo::2216|r
    .turnin -501 >>Entregue “|cMC_WARN_Elixir da dor|r”.
    .target Apothecary Lydon::2216

step
    .maxlevel 29
    .isQuestTurnedIn 527
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Serraria Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Alta-executora Darthalia|r
    .accept 528 >>Aceite “|cMC_WARN_A batalha de Eira dos Montes|r”.
    .target High Executor Darthalia::2215

step
    .isOnQuest 528
    .goto 1424,30.81,41.51
    .mob Hillsbrad Peasant::2267 >>Alvos nesta área — |cMC_ENEMY_Camponês de Eira dos Montes::2267|r.
    .complete -528,1

step
    .isOnQuest 528
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Serraria Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Alta-executora Darthalia|r
    .turnin -528 >>Entregue “|cMC_WARN_A batalha de Eira dos Montes|r”.
    .target High Executor Darthalia::2215

step
    .maxlevel 29
    .isQuestTurnedIn 528
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Serraria Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Alta-executora Darthalia|r
    .accept 529 >>Aceite “|cMC_WARN_A batalha de Eira dos Montes|r”.
    .target High Executor Darthalia::2215

step
    .isOnQuest 529
    .goto 1424,32.11,44.42
    .mob Blacksmith Verringtan::2404;Hillsbrad Apprentice Blacksmith::2265 >>Elimine os ferreiros e recolha a remessa de ferro dentro da forja.
    .complete -529,1
    .complete -529,2
    .complete -529,3

step
    .isOnQuest 529
    .goto 1424,62.33,20.45
    >>|cMC_PICK_Serraria Tarren|r (62.3, 20.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Alta-executora Darthalia|r
    .turnin -529 >>Entregue “|cMC_WARN_A batalha de Eira dos Montes|r”.
    .target High Executor Darthalia::2215

step
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Serraria Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticário Lindolfo::2216|r
    .accept 509 >>Aceite “|cMC_WARN_Elixir da Agonia|r”.
    .target Apothecary Lydon::2216

step
    .goto 1424,63.88,19.66
    >>|cMC_PICK_Serraria Tarren|r (63.9, 19.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Noviço Trevando::2429|r
    .accept 552 >>Aceite “|cMC_WARN_Uma vingança para Helcolar|r”.
    .target Novice Thaivand::2429

step
    .isOnQuest 509
    .goto 1424,63.78,61.69
    >>Procure aqui: |cMC_LOOT_Cogumelos Fuçalama|r.
    .complete -509,1

step
    .isOnQuest 509
    .goto 1424,61.44,19.06
    >>|cMC_PICK_Serraria Tarren|r (61.4, 19.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Boticário Lindolfo::2216|r
    .turnin -509 >>Entregue “|cMC_WARN_Elixir da Agonia|r”.
    .target Apothecary Lydon::2216

step
    .isOnQuest 552
    .goto 1424,43.46,30.59
    .mob Cave Yeti::2248;Ferocious Yeti::2249 >>|cMC_ENEMY_Yeti das Cavernas::2248|r, |cMC_ENEMY_Yeti Feroz::2249|r — saque: |cMC_LOOT_Bastão de Helcolar|r.
    .complete -552,1

step
    .isOnQuest 552
    .goto 1424,63.88,19.66
    >>|cMC_PICK_Serraria Tarren|r (63.9, 19.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Noviço Trevando::2429|r
    .turnin -552 >>Entregue “|cMC_WARN_Uma vingança para Helcolar|r”.
    .target Novice Thaivand::2429

step
    .goto 1424,44.00,30.00
    .mob Cave Yeti::2248;Ferocious Yeti::2249 >>|cMC_ENEMY_Yeti das Cavernas::2248|r, |cMC_ENEMY_Yeti Feroz::2249|r
    .xp 30 >>Se ainda faltar experiência para o nível 30, continue caçando aqui.

step
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Serraria Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Guardião Bel'varão::2437|r
    .accept 556 >>Aceite “|cMC_WARN_Fichas de pedra|r”.
    .target Keeper Bel'varil::2437

step
    .goto 1424,61.87,19.57
    >>|cMC_PICK_Serraria Tarren|r (61.9, 19.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Sebo::2770|r
    .accept 676 >>Aceite “|cMC_WARN_O Martelo pode ruir|r”.
    .target Tallow::2770

step
    .goto 1424,61.60,20.85
    >>|cMC_PICK_Serraria Tarren|r (61.6, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Magus Ordínio Olharvazio::2410|r
    .accept 544 >>Aceite “|cMC_WARN_Invasão da prisão|r”.
    .target Magus Wordeen Voidglare::2410

step
    .isOnQuest 556,544
    .goto 1416,19.00,84.35
    .mob Dalaran Shield Guard::2271;Dalaran Theurgist::2272;Ricter::2411;Alina::2412;Dermot::2413;Kegan Darkmar::2414 >>Procure os quatro prisioneiros nos prédios do campo. Recolha fichas dos guardas de Dalaran pelo caminho.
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
    .hs >>Use a Pedra de Regresso para voltar à estalagem.

step
    .isOnQuest 556
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Serraria Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Guardião Bel'varão::2437|r
    .turnin -556 >>Entregue “|cMC_WARN_Fichas de pedra|r”.
    .target Keeper Bel'varil::2437

step
    .isOnQuest 544
    .goto 1424,61.60,20.85
    >>|cMC_PICK_Serraria Tarren|r (61.6, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Magus Ordínio Olharvazio::2410|r
    .turnin -544 >>Entregue “|cMC_WARN_Invasão da prisão|r”.
    .target Magus Wordeen Voidglare::2410

step
    .isQuestTurnedIn 556
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Serraria Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Guardião Bel'varão::2437|r
    .accept 557 >>Aceite “|cMC_WARN_Braçadeiras da vinculação|r”.
    .target Keeper Bel'varil::2437

step
    .isOnQuest 557
    .goto 1416,19.26,73.50
    .mob Elemental Slave::2359 >>|cMC_ENEMY_Escravo Elemental::2359|r — saque: |cMC_LOOT_Braçadeiras do Vínculo à Terra|r.
    .complete -557,1

step
    .isOnQuest 557
    .goto 1424,61.50,20.93
    >>|cMC_PICK_Serraria Tarren|r (61.5, 20.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Guardião Bel'varão::2437|r
    .turnin -557 >>Entregue “|cMC_WARN_Braçadeiras da vinculação|r”.
    .target Keeper Bel'varil::2437

step
    .isOnQuest 676
    .goto 1417,34.55,47.65
    .mob Boulderfist Ogre::2562;Boulderfist Enforcer::2564 >>Alvos nesta área — |cMC_ENEMY_Ogro Punho de Pedra::2562|r, |cMC_ENEMY_Impositor Punho de Pedra::2564|r.
    .complete -676,1
    .complete -676,2
]===])
-- Sendas do Rio: parte 07
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 07 33–34 Ruína do Martelo
#version 12
<< Horde
#displayname |cff929aab07|r || |cMC_WARN_33–34|r || Ruína do Martelo
#groupdisplayname Sendas do Rio · Horda
#next 08 34–35 Grom'gol e o acampamento de caçadores

step
    .goto 1417,73.02,32.70
    >>|cMC_FRIENDLY_Urda::2851|r
    .fp Hammerfall >>Fale com o mestre de voo para aprender a rota.
    .target Urda::2851

step
    .isOnQuest 676
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Ruína do Martelo|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drum Fel::2771|r
    .turnin -676 >>Entregue “|cMC_WARN_O Martelo pode ruir|r”.
    .target Drum Fel::2771

step
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Ruína do Martelo|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 655 >>Aceite “|cMC_WARN_Ruína do Martelo|r”.
    .target Gor'mul::2792

step
    .isOnQuest 655
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -655 >>Entregue “|cMC_WARN_Ruína do Martelo|r”.
    .target Tor'gan::2706

step
    .isQuestTurnedIn 655
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 672 >>Aceite “|cMC_WARN_Espíritos elevados|r”.
    .target Tor'gan::2706

step
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 671 >>Aceite “|cMC_WARN_Magias torpes|r”.
    .target Tor'gan::2706

step
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Ruína do Martelo|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drum Fel::2771|r
    .accept 677 >>Aceite “|cMC_WARN_Chamado às armas|r”.
    .target Drum Fel::2771

step
    .goto 1417,73.41,36.89
    >>|cMC_PICK_Ruína do Martelo|r (73.4, 36.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Doutor Victor Zerbini::12920|r
    .accept 97539 >>Aceite “|cMC_WARN_Suturas de seda|r”.
    .target Doctor Gregory Victor::12920

step
    .isOnQuest 672,97539
    .goto 1417,46.56,36.74
    .mob Highland Strider::2559;Highland Thrasher::2560;Plains Creeper::2563;Giant Plains Creeper::2565 >>Recolha olhos dos raptores e seda das aranhas na mesma volta.
    .complete -672,1
    .complete -97539,1

step
    .isOnQuest 671
    .goto 1417,32.11,30.91
    .mob Syndicate Highwayman::2586;Syndicate Pathstalker::2587;Syndicate Mercenary::2589 >>|cMC_ENEMY_Bandoleiro da Camarilha::2586|r, |cMC_ENEMY_Tocaiante da Camarilha::2587|r, |cMC_ENEMY_Mercenário da Camarilha::2589|r — saque: |cMC_LOOT_Amuleto de Pedra-sangrenta|r.
    .complete -671,1

step
    .isOnQuest 672,671
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -672 >>Entregue “|cMC_WARN_Espíritos elevados|r”.
    .turnin -671 >>Entregue “|cMC_WARN_Magias torpes|r”.
    .target Tor'gan::2706

step
    .isOnQuest 97539
    .goto 1417,73.41,36.89
    >>|cMC_PICK_Ruína do Martelo|r (73.4, 36.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Doutor Victor Zerbini::12920|r
    .turnin -97539 >>Entregue “|cMC_WARN_Suturas de seda|r”.
    .target Doctor Gregory Victor::12920

step
    .isQuestTurnedIn 672
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 674 >>Aceite “|cMC_WARN_Espíritos elevados|r”.
    .target Tor'gan::2706

step
    .isOnQuest 674
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Ruína do Martelo|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .turnin -674 >>Entregue “|cMC_WARN_Espíritos elevados|r”.
    .target Gor'mul::2792

step
    .isQuestTurnedIn 674
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Ruína do Martelo|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 675 >>Aceite “|cMC_WARN_Espíritos elevados|r”.
    .target Gor'mul::2792

step
    .isOnQuest 675
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -675 >>Entregue “|cMC_WARN_Espíritos elevados|r”.
    .target Tor'gan::2706

step
    .isQuestTurnedIn 675
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 701 >>Aceite “|cMC_WARN_A astúcia dos raptores|r”.
    .target Tor'gan::2706

step
    .isOnQuest 701
    .goto 1417,50.38,67.50
    .mob Highland Fleshstalker::2561 >>|cMC_ENEMY_Fareja-carne do Planalto|r — saque: |cMC_LOOT_Coração de Raptor|r.
    .complete -701,1

step
    .isOnQuest 677
    .goto 1417,67.08,70.15
    .mob Witherbark Axe Thrower::2554;Witherbark Headhunter::2556;Witherbark Witch Doctor::2555 >>Alvos nesta área — |cMC_ENEMY_Arremessador Cascasseca::2554|r, |cMC_ENEMY_Caçador de Cabeças Cascasseca::2556|r, |cMC_ENEMY_Mandingueiro Cascasseca::2555|r.
    .complete -677,1
    .complete -677,2
    .complete -677,3

step
    .isOnQuest 701
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -701 >>Entregue “|cMC_WARN_A astúcia dos raptores|r”.
    .target Tor'gan::2706

step
    .isOnQuest 677
    .goto 1417,74.24,33.92
    >>|cMC_PICK_Ruína do Martelo|r (74.2, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drum Fel::2771|r
    .turnin -677 >>Entregue “|cMC_WARN_Chamado às armas|r”.
    .target Drum Fel::2771

step
    .isQuestTurnedIn 701
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .accept 702 >>Aceite “|cMC_WARN_A astúcia dos raptores|r”.
    .target Tor'gan::2706

step
    .isOnQuest 702
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Ruína do Martelo|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .turnin -702 >>Entregue “|cMC_WARN_A astúcia dos raptores|r”.
    .target Gor'mul::2792

step
    .isQuestTurnedIn 702
    .goto 1417,72.64,33.93
    >>|cMC_PICK_Ruína do Martelo|r (72.6, 33.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gor'mul::2792|r
    .accept 847 >>Aceite “|cMC_WARN_A astúcia dos raptores|r”.
    .target Gor'mul::2792

step
    .isOnQuest 847
    .goto 1417,74.72,36.29
    >>|cMC_PICK_Ruína do Martelo|r (74.7, 36.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tor'gan::2706|r
    .turnin -847 >>Entregue “|cMC_WARN_A astúcia dos raptores|r”.
    .target Tor'gan::2706

step
    .goto 1417,55.00,69.00
    .mob Highland Fleshstalker::2561;Witherbark Axe Thrower::2554 >>|cMC_ENEMY_Fareja-carne do Planalto|r, |cMC_ENEMY_Arremessador Cascasseca::2554|r
    .xp 33 >>Se ainda faltar experiência para o nível 33, continue caçando aqui.

-- Compatibility ...
]===])
-- Sendas do Rio: parte 08
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 08 34–35 Grom'gol e o acampamento de caçadores
#version 12
<< Horde
#displayname |cff929aab08|r || |cMC_WARN_34–35|r || Grom'gol e o acampamento de caçadores
#groupdisplayname Sendas do Rio · Horda
#next 09 35–36 Angra do Butim

step
    .goto 1420,61.90,58.90,35 >>Volte à torre de zepelins perto da Cidade Baixa usando as rotas de voo que conhecer.

step
    .goto 1434,32.00,29.00,35 >>Pegue o zepelim para Grom'gol e desembarque no acampamento da Horda na costa oeste de Espinhaço.

step
    .goto 1434,32.54,29.35
    >>|cMC_FRIENDLY_Thysta::1387|r
    .fp Grom'gol >>Fale com o mestre de voo para aprender a rota.
    .target Thysta::1387

step
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .accept 568 >>Aceite “|cMC_WARN_A defesa de Grom'gol|r”.
    .target Commander Aggro'gosh::2464

step
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .accept 581 >>Aceite “|cMC_WARN_A caçada ao Yennikan|r”.
    .target Nimboya::2497

step
    .goto 1434,32.27,27.71
    >>|cMC_PICK_Grom'gol|r (32.3, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kin'weelay::2519|r
    .accept 596 >>Aceite “|cMC_WARN_Colares de osso ensanguentado|r”.
    .target Kin'weelay::2519

step
    .goto 1434,27.00,77.00,35 >>Siga a estrada principal para o sul e entre em Angra do Butim pelo túnel.

step
    .goto 1434,26.87,77.10
    >>|cMC_FRIENDLY_Gringer::2858|r
    .fp Booty Bay >>Fale com o mestre de voo para aprender a rota.
    .target Gringer::2858

step
    .goto 1434,27.04,77.31
    >>|cMC_FRIENDLY_Estalajadeiro Skindle::6807|r
    .home 35 >>Vincule sua Pedra de Regresso a esta estalagem.
    .target Innkeeper Skindle::6807

step
    .isOnQuest 1180
    .goto 1434,26.35,73.56
    >>|cMC_PICK_Angra do Butim|r (26.4, 73.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Mestre Portuário Lozgil::4631|r
    .turnin -1180 >>Entregue “|cMC_WARN_Patrocínio goblínico|r”.
    .target Wharfmaster Lozgil::4631

step
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Angra do Butim|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .accept 189 >>Aceite “|cMC_WARN_Orelhas de Sanguescalpo|r”.
    .target Kebok::737

step
    .goto 1434,27.12,77.21
    >>|cMC_PICK_Angra do Butim|r (27.1, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cranque Mirrabolha::2498|r
    .accept 605 >>Aceite “|cMC_WARN_Estilhaços azuis cantantes|r”.
    .target Crank Fizzlebub::2498

step
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Angra do Butim|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .accept 213 >>Aceite “|cMC_WARN_Abordagem hostil|r”.
    .target Kebok::737

step
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Angra do Butim|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .accept 575 >>Aceite “|cMC_WARN_Oferta e demanda|r”.
    .target Drizzlik::2495

step
    .goto 1434,26.95,77.21
    >>|cMC_PICK_Angra do Butim|r (26.9, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krazek::773|r
    .accept 201 >>Aceite “|cMC_WARN_Investigue o acampamento|r”.
    .target Krazek::773

step
    .goto 1434,32.00,29.00,35 >>Voe até Grom'gol e siga o rio para o norte até o acampamento dos caçadores.

step
    .isOnQuest 201
    .goto 1434,35.65,10.59
    >>Siga o rio até as tendas dos caçadores e entre no acampamento.
    .complete -201,1

step
    .goto 1434,35.66,10.53
    >>|cMC_PICK_Acampamento dos caçadores|r (35.7, 10.5)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Eucunha de Clides::716|r
    .accept 583 >>Aceite “|cMC_WARN_Boas-vindas à selva|r”.
    .target Barnil Stonepot::716

step
    .isOnQuest 5762,583
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Acampamento dos caçadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Rosarães Guima::715|r
    .turnin -5762 >>Entregue “|cMC_WARN_Rosarães Guima|r”.
    .turnin -583 >>Entregue “|cMC_WARN_Boas-vindas à selva|r”.
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 583
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Acampamento dos caçadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Merília Ceireles::717|r
    .accept 185 >>Aceite “|cMC_WARN_Maestria em tigres|r”.
    .target Ajeck Rouack::717

step
    .isQuestTurnedIn 583
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Acampamento dos caçadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Raciliano Gramos::718|r
    .accept 190 >>Aceite “|cMC_WARN_Maestria em panteras|r”.
    .target Sir S. J. Erlgadin::718

step
    .isQuestTurnedIn 583
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Acampamento dos caçadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Rosarães Guima::715|r
    .accept 194 >>Aceite “|cMC_WARN_Maestria em raptores|r”.
    .target Hemet Nesingwary::715

step
    .isOnQuest 185,190
    .goto 1434,34.07,11.33
    .mob Young Stranglethorn Tiger::681;Young Panther::683 >>Alvos nesta área — |cMC_ENEMY_Tigre-do-espinhaço Jovem|r, |cMC_ENEMY_Pantera Jovem::683|r.
    .complete -185,1
    .complete -190,1

step
    .isOnQuest 575
    .goto 1434,38.72,11.32
    .mob River Crocolisk::1150 >>|cMC_ENEMY_Crocolisco do Rio::1150|r — saque: |cMC_LOOT_Pele de Crocolisco Grande do Rio|r.
    .complete -575,1

step
    .isOnQuest 605
    .goto 1434,33.67,6.36
    .mob Stone Maw Basilisk::688 >>|cMC_ENEMY_Basilisco Petragorja::688|r — saque: |cMC_LOOT_Estilhaço de Cristal Cantante|r.
    .complete -605,1

step
    .isOnQuest 194
    .goto 1434,24.76,16.07
    .mob Stranglethorn Raptor::685 >>Alvos nesta área — |cMC_ENEMY_Raptor-do-espinhaço|r.
    .complete -194,1

step
    .isOnQuest 581,596,189
    .goto 1434,28.81,19.95
    .mob Bloodscalp Warrior::587;Bloodscalp Axe Thrower::694;Bloodscalp Shaman::697 >>Saqueie cada troll do acampamento para recolher presas, colares e orelhas.
    .complete -581,1
    .complete -596,1
    .complete -189,1

step
    .isOnQuest 581
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .turnin -581 >>Entregue “|cMC_WARN_A caçada ao Yennikan|r”.
    .target Nimboya::2497

step
    .isOnQuest 596
    .goto 1434,32.27,27.71
    >>|cMC_PICK_Grom'gol|r (32.3, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kin'weelay::2519|r
    .turnin -596 >>Entregue “|cMC_WARN_Colares de osso ensanguentado|r”.
    .target Kin'weelay::2519

step
    .isQuestTurnedIn 581
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .accept 582 >>Aceite “|cMC_WARN_Caçando cabeças|r”.
    .target Nimboya::2497

step
    .isOnQuest 185
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Acampamento dos caçadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Merília Ceireles::717|r
    .turnin -185 >>Entregue “|cMC_WARN_Maestria em tigres|r”.
    .target Ajeck Rouack::717

step
    .isOnQuest 190
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Acampamento dos caçadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Raciliano Gramos::718|r
    .turnin -190 >>Entregue “|cMC_WARN_Maestria em panteras|r”.
    .target Sir S. J. Erlgadin::718

step
    .isOnQuest 194
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Acampamento dos caçadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Rosarães Guima::715|r
    .turnin -194 >>Entregue “|cMC_WARN_Maestria em raptores|r”.
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 185
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Acampamento dos caçadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Merília Ceireles::717|r
    .accept 186 >>Aceite “|cMC_WARN_Maestria em tigres|r”.
    .target Ajeck Rouack::717

step
    .isQuestTurnedIn 190
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Acampamento dos caçadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Raciliano Gramos::718|r
    .accept 191 >>Aceite “|cMC_WARN_Maestria em panteras|r”.
    .target Sir S. J. Erlgadin::718

step
    .isQuestTurnedIn 194
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Acampamento dos caçadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Rosarães Guima::715|r
    .accept 195 >>Aceite “|cMC_WARN_Maestria em raptores|r”.
    .target Hemet Nesingwary::715

step
    .isOnQuest 186,191
    .goto 1434,28.36,13.43
    .mob Stranglethorn Tiger::682;Panther::736 >>Alvos nesta área — |cMC_ENEMY_Tigre-do-espinhaço|r, |cMC_ENEMY_Pantera::736|r.
    .complete -186,1
    .complete -191,1

step
    .isOnQuest 582
    .goto 1434,23.21,10.85
    .mob Bloodscalp Headhunter::671 >>|cMC_ENEMY_Caçador de Cabeças Sanguescalpo::671|r — saque: |cMC_LOOT_Cabeça Encolhida|r.
    .complete -582,1

step
    .isOnQuest 568,195
    .goto 1434,38.10,27.02
    .mob Lashtail Raptor::686 >>Alvos nesta área — |cMC_ENEMY_Raptor Batecauda::686|r.
    .complete -568,1
    .complete -195,1

step
    .isOnQuest 568
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .turnin -568 >>Entregue “|cMC_WARN_A defesa de Grom'gol|r”.
    .target Commander Aggro'gosh::2464

step
    .isOnQuest 582
    .goto 1434,32.16,27.72
    >>|cMC_PICK_Grom'gol|r (32.2, 27.7)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nimboya::2497|r
    .turnin -582 >>Entregue “|cMC_WARN_Caçando cabeças|r”.
    .target Nimboya::2497

step
    .isQuestTurnedIn 568
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .accept 569 >>Aceite “|cMC_WARN_A defesa de Grom'gol|r”.
    .target Commander Aggro'gosh::2464

step
    .goto 1434,32.77,28.43
    >>|cMC_PICK_Grom'gol|r (32.8, 28.4)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gemmil::269166|r
    .accept 97453 >>Aceite “|cMC_WARN_Passando a roçadeira|r”.
    .target Gemmil::269166

step
    .isOnQuest 97453
    .goto 1434,34.41,30.73
    .mob Carnivorous Weed::269175 >>Alvos nesta área — |cMC_ENEMY_Erva Carnívora::269175|r.
    .complete -97453,1

step
    .isOnQuest 569
    .goto 1434,37.49,31.04
    .mob Mosh'Ogg Brute::1142;Mosh'Ogg Witch Doctor::1144 >>Alvos nesta área — |cMC_ENEMY_Brutamontes Mosh'Ogg::1142|r, |cMC_ENEMY_Mandingueiro Mosh'Ogg::1144|r.
    .complete -569,1
    .complete -569,2

step
    .isOnQuest 97453
    .goto 1434,32.70,29.23
    >>|cMC_PICK_Grom'gol|r (32.7, 29.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Nerrist::1148|r
    .turnin -97453 >>Entregue “|cMC_WARN_Passando a roçadeira|r”.
    .target Nerrist::1148

step
    .isOnQuest 569
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .turnin -569 >>Entregue “|cMC_WARN_A defesa de Grom'gol|r”.
    .target Commander Aggro'gosh::2464

step
    .isOnQuest 186
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Acampamento dos caçadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Merília Ceireles::717|r
    .turnin -186 >>Entregue “|cMC_WARN_Maestria em tigres|r”.
    .target Ajeck Rouack::717

step
    .isOnQuest 191
    .goto 1434,35.55,10.55
    >>|cMC_PICK_Acampamento dos caçadores|r (35.5, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Raciliano Gramos::718|r
    .turnin -191 >>Entregue “|cMC_WARN_Maestria em panteras|r”.
    .target Sir S. J. Erlgadin::718

step
    .isOnQuest 195
    .goto 1434,35.66,10.81
    >>|cMC_PICK_Acampamento dos caçadores|r (35.7, 10.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Rosarães Guima::715|r
    .turnin -195 >>Entregue “|cMC_WARN_Maestria em raptores|r”.
    .target Hemet Nesingwary::715

step
    .isQuestTurnedIn 186
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Acampamento dos caçadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Merília Ceireles::717|r
    .accept 187 >>Aceite “|cMC_WARN_Maestria em tigres|r”.
    .target Ajeck Rouack::717

step
    .isOnQuest 187
    .goto 1434,35.02,19.20
    .mob Elder Stranglethorn Tiger::1085 >>Alvos nesta área — |cMC_ENEMY_Tigre-do-espinhaço Ancião|r.
    .complete -187,1

step
    .isOnQuest 187
    .goto 1434,35.62,10.62
    >>|cMC_PICK_Acampamento dos caçadores|r (35.6, 10.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Merília Ceireles::717|r
    .turnin -187 >>Entregue “|cMC_WARN_Maestria em tigres|r”.
    .target Ajeck Rouack::717
]===])
-- Sendas do Rio: parte 09
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 09 35–36 Angra do Butim
#version 12
<< Horde
#displayname |cff929aab09|r || |cMC_WARN_35–36|r || Angra do Butim
#groupdisplayname Sendas do Rio · Horda
#next 10 36–38 A estrada para Rog'mar

step
    .isOnQuest 213
    .goto 1434,45.17,20.36
    .mob Venture Co. Geologist::1096 >>|cMC_ENEMY_Geólogo da Empreendimentos S.A.|r — saque: |cMC_LOOT_Cristal Rolado|r.
    .complete -213,1

step
    .bindlocation 35,1
    .subzoneskip 35
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use a Pedra de Regresso para voltar à estalagem.

step
    .isOnQuest 575
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Angra do Butim|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .turnin -575 >>Entregue “|cMC_WARN_Oferta e demanda|r”.
    .target Drizzlik::2495

step
    .isOnQuest 605
    .goto 1434,27.12,77.21
    >>|cMC_PICK_Angra do Butim|r (27.1, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Cranque Mirrabolha::2498|r
    .turnin -605 >>Entregue “|cMC_WARN_Estilhaços azuis cantantes|r”.
    .target Crank Fizzlebub::2498

step
    .isOnQuest 213,189
    .goto 1434,27.00,77.13
    >>|cMC_PICK_Angra do Butim|r (27.0, 77.1)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kebok::737|r
    .turnin -213 >>Entregue “|cMC_WARN_Abordagem hostil|r”.
    .turnin -189 >>Entregue “|cMC_WARN_Orelhas de Sanguescalpo|r”.
    .target Kebok::737

step
    .isOnQuest 201
    .goto 1434,26.95,77.21
    >>|cMC_PICK_Angra do Butim|r (26.9, 77.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krazek::773|r
    .turnin -201 >>Entregue “|cMC_WARN_Investigue o acampamento|r”.
    .target Krazek::773

step
    .isQuestTurnedIn 575
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Angra do Butim|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .accept 577 >>Aceite “|cMC_WARN_Algumas partes faltando|r”.
    .target Drizzlik::2495

step
    .isOnQuest 577
    .goto 1434,38.64,29.79
    .mob Snapjaw Crocolisk::1152 >>|cMC_ENEMY_Crocolisco Arapuca::1152|r — saque: |cMC_LOOT_Pele de Crocolisco Arapuca|r.
    .complete -577,1

step
    .goto 1434,38.00,30.00
    .mob Snapjaw Crocolisk::1152;Lashtail Raptor::686 >>|cMC_ENEMY_Crocolisco Arapuca::1152|r, |cMC_ENEMY_Raptor Batecauda::686|r
    .xp 36 >>Se ainda faltar experiência para o nível 36, continue caçando aqui.
]===])
-- Sendas do Rio: parte 10
MagraoRegisterGuide("pt", [===[#forever
#group Sendas do Rio · Horda ptBR
#subgroup 20–38 · Horda
#name 10 36–38 A estrada para Rog'mar
#version 12
<< Horde
#displayname |cff929aab10|r || |cMC_WARN_36–38|r || A estrada para Rog'mar
#groupdisplayname Sendas do Rio · Horda

step
    .goto 1434,32.17,28.90
    >>|cMC_PICK_Grom'gol|r (32.2, 28.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Comandante Aggro'gosh::2464|r
    .accept 95141 >>Aceite “|cMC_WARN_A caminho de Rog'mar|r”.
    .target Commander Aggro'gosh::2464

step
    .bindlocation 35,1
    .subzoneskip 35
    .itemcount 6948,1
    .cooldown item,6948,>2,1
    .hs >>Use a Pedra de Regresso para voltar à estalagem.

step
    .isOnQuest 577
    .goto 1434,28.29,77.59
    >>|cMC_PICK_Angra do Butim|r (28.3, 77.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Drizzlik::2495|r
    .turnin -577 >>Entregue “|cMC_WARN_Algumas partes faltando|r”.
    .target Drizzlik::2495

step
    .goto 1413,63.00,38.00,35 >>Pegue o navio de Angra do Butim a Vila Catraca e desembarque nos Sertões.

step
    .goto 1446,68.60,23.00,35 >>Voe até Geringontzan. Siga a estrada a leste até o Porto de Bondebico e embarque para as Sendas do Rio.

step
    .goto 2548,80.60,54.60,35 >>Desembarque quando o navio atracar no Porto Detonapavio.

step
    .goto 2548,59.60,45.10,35 >>Saia do porto pela estrada a oeste e siga para o interior até Rog'mar.

step
    .goto 2548,59.58,45.09
    >>|cMC_FRIENDLY_Grakna::255993|r
    .fp Rog'mar >>Fale com o mestre de voo para aprender a rota.
    .target Grakna::255993

step
    .isOnQuest 95141
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -95141 >>Entregue “|cMC_WARN_A caminho de Rog'mar|r”.
    .target Krom'rosh::256418

step
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 93786 >>Aceite “|cMC_WARN_Mensagem escrita em sangue|r”.
    .accept 93787 >>Aceite “|cMC_WARN_Comida fácil|r”.
    .target Krom'rosh::256418

step
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinhonegro::256657|r
    .accept 93788 >>Aceite “|cMC_WARN_Lâminas emprestadas|r”.
    .target Kreza Darkthorn::256657

step
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .accept 96107 >>Aceite “|cMC_WARN_Penas para flechas|r”.
    .target Neza Bloodsnout::258031

step
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .accept 95951 >>Aceite “|cMC_WARN_Buscar e talhar|r”.
    .target Tan'jani::263190

step
    .isOnQuest 96107
    .goto 2548,65.28,58.14
    .mob Low Plains Buzzard::263343 >>|cMC_ENEMY_Urubu das Baixas Planícies::263343|r — saque: |cMC_LOOT_Pena de Urubu das Planícies|r.
    .complete -96107,1

step
    .goto 2548,61.65,58.82
    >>|cMC_PICK_Sendas do Rio|r (61.6, 58.8)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Carcaça Recolhida::263316|r
    .accept 96103 >>Aceite “|cMC_WARN_Um banquete para os abutres|r”.
    .target Picked Carcass::263316

step
    .isOnQuest 93786,93787
    .goto 2548,45.98,80.87
    .mob Meadowsbrook Farmhand::256383 >>Recolha os sacos de ração na fazenda enquanto elimina os lavradores.
    .complete -93786,1
    .complete -93787,1

step
    .isOnQuest 93788,95951
    .goto 2548,41.19,62.91
    .mob Turner's Mill Lumberjack::256434 >>Pegue os machados dos lenhadores. Recolha feixes nas pilhas de madeira e use-os para talhar vinte lanças.
    .use 271629
    .complete -93788,1
    .complete -95951,1

step
    .isOnQuest 93786,93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -93786 >>Entregue “|cMC_WARN_Mensagem escrita em sangue|r”.
    .turnin -93787 >>Entregue “|cMC_WARN_Comida fácil|r”.
    .target Krom'rosh::256418

step
    .isOnQuest 93788
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinhonegro::256657|r
    .turnin -93788 >>Entregue “|cMC_WARN_Lâminas emprestadas|r”.
    .target Kreza Darkthorn::256657

step
    .isOnQuest 96107,96103
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .turnin -96107 >>Entregue “|cMC_WARN_Penas para flechas|r”.
    .turnin -96103 >>Entregue “|cMC_WARN_Um banquete para os abutres|r”.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 95951
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .turnin -95951 >>Entregue “|cMC_WARN_Buscar e talhar|r”.
    .target Tan'jani::263190

step
    .isQuestTurnedIn 93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 94480 >>Aceite “|cMC_WARN_Um presente dos nossos inimigos|r”.
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 93786
    .isQuestTurnedIn 93787
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .accept 94483 >>Aceite “|cMC_WARN_Mostre a eles como se faz|r”.
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 96103
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .accept 96104 >>Aceite “|cMC_WARN_O canto da moa|r”.
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 96107
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .accept 96108 >>Aceite “|cMC_WARN_Pontas envenenadas|r”.
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 95951
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .accept 95955 >>Aceite “|cMC_WARN_Espeta eles|r”.
    .target Tan'jani::263190

step
    .isQuestTurnedIn 93788
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinhonegro::256657|r
    .accept 93976 >>Aceite “|cMC_WARN_A comerciante goblin|r”.
    .target Kreza Darkthorn::256657

step
    .isOnQuest 94480
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .turnin -94480 >>Entregue “|cMC_WARN_Um presente dos nossos inimigos|r”.
    .target Gorg::256655

step
    .isQuestTurnedIn 94480
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .accept 94481 >>Aceite “|cMC_WARN_Uma porção de força|r”.
    .target Gorg::256655

step
    .isOnQuest 94481
    .goto 2548,59.79,29.71
    .target Rog'mar Trainee::256749 >>No campo de treinamento, selecione um recruta e use “|cMC_LOOT_Ensopado Substancial|r”.
    .use 265066
    .complete -94481,1

step
    .isOnQuest 94481
    .goto 2548,58.65,44.57
    >>|cMC_PICK_Rog'mar|r (58.6, 44.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Gorg::256655|r
    .turnin -94481 >>Entregue “|cMC_WARN_Uma porção de força|r”.
    .target Gorg::256655

step
    .isOnQuest 93976
    .goto 2548,77.10,52.90
    >>|cMC_PICK_Porto Detonapavio|r (77.1, 52.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Friz Faiscansa::255897|r
    .turnin -93976 >>Entregue “|cMC_WARN_A comerciante goblin|r”.
    .target Friz Frazzlespark::255897

step
    .goto 2548,77.10,52.90
    >>|cMC_PICK_Porto Detonapavio|r (77.1, 52.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Friz Faiscansa::255897|r
    .accept 95062 >>Aceite “|cMC_WARN_O caixote de Faiscansa|r”.
    .target Friz Frazzlespark::255897

step
    .goto 2548,79.02,54.20
    >>|cMC_PICK_Porto Detonapavio|r (79.0, 54.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fimbo Graxamix::259962|r
    .accept 95121 >>Aceite “|cMC_WARN_Um gostinho do mar|r”.
    .target Fimbo Greasemitz::259962

step
    .isOnQuest 95121
    .goto 2548,73.22,61.93
    .mob Murloc Oracle::255898;Murloc Tideskimmer::255899;Sand Crawler::255901 >>|cMC_ENEMY_Oráculo Murloc::255898|r, |cMC_ENEMY_Murloc Maréplano::255899|r, |cMC_ENEMY_Aretisco::255901|r — saque: |cMC_LOOT_Olho de Murloc de Água Salgada|r, |cMC_LOOT_Carne de Aretisco|r.
    .complete -95121,1
    .complete -95121,2

step
    .isOnQuest 95121
    .goto 2548,79.02,54.20
    >>|cMC_PICK_Porto Detonapavio|r (79.0, 54.2)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Fimbo Graxamix::259962|r
    .turnin -95121 >>Entregue “|cMC_WARN_Um gostinho do mar|r”.
    .target Fimbo Greasemitz::259962

step
    .isOnQuest 96104,96108
    .goto 2548,63.91,47.85
    .mob Roving Tallstrider::263348;Glade Viper::263307 >>|cMC_ENEMY_Moa Errante::263348|r, |cMC_ENEMY_Víbora da Clareira::263307|r — saque: |cMC_LOOT_Bico de Moa Intacto|r, |cMC_LOOT_Peçonha de Víbora da Clareira|r.
    .complete -96104,1
    .complete -96108,1

step
    .isOnQuest 96104,96108
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .turnin -96104 >>Entregue “|cMC_WARN_O canto da moa|r”.
    .turnin -96108 >>Entregue “|cMC_WARN_Pontas envenenadas|r”.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 95062
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -95062 >>Entregue “|cMC_WARN_O caixote de Faiscansa|r”.
    .target Krom'rosh::256418

step
    .isQuestTurnedIn 96108
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .accept 96109 >>Aceite “|cMC_WARN_A aljava da caçadora|r”.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 96109
    .goto 2548,60.17,54.28
    .mob Wildplains Patriarch::259054;Wildplains Huntress::259055 >>|cMC_ENEMY_Patriarca Campobravo::259054|r, |cMC_ENEMY_Caçadora Campobravo::259055|r — saque: |cMC_LOOT_Pelego de Leão Premiado|r.
    .complete -96109,1

step
    .isOnQuest 95955
    .goto 2548,52.32,52.83
    .mob Freshwater Crocolisk::259046 >>Selecione um crocolisco de água doce e use “|cMC_LOOT_Lança de Espetar Improvisada|r”.
    .use 271639
    .complete -95955,1

step
    .isOnQuest 94483
    .goto 2548,43.56,67.22
    .mob Farholde Priest::270667;Farholde Scout::257926 >>Alvos nesta área — |cMC_ENEMY_Sacerdote de Ermoforte::270667|r, |cMC_ENEMY_Batedor de Ermoforte::257926|r.
    .complete -94483,1
    .complete -94483,2

step
    .isOnQuest 96109
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .turnin -96109 >>Entregue “|cMC_WARN_A aljava da caçadora|r”.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 94483
    .goto 2548,59.37,45.60
    >>|cMC_PICK_Rog'mar|r (59.4, 45.6)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Krom'rosh::256418|r
    .turnin -94483 >>Entregue “|cMC_WARN_Mostre a eles como se faz|r”.
    .target Krom'rosh::256418

step
    .isOnQuest 95955
    .goto 2548,58.13,45.32
    >>|cMC_PICK_Rog'mar|r (58.1, 45.3)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Tan'jani::263190|r
    .turnin -95955 >>Entregue “|cMC_WARN_Espeta eles|r”.
    .target Tan'jani::263190

step
    .isQuestTurnedIn 96109
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .accept 94532 >>Aceite “|cMC_WARN_Infestação de gnolls|r”.
    .target Neza Bloodsnout::258031

step
    .isQuestTurnedIn 96109
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinhonegro::256657|r
    .accept 94535 >>Aceite “|cMC_WARN_Bandidos das Colinas Cerdosas|r”.
    .target Kreza Darkthorn::256657

step
    .isOnQuest 94532,94535
    .goto 2548,28.78,58.01
    .mob Redridge Mystic::255770;Redridge Trapper::255772;Redridge Brute::255769;Redridge Scout::255774 >>Recolha minério de todos os gnolls, inclusive dos batedores. Para os abates, procure místicos, trampeiros e brutamontes.
    .complete -94532,1
    .complete -94532,2
    .complete -94532,3
    .complete -94535,1

step
    .isOnQuest 94532
    .goto 2548,60.46,47.86
    >>|cMC_PICK_Rog'mar|r (60.5, 47.9)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Neza Rinossangue::258031|r
    .turnin -94532 >>Entregue “|cMC_WARN_Infestação de gnolls|r”.
    .target Neza Bloodsnout::258031

step
    .isOnQuest 94535
    .goto 2548,59.92,45.97
    >>|cMC_PICK_Rog'mar|r (59.9, 46.0)
    >>|Tinterface/worldmap/chatbubble_64grey.blp:16|t|cMC_FRIENDLY_Kreza Espinhonegro::256657|r
    .turnin -94535 >>Entregue “|cMC_WARN_Bandidos das Colinas Cerdosas|r”.
    .target Kreza Darkthorn::256657

step
    .goto 2548,30.00,58.00
    .mob Redridge Mystic::255770;Redridge Trapper::255772;Redridge Brute::255769 >>|cMC_ENEMY_Místico de Cristarrubra::255770|r, |cMC_ENEMY_Coureador de Cristarrubra::255772|r, |cMC_ENEMY_Brutamontes de Cristarrubra::255769|r
    .xp 38 >>Se ainda faltar experiência para o nível 38, continue caçando aqui.
]===])
