-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- ============================================================================
-- Guias convertidas do Polestar (https://github.com/fitzforge/polestar), de fitzforge e colaboradores.
-- Licença deste arquivo: GNU GPL v3.0 (arquivo LICENSE).
-- Mudanças: convertidas para o leitor deste addon e textos em pt, en e es.
if UnitFactionGroup("player") ~= "Horde" then return end

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/skyborne/01-zephras-isle
#levels 1-15
#name 1-15 {zone:2521=Zephras Isle}
#group Magrão Community
#defaultfor Skyborne
#next 12-17 The Barrens

step
    >>|cffffd100{area:16635=Thendal Village}|r
    >>You wake in {area:16635=Thendal Village}, in the north of the isle. Ailee Farheart stands by the path, Rorian the Dayseeker at the village centre.
    .goto 2521,42.76,23.46
    .accept 92460 >>Accept Coming of Age - |cMC_FRIENDLY_Ailee Farheart|r
    .req nivel=1
    .goto 2521,42.01,23.44
    .turnin -92460 >>Turn in Coming of Age - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .goto 2521,42.01,23.44
    .accept 92461 >>Accept Harmony in Balance - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .req nivel=1;pre=92460
    .goto 2521,43.36,24.78
    .accept 92462 >>Accept Infestation Investigation - |cMC_FRIENDLY_Elatrell Featherlight|r
    .req nivel=1;pre=92460
step
    >>|cffffd100{area:16622=Thendal Grove}: kill these as you meet them|r
    >>Pesky Cirrusflies and Juvenile Vuldren roam the grove just south-east of the village.
    .goto 2521,43.2,23.7,40,0
    .goto 2521,44.2,26.7,40,0
    .goto 2521,42.4,27.9,40,0
    .goto 2521,44.8,22.2,40,0
    .goto 2521,46,24.2,40,0
    .goto 2521,45.6,28.1,40,0
    .complete -92461,1 >>Kill |cMC_ENEMY_Juvenile Vuldren|r
    .goto 2521,44.3,27.6,40,0
    .goto 2521,45.7,25.2,40,0
    .goto 2521,45.5,23.7,29,0
    .goto 2521,46.5,27.8,40,0
    .goto 2521,46.3,29.6,38,0
    .goto 2521,47,26,40,0
    .goto 2521,47.6,27.9,40,0
    .complete -92462,1 >>Kill |cMC_ENEMY_Pesky Cirrusfly|r
step
    >>|cffffd100Back to {area:16635=Thendal Village}|r
    >>Halaan Hawk-Eye and Myriaal Mistwake stand at the top of the watchtower, a few steps north-east of Elatrell Featherlight.
    .goto 2521,43.36,24.78
    .turnin -92462 >>Turn in Infestation Investigation - |cMC_FRIENDLY_Elatrell Featherlight|r
    .goto 2521,43.36,24.78
    .accept 92463 >>Accept The Cirrusfly Queen - |cMC_FRIENDLY_Elatrell Featherlight|r
    .req nivel=2;pre=92462
    .goto 2521,43.71,24.11
    .accept 94414 >>Accept The Anchors of Zephras - |cMC_FRIENDLY_Halaan Hawk-Eye|r
    .req nivel=2
    .goto 2521,43.77,24.08
    .complete -94414 >>Complete The Anchors of Zephras |cff9a9a9a(talk to Halaan Hawk-Eye)|r
    .goto 2521,43.71,24.11
    .turnin -94414 >>Turn in The Anchors of Zephras - |cMC_FRIENDLY_Halaan Hawk-Eye|r
    .goto 2521,43.65,24.06
    .accept 92474 >>Accept Falling With Style - |cMC_FRIENDLY_Myriaal Mistwake|r
    .req nivel=2
step
    >>|cffffd100Rorian the Dayseeker's errands|r
    >>Jump off the top of the watchtower and use {spell:1259416=Walk on Air} to float down to Rorian the Dayseeker, west of the tower.
    .goto 2521,43.7,24.1
    .complete -92474 >>Complete Falling With Style
    .goto 2521,42.53,24.42
    .accept 92598 >>Accept The Gift of Skysight
    .req nivel=2
    .goto 2521,42.01,23.44
    .turnin -92461 >>Turn in Harmony in Balance - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .goto 2521,42.01,23.44
    .turnin -92474 >>Turn in Falling With Style - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .goto 2521,42.01,23.44
    .accept 92464 >>Accept Elemental Unrest - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .req nivel=2
    .goto 2521,42.01,23.44 << Warrior
    .accept 92532 >>Accept The Warrior's Path - |cMC_FRIENDLY_Rorian the Dayseeker|r |cff9a9a9a(Rorian the Dayseeker: the Crumpled Note)|r << Warrior
    .req nivel=2;pre=92461 << Warrior
    .goto 2521,42.01,23.44 << Hunter
    .accept 92482 >>Accept The Way of the Hunter - |cMC_FRIENDLY_Rorian the Dayseeker|r |cff9a9a9a(Rorian the Dayseeker: a note from your trainer)|r << Hunter
    .req nivel=2;pre=92461 << Hunter
    .goto 2521,42.01,23.44 << Shaman
    .accept 92484 >>Accept Embracing the Elements - |cMC_FRIENDLY_Rorian the Dayseeker|r |cff9a9a9a(Rorian the Dayseeker: examine the Humming Recall Crystal)|r << Shaman
    .req nivel=2;pre=92461 << Shaman
    .goto 2521,42.01,23.44 << Druid
    .accept 92485 >>Accept A Student of Nature - |cMC_FRIENDLY_Rorian the Dayseeker|r |cff9a9a9a(Rorian the Dayseeker: A Student of Nature)|r << Druid
    .req nivel=2;pre=92461 << Druid
    .goto 2521,42.01,23.44 << Rogue
    .accept 92483 >>Accept At Home in the Shadows - |cMC_FRIENDLY_Rorian the Dayseeker|r |cff9a9a9a(Rorian the Dayseeker: read the Simple Note)|r << Rogue
    .req nivel=2;pre=92461 << Rogue
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92484 >>Turn in Embracing the Elements - |cMC_FRIENDLY_Windshaper Boro|r << Shaman
    .goto 2521,41.65,23.34 << Druid
    .turnin -92485 >>Turn in A Student of Nature - |cMC_FRIENDLY_Xyton Silverwind|r << Druid
    .goto 2521,41.65,23.34 << Shaman/Druid
    .goto 2521,42.71,23.56 << Shaman/Druid
    .trainer >>Train your class spells |cff9a9a9a(Boro and Xyton Silverwind, while you stand beside them)|r << Shaman/Druid
    .goto 2521,43.29,24.03
    .accept 93552 >>Accept Harvesting Windstones - |cMC_FRIENDLY_Dalia the Collector|r
    .req nivel=2;pre=92461
step
    >>|cffffd100Raw Windstones|r
    >>The Raw Windstones are blue crystals on the slopes around the village.
    .goto 2521,35.8,30.77,8,0
    .goto 2521,38.28,29.99,8,0
    .goto 2521,38.55,34.39,8,0
    .goto 2521,39.31,27.71,8,0
    .goto 2521,40.38,30.47,8,0
    .goto 2521,41.45,27.01,8,0
    .goto 2521,41.92,23.71,8,0
    .goto 2521,42.82,22.27,8,0
    .complete -93552,1 >>Collect |cMC_LOOT_Windstone Cluster|r (Raw Windstone)
step
    >>|cffffd100Dalia the Collector|r
    .goto 2521,43.29,24.03
    .turnin -93552 >>Turn in Harvesting Windstones - |cMC_FRIENDLY_Dalia the Collector|r
step
    >>|cffffd100The standing stones|r
    >>Yala Windwatcher stands at the {area:17678=Thendal Standing Stones}, east of the village. Roiling Winds and Al'Aketh Converts gather just north of her. The Elemental Convergence is just north-east of her: cast your {spell:1259686=Skysight} racial ability next to it.
    .goto 2521,47.21,21.91
    .turnin -92464 >>Turn in Elemental Unrest - |cMC_FRIENDLY_Yala Windwatcher|r
    .goto 2521,47.21,21.91
    .accept 92465 >>Accept Agitators - |cMC_FRIENDLY_Yala Windwatcher|r
    .req nivel=2
    .goto 2521,47.1,21.1,40,0
    .goto 2521,48.5,20.2,40,0
    .goto 2521,46.6,18.9,40,0
    .goto 2521,46.6,17.8,16,0
    .complete -92465,1 >>Kill |cMC_ENEMY_Al'Aketh Convert|r
    .goto 2521,47.3,20.6,40,0
    .goto 2521,46.6,22.2,31,0
    .goto 2521,48.7,20.4,40,0
    .goto 2521,46.8,18.8,33,0
    .goto 2521,45.1,20.4,40,0
    .complete -92465,2 >>Kill |cMC_ENEMY_Roiling Winds|r
    .goto 2521,48.28,20.62
    .complete -92598,1 >>Use |cMC_PICK_Elemental Convergence|r
    .goto 2521,47.21,21.91
    .turnin -92465 >>Turn in Agitators - |cMC_FRIENDLY_Yala Windwatcher|r
    .goto 2521,47.21,21.91
    .accept 92469 >>Accept Return to Rorian - |cMC_FRIENDLY_Yala Windwatcher|r
    .req nivel=3;pre=92465
step
    >>|cffffd100The Cirrusfly Queen|r
    >>The queen hovers at the south-east end of the grove, on your way back from the stones.
    .goto 2521,47,28.9,24,0
    .goto 2521,48.4,28.5,15,0
    .complete -92463,1 >>Kill |cMC_ENEMY_Cirrusfly Queen|r
step
    >>|cffffd100{area:16635=Thendal Village} turn-ins|r
    .goto 2521,43.36,24.78
    .turnin -92463 >>Turn in The Cirrusfly Queen - |cMC_FRIENDLY_Elatrell Featherlight|r
    .goto 2521,42.53,24.42
    .turnin -92598 >>Turn in The Gift of Skysight
    .goto 2521,42.01,23.44
    .turnin -92469 >>Turn in Return to Rorian - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .goto 2521,42.01,23.44
    .accept 92471 >>Accept Aetheen of the Gales - |cMC_FRIENDLY_Rorian the Dayseeker|r
    .req nivel=4
    .goto 2521,42.4,23.78 << Hunter
    .turnin -92482 >>Turn in The Way of the Hunter - |cMC_FRIENDLY_Tai'ree Farsight|r << Hunter
    .goto 2521,43.68,24.31 << Rogue
    .turnin -92483 >>Turn in At Home in the Shadows - |cMC_FRIENDLY_Akeri Duskblade|r << Rogue
    .goto 2521,43.6,24.2 << Warrior
    .turnin -92532 >>Turn in The Warrior's Path - |cMC_FRIENDLY_Blademaster Ren|r << Warrior
    .goto 2521,42.69,23.61
    .turnin -92471 >>Turn in Aetheen of the Gales - |cMC_FRIENDLY_Aetheen of the Gales|r
    .goto 2521,42.69,23.61
    .accept 92470 >>Accept Foul Matriarch - |cMC_FRIENDLY_Aetheen of the Gales|r
    .req nivel=2;pre=92471
    .goto 2521,42.71,23.56 << Shaman
    .goto 2521,42.4,23.78 << Hunter
    .goto 2521,43.6,24.2 << Warrior
    .goto 2521,41.65,23.34 << Druid
    .goto 2521,43.68,24.31 << Rogue
    .goto 2521,45.03,45.79 << Mage
    .trainer >>Train your class spells
    .goto 2521,42.71,23.56 << Shaman
    .accept 92466 >>Accept Call of Earth - |cMC_FRIENDLY_Windshaper Boro|r |cff9a9a9a(Windshaper Boro: Call of Earth)|r << Shaman
    .req nivel=3;fechada=1516+1519 << Shaman
    .goto 2521,42.32,25.15
    .accept 92473 >>Accept Aggressive Encroachment - |cMC_FRIENDLY_Valreaa Valewind|r
    .req nivel=3;pre=92471
step
    >>|cffffd100{area:16622=Thendal Grove}: kill these as you meet them|r
    >>Scrawny Ursera prowl the slopes south-west of the village, on the way to Hanaa Nightwind. The Ursera den is west of the village. Urs'anah, their matriarch, sits at its far end.
    .goto 2521,41.4,26.4,40,0
    .goto 2521,39.2,28,40,0
    .complete -92473,1 >>Collect |cMC_LOOT_Scrawny Ursera Claw|r (Scrawny Ursera)
    .goto 2521,40.7,26.7,34,0
    .goto 2521,39.6,28,40,0
    .goto 2521,38.3,28.4,40,0
    .goto 2521,37.8,26.6,22,0
    .goto 2521,37.4,24.6,37,0
    .goto 2521,36.2,23.2,31,0
    .goto 2521,35.7,25.1,37,0
    .complete -92470,1 >>Kill |cMC_ENEMY_Ursera Scavenger|r |cff9a9a9a(Below ground)|r
    .goto 2521,35.65,26.07
    .complete -92470,2 >>Collect |cMC_LOOT_Head of Urs'anah|r (Urs'anah) |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Back to {area:16635=Thendal Village}|r
    >>Back up from the den to Valreaa Valewind and Aetheen of the Gales in the village before heading south-west to Hanaa Nightwind: the road from her camp leads on south to Shen'dar.
    .goto 2521,42.32,25.15
    .turnin -92473 >>Turn in Aggressive Encroachment - |cMC_FRIENDLY_Valreaa Valewind|r
    .goto 2521,42.69,23.61
    .turnin -92470 >>Turn in Foul Matriarch - |cMC_FRIENDLY_Aetheen of the Gales|r
    .goto 2521,42.69,23.61
    .accept 92472 >>Accept The Next Step - |cMC_FRIENDLY_Aetheen of the Gales|r
    .req nivel=3;pre=92470
    .goto 2521,42.69,23.61
    .accept 96638 >>Accept The Adventurer - |cMC_FRIENDLY_Aetheen of the Gales|r
    .req nivel=4;pre=92470;fechada=96627+96628+96630+96652+96656+96659
    .goto 2521,42.71,23.56 << Shaman
    .goto 2521,42.4,23.78 << Hunter
    .goto 2521,43.6,24.2 << Warrior
    .goto 2521,41.65,23.34 << Druid
    .goto 2521,43.68,24.31 << Rogue
    .goto 2521,45.03,45.79 << Mage
    .trainer >>Train your class spells
step
    >>|cffffd100Hanaa Nightwind|r
    >>Hanaa Nightwind waits in {area:16622=Thendal Grove}, south-west of the village. The Al'Aketh camp is just beyond her; Malduko Cloudcrush leads it. Careful: Malduko Cloudcrush casts shocks; drag him clear of the other cultists before fighting so they don't join in.
    .goto 2521,38.25,30.26
    .accept 92544 >>Accept Al'Aketh Thugs - |cMC_FRIENDLY_Hanaa Nightwind|r
    .req nivel=2
    .goto 2521,38.1,30.8
    .complete -92544,1 >>Kill |cMC_ENEMY_Al'Aketh Brute|r
    .goto 2521,38.7,30.5,40,0 << Shaman
    .goto 2521,37.4,31.2,40,0 << Shaman
    .goto 2521,38.1,32.7,40,0 << Shaman
    .goto 2521,39,34.2,40,0 << Shaman
    .goto 2521,37.2,34.4,40,0 << Shaman
    .goto 2521,36,33,40,0 << Shaman
    .goto 2521,43.8,24.1,40,0 << Shaman
    .goto 2521,47.1,21.1,40,0 << Shaman
    .complete -92466,1 >>Collect |cMC_LOOT_Signet of Akir|r (Al'Aketh Brute, Al'Aketh Convert, Al'Aketh Neophyte) |cff9a9a9a(Signet of Akir: the Al'Aketh in Hanaa Nightwind's camp carry it)|r << Shaman
    .goto 2521,38.1,30.7,40,0
    .goto 2521,38,32.4,39,0
    .complete -92544,2 >>Kill |cMC_ENEMY_Al'Aketh Neophyte|r
    .goto 2521,36,33.5
    .complete -92544,3 >>Kill |cMC_ENEMY_Malduko Cloudcrush|r
    .goto 2521,38.25,30.26
    .turnin -92544 >>Turn in Al'Aketh Thugs - |cMC_FRIENDLY_Hanaa Nightwind|r
step << Shaman
    >>|cffffd100Windshaper Boro|r
    >>Back to Boro in {area:16635=Thendal Village} with the Signet.
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92466 >>Turn in Call of Earth - |cMC_FRIENDLY_Windshaper Boro|r << Shaman
    .goto 2521,42.71,23.56 << Shaman
    .accept 92467 >>Accept Call of Earth - |cMC_FRIENDLY_Windshaper Boro|r << Shaman
    .req nivel=3;pre=1516+1519+92466 << Shaman
    .goto 2521,49.69,23.93 << Shaman
    .turnin -92467 >>Turn in Call of Earth - |cMC_FRIENDLY_Minor Manifestation of Earth|r << Shaman
    .goto 2521,49.69,23.93 << Shaman
    .accept 92468 >>Accept Call of Earth - |cMC_FRIENDLY_Minor Manifestation of Earth|r << Shaman
    .req nivel=3;pre=92467 << Shaman
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92468 >>Turn in Call of Earth - |cMC_FRIENDLY_Windshaper Boro|r << Shaman
step
    >>|cffffd100{area:16624=Shen'dar Village}|r
    >>Follow the road south to {area:16624=Shen'dar Village}, in the middle of the isle. Constable Aonda stands on its east side, Illaya Amberwind in the middle, Coriella Calmbreeze just north-west of her, Raan Wildwind by the campfire on the west side. With a profession learned, Raan Wildwind also offers its Camping 101: its trainer stands in the village. The Strange Hermit has his own for engineers.
    .goto 2521,45.58,45.45
    .turnin -92472 >>Turn in The Next Step - |cMC_FRIENDLY_Constable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92514 >>Accept Welcome to Shen'dar Village - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=4
    .goto 2521,43.47,44.67
    .accept 92595 >>Accept The Windshapers - |cMC_FRIENDLY_Illaya Amberwind|r
    .req nivel=4
    .goto 2521,43.53,44.78
    .complete -92595,1 >>Talk to |cMC_FRIENDLY_Illaya Amberwind|r |cff9a9a9a(talk to Illaya Amberwind)|r
    .goto 2521,43.47,44.67
    .turnin -92595 >>Turn in The Windshapers - |cMC_FRIENDLY_Illaya Amberwind|r
    .goto 2521,43.47,44.67
    .accept 94411 >>Accept Meddlesome Mages - |cMC_FRIENDLY_Illaya Amberwind|r
    .req nivel=4;pre=92595
    .goto 2521,43.5,44.8
    .complete -92514,1 >>Talk to |cMC_FRIENDLY_Illaya Amberwind|r
    .goto 2521,43.05,43.3
    .complete -92514,2 >>Talk to |cMC_FRIENDLY_Coriella Calmbreeze|r
    .goto 2521,41.65,44.71
    .turnin -96638 >>Turn in The Adventurer - |cMC_FRIENDLY_Raan Wildwind|r
    .goto 2521,41.65,44.71
    .accept 96101 >>Accept The Great Outdoors - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=96638;fechada=95998+96604+96605+96606+96607+96608
    .goto 2521,41.73,44.78
    .complete -96101 >>Complete The Great Outdoors |cff9a9a9a(/sit by Raan Wildwind's campfire until you get {spell:1229451=Boosted Rest})|r
    .goto 2521,41.65,44.71
    .turnin -96101 >>Turn in The Great Outdoors - |cMC_FRIENDLY_Raan Wildwind|r
    .goto 2521,41.65,44.71
    .accept 96646 >>Accept Camping 101: Cooking - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96626+96629+96634+96655+96658+96661
step
    .se skill,393,1,Skinning
    .se !knows,1229517
    >>|cffffd100Camping 101: Skinning|r
    >>Mendalass Tattermend takes it once your Skinning skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97971 >>Accept Camping 101: Skinning - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96056+97908+97924+97936+97949+97960;prof=393:1:Skinning
step
    .se skill,129,1,First Aid
    .se !knows,1230117
    >>|cffffd100Camping 101: First Aid|r
    >>Naleeia Tattermend takes it once your First Aid skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97965 >>Accept Camping 101: First Aid - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;todas=92472;fechada=96047+97903+97919+97931+97942+97955;prof=129:1:First Aid
step
    .se skill,165,1,Leatherworking
    .se !knows,1229432
    >>|cffffd100Camping 101: Leatherworking|r
    >>Indari Sunseam takes it once your Leatherworking skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97969 >>Accept Camping 101: Leatherworking - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;todas=92472;fechada=96031+97906+97922+97934+97946+97958;prof=165:1:Leatherworking
step
    .se skill,186,1,Mining
    .se !knows,1230161
    >>|cffffd100Camping 101: Mining|r
    >>Messana Crestwind takes it once your Mining skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97970 >>Accept Camping 101: Mining - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96046+97907+97923+97935+97948+97959;prof=186:1:Mining
step
    .se skill,171,1,Alchemy
    .se !knows,1230564
    >>|cffffd100Camping 101: Alchemy|r
    >>Nyassa Swiftdraught takes it once your Alchemy skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97963 >>Accept Camping 101: Alchemy - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96045+97899+97915+97927+97938+97951;prof=171:1:Alchemy
step
    .se skill,164,1,Blacksmithing
    .se !knows,1230171
    >>|cffffd100Camping 101: Blacksmithing|r
    >>Aedi Thriceforged takes it once your Blacksmithing skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97964 >>Accept Camping 101: Blacksmithing - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96044+97900+97916+97928+97939+97952;prof=164:1:Blacksmithing
step
    .se skill,356,1,Fishing
    .se !knows,1229745
    >>|cffffd100Camping 101: Fishing|r
    >>Fenn Fairweather takes it once your Fishing skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97967 >>Accept Camping 101: Fishing - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96050+97904+97920+97932+97943+97956;prof=356:1:Fishing
step
    .se skill,182,1,Herbalism
    .se !knows,1229705
    >>|cffffd100Camping 101: Herbalism|r
    >>Halassa Fernbreeze takes it once your Herbalism skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97968 >>Accept Camping 101: Herbalism - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96055+97905+97921+97933+97944+97957;prof=182:1:Herbalism
step
    .se skill,197,1,Tailoring
    .se !knows,1229504
    >>|cffffd100Camping 101: Tailoring|r
    >>Taleen Shimmerthread takes it once your Tailoring skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 97972 >>Accept Camping 101: Tailoring - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96057+96102+97925+97937+97950+97961+97973;prof=197:1:Tailoring
step
    .se skill,333,1,Enchanting
    .se !knows,1230643
    >>|cffffd100Camping 101: Enchanting|r
    >>Nasalanna Windsinger takes it once your Enchanting skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,41.65,44.71
    .accept 98284 >>Accept Camping 101: Enchanting - |cMC_FRIENDLY_Raan Wildwind|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96059+97901+97917+97929+97940+97953+98286;prof=333:1:Enchanting
step
    >>|cffffd100{area:16624=Shen'dar Village}|r
    .goto 2521,45.58,45.45
    .turnin -92514 >>Turn in Welcome to Shen'dar Village - |cMC_FRIENDLY_Constable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92517 >>Accept The Criminal Element - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.39,44.94
    .accept 92516 >>Accept Hippogryph Harassment - |cMC_FRIENDLY_Teeri Wellwind|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.39,44.94
    .accept 93319 >>Accept Pilfered Windstones - |cMC_FRIENDLY_Teeri Wellwind|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.59,44.46
    .accept 92515 >>Accept The Problem With Prideclaws - |cMC_FRIENDLY_Indari Sunseam|r
    .req nivel=4;pre=92514+93461;todas=92472
    .goto 2521,44.8,44.25
    .accept 93951 >>Accept A Little Beauty - |cMC_FRIENDLY_Taleen Shimmerthread|r
    .req nivel=4;pre=92514+93461
    .goto 2521,43.85,43.9
    .complete -96646 >>Complete Camping 101: Cooking
    .goto 2521,43.78,43.85
    .turnin -96646 >>Turn in Camping 101: Cooking - |cMC_FRIENDLY_Zerril Softbreeze|r
    .goto 2521,43.78,43.85
    .accept 92553 >>Accept Restocking the Larders - |cMC_FRIENDLY_Zerril Softbreeze|r
    .req nivel=4;pre=92514+93461;todas=92472
step
    .se onquest,97971
    .se complete,97971
    >>|cffffd100Mendalass Tattermend|r
    .goto 2521,43.29,43.37
    .complete -97971 >>Complete Camping 101: Skinning
    .req prof=393:1:Skinning
    .goto 2521,43.21,43.45
    .turnin -97971 >>Turn in Camping 101: Skinning - |cMC_FRIENDLY_Mendalass Tattermend|r
    .req prof=393:1:Skinning
step
    .se onquest,97965
    .se complete,97965
    >>|cffffd100Naleeia Tattermend|r
    .goto 2521,43.08,46.31
    .complete -97965 >>Complete Camping 101: First Aid
    .req prof=129:1:First Aid
    .goto 2521,43.09,46.29
    .turnin -97965 >>Turn in Camping 101: First Aid - |cMC_FRIENDLY_Naleeia Tattermend|r
    .req prof=129:1:First Aid
step
    .se onquest,97969
    .se complete,97969
    >>|cffffd100Indari Sunseam|r
    .goto 2521,44.68,44.52
    .complete -97969 >>Complete Camping 101: Leatherworking
    .req prof=165:1:Leatherworking
    .goto 2521,44.59,44.46
    .turnin -97969 >>Turn in Camping 101: Leatherworking - |cMC_FRIENDLY_Indari Sunseam|r
    .req prof=165:1:Leatherworking
step
    .se onquest,97970
    .se complete,97970
    >>|cffffd100Messana Crestwind|r
    .goto 2521,44.77,44.56
    .complete -97970 >>Complete Camping 101: Mining
    .req prof=186:1:Mining
    .goto 2521,44.68,44.53
    .turnin -97970 >>Turn in Camping 101: Mining - |cMC_FRIENDLY_Messana Crestwind|r
    .req prof=186:1:Mining
step
    .se onquest,97963
    .se complete,97963
    >>|cffffd100Nyassa Swiftdraught|r
    .goto 2521,43.69,43.42
    .complete -97963 >>Complete Camping 101: Alchemy
    .req prof=171:1:Alchemy
    .goto 2521,43.69,43.4
    .turnin -97963 >>Turn in Camping 101: Alchemy - |cMC_FRIENDLY_Nyassa Swiftdraught|r
    .req prof=171:1:Alchemy
step
    .se onquest,97964
    .se complete,97964
    >>|cffffd100Aedi Thriceforged|r
    .goto 2521,44.88,44.37
    .complete -97964 >>Complete Camping 101: Blacksmithing
    .req prof=164:1:Blacksmithing
    .goto 2521,44.81,44.36
    .turnin -97964 >>Turn in Camping 101: Blacksmithing - |cMC_FRIENDLY_Aedi Thriceforged|r
    .req prof=164:1:Blacksmithing
step
    .se onquest,97967
    .se complete,97967
    >>|cffffd100Fenn Fairweather|r
    .goto 2521,45.02,48.44
    .complete -97967 >>Complete Camping 101: Fishing
    .req prof=356:1:Fishing
    .goto 2521,44.94,48.43
    .turnin -97967 >>Turn in Camping 101: Fishing - |cMC_FRIENDLY_Fenn Fairweather|r
    .req prof=356:1:Fishing
step
    .se onquest,97968
    .se complete,97968
    >>|cffffd100Halassa Fernbreeze|r
    .goto 2521,42.97,43.54
    .complete -97968 >>Complete Camping 101: Herbalism
    .req prof=182:1:Herbalism
    .goto 2521,42.97,43.54
    .turnin -97968 >>Turn in Camping 101: Herbalism - |cMC_FRIENDLY_Halassa Fernbreeze|r
    .req prof=182:1:Herbalism
step
    .se onquest,97972
    .se complete,97972
    >>|cffffd100Taleen Shimmerthread|r
    .goto 2521,44.8,44.25
    .complete -97972 >>Complete Camping 101: Tailoring
    .req prof=197:1:Tailoring
    .goto 2521,44.8,44.25
    .turnin -97972 >>Turn in Camping 101: Tailoring - |cMC_FRIENDLY_Taleen Shimmerthread|r
    .req prof=197:1:Tailoring
step
    .se onquest,98284
    .se complete,98284
    >>|cffffd100Nasalanna Windsinger|r
    .goto 2521,43.2,43.24
    .complete -98284 >>Complete Camping 101: Enchanting
    .req prof=333:1:Enchanting
    .goto 2521,43.2,43.24
    .turnin -98284 >>Turn in Camping 101: Enchanting - |cMC_FRIENDLY_Nasalanna Windsinger|r
    .req prof=333:1:Enchanting
step
    >>|cffffd100{area:16624=Shen'dar Village}: kill these as you meet them|r
    >>Prideclaws and Galestriders share the meadows around {area:16624=Shen'dar Village}; the Galestriders graze thickest just west of it. They drop both the Small Eggs and the Strider Meat for Zerril Softbreeze.
    .goto 2521,42.32,39.19,40,0
    .goto 2521,45.67,41.41,40,0
    .goto 2521,47.66,38.93,29,0
    .goto 2521,37,46.86,28,0
    .goto 2521,36.3,52.76,40,0
    .complete -92553,1 >>Collect |cMC_LOOT_Small Egg|r (Hippogryph Protector, Hippogryph Matriarch)
    .goto 2521,38.6,43.6,40,0
    .goto 2521,39.6,42.3,40,0
    .goto 2521,40.1,44.7,40,0
    .goto 2521,40.4,40,40,0
    .goto 2521,41.6,42,40,0
    .goto 2521,42.1,44.4,40,0
    .goto 2521,41.4,38.3,40,0
    .goto 2521,42.8,40.3,40,0
    .complete -92553,2 >>Collect |cMC_LOOT_Strider Meat|r (Galestrider)
step
    >>|cffffd100{area:16624=Shen'dar Village} hand-ins|r
    >>Zerril Softbreeze, Teeri Wellwind, Taleen Shimmerthread, Danarii Bellowveil and Constable Aonda all stand in {area:16624=Shen'dar Village}. If you are still short of Strider Meat, the Galestriders graze just west of the village; the Al'Aketh camps south and south-east of it are a level or two higher.
    .goto 2521,43.78,43.85
    .turnin -92553 >>Turn in Restocking the Larders - |cMC_FRIENDLY_Zerril Softbreeze|r
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: kill these as you meet them|r
    >>The apprentices practise north-east of the village. The bandit camps are north-east of the village; "Badwind" Bennic holds the top camp. Bandits carry the stolen windstones.
    .goto 2521,41.8,42.6,40,0
    .goto 2521,42.4,45.4,40,0
    .goto 2521,43.9,43.3,40,0
    .goto 2521,44.7,45.4,40,0
    .goto 2521,46.3,42.9,40,0
    .goto 2521,45.5,41,40,0
    .goto 2521,45.1,38.7,40,0
    .goto 2521,46.1,36.6,40,0
    .complete -92515,1 >>Collect |cMC_LOOT_Prideclaw Pelt|r (Prideclaw)
    .goto 2521,45.8,41.6,40,0
    .goto 2521,45.9,40.3,22,0
    .goto 2521,46.2,39.1,36,0
    .goto 2521,47.2,40.4,28,0
    .goto 2521,45.9,37.3,40,0
    .goto 2521,47.6,38.8,40,0
    .complete -94411,1 >>Kill |cMC_ENEMY_High Order Apprentice|r
    .goto 2521,47.1,40.2,25,0
    .goto 2521,48.3,38,40,0
    .goto 2521,47.4,36.4,40,0
    .goto 2521,49.6,39.4,40,0
    .goto 2521,49.7,35.3,33,0
    .goto 2521,50.5,33.9,31,0
    .complete -93319,1 >>Collect |cMC_LOOT_Pilfered Windstone|r (Highlands Bandit, "Badwind" Bennic)
    .goto 2521,47.1,40.2,25,0
    .goto 2521,48.3,38,40,0
    .goto 2521,47.4,36.4,40,0
    .goto 2521,49.6,39.4,40,0
    .goto 2521,49.7,35.3,33,0
    .goto 2521,50.4,33.8,24,0
    .complete -92517,1 >>Kill |cMC_ENEMY_Highlands Bandit|r
    .goto 2521,50.62,34.27
    .complete -92517,2 >>Kill |cMC_ENEMY_"Badwind" Bennic|r |cff9a9a9a(Below ground)|r
step
    .se group
    >>|cffffd100Shen'dar bounty board|r
    .goto 2521,43.33,45.87
    .accept 93318 >>Accept WANTED: Vulgara the Insatiable |cff9a9a9a(the bounty board)|r
    .req nivel=4;pre=92514+93461
step
    >>|cffffd100{area:16624=Shen'dar Village} turn-ins|r
    .goto 2521,45.58,45.45
    .turnin -92517 >>Turn in The Criminal Element - |cMC_FRIENDLY_Constable Aonda|r
    .goto 2521,45.58,45.45
    .accept 93036 >>Accept Infiltrating the Cult - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=5;pre=92517
    .goto 2521,44.79,45.43
    .turnin -93036 >>Turn in Infiltrating the Cult
    .goto 2521,44.79,45.43
    .accept 92529 >>Accept Falaath Village
    .req nivel=5;pre=93036
    .goto 2521,44.59,44.46
    .turnin -92515 >>Turn in The Problem With Prideclaws - |cMC_FRIENDLY_Indari Sunseam|r
    .goto 2521,44.39,44.94
    .turnin -93319 >>Turn in Pilfered Windstones - |cMC_FRIENDLY_Teeri Wellwind|r
    .goto 2521,44.86,45.13 << Warrior
    .goto 2521,45.13,44.31 << Druid
    .goto 2521,45.03,45.79 << Mage
    .goto 2521,45.2,44.28 << Hunter
    .goto 2521,43.45,44.81 << Shaman
    .goto 2521,43.1,43.32 << Rogue
    .trainer >>Train your class spells
    .goto 2521,43.47,44.67
    .turnin -94411 >>Turn in Meddlesome Mages - |cMC_FRIENDLY_Illaya Amberwind|r
step
    .se group
    >>|cffffd100Vulgara the Insatiable|r
    >>Vulgara the Insatiable lurks south of the village, among the Prideclaws. Vulgara the Insatiable is elite: grouping up is advised.
    .goto 2521,42.66,52.8
    .complete -93318,1 >>Collect |cMC_LOOT_Vulgara's Head|r (Vulgara the Insatiable)
step
    >>|cffffd100Falaath Village|r
    >>Falaath Village lies south of Shen'dar. Missionary Jasaan meets you at its edge; search the wardrobe in the house behind him.
    .goto 2521,46.8,56.18
    .turnin -92529 >>Turn in Falaath Village - |cMC_FRIENDLY_Missionary Jasaan|r
    .goto 2521,46.8,56.18
    .accept 92528 >>Accept Among the Faithful - |cMC_FRIENDLY_Missionary Jasaan|r
    .req nivel=5;pre=92529
    .goto 2521,48.84,53.93
    .complete -92528 >>Complete Among the Faithful |cff9a9a9a(search the wardrobe)|r
step
    >>|cffffd100Constable Aonda|r
    >>Constable Aonda waits in {area:16624=Shen'dar Village} for what you found in the wardrobe.
    .goto 2521,45.58,45.45
    .turnin -92528 >>Turn in Among the Faithful - |cMC_FRIENDLY_Constable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92550 >>Accept Havoc in the Highlands - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=5;pre=92528
    .goto 2521,45.58,45.45
    .accept 93926 >>Accept The Western Watch - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=5;pre=92528
    .goto 2521,45.15,45.19
    .accept 92551 >>Accept Stolen Supplies - |cMC_FRIENDLY_Danarii Bellowveil|r
    .req nivel=5;pre=92528
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: kill these as you meet them|r
    >>Back at Falaath Village: Stormcallers and Living Lightning fill the village, the Supply Caches stand among the houses and Commander Cyclas waits at its south-east end.
    .goto 2521,48.3,55,40,0
    .goto 2521,49.7,55.1,30,0
    .goto 2521,48.8,57.7,34,0
    .complete -92550,2 >>Kill |cMC_ENEMY_Living Lightning|r
    .goto 2521,48.08,54.52,8,0
    .goto 2521,48.5,55.8,8,0
    .goto 2521,48.83,54.26,8,0
    .goto 2521,49,53.6,8,0
    .goto 2521,49.06,53.99,8,0
    .goto 2521,49.4,57.08,8,0
    .goto 2521,49.46,56.3,8,0
    .goto 2521,49.49,54.65,8,0
    .complete -92551,1 >>Collect |cMC_LOOT_Stolen Shen'dar Supplies|r (Supply Cache)
    .goto 2521,47.7,54.7,39,0
    .goto 2521,48.4,53.2,40,0
    .goto 2521,49.6,56.1,40,0
    .goto 2521,48.2,57.4,40,0
    .goto 2521,50.3,54.3,16,0
    .goto 2521,49.8,58.3,40,0
    .complete -92550,1 >>Kill |cMC_ENEMY_Al'Aketh Stormcaller|r
    .goto 2521,50.39,56.96
    .complete -92550,3 >>Collect |cMC_LOOT_Commander Cyclas's Head|r (Commander Cyclas)
step
    .se group
    >>|cffffd100Danarii Bellowveil|r
    .goto 2521,45.15,45.19
    .turnin -93318 >>Turn in WANTED: Vulgara the Insatiable - |cMC_FRIENDLY_Danarii Bellowveil|r
step
    >>|cffffd100The {area:17674=West Pylon Watchtower}|r
    >>Head south-west to the {area:17674=West Pylon Watchtower}. Peacekeeper Vaaniel is at the top; the Bloody Note lies beside him.
    .goto 2521,42.34,62.1
    .complete -93926,1 >>Talk to |cMC_FRIENDLY_Peacekeeper Vaaniel|r |cff9a9a9a(talk to Peacekeeper Vaaniel)|r
    .goto 2521,42.29,62.1
    .turnin -93926 >>Turn in The Western Watch - |cMC_FRIENDLY_Peacekeeper Vaaniel|r
    .goto 2521,42.29,62.1
    .accept 93927 >>Accept A Last Request - |cMC_FRIENDLY_Peacekeeper Vaaniel|r
    .req nivel=5;pre=93926
    .goto 2521,42.37,62.07
    .complete -93927,1 >>Collect |cMC_LOOT_Bloody Note|r (Bloody Note)
step
    >>|cffffd100Skypriest Aanders|r
    >>Aanders and the fallen guards are just south-west of the tower. Take Raani's feather and the Shadowsong signet from the bodies.
    .goto 2521,41.55,62.99
    .complete -93927,2 >>Kill |cMC_ENEMY_Skypriest Aanders|r
    .goto 2521,41.06,64.06
    .complete -93927,3 >>Collect |cMC_LOOT_Raani's Lucky Feather|r (Raani Windgazer)
    .goto 2521,40.98,64.09
    .complete -93927,4 >>Collect |cMC_LOOT_Shadowsong Family Signet|r (Arvensus Shadowsong)
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: kill these as you meet them|r
    >>The hippogryph nests are north-west of the {area:17674=West Pylon Watchtower}, west of Falaath Village. The Matriarch sits at their western end; Hippogryph Down lies on the ground around the nests.
    .goto 2521,40.3,59.4,30,0
    .goto 2521,39.8,57.1,40,0
    .goto 2521,40.7,54.8,40,0
    .goto 2521,37.7,57.2,40,0
    .goto 2521,38.7,54.7,40,0
    .goto 2521,36.7,59.7,36,0
    .goto 2521,40.2,52.5,40,0
    .goto 2521,35.82,56.96,40,0
    .complete -92516,1 >>Kill |cMC_ENEMY_Hippogryph Youth|r
    .goto 2521,37.8,56.4,40,0
    .goto 2521,36.7,56.4,40,0
    .goto 2521,38.2,54.4,40,0
    .goto 2521,36.3,54,40,0
    .goto 2521,34.7,58.6,40,0
    .goto 2521,34.5,56.2,40,0
    .goto 2521,38,52.5,40,0
    .goto 2521,34.4,54,40,0
    .complete -92516,2 >>Kill |cMC_ENEMY_Hippogryph Protector|r
    .goto 2521,33.19,54.37,8,0
    .goto 2521,33.92,55.21,8,0
    .goto 2521,34.23,58.03,8,0
    .goto 2521,34.28,51.31,8,0
    .goto 2521,34.47,52.82,8,0
    .goto 2521,34.95,56.97,8,0
    .goto 2521,35.04,53.99,8,0
    .goto 2521,35.15,51.03,8,0
    .complete -93951,1 >>Collect |cMC_LOOT_Hippogryph Down|r (Hippogryph Down)
    .goto 2521,35.2,54.1,15,0
    .goto 2521,34.6,51.9,24,0
    .goto 2521,33,54.6,15,0
    .complete -92516,3 >>Kill |cMC_ENEMY_Hippogryph Matriarch|r
step
    >>|cffffd100{area:16624=Shen'dar Village} hand-ins|r
    .goto 2521,44.39,44.94
    .turnin -92516 >>Turn in Hippogryph Harassment - |cMC_FRIENDLY_Teeri Wellwind|r
    .goto 2521,44.8,44.25
    .turnin -93951 >>Turn in A Little Beauty - |cMC_FRIENDLY_Taleen Shimmerthread|r
    .goto 2521,45.15,45.19
    .turnin -92551 >>Turn in Stolen Supplies - |cMC_FRIENDLY_Danarii Bellowveil|r
    .goto 2521,45.58,45.45
    .turnin -92550 >>Turn in Havoc in the Highlands - |cMC_FRIENDLY_Constable Aonda|r
    .goto 2521,45.58,45.45
    .turnin -93927 >>Turn in A Last Request - |cMC_FRIENDLY_Constable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92579 >>Accept To Valanaar - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=6;todas=92550+93927
    .goto 2521,45.58,45.45
    .accept 93948 >>Accept Deliver the Signet - |cMC_FRIENDLY_Constable Aonda|r
    .req nivel=6;todas=92550+93927
step
    >>|cffffd100Fendaal Windstone|r
    >>On the road south-east to {area:16638=Valanaar}, Fendaal Windstone watches the Al'Aketh Assassins just north of him.
    .goto 2521,56.73,61.04
    .accept 98512 >>Accept Al'Aketh Assassins - |cMC_FRIENDLY_Fendaal Windstone|r
    .req nivel=6
    .goto 2521,57.9,61.1,40,0
    .goto 2521,55.73,60.52,40,0
    .goto 2521,54.7,62.8,40,0
    .goto 2521,54.2,58.3,40,0
    .complete -98512,1 >>Kill |cMC_ENEMY_Al'Aketh Assassin|r
    .goto 2521,56.73,61.04
    .turnin -98512 >>Turn in Al'Aketh Assassins - |cMC_FRIENDLY_Fendaal Windstone|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,66.16,76.54
    .turnin -93948 >>Turn in Deliver the Signet - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .goto 2521,66.13,76.68
    .turnin -92579 >>Turn in To Valanaar - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,66.13,76.68
    .accept 92700 >>Accept The Grand Skyseer - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=4;pre=92579
    .goto 2521,66.13,76.68
    .accept 93949 >>Accept Bugged - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=6;pre=93948
step
    >>|cffffd100Back to {area:16638=Valanaar}|r
    .goto 2521,65.88,74.36
    .accept 94897 >>Accept The Fate of a Loved One
    .req nivel=8
    .goto 2521,65.88,74.36
    .accept 94896 >>Accept Aid For The Refugees
    .req nivel=8
    .goto 2521,63.93,75.06
    .accept 94484 >>Accept Unnerving Silence - |cMC_FRIENDLY_Lotheluum Starbreeze|r
    .req nivel=8;fechada=94493
step
    >>|cffffd100Skyhoppers|r
    >>Skyhoppers hop about the fields just west of Valennia.
    .goto 2521,63.4,76.7,40,0
    .goto 2521,63.2,74,37,0
    .goto 2521,65.4,75.8,40,0
    .goto 2521,63.7,78.7,40,0
    .goto 2521,62,73.8,40,0
    .goto 2521,61.1,76.5,26,0
    .complete -93949,1 >>Kill |cMC_ENEMY_Skyhopper|r
step
    >>|cffffd100Ayessa Dawnsinger|r
    .goto 2521,66.13,76.68
    .turnin -93949 >>Turn in Bugged - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,59.07,79.75
    .turnin -92700 >>Turn in The Grand Skyseer - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,59.07,79.75
    .accept 92708 >>Accept A Grand Adventure - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=7;pre=92700
    .goto 2521,59.07,79.75
    .accept 93735 >>Accept The Broken Construct - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=4;pre=92700
    .goto 2521,59.15,79.73
    .complete -92708 >>Complete A Grand Adventure |cff9a9a9a(talk to Ayessa Dawnsinger)|r
    .goto 2521,59.07,79.75
    .turnin -92708 >>Turn in A Grand Adventure - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .xp 10 >>Reach level 10 << Shaman
    .goto 2521,58.23,78.57 << Shaman
    .accept 97243 >>Accept Call of Fire - |cMC_FRIENDLY_Sessaria Skystride|r |cff9a9a9a(Sessaria Skystride, beside Ayessa Dawnsinger: Call of Fire)|r << Shaman
    .req nivel=10;fechada=1524 << Shaman
    .goto 2521,58.13,78.29
    .accept 93736 >>Accept Unwelcome Spirits - |cMC_FRIENDLY_Endaria Mistgaze|r
    .req nivel=4;pre=92700
step
    >>|cffffd100Nyalah Brightfire and Alvarion Windfield|r
    >>Nyalah Brightfire waits inside a house on {area:16638=Valanaar}'s western edge; Alvarion Windfield is close by.
    .goto 2521,62.13,72.63
    .home 16638 >>Set your Hearthstone: {area:16638=Valanaar}
    .goto 2521,62.09,73.26
    .accept 92679 >>Accept Blood Tithe - |cMC_FRIENDLY_Alvarion Windfield|r
    .req nivel=5
    .goto 2521,62.09,73.26
    .complete -92679,2 >>Talk to |cMC_FRIENDLY_Alvarion Windfield|r
    .xp 10 >>Reach level 10 << Hunter
    .goto 2521,59.58,72.6 << Hunter
    .accept 94978 >>Accept Taming the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r |cff9a9a9a(Quel'ana Quickgale, a few steps west of Nyalah Brightfire: Taming the Beast, the first rod)|r << Hunter
    .req nivel=10 << Hunter
    .goto 2521,60.63,72.69
    .accept 93317 >>Accept Crab Season - |cMC_FRIENDLY_Nyalah Brightfire|r |cff9a9a9a(Nyalah Brightfire, inside)|r
    .req nivel=4
step
    >>|cffffd100Riaani Nightwind|r
    >>Riaani Nightwind stands in the {area:16626=Gustberry Lowlands} just north-west of town.
    .goto 2521,58.98,73.02
    .turnin -93735 >>Turn in The Broken Construct - |cMC_FRIENDLY_Riaani Nightwind|r
    .goto 2521,58.98,73.02
    .accept 93737 >>Accept The Broken Construct - |cMC_FRIENDLY_Riaani Nightwind|r
    .req nivel=4;pre=93735
    .goto 2521,58.98,73.02
    .complete -93737,1 >>Talk to |cMC_FRIENDLY_Riaani Nightwind|r
    .xp 10 >>Reach level 10 << Warrior
    .goto 2521,59.82,72.85 << Warrior
    .accept 94003 >>Accept The Skybreaker Bulwark - |cMC_FRIENDLY_Seena Skybreaker|r |cff9a9a9a(Seena Skybreaker, beside Riaani Nightwind: The Skybreaker Bulwark)|r << Warrior
    .req nivel=10 << Warrior
step
    >>|cffffd100{area:16663=Windfield Orchard}|r
    >>{area:16663=Windfield Orchard} is west of {area:16638=Valanaar} along the coast road.
    .goto 2521,46.7,81.95
    .complete -92679,1 >>Talk to |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .turnin -92679 >>Turn in Blood Tithe - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .accept 92682 >>Accept Make Yourself Useful - |cMC_FRIENDLY_Aamelia Windfield|r
    .req nivel=5;pre=92679
    .goto 2521,46.7,81.95
    .accept 92683 >>Accept Flutterfly Dust - |cMC_FRIENDLY_Aamelia Windfield|r
    .req nivel=5;pre=92679
    .goto 2521,46.7,81.95
    .accept 92684 >>Accept Ornery Ornery Galestriders - |cMC_FRIENDLY_Aamelia Windfield|r
    .req nivel=5;pre=92679
step
    >>|cffffd100The orchard|r
    >>Stormapples and flutterfly dust lie all over the orchard; Hungry Bandits raid it. Galestriders graze in the fields east of it. The broken construct floats at the orchard's north edge.
    .goto 2521,46.01,79.32,8,0
    .goto 2521,46.08,78.89,8,0
    .goto 2521,46.19,78.32,8,0
    .goto 2521,46.23,79.65,8,0
    .goto 2521,46.3,79.2,8,0
    .goto 2521,46.34,80.1,8,0
    .goto 2521,46.45,78.49,8,0
    .goto 2521,46.5,78.13,8,0
    .complete -92682,1 >>Collect |cMC_LOOT_Ripe Stormapple|r (Ripe Stormapple) |cff9a9a9a(Ripe Stormapples)|r
    .goto 2521,47.9,82.6,40,0
    .goto 2521,49.5,82.3,36,0
    .goto 2521,46.7,79.8,40,0
    .goto 2521,49,84.5,40,0
    .goto 2521,48.5,79.4,40,0
    .goto 2521,49.9,80.5,40,0
    .complete -92682,2 >>Kill |cMC_ENEMY_Hungry Bandit|r |cff9a9a9a(Hungry Bandits)|r
    .goto 2521,50,82.3,40,0
    .goto 2521,51.5,82.4,40,0
    .goto 2521,51.6,79.9,40,0
    .goto 2521,53.2,78.5,40,0
    .goto 2521,49.4,79.6,40,0
    .goto 2521,49.37,75.15,40,0
    .goto 2521,52.9,70.3,40,0
    .goto 2521,55.6,69.7,40,0
    .complete -92684,1 >>Collect |cMC_LOOT_Lowlands Galestrider Tenderloin|r (Ornery Galestrider)
    .goto 2521,49.9,81.5,40,0
    .goto 2521,50.5,80.1,26,0
    .goto 2521,48.4,78.7,37,0
    .goto 2521,51.7,82.7,40,0
    .goto 2521,49.7,77.4,35,0
    .goto 2521,47.6,76.8,40,0
    .goto 2521,51.4,76.5,19,0
    .complete -92683,1 >>Collect |cMC_LOOT_Flutterfly Dust|r (Flutterfly Dust)
    .goto 2521,48.92,78.65
    .accept 92698 >>Accept What Is My Purpose?
    .req nivel=5;pre=92679
    .goto 2521,51.18,86.09 << Shaman
    .turnin -97243 >>Turn in Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r << Shaman
    .goto 2521,51.18,86.09 << Shaman
    .accept 97244 >>Accept Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r << Shaman
    .req nivel=10;pre=97243 << Shaman
step
    >>|cffffd100Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .turnin -92682 >>Turn in Make Yourself Useful - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .turnin -92684 >>Turn in Ornery Ornery Galestriders - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .turnin -92683 >>Turn in Flutterfly Dust - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .turnin -92698 >>Turn in What Is My Purpose? - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .accept 92685 >>Accept The Hills Have Eyes - |cMC_FRIENDLY_Aamelia Windfield|r
    .req nivel=5;todas=92682+92683+92684
step
    >>|cffffd100{area:16626=Gustberry Lowlands}: kill these as you meet them|r
    >>The Highwayman Bandits hold the hills north of {area:16663=Windfield Orchard}; they drop the Blood-Stained Bandit Masks.
    .goto 2521,46.5,80.8,40,0
    .goto 2521,45.9,77.9,40,0
    .goto 2521,47.8,77.7,40,0
    .goto 2521,47.83,74.74,40,0
    .goto 2521,49.8,76.2,40,0
    .goto 2521,50.5,73.1,40,0
    .goto 2521,51.4,69.6,40,0
    .goto 2521,54.4,73.1,40,0
    .complete -92685,1 >>Collect |cMC_LOOT_Blood-Stained Bandit Mask|r (Bandit Highwayman)
    .goto 2521,43.26,74.5,8,0
    .goto 2521,43.54,74.64,8,0
    .goto 2521,43.66,75.08,8,0
    .goto 2521,43.85,75.37,8,0
    .goto 2521,44.7,73.4,8,0
    .goto 2521,44.71,76.76,8,0
    .goto 2521,44.8,74.2,8,0
    .goto 2521,45.04,73.61,8,0
    .complete -93737,4 >>Collect |cMC_LOOT_Air Construct Core|r (Construct Parts)
step
    >>|cffffd100Standing Our Ground|r
    .goto 2521,46.7,81.95
    .turnin -92685 >>Turn in The Hills Have Eyes - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,46.7,81.95
    .accept 92693 >>Accept Standing Our Ground - |cMC_FRIENDLY_Aamelia Windfield|r
    .req nivel=5;pre=92685
    .goto 2521,46.66,81.91
    .complete -92693,1 >>Talk to |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,47.53,78.51,15,0
    .goto 2521,49,77.9,40,0
    .goto 2521,48.3,76.1,40,0
    .complete -92693,2 >>Kill |cMC_ENEMY_Ferauu the Bludgeon|r
    .goto 2521,47.28,79.86
    .turnin -92693 >>Turn in Standing Our Ground - |cMC_FRIENDLY_Aamelia Windfield|r
    .goto 2521,47.28,79.86
    .accept 92703 >>Accept Deliver the News - |cMC_FRIENDLY_Aamelia Windfield|r
    .req nivel=5;pre=92693
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: kill these as you meet them|r
    >>The Crystallized Lightning lies in a cave in the hills north-west of Riaani Nightwind.
    .goto 2521,51.54,70.55,34,0
    .goto 2521,52.2,74.8,40,0
    .goto 2521,53.6,77.4,40,0
    .complete -93317,1 >>Collect |cMC_LOOT_Windsong Crawler Meat|r (Windsong Crawler)
    .goto 2521,51.4,67.5,8,0
    .goto 2521,51.8,67.28,8,0
    .goto 2521,51.9,65.6,8,0
    .goto 2521,52.8,64.8,8,0
    .goto 2521,52.87,66.23,8,0
    .goto 2521,53.16,65.56,8,0
    .complete -93737,2 >>Collect |cMC_LOOT_Crystallized Lightning|r (Construct Parts) |cff9a9a9a(Below ground)|r
    .goto 2521,51.6,71.9 << Hunter
    .complete -94978,1 >>Kill |cMC_ENEMY_Windsong Crawler|r |cff9a9a9a(tame one with Quel'ana Quickgale's first Taming Rod while you are among them)|r << Hunter
step
    >>|cffffd100Enchanted Gyrozephyr|r
    >>The Enchanted Gyrozephyrs lie under water far to the north, east of {area:16624=Shen'dar Village} and south-west of {area:16625=Windsong Lake}.
    .goto 2521,49.4,46,8,0
    .goto 2521,49.94,44.85,8,0
    .goto 2521,50.56,44.37,8,0
    .goto 2521,51.51,46.51,8,0
    .goto 2521,52.4,45.8,8,0
    .goto 2521,52.77,51.6,8,0
    .goto 2521,52.8,49.7,8,0
    .goto 2521,53.07,51.26,8,0
    .complete -93737,3 >>Collect |cMC_LOOT_Enchanted Gyrozephyr|r (Construct Parts) |cff9a9a9a(Underwater)|r
step
    >>|cffffd100Alvarion Windfield and Riaani Nightwind|r
    .goto 2521,62.09,73.26
    .turnin -92703 >>Turn in Deliver the News - |cMC_FRIENDLY_Alvarion Windfield|r
step << Warrior/Hunter/Rogue/Shaman/Druid
    >>|cffffd100Class trainer|r
    .goto 2521,63.93,75.06 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.82,72.85 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.82,72.48 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.58,72.6 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,58.23,78.57 << Warrior/Hunter/Rogue/Shaman/Druid
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Shaman/Druid
step << Warlock
    >>|cffffd100Warlock trainer|r
    .goto 1411,40.6,68.4 << Warlock
    .trainer >>Train your class spells |cff9a9a9a(Rupert Boch in {zone:1420=Tirisfal Glades}; {area:16638=Valanaar} has no warlock trainer)|r << Warlock
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,60.63,72.69
    .turnin -93317 >>Turn in Crab Season - |cMC_FRIENDLY_Nyalah Brightfire|r
    .goto 2521,58.98,73.02
    .turnin -93737 >>Turn in The Broken Construct - |cMC_FRIENDLY_Riaani Nightwind|r
    .goto 2521,58.98,73.02
    .accept 93738 >>Accept The Broken Construct - |cMC_FRIENDLY_Riaani Nightwind|r
    .req nivel=4;pre=93737
step << Hunter
    >>|cffffd100Taming the Beast|r
    >>Quel'ana Quickgale takes back the first Taming Rod and hands you two more, one at a time: Ornery Galestriders and Vuldren Alphas roam the fields just north of her. Tame each with its rod and bring the rod back to her. Quel'dora Quickgale, beside her, teaches {spell:5149=Beast Training}.
    .goto 2521,59.58,72.6
    .turnin -94978 >>Turn in Taming the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r
    .goto 2521,59.58,72.6
    .accept 94979 >>Accept Taming the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r
    .req nivel=10;pre=94978
    .goto 2521,59.9,69.8
    .complete -94979,1 >>Kill |cMC_ENEMY_Ornery Galestrider|r
    .goto 2521,59.58,72.6
    .turnin -94979 >>Turn in Taming the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r
    .goto 2521,59.58,72.6
    .accept 94013 >>Accept Taming the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r
    .req nivel=10;pre=94979;fechada=6063
    .goto 2521,61.6,68.8
    .complete -94013,1 >>Kill |cMC_ENEMY_Vuldren Alpha|r
    .goto 2521,59.58,72.6
    .turnin -94013 >>Turn in Taming the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r
    .goto 2521,59.58,72.6
    .accept 94050 >>Accept Training the Beast - |cMC_FRIENDLY_Quel'ana Quickgale|r
    .req nivel=10;pre=94013
    .goto 2521,59.59,72.53
    .turnin -94050 >>Turn in Training the Beast - |cMC_FRIENDLY_Quel'dora Quickgale|r
step
    >>|cffffd100Ayessa Dawnsinger|r
    >>Belathaan Brightwish waits on the road north of {area:16638=Valanaar}, towards the {area:16629=Shrine of Akir}.
    .goto 2521,59.07,79.75
    .turnin -93738 >>Turn in The Broken Construct - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,59.07,79.75
    .accept 93746 >>Accept A Firm Response - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=4;pre=93738
    .goto 2521,59.92,57.03
    .complete -93746,1 >>Kill |cMC_ENEMY_Belathaan Brightwish|r
    .goto 2521,59.07,79.75
    .turnin -93746 >>Turn in A Firm Response - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,59.07,79.75
    .accept 92871 >>Accept In Service of Zephras - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=6;pre=93746
    .goto 2521,59.07,79.75
    .accept 93740 >>Accept Blood for Blood - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=6;pre=93746
step
    >>|cffffd100Valennia Stormfist|r
    .goto 2521,66.13,76.68
    .turnin -92871 >>Turn in In Service of Zephras - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,66.13,76.68
    .accept 93320 >>Accept Tower Defense - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=6;pre=92860+92871
step << Druid
    >>|cffffd100Lotheluum Starbreeze|r
    >>Lotheluum Starbreeze stands on {area:16638=Valanaar}'s east side. Urs'endris waits by the falls just north of the {area:17675=East Pylon Watchtower}: leave town to the north, climb the ridge east of the road and glide down to him with {spell:1259416=Walk on Air}.
    .goto 2521,63.93,75.06
    .accept 94006 >>Accept The Great Ursera Spirit - |cMC_FRIENDLY_Lotheluum Starbreeze|r
    .req nivel=10
    .goto 2521,69.69,61.57
    .turnin -94006 >>Turn in The Great Ursera Spirit - |cMC_FRIENDLY_Urs'endris|r
    .goto 2521,69.69,61.57
    .accept 94638 >>Accept Strength and Mercy - |cMC_FRIENDLY_Urs'endris|r
    .req nivel=10;pre=94006
step
    >>|cffffd100The {area:17675=East Pylon Watchtower}|r
    >>Head north-east to the {area:17675=East Pylon Watchtower}. The Al'Aketh camp is just west of it, with Commander Belguilos at its north end. Every cultist can drop a windstone charm.
    .goto 2521,69.57,67.12
    .turnin -93320 >>Turn in Tower Defense
    .goto 2521,69.57,67.12
    .accept 92642 >>Accept Disrupting Logistics
    .req nivel=6;pre=93320
    .goto 2521,69.57,67.12
    .accept 92645 >>Accept Breaking the Breaker
    .req nivel=6;pre=93320
    .goto 2521,65,66.7
    .complete -92642,1 >>Kill |cMC_ENEMY_Al'Aketh Healer|r
    .goto 2521,65.2,67.9,40,0
    .goto 2521,65.1,66.1,35,0
    .goto 2521,65.8,64.9,40,0
    .goto 2521,65.5,69.8,28,0
    .goto 2521,62.9,66.8,34,0
    .goto 2521,63.6,69.6,40,0
    .complete -92642,2 >>Kill |cMC_ENEMY_Al'Aketh Brawler|r
    .goto 2521,65.58,65.62
    .complete -92645,1 >>Kill |cMC_ENEMY_Commander Belguilos|r
    .goto 2521,65.7,65.1,40,0
    .goto 2521,64.8,66.9,40,0
    .goto 2521,62.7,62,40,0
    .goto 2521,60.3,62.6,40,0
    .goto 2521,61.4,70.9,40,0
    .goto 2521,65.5,56.7,40,0
    .goto 2521,62.6,52.7,40,0
    .goto 2521,59.4,52.5,40,0
    .complete -93740,1 >>Collect |cMC_LOOT_Al'Aketh Windstone Charm|r (Al'Aketh Preacher, Al'Aketh Pillager, Al'Aketh Stormchaser)
    .goto 2521,64.43,63.71 << Shaman
    .complete -97244,1 >>Collect |cMC_LOOT_Faladiel's Heart|r (Skypriest Faladiel) |cff9a9a9a(Skypriest Faladiel, on the hill west of the falls just north of the watchtower)|r << Shaman
    .goto 2521,69.57,67.12
    .turnin -92642 >>Turn in Disrupting Logistics
    .goto 2521,69.57,67.12
    .turnin -92645 >>Turn in Breaking the Breaker
    .goto 2521,69.57,67.12
    .accept 92880 >>Accept Return to Valanaar
    .req nivel=6;todas=92642+92645
step
    >>|cffffd100Back to {area:16638=Valanaar}|r
    .goto 2521,59.07,79.75
    .turnin -93740 >>Turn in Blood for Blood - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,66.13,76.68
    .turnin -92880 >>Turn in Return to Valanaar - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,66.13,76.68
    .accept 92881 >>Accept The High Elder's Request - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=6;pre=92880
    .goto 2521,66.16,76.54
    .turnin -92881 >>Turn in The High Elder's Request - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .goto 2521,66.16,76.54
    .accept 92643 >>Accept The Turncoat - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .req nivel=6;todas=92881+92880
step
    >>|cffffd100The turncoat|r
    >>The turncoat's house is in the {area:16626=Gustberry Lowlands} north-west of {area:16638=Valanaar}, just north of Fendaal Windstone.
    .goto 2521,56,58.8
    .complete -92643 >>Complete The Turncoat |cff9a9a9a(search the dead cultist in the house)|r
    .goto 2521,55.99,58.76
    .turnin -92643 >>Turn in The Turncoat - |cMC_FRIENDLY_Dead Cultist|r
    .goto 2521,55.99,58.76
    .accept 92644 >>Accept Unfortunate News - |cMC_FRIENDLY_Dead Cultist|r
    .req nivel=6;pre=92643
step << Druid
    >>|cffffd100Ur'endra|r
    >>Ur'endra has her lair in a cave in the bluffs just south of the turncoat's house, where the {area:16623=Shen'dar Highlands} meet the {area:16626=Gustberry Lowlands}.
    .goto 2521,53.92,65.36,15,0
    .goto 2521,55.4,67.7,18,0
    .complete -94638,1 >>Kill |cMC_ENEMY_Ur'endra|r
step << Shaman
    >>|cffffd100{zone:2521=Zephras Isle}|r
    .goto 2521,51.2,86.2,20
step << Shaman
    >>|cffffd100Olariaan Swiftburn|r
    >>Take Faladiel's Heart to Olariaan Swiftburn at the Shrine of Flames, south-west of {area:16638=Valanaar}, then head west into the {area:16623=Shen'dar Highlands}: Kuramaa's home is in the hills south of the Windsong Crawlers' lakes.
    .goto 2521,51.18,86.09
    .turnin -97244 >>Turn in Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .goto 2521,51.18,86.09
    .accept 97245 >>Accept Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .req nivel=10;pre=97244
    .goto 2521,42.44,68.75
    .complete -97245,1 >>Collect |cMC_LOOT_Kuramaa's Mask|r (Kuramaa)
step << Shaman
    >>|cffffd100{zone:2521=Zephras Isle}|r
    .goto 2521,51.2,86.2,20
step << Shaman
    >>|cffffd100The Eternal Flame|r
    >>Back to Olariaan Swiftburn. Wait for him to light the Brazier of Offering, then carry the flame straight to the Brazier of Eternal Flame beside Sessaria Skystride in {area:16638=Valanaar} before the timer runs out.
    .goto 2521,51.18,86.09
    .turnin -97245 >>Turn in Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .goto 2521,51.18,86.09
    .accept 97257 >>Accept Call of Fire - |cMC_FRIENDLY_Olariaan Swiftburn|r
    .req nivel=10;pre=97245
    .complete -97257 >>Complete Call of Fire
    .goto 2521,58.23,78.57
    .turnin -97257 >>Turn in Call of Fire - |cMC_FRIENDLY_Sessaria Skystride|r
step
    >>|cffffd100Unfortunate News|r
    .goto 2521,66.16,76.54
    .turnin -92644 >>Turn in Unfortunate News - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .goto 2521,66.16,76.54
    .accept 94568 >>Accept The Cult's True Plans - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .req nivel=6;pre=92644
    .goto 2521,66.17,76.51
    .complete -94568 >>Complete The Cult's True Plans |cff9a9a9a(talk to Talaanis Shadowsong)|r
    .goto 2521,66.16,76.54
    .turnin -94568 >>Turn in The Cult's True Plans - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .goto 2521,66.16,76.54
    .accept 92640 >>Accept Desperate Times - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .req nivel=6;pre=94568
step
    >>|cffffd100Desperate Times|r
    >>Valennia asks you to hear out both leaders: Ayessa Dawnsinger of the Horde and Elaadrin Evengale of the Alliance. Elaadrin Evengale's name shows red to you, but he talks to you all the same, and the quest needs both.
    .goto 2521,66.13,76.68
    .complete -92640,1 >>Talk to |cMC_FRIENDLY_Valennia Stormfist|r |cff9a9a9a(Upstairs)|r
    .goto 2521,59.07,79.75
    .complete -92640,2 >>Talk to |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,66.59,79.92
    .complete -92640,3 >>Talk to |cMC_FRIENDLY_Elaadrin Evengale|r
    .goto 2521,66.13,76.68
    .turnin -92640 >>Turn in Desperate Times - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,66.13,76.68
    .accept 93065 >>Accept Prepare for Battle - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=7;pre=92640
step
    >>|cffffd100Back to {area:16638=Valanaar}|r
    .goto 2521,63.93,75.06 << Druid
    .goto 2521,65.91,80.57 << Mage
    .goto 2521,59.82,72.85 << Warrior
    .goto 2521,59.82,72.48 << Rogue
    .goto 2521,59.58,72.6 << Hunter
    .goto 2521,58.23,78.57 << Shaman
    .trainer >>Train your class spells
step
    >>|cffffd100Desperate Times|r
    .goto 2521,61.18,70.95
    .complete -93065,1 >>Talk to |cMC_FRIENDLY_Valennia Stormfist|r |cff9a9a9a(talk to Valennia Stormfist)|r
    .goto 2521,61.09,70.98
    .turnin -93065 >>Turn in Prepare for Battle - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,61.09,70.98
    .accept 92947 >>Accept Making Our Move - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=7;pre=93065
step << Warrior
    >>|cffffd100Zaal Stormshield|r
    >>Zaal Stormshield holds the Skybreaker Bulwark on the west side of the shrine.
    .goto 2521,56.5,50.5
    .complete -94003,1 >>Collect |cMC_LOOT_Skybreaker Bulwark|r (Zaal Stormshield)
step << Druid
    >>|cffffd100Strength and Mercy|r
    >>On your way north from Valennia, Urs'endris waits by the falls north-east of you, just north of the {area:17675=East Pylon Watchtower}: from the ridge above them, glide down with {spell:1259416=Walk on Air}.
    .goto 2521,69.69,61.57
    .turnin -94638 >>Turn in Strength and Mercy - |cMC_FRIENDLY_Urs'endris|r
step
    >>|cffffd100Elegael Thornpaw|r
    >>Head north into {area:16631=Shadowgale Forest}; Elegael Thornpaw camps at its southern edge.
    .goto 2521,61.68,39.13
    .turnin -94484 >>Turn in Unnerving Silence - |cMC_FRIENDLY_Elegael Thornpaw|r
    .goto 2521,61.68,39.13
    .accept 94485 >>Accept Tears of the Lady - |cMC_FRIENDLY_Elegael Thornpaw|r
    .req nivel=8;pre=94484+94493
    .goto 2521,61.68,39.13
    .accept 94486 >>Accept Feathers for Binding - |cMC_FRIENDLY_Elegael Thornpaw|r
    .req nivel=8;pre=94484+94493
    .goto 2521,61.68,39.13
    .accept 94487 >>Accept Unwanted and Unworthy - |cMC_FRIENDLY_Elegael Thornpaw|r
    .req nivel=8;pre=94484+94493
step
    >>|cffffd100{area:16631=Shadowgale Forest}: kill these as you meet them|r
    >>Lady's Tear Moss grows around Elegael Thornpaw's camp and Shriekings fly over it. The Al'Aketh camp east of her holds the Bloody Heirloom.
    .goto 2521,58.53,40.31,8,0
    .goto 2521,58.69,39.98,8,0
    .goto 2521,58.93,38.62,8,0
    .goto 2521,59.19,38.44,8,0
    .goto 2521,59.4,39.49,8,0
    .goto 2521,59.44,39.87,8,0
    .goto 2521,59.6,40.37,8,0
    .goto 2521,59.64,40.68,8,0
    .complete -94485,1 >>Collect |cMC_LOOT_Lady's Tear Moss|r (Lady's Tear Moss)
    .goto 2521,62.9,38.8,40,0
    .goto 2521,62.7,36.9,40,0
    .goto 2521,60.2,37.8,15,0
    .goto 2521,61.1,35.5,40,0
    .goto 2521,64.8,37.7,40,0
    .goto 2521,65.1,39.7,38,0
    .complete -94487,1 >>Collect |cMC_LOOT_Bloody Heirloom|r (Al'Aketh Footsoldier, Al'Aketh Stormchaser)
    .goto 2521,60.5,39.5,40,0
    .goto 2521,60.6,37.6,40,0
    .goto 2521,61.7,36.2,40,0
    .goto 2521,60.2,34,40,0
    .goto 2521,58.1,37.3,40,0
    .goto 2521,56.1,37,40,0
    .goto 2521,55.5,39.1,40,0
    .goto 2521,57.2,40.7,40,0
    .complete -94486,1 >>Collect |cMC_LOOT_Pristine Shriekling Feather|r (Shadowgale Shriekling)
step
    >>|cffffd100Elegael Thornpaw again|r
    .goto 2521,61.68,39.13
    .turnin -94485 >>Turn in Tears of the Lady - |cMC_FRIENDLY_Elegael Thornpaw|r
    .goto 2521,61.68,39.13
    .turnin -94487 >>Turn in Unwanted and Unworthy - |cMC_FRIENDLY_Elegael Thornpaw|r
    .goto 2521,61.68,39.13
    .turnin -94486 >>Turn in Feathers for Binding - |cMC_FRIENDLY_Elegael Thornpaw|r
    .goto 2521,61.68,39.13
    .accept 94488 >>Accept The Ties That Bind - |cMC_FRIENDLY_Elegael Thornpaw|r
    .req nivel=8;todas=94485+94486+94487
    .goto 2521,61.68,39.13
    .accept 94489 >>Accept The Wounds of Betrayal - |cMC_FRIENDLY_Elegael Thornpaw|r
    .req nivel=8;todas=94485+94486+94487
step
    >>|cffffd100The Al'Aketh camp|r
    >>Commander Haalien, Jorel Windsinger and Naaleos Leafwhisper are in the cult camp east of Elegael Thornpaw. Vayn Moongaze stands at its edge. Haalien also drops a Ripped Missive: read it to start the next quest. For The Wounds of Betrayal, enter the Nightfang Den, heal 7 injured druids and find Jorel Windsinger.
    .goto 2521,63.65,36.2
    .accept 93165 >>Accept Mercy Falls on Deaf Ears - |cMC_FRIENDLY_Vayn Moongaze|r
    .req nivel=8;pre=94484+94493
    .goto 2521,65.53,36.32
    .complete -94488,1 >>Collect |cMC_LOOT_Commander Haalien's Severed Head|r (Commander Haalien)
    .goto 2521,64.96,34.95
    .complete -94489,1 >>Kill |cMC_ENEMY_Naaleos Leafwhisper|r |cff9a9a9a(Below ground)|r
    .goto 2521,64.45,34.64
    .complete -94489,2 >>Talk to |cMC_FRIENDLY_Jorel Windsinger|r |cff9a9a9a(Below ground)|r
    .goto 2521,63.7,37.1
    .complete -93165,1 >>Collect |cMC_LOOT_Al'Aketh Cultist's Ear|r (Al'Aketh Preacher, Al'Aketh Pillager, Al'Aketh Brawler)
    .goto 2521,63.65,36.2
    .turnin -93165 >>Turn in Mercy Falls on Deaf Ears - |cMC_FRIENDLY_Vayn Moongaze|r
step
    >>|cffffd100Elegael Thornpaw, last time|r
    .goto 2521,61.68,39.13
    .turnin -94488 >>Turn in The Ties That Bind - |cMC_FRIENDLY_Elegael Thornpaw|r
    .goto 2521,61.68,39.13
    .turnin -94489 >>Turn in The Wounds of Betrayal - |cMC_FRIENDLY_Elegael Thornpaw|r
    .goto 2521,61.68,39.13
    .turnin -94490 >>Turn in Ripped Missive - |cMC_FRIENDLY_Elegael Thornpaw|r
    .req pronta=1
step
    >>|cffffd100The Strange Hermit|r
    >>The hermit lives at {area:16625=Windsong Lake}'s west shore.
    .goto 2521,53.96,38.94
    .accept 93159 >>Accept The Strange Hermit - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=8
    .goto 2521,53.96,38.9
    .complete -93159,1 >>Talk to |cMC_FRIENDLY_Strange Hermit|r |cff9a9a9a(talk to Strange Hermit)|r
    .goto 2521,53.96,38.94
    .turnin -93159 >>Turn in The Strange Hermit - |cMC_FRIENDLY_Strange Hermit|r
    .goto 2521,53.96,38.94
    .accept 93160 >>Accept The Forest's Bounty - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=8;pre=93159
    .goto 2521,53.96,38.94
    .accept 93172 >>Accept Free the Hollows - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=8;pre=93159
step
    .se skill,202,1,Engineering
    .se !knows,1230656
    >>|cffffd100Camping 101: Engineering|r
    >>The Strange Hermit has a Camping 101 for engineers too, and takes it back once your Engineering skill is 20: gather or craft until then, the guide carries on meanwhile.
    .goto 2521,53.96,38.94
    .accept 98285 >>Accept Camping 101: Engineering - |cMC_FRIENDLY_Strange Hermit|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96058+97902+97918+97930+97941+97954+98287;prof=202:1:Engineering
step
    >>|cffffd100{area:16625=Windsong Lake}|r
    >>Zephyrseed cones grow south of the hermit; the Wind Hollows drift east of the lake and also drop the Wind Hollow Essences for Endaria Mistgaze's Unwelcome Spirits. The refugees' belongings lie along the north shore of {area:16625=Windsong Lake}; Resaan Nimbuswalker is at its north-west end.
    .goto 2521,55.56,39.25,8,0
    .goto 2521,55.71,40.4,8,0
    .goto 2521,55.92,40.72,8,0
    .goto 2521,56,37.78,8,0
    .goto 2521,56.02,39.97,8,0
    .goto 2521,56.8,37.98,8,0
    .goto 2521,56.92,37.25,8,0
    .goto 2521,57.03,39.33,8,0
    .complete -93160,1 >>Collect |cMC_LOOT_Zephyrseed|r (Zephyrseed Cone)
    .goto 2521,56.7,35.3
    .complete -93172,1 >>Kill |cMC_ENEMY_Wind Hollow|r
    .goto 2521,57.11,33.75,15,0
    .goto 2521,58.5,35.9,31,0
    .goto 2521,58.21,31.75,38,0
    .goto 2521,56.97,29.46,15,0
    .complete -93736,1 >>Collect |cMC_LOOT_Wind Hollow Essence|r (Wind Hollow)
    .goto 2521,56.64,29.35,8,0
    .goto 2521,56.68,33.5,8,0
    .goto 2521,56.78,33.96,8,0
    .goto 2521,56.95,29.34,8,0
    .goto 2521,57.18,33.37,8,0
    .goto 2521,57.54,31.93,8,0
    .goto 2521,57.56,31.12,8,0
    .goto 2521,57.93,26.93,8,0
    .complete -94896,1 >>Collect |cMC_LOOT_Abandoned Belongings|r (Abandoned Belongings)
    .goto 2521,57.01,29.44
    .complete -94897,1 >>Collect |cMC_LOOT_Resaan's Heirloom|r (Resaan Nimbuswalker)
step
    >>|cffffd100The Strange Hermit|r
    .goto 2521,53.96,38.94
    .turnin -93160 >>Turn in The Forest's Bounty - |cMC_FRIENDLY_Strange Hermit|r
    .goto 2521,53.96,38.94
    .turnin -93172 >>Turn in Free the Hollows - |cMC_FRIENDLY_Strange Hermit|r
step
    .se onquest,98285
    .se complete,98285
    >>|cffffd100Strange Hermit|r
    .goto 2521,53.96,38.9
    .complete -98285 >>Complete Camping 101: Engineering |cff9a9a9a(talk to the Strange Hermit)|r
    .req prof=202:1:Engineering
    .goto 2521,53.96,38.94
    .turnin -98285 >>Turn in Camping 101: Engineering - |cMC_FRIENDLY_Strange Hermit|r
    .req prof=202:1:Engineering
step
    >>|cffffd100The {area:16629=Shrine of Akir}|r
    >>The {area:16629=Shrine of Akir} is north of {area:16638=Valanaar}. Fight through the guards up to Hyusaa Quickbreeze at its east side.
    .goto 2521,64,52.1,40,0
    .goto 2521,61.9,51.9,40,0
    .goto 2521,62.6,49.4,40,0
    .goto 2521,60.2,50.9,40,0
    .goto 2521,60.4,49.2,40,0
    .complete -92947,1 >>Kill |cMC_ENEMY_Al'Aketh Guardian|r
    .goto 2521,63,50.3,40,0
    .goto 2521,61.7,51.7,40,0
    .goto 2521,62.7,46.8,39,0
    .goto 2521,65,47.9,35,0
    .goto 2521,60.3,49.4,40,0
    .goto 2521,64.3,46,34,0
    .complete -92947,2 >>Kill |cMC_ENEMY_Al'Aketh Spiritcaller|r
    .goto 2521,62.9,50.3,40,0
    .goto 2521,61.6,51.4,40,0
    .goto 2521,60.4,49.6,40,0
    .complete -92947,3 >>Kill |cMC_ENEMY_Al'Aketh Blademaster|r
    .goto 2521,63.77,50.51
    .complete -92947,4 >>Talk to |cMC_FRIENDLY_Hyusaa Quickbreeze|r
    .goto 2521,63.74,50.49
    .turnin -92947 >>Turn in Making Our Move - |cMC_FRIENDLY_Hyusaa Quickbreeze|r
    .goto 2521,63.74,50.49
    .accept 93958 >>Accept The Inner Sanctum - |cMC_FRIENDLY_Hyusaa Quickbreeze|r
    .req nivel=7;pre=92947
    .goto 2521,65.2,50.33
    .turnin -93958 >>Turn in The Inner Sanctum - |cMC_FRIENDLY_Valennia Stormfist|r
    .goto 2521,65.2,50.33
    .accept 92646 >>Accept Confront Lorthuna - |cMC_FRIENDLY_Valennia Stormfist|r
    .req nivel=7;pre=93958;fechada=93835
step
    >>|cffffd100Portal to {area:16630=Rohashi Spires}|r
    .goto 2521,65.6,50.3,20
step
    >>|cffffd100Confront Lorthuna|r
    >>Take the Portal to {area:16630=Rohashi Spires} in the shrine up to the heights. Fight east along the ledge to the Peacekeepers at its end, ride the wind current up to the upper terrace and tell Elaadrin Evengale you are ready. Leave the Portal to Valanaar up there alone until Rohash has withdrawn; then it takes you straight back to town.
    .goto 2521,74.8,53.4
    .complete -92646 >>Complete Confront Lorthuna
step
    >>|cffffd100The Fate of Zephras|r
    .goto 2521,59.07,79.75
    .turnin -92646 >>Turn in Confront Lorthuna - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,59.07,79.75
    .accept 93836 >>Accept The Fate of Zephras - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=7;pre=92646
    .goto 2521,58.13,78.29
    .turnin -93736 >>Turn in Unwelcome Spirits - |cMC_FRIENDLY_Endaria Mistgaze|r
step << Warrior
    >>|cffffd100Seena Skybreaker|r
    >>Seena Skybreaker stands beside Riaani Nightwind, just north-west of {area:16638=Valanaar}.
    .goto 2521,59.82,72.85
    .turnin -94003 >>Turn in The Skybreaker Bulwark - |cMC_FRIENDLY_Seena Skybreaker|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    >>Ayessa Dawnsinger sends you on to Kalimdor. Once you have trained, board the skycutter at the dock on {area:16638=Valanaar}'s south-west edge: it flies to northern {zone:1412=Mulgore}, where Alaana Stormwalker waits.
    .goto 2521,66.17,76.51
    .complete -93836,1 >>Talk to |cMC_FRIENDLY_Talaanis Shadowsong|r |cff9a9a9a(talk to Talaanis Shadowsong)|r
    .goto 2521,66.16,76.54
    .turnin -93836 >>Turn in The Fate of Zephras - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .goto 2521,66.16,76.54
    .accept 93090 >>Accept What Comes Next - |cMC_FRIENDLY_Talaanis Shadowsong|r
    .req nivel=7;pre=93836
    .goto 2521,65.88,74.36
    .turnin -94896 >>Turn in Aid For The Refugees
    .goto 2521,65.88,74.36
    .turnin -94897 >>Turn in The Fate of a Loved One
    .goto 2521,63.93,75.06
    .turnin -94491 >>Turn in The Fate of the Den - |cMC_FRIENDLY_Lotheluum Starbreeze|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,63.93,75.06 << Druid
    .goto 2521,65.91,80.57 << Mage
    .goto 2521,59.82,72.85 << Warrior
    .goto 2521,59.82,72.48 << Rogue
    .goto 2521,59.58,72.6 << Hunter
    .goto 2521,58.23,78.57 << Shaman
    .trainer >>Train your class spells
    .goto 2521,59.07,79.75
    .turnin -93090 >>Turn in What Comes Next - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .goto 2521,59.07,79.75
    .accept 95349 >>Accept The Earthen Ring - |cMC_FRIENDLY_Ayessa Dawnsinger|r
    .req nivel=7;pre=93090
step
    >>|cffffd100Leave {zone:2521=Zephras Isle} to {zone:1412=Mulgore}|r
    .goto 2521,57.9,80.8,20
step
    >>|cffffd100Northern {zone:1412=Mulgore}|r
    >>You leave the isle for good. Alaana Stormwalker waits where the airship lands.
    .goto 1412,33.3,22.47
    .turnin -95349 >>Turn in The Earthen Ring - |cMC_FRIENDLY_Alaana Stormwalker|r
    .goto 1412,33.3,22.47
    .accept 95350 >>Accept Welcome to Azeroth - |cMC_FRIENDLY_Alaana Stormwalker|r |cff9a9a9a(Alaana Stormwalker: keep it: Thrall in {zone:1454=Orgrimmar}, at the start of the next guide)|r
    .req nivel=7
    .goto 1412,33.34,22.48 << Druid
    .accept 94911 >>Accept Child of Nature - |cMC_FRIENDLY_Muln Earthfury|r |cff9a9a9a(Muln Earthfury, by the landing: for Turak Runetotem in {zone:1456=Thunder Bluff})|r << Druid
    .req nivel=10 << Druid
step
    >>|cffffd100Clarice Foster|r
    >>Clarice Foster stands in the {area:2197=Pools of Vision}, the cave under {area:1640=Spirit Rise}: go down inside, the arrow cannot tell the floors apart.
    .xp 12 >>Reach level 12
    .goto 1456,28.13,25.49
    .accept 264 >>Accept Until Death Do Us Part - |cMC_FRIENDLY_Clarice Foster|r
    .req nivel=12
step << Paladin/Priest/Mage
    >>|cffffd100Class trainer|r
    .goto 1456,25.64,20.7 << Paladin/Priest/Mage
    .goto 1456,25.13,20.92 << Paladin/Priest/Mage
    .goto 1456,25.08,14.54 << Paladin/Priest/Mage
    .trainer >>Train your class spells << Paladin/Priest/Mage
step
    >>|cffffd100Traditions of the Bluff|r
    >>Eylah Sunhorn wants tauren incense: buy its four parts from Nida Winterhoof the herbalist, Nata Dawnstrider the enchanting supplier, Mahu the leatherworking supplier and Naal Mistrunner the cooking supplier, then combine them into Prepared Incense.
    .goto 1456,46.55,49.67
    .fp Thunder Bluff,22 >>Learn the flight path: {area:1638=Thunder Bluff}
    .goto 1456,38.42,55.66
    .accept 97485 >>Accept Traditions of the Bluff - |cMC_FRIENDLY_Eylah Sunhorn|r
    .req nivel=3
    .goto 1456,49.23,40.05
    .collect 278079,1 >>Collect |cMC_LOOT_Bundle of Herbs|r (1) |cff9a9a9a(Bundle of Herbs, from Nida Winterhoof)|r
    .goto 1456,45.48,38.97
    .collect 278080,1 >>Collect |cMC_LOOT_Bundle of Dried Cedar Twigs|r (1) |cff9a9a9a(Bundle of Dried Cedar Twigs, from Nata Dawnstrider)|r
    .goto 1456,43.7,44.25
    .collect 278081,1 >>Collect |cMC_LOOT_Sinew Thread|r (1) |cff9a9a9a(Sinew Thread, from Mahu)|r
    .goto 1456,50.69,51.93
    .collect 278083,1 >>Collect |cMC_LOOT_Ceremonial Flint and Tinder|r (1) |cff9a9a9a(Ceremonial Flint and Tinder, from Naal Mistrunner)|r
step << Druid
    >>|cffffd100Turak Runetotem|r
    >>Turak Runetotem trains druids on {area:1639=Elder Rise}. He teaches you {spell:18960=Teleport: Moonglade}; Dendrite Starblaze's welcome waits for your {spell:499=Cat Form} trip at about 21, in the {zone:1413=Barrens} guide.
    .goto 1456,75.03,28.26
    .turnin -94911 >>Turn in Child of Nature - |cMC_FRIENDLY_Turak Runetotem|r
    .goto 1456,75.03,28.26
    .accept 94913 >>Accept Moonglade - |cMC_FRIENDLY_Turak Runetotem|r
    .req nivel=10;pre=94911
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Train your class spells
step
    >>|cffffd100{area:1641=Hunter Rise}|r
    >>Use the Prepared Incense at the ceremonial mat and burner on the south-facing cliff of {area:1641=Hunter Rise}.
    .goto 1456,53.3,87.9
    .complete -97485,2 >>Use |cMC_LOOT_Prepared Incense|r
    .use 278078
step
    >>|cffffd100Eylah Sunhorn|r
    .goto 1456,38.26,56.29
    .turnin -97485 >>Turn in Traditions of the Bluff - |cMC_FRIENDLY_Eylah Sunhorn|r
step << Warrior
    .se money,>=,1000
    .se !skill,160,1,Two-Handed Maces
    >>|cffffd100Ansekhwa|r
    >>While you're here: learn {spell:199=Two-Handed Maces} from Ansekhwa (10 silver); two-handers level a Warrior fastest.
    .goto 1456,40.46,62.46
    .trainer >>Train your class spells
step << Hunter
    .se money,>=,1000
    .se !skill,136,1,Staves
    >>|cffffd100Ansekhwa|r
    >>While you're here: learn Staves from Ansekhwa (10 silver); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
    .goto 1456,40.46,62.46
    .trainer >>Train your class spells
step
    >>|cffffd100Into {zone:1412=Mulgore}|r
    >>Take {zone:1456=Thunder Bluff}'s west lift down: the road at its foot runs south-east across {zone:1412=Mulgore} to the {zone:1413=Barrens}.
    .goto 1412,37.6,33,20
step
    >>|cffffd100Into {zone:1413=Barrens}|r
    .goto 1413,41.9,58.6,20
step
    >>|cffffd100{area:378=Camp Taurajo}|r
    >>The road from {zone:1412=Mulgore} meets the {area:458=Gold Road} at {area:378=Camp Taurajo}: Omusa Thunderhorn, the wind rider master, stands beside Kirge Sternhorn on your way north to the Crossroads.
    .goto 1413,44.4,59.13
    .fp Camp Taurajo,77 >>Learn the flight path: {area:378=Camp Taurajo} - |cMC_FRIENDLY_Omusa Thunderhorn|r
step
    >>|cffffd100{area:380=The Crossroads}|r
    .goto 1413,52.2,31,20
step
    >>|cffffd100{area:380=The Crossroads}|r
    >>Learn the flight path from Devrak on the tower platform. {area:380=The Crossroads}' own quests come after {zone:1421=Silverpine Forest}, in the {zone:1413=Barrens} guide.
    .goto 1413,51.46,30.31
    .fp Crossroads,25 >>Learn the flight path: Crossroads - |cMC_FRIENDLY_Devrak|r
step
    >>|cffffd100Rezlak|r
    >>Rezlak camps beside the road north to {zone:1454=Orgrimmar}, below {area:370=Drygulch Ravine}. The stolen sacks lie along the road just east of him.
    .goto 1411,46.29,22.92
    .accept 834 >>Accept Winds in the Desert - |cMC_FRIENDLY_Rezlak|r
    .req nivel=7
    .goto 1411,49.38,22.2,20,0
    .goto 1411,50.17,25.72,40,0
    .goto 1411,48.41,32.93,40,0
    .complete -834,1 >>Collect |cMC_LOOT_Sack of Supplies|r (Stolen Supply Sack)
    .goto 1411,46.29,22.92
    .turnin -834 >>Turn in Winds in the Desert - |cMC_FRIENDLY_Rezlak|r
    .goto 1411,46.29,22.92
    .accept 835 >>Accept Securing the Lines - |cMC_FRIENDLY_Rezlak|r
    .req nivel=7;pre=834
step
    >>|cffffd100{area:370=Drygulch Ravine}|r
    >>Savages and Storm Witches nest in {area:370=Drygulch Ravine}, east of Rezlak. A Storm Witch drops the Dull Storm Orb, which starts A Simmering Storm.
    .goto 1411,52.1,21,37,0
    .goto 1411,52.6,24.2,40,0
    .goto 1411,53.9,22.7,32,0
    .goto 1411,54,25.3,37,0
    .goto 1411,54,27.6,15,0
    .complete -835,1 >>Kill |cMC_ENEMY_Dustwind Savage|r
    .goto 1411,51.4,19.6,23,0
    .goto 1411,51.6,22.8,40,0
    .goto 1411,53.7,22,27,0
    .goto 1411,53.2,24,15,0
    .complete -835,2 >>Kill |cMC_ENEMY_Dustwind Storm Witch|r
step
    >>|cffffd100Rezlak|r
    >>Back to Rezlak by the road.
    .goto 1411,46.29,22.92
    .turnin -835 >>Turn in Securing the Lines - |cMC_FRIENDLY_Rezlak|r
    .goto 1411,46.29,22.92
    .turnin -97281 >>Turn in A Simmering Storm - |cMC_FRIENDLY_Rezlak|r
    .req pronta=1
step
    >>|cffffd100To {zone:1454=Orgrimmar}|r
    >>From Rezlak's camp, go on to {zone:1454=Orgrimmar}'s main gate, a few hundred yards away. The next guide starts in {zone:1454=Orgrimmar}: Thrall takes Welcome to Azeroth, and the zeppelin leaves for {zone:1420=Tirisfal Glades} and {zone:1421=Silverpine Forest}.
    .goto 1454,55.6,72.3,20
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/05-stonetalon-mountains
#levels 22-23
#name 22-23 {zone:1440=Ashenvale} & {zone:1421=Silverpine Forest}
#group Magrão Community
#next P:horde/06-hillsbrad-foothills

step << Rogue
    >>|cffffd100Taskmaster Fizzule|r
    >>On the way north from Seereth's camp, keep east of the road to the Venture Co. tower north of the {area:382=Sludge Fen}. Before you go near Fizzule, use Flare Gun to fire two flares, then target him and /salute: he attacks anyone who comes in without signalling first.
    .goto 1413,55.41,5.42
    .turnin -2458 >>Turn in Deep Cover - |cMC_FRIENDLY_Taskmaster Fizzule|r
    >>Mission: Possible But Not Probable is for level 23 or more: the tower's drones are 25 and Gallywix a 23 elite. Do it when you can, with a group, from the Class guide Poisons (Horde).
step
    >>|cffffd100Kadrak|r
    >>From Seereth's camp head north-east across the {zone:1413=Barrens} to the road north of the Crossroads; Rogues coming from Fizzule's tower head west to it. Kadrak stands on the watch tower of the {area:1703=Mor'shan Rampart} where the road enters {zone:1440=Ashenvale}.
    .goto 1413,48.07,5.41
    .turnin -6541 >>Turn in Report to Kadrak - |cMC_FRIENDLY_Kadrak|r
step
    >>|cffffd100Into {zone:1440=Ashenvale}|r
    .goto 1440,71.1,68.1,20
step
    >>|cffffd100{area:431=Splintertree Post}|r
    >>{area:431=Splintertree Post} is just north up the road. Coming in from the south, the flight master and Senani Thunderheart's hunt board at {area:428=Night Run} come first, then the vendors. Kuray'bin at the lumber camp offers Ashenvale Outrunners: leave it for the next {zone:1440=Ashenvale} visit, at 26.
    .goto 1440,73.12,61.51
    .fp Splintertree Post,61 >>Learn the flight path: {area:431=Splintertree Post}
    .goto 1440,73.69,61.3
    .turnin -6382 >>Turn in The Ashenvale Hunt - |cMC_FRIENDLY_Senani Thunderheart|r
    .goto 1440,73.69,61.3
    .turnin -6383 >>Turn in The Ashenvale Hunt - |cMC_FRIENDLY_Senani Thunderheart|r
    >>Senani Thunderheart's hunt targets Ursangous and Shadumbra are for the next {zone:1440=Ashenvale} visit, at 26; Sharptalon (31) only from level 30.
    .goto 1440,73.45,60.36
    .vendor >>Sell your junk
step
    .se onquest,6503
    >>|cffffd100Ashenvale Outrunners|r
    >>The night elf Ashenvale Outrunners (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them.
    .goto 1440,72.5,69.5
    .complete -6503,1 >>Kill |cMC_ENEMY_Ashenvale Outrunner|r
step
    .se onquest,6503
    >>|cffffd100Warsong lumber camp|r
    >>Back to Kuray'bin at the lumber camp, on the road north to Splintertree.
    .goto 1440,71.07,68.17
    .turnin -6503 >>Turn in Ashenvale Outrunners - |cMC_FRIENDLY_Kuray'bin|r
step
    >>|cffffd100Va'xug Firefure|r
    >>On the way west, Va'xug Firefure is stuck in a ravine south of the main road, south-east of {area:415=Astranaar}. Shadowhorn Stags and Ashenvale Bears roam the woods all around it.
    .goto 1440,40.4,61.5
    .accept 98251 >>Accept Never Coming Back - |cMC_FRIENDLY_Va'xug Firefure|r
    .req nivel=18
    .goto 1440,40.1,63.3,40,0
    .goto 1440,37.9,61.1,40,0
    .goto 1440,38.4,67.1,40,0
    .goto 1440,37.19,71.5,23,0
    .goto 1440,40.6,72.9,40,0
    .goto 1440,42.9,68.5,40,0
    .goto 1440,42.3,59.7,40,0
    .goto 1440,47.2,52.9,40,0
    .complete -98251,1 >>Kill |cMC_ENEMY_Shadowhorn Stag|r
    .goto 1440,38.6,62.5,40,0
    .goto 1440,39.6,65.2,40,0
    .goto 1440,40.7,66.7,40,0
    .goto 1440,42.1,64.5,40,0
    .goto 1440,42.2,61.9,40,0
    .goto 1440,45,58,40,0
    .goto 1440,48.5,64.2,40,0
    .goto 1440,41.5,70.3,40,0
    .complete -98251,2 >>Kill |cMC_ENEMY_Ashenvale Bear|r
    .goto 1440,40.37,61.43
    .turnin -98251 >>Turn in Never Coming Back - |cMC_FRIENDLY_Va'xug Firefure|r
    .goto 1440,40.37,61.43
    .accept 98252 >>Accept A Void Path - |cMC_FRIENDLY_Va'xug Firefure|r
    .req nivel=18;pre=98251
step
    >>|cffffd100A Void Path|r
    >>Steer Va'xug Firefure's Eye of Kilrogg out of the ravine to the main road within four minutes; if the channel breaks, ask Va'xug Firefure again.
    .goto 1440,38.2,58.1
    .complete -98252 >>Complete A Void Path
    .goto 1440,38.2,58.1
    .turnin -98252 >>Turn in A Void Path - |cMC_FRIENDLY_Eye of Kilrogg|r
    .req pronta=1
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Head west along the main road across {zone:1440=Ashenvale}, past {area:415=Astranaar} (Alliance: keep to the road), to the coast. {area:2897=Zoram'gar Outpost} is on the {area:414=Zoram Strand} in the north-west: Marukai and Muglash stand around it, the Warsong Runner beside the flight master. Its other quests, Thistlefur's among them, are for the next visit, at 26.
    .goto 1440,12.14,33.8
    .fp Zoram'gar Outpost,58 >>Learn the flight path: {area:2897=Zoram'gar Outpost}
    .goto 1440,11.65,34.95
    .accept 6442 >>Accept Naga at the Zoram Strand - |cMC_FRIENDLY_Marukai|r
    .req nivel=14
    .goto 1440,11.98,34.6
    .accept 6641 >>Accept Vorsha the Lasher - |cMC_FRIENDLY_Muglash|r |cff9a9a9a(Muglash: take it last, his escort starts at once)|r
    .req nivel=20
step
    >>|cffffd100Vorsha the Lasher|r
    >>Muglash walks north up the strand to a naga brazier. Put the brazier out, then guard him through the naga waves until Vorsha the Lasher is dead; the Wrathtail naga drop the heads Marukai wants.
    .complete -6641 >>Complete Vorsha the Lasher
step
    >>|cffffd100Naga heads|r
    >>Every Wrathtail naga along the strand north of the outpost drops heads.
    .goto 1440,8.9,29.5,40,0
    .goto 1440,11,28.9,40,0
    .goto 1440,11.3,26.7,40,0
    .goto 1440,11,25,40,0
    .goto 1440,11.8,24.3,40,0
    .goto 1440,9.7,25.3,40,0
    .goto 1440,12.8,28.8,40,0
    .goto 1440,13.7,30.9,40,0
    .complete -6442,1 >>Collect |cMC_LOOT_Wrathtail Head|r (Wrathtail Razortail, Wrathtail Sea Witch, Wrathtail Priestess)
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Back to the outpost.
    .goto 1440,12.12,34.23
    .turnin -6641 >>Turn in Vorsha the Lasher - |cMC_FRIENDLY_Warsong Runner|r
    .goto 1440,11.65,34.95
    .turnin -6442 >>Turn in Naga at the Zoram Strand - |cMC_FRIENDLY_Marukai|r
step
    .se onquest,1063
    .se taxi,22
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    >>The Elder Crone first: fly to {area:1638=Thunder Bluff} from the {area:2897=Zoram'gar Outpost} flight master. Magatha Grimtotem and Apothecary Zamah send you to Apothecary Lydon in {area:272=Tarren Mill}, the next guide's base, and {area:1638=Thunder Bluff}'s flight path takes you on to {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock
    .se onquest,1063
    .se !taxi,22
    >>|cffffd100Fly to {area:378=Camp Taurajo}|r
    >>The Elder Crone first: fly to {area:378=Camp Taurajo} from the {area:2897=Zoram'gar Outpost} flight master and walk on to {zone:1456=Thunder Bluff}. Magatha Grimtotem and Apothecary Zamah send you to Apothecary Lydon in {area:272=Tarren Mill}, the next guide's base, and {zone:1456=Thunder Bluff}'s flight path takes you on to {zone:1454=Orgrimmar}.
    .fly Camp Taurajo,378 >>Fly to {area:378=Camp Taurajo}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock
    .se onquest,1063
    .se !taxi,22
    >>|cffffd100To {zone:1456=Thunder Bluff}|r
    >>From {area:378=Camp Taurajo} follow the road west through the gate into {zone:1412=Mulgore}, then north past {area:222=Bloodhoof Village} to {zone:1456=Thunder Bluff}; a lift at the foot of the bluffs takes you up.
    .goto 1456,47,49.8,20
step
    .se onquest,1063+1064+1065
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Tal, the wind rider master, stands on the central rise: take his flight path if you don't have it. Magatha Grimtotem stands on {area:1639=Elder Rise} to the east; Apothecary Zamah in the {area:2197=Pools of Vision}, the caves under {area:1640=Spirit Rise} to the west.
    .goto 1456,46.99,49.66
    .fp Thunder Bluff,22 >>Learn the flight path: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
    .goto 1456,69.7,31.1
    .turnin -1063 >>Turn in The Elder Crone - |cMC_FRIENDLY_Magatha Grimtotem|r
    .goto 1456,69.7,31.1
    .accept 1064 >>Accept Forsaken Aid - |cMC_FRIENDLY_Magatha Grimtotem|r
    .req nivel=13;pre=1063
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Train your class spells |cff9a9a9a(Turak Runetotem, {area:1639=Elder Rise})|r << Druid
    .goto 1456,23.1,20.97
    .turnin -1064 >>Turn in Forsaken Aid - |cMC_FRIENDLY_Apothecary Zamah|r
    .goto 1456,23.1,20.97
    .accept 1065 >>Accept Journey to Tarren Mill - |cMC_FRIENDLY_Apothecary Zamah|r |cff9a9a9a(Apothecary Zamah: her note is for Apothecary Lydon in {area:272=Tarren Mill}, next guide)|r
    .req nivel=13;pre=1064
step
    .se turnedin,1063
    .se available,1064,13,1063,,
    >>|cffffd100Magatha Grimtotem|r
    >>The Elder Crone's errand is already with Magatha Grimtotem: take Forsaken Aid from her on {area:1639=Elder Rise}, for Apothecary Zamah in the {area:2197=Pools of Vision}, under {area:1640=Spirit Rise}.
    .goto 1456,69.7,31.1
    .accept 1064 >>Accept Forsaken Aid - |cMC_FRIENDLY_Magatha Grimtotem|r |cff9a9a9a(Magatha Grimtotem, {area:1639=Elder Rise})|r
    .req nivel=13;pre=1063
    .goto 1456,23.1,20.97
    .turnin -1064 >>Turn in Forsaken Aid - |cMC_FRIENDLY_Apothecary Zamah|r
    .goto 1456,23.1,20.97
    .accept 1065 >>Accept Journey to Tarren Mill - |cMC_FRIENDLY_Apothecary Zamah|r |cff9a9a9a(Apothecary Zamah: her note is for Apothecary Lydon in {area:272=Tarren Mill}, next guide)|r
    .req nivel=13;pre=1064
step
    .se turnedin,1064
    .se available,1065,13,1064,,
    >>|cffffd100Apothecary Zamah|r
    >>Forsaken Aid is already with Apothecary Zamah: take her note for {area:272=Tarren Mill} in the {area:2197=Pools of Vision}, under {area:1640=Spirit Rise}.
    .goto 1456,23.1,20.97
    .accept 1065 >>Accept Journey to Tarren Mill - |cMC_FRIENDLY_Apothecary Zamah|r |cff9a9a9a(Apothecary Zamah: her note is for Apothecary Lydon in {area:272=Tarren Mill}, next guide)|r
    .req nivel=13;pre=1064
step
    .se onquest,1065
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    >>Back up to Tal on the central rise and fly to {area:1637=Orgrimmar}.
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    .se !onquest,1063+1064+1065
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    >>Fly to {area:1637=Orgrimmar} from the {area:2897=Zoram'gar Outpost} flight master.
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step << Druid
    .se !onquest,1065
    >>|cffffd100Druid trainer|r
    .goto 1412,33.39,22.17 << Druid
    .trainer >>Train your class spells |cff9a9a9a(Sheal Runetotem in {zone:1412=Mulgore}; {zone:1454=Orgrimmar} has no druid trainer)|r << Druid
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,35.49,87.79 << Priest
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Train your class spells
step << Warlock
    >>|cffffd100The Binding|r
    >>Gan'rul Bloodeye stands in the Cleft of Shadow. Use Dogran's Pendant on the summoning circle there and defeat the succubus to bind her.
    .goto 1454,48.29,45.5
    .turnin -1512 >>Turn in Love's Gift - |cMC_FRIENDLY_Gan'rul Bloodeye|r
    .goto 1454,48.25,45.34
    .accept 1513 >>Accept The Binding - |cMC_FRIENDLY_Gan'rul Bloodeye|r
    .req nivel=20;pre=1512;fechada=1472
    .goto 1454,49.43,50.04
    .complete -1513,1 >>Kill |cMC_ENEMY_Summoned Succubus|r
    .goto 1454,48.22,45.87
    .turnin -1513 >>Turn in The Binding - |cMC_FRIENDLY_Gan'rul Bloodeye|r
step << Rogue
    .se complete,2478
    >>|cffffd100Shenthul|r
    >>If you did Mission: Possible But Not Probable with a group, Shenthul in the Cleft of Shadow takes it now.
    .goto 1454,43.02,53.32
    .turnin -2478 >>Turn in Mission: Possible But Not Probable - |cMC_FRIENDLY_Shenthul|r
    .goto 1454,43.02,53.32
    .accept 2479 >>Accept Hinott's Assistance - |cMC_FRIENDLY_Shenthul|r |cff9a9a9a(Serge Hinott in {area:272=Tarren Mill} teaches Poisons: keep it)|r
    .req nivel=20;pre=2478
step
    >>|cffffd100Zeppelin to {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Paladin
    >>|cffffd100{area:159=Brill}|r
    >>Shari Stilwell trains Paladins in {area:159=Brill}, a short walk north up the road from the zeppelin towers. Come back down the same road for Silverpine.
    .goto 1420,30.99,66.33 << Paladin
    .trainer >>Train your class spells
step << Tauren Druid/Skyborne Druid
    .se onquest,30
    >>|cffffd100Strange Lockbox|r
    >>From the zeppelin towers, run south into Silverpine and west past the {area:240=Dead Field} to the coast: the Strange Lockbox lies at the bottom of very deep water there, beside an air fissure where you can breathe. Watch your breath on the way down. It holds the Half Pendant of Aquatic Endurance for Trial of the Sea Lion. Then on to the {area:228=The Sepulcher}.
    .goto 1421,29.53,29.4
    .collect 15882,1 >>Collect |cMC_LOOT_Half Pendant of Aquatic Endurance|r (1) |cff9a9a9a(Half Pendant of Aquatic Endurance, from the Strange Lockbox)|r
step
    >>|cffffd100{area:228=The Sepulcher}|r
    >>Down the road through Silverpine to the {area:228=The Sepulcher}: from the zeppelin towers, south through Tirisfal; from the Strange Lockbox, south-east from the coast to the road. Shadow Priest Allister and Apothecary Renferrel stand by the crypt entrance.
    .goto 1421,42.77,40.88
    .accept 493 >>Accept Journey to Hillsbrad Foothills - |cMC_FRIENDLY_Apothecary Renferrel|r |cff9a9a9a(Apothecary Renferrel: Lydon in {area:272=Tarren Mill}, next guide)|r
    .req nivel=19
    .goto 1421,43.89,41
    .accept 95981 >>Accept Watching the Roads - |cMC_FRIENDLY_Shadow Priest Allister|r
    .req nivel=10;pre=482
    .goto 1421,43.89,41
    .accept 516 >>Accept Beren's Peril - |cMC_FRIENDLY_Shadow Priest Allister|r |cff9a9a9a(Shadow Priest Allister: Beren's Peril, south-east of {area:233=Ambermill})|r
    .req nivel=16
    .goto 1421,43.89,41
    .accept 479 >>Accept Ambermill Investigations - |cMC_FRIENDLY_Shadow Priest Allister|r |cff9a9a9a(Shadow Priest Allister: {area:233=Ambermill}'s pendants, on the same roads)|r
    .req nivel=10;pre=482
step << Undead
    .se onquest,6324
    >>|cffffd100Deathguard Podrig|r
    >>Deathguard Podrig stands just west of the crypt entrance: hand him Gordon's Crate from the {zone:1458=Undercity}.
    .goto 1421,43.37,41.54
    .turnin -6324 >>Turn in Return to Podrig - |cMC_FRIENDLY_Deathguard Podrig|r
step
    >>|cffffd100Beren's Peril|r
    >>The Ravenclaw undead haunt the ruins of Beren's Peril, east of the road in the south-east of the forest; a Ravenclaw Guardian drops the Note Scrap that leads to the Offering Stone. An elite spirit (20) often stands beside the Offering Stone: pull the Ravenclaws away from the stone before you fight them.
    .accept 95884 >>Accept The Offering Stone |cff9a9a9a(Note Scrap, from a Ravenclaw Guardian)|r
    .req nivel=20;item=271343
    .goto 1421,58.1,69.8
    .turnin -95884 >>Turn in The Offering Stone - |cMC_FRIENDLY_Offering Stone|r
    .goto 1421,57.96,69.78
    .accept 95883 >>Accept The Tortured Soul - |cMC_FRIENDLY_Offering Stone|r |cff9a9a9a(the Offering Stone offers The Tortured Soul once the Note Scrap is in; below ground)|r
    .req nivel=20;pre=95884
    .goto 1421,58.1,69.9
    .complete -95883,1 >>Collect |cMC_LOOT_Tortured Soul|r (Ravenclaw Drudger, Ravenclaw Guardian) |cff9a9a9a(Tortured Soul, from the Tortured Souls among the ruins; below ground)|r
    .goto 1421,57.96,69.78
    .turnin -95883 >>Turn in The Tortured Soul - |cMC_FRIENDLY_Offering Stone|r
step
    >>|cffffd100The Offering of Blood|r
    >>The quest hands you a Tortured Soul: use it beside the Offering Stone to offer your blood, then kill the elite spirit that answers. The Tortured Soul is elite: grouping up is advised.
    .goto 1421,57.96,69.78
    .turnin -95885 >>Turn in The Offering of Blood - |cMC_FRIENDLY_Offering Stone|r
    .req pronta=1
step
    >>|cffffd100Into {area:287=Hillsbrad}|r
    .goto 1424,20.8,47.4,20
step
    >>|cffffd100{area:285=Southpoint Tower}|r
    >>Back on the road south. Where it turns east into {area:287=Hillsbrad}, Deathstalker Lesh waits at {area:285=Southpoint Tower}.
    .goto 1424,20.71,47.32
    .accept 494 >>Accept Time To Strike - |cMC_FRIENDLY_Deathstalker Lesh|r |cff9a9a9a(Deathstalker Lesh: Darthalia in {area:272=Tarren Mill})|r
    .req nivel=19
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/06-hillsbrad-foothills
#levels 23-25
#name 23-25 {zone:1424=Hillsbrad Foothills}
#group Magrão Community
#next P:horde/04-the-barrens

step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>{area:272=Tarren Mill} is your base for this guide: you come back here between each loop. Everyone stands around the town square.
    .goto 1424,60.1,18.54
    .fp Tarren Mill,13 >>Learn the flight path: {area:272=Tarren Mill}
    .goto 1424,61.41,19.09
    .accept 501 >>Accept Elixir of Pain - |cMC_FRIENDLY_Apothecary Lydon|r
    .req nivel=21
    .goto 1424,61.41,19.09
    .accept 496 >>Accept Elixir of Suffering - |cMC_FRIENDLY_Apothecary Lydon|r
    .req nivel=19
    .goto 1424,61.41,19.09
    .turnin -493 >>Turn in Journey to Hillsbrad Foothills - |cMC_FRIENDLY_Apothecary Lydon|r
    .goto 1424,61.41,19.09
    .turnin -1065 >>Turn in Journey to Tarren Mill - |cMC_FRIENDLY_Apothecary Lydon|r
    .goto 1424,61.41,19.09
    .accept 1066 >>Accept Blood of Innocents - |cMC_FRIENDLY_Apothecary Lydon|r |cff9a9a9a(Apothecary Lydon: the vials come from the Syndicate Shadow Mages on the way to Durnholde)|r
    .req nivel=13;pre=1065
    .goto 1424,62.12,20.32
    .turnin -494 >>Turn in Time To Strike
    .goto 1424,62.12,20.32
    .accept 527 >>Accept Battle of Hillsbrad
    .req nivel=19
    .goto 1424,62.49,20.6
    .accept 549 >>Accept WANTED: Syndicate Personnel |cff9a9a9a(The WANTED poster by the inn)|r
    .req nivel=17
    .goto 1424,63.07,20.63
    .accept 498 >>Accept The Rescue - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, inside)|r
    .req nivel=17
    .goto 1424,62.63,19.09
    .home 272 >>Set your Hearthstone: {area:272=Tarren Mill}
step << Rogue
    >>|cffffd100Serge Hinott|r
    >>After returning Mission: Possible But Not Probable to Shenthul, bring Hinott's Assistance to Serge Hinott in {area:272=Tarren Mill}. Stay beside him until the brewing objective completes, then hand in the follow-up to learn Poisons. Finish it even if the Zanzil poison has already been removed; removing the debuff alone does not teach the skill.
    .goto 1424,61.47,19.15
    .turnin -2479 >>Turn in Hinott's Assistance - |cMC_FRIENDLY_Serge Hinott|r
    .goto 1424,61.47,19.15
    .turnin -2480 >>Turn in Hinott's Assistance - |cMC_FRIENDLY_Serge Hinott|r
    .req pronta=1
    >>Poison chain unfinished? Resume your current stage in the Class guide Poisons (Horde); completed quests do not need restarting. Arrange a group for Gallywix, finish the Hinott follow-up, then return to this leveling guide.
step
    >>|cffffd100Bears, creepers and lions|r
    >>West of Tarren Mill, Gray Bears, Forest Moss Creepers and Starving Mountain Lions roam the hills on the way down to the farms. The creepers drop Creeper Ichor rarely; you need only one.
    .goto 1424,54.3,39.6,40,0
    .goto 1424,54.78,42.53,40,0
    .goto 1424,50.2,36.1,40,0
    .goto 1424,53.4,46.8,40,0
    .goto 1424,52.1,31.9,40,0
    .goto 1424,49.2,44.7,40,0
    .goto 1424,60,35.1,40,0
    .goto 1424,57.9,29.1,40,0
    .complete -496,1 >>Collect |cMC_LOOT_Gray Bear Tongue|r (Vicious Gray Bear, Gray Bear)
    .goto 1424,59.9,36.2,40,0
    .goto 1424,62.9,38.5,40,0
    .goto 1424,63.1,31.7,40,0
    .goto 1424,65.57,26.83,30,0
    .goto 1424,57.3,29.5,40,0
    .goto 1424,60.44,14.78,22,0
    .goto 1424,63.26,13.46,22,0
    .goto 1424,68.3,10.5,40,0
    .complete -496,2 >>Collect |cMC_LOOT_Creeper Ichor|r (Forest Moss Creeper, Giant Moss Creeper)
step
    >>|cffffd100{area:286=Hillsbrad Fields}|r
    >>The farms east of {area:287=Hillsbrad} town. Farmer Ray works the field by the northern farmhouse, Farmer Getz the one further south-east; Farmhands and Farmers are everywhere. Farmer Kalaba tends the field south of the farms. Careful: Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields.
    .goto 1424,35.3,41,40,0
    .goto 1424,35,38,15,0
    .goto 1424,34.9,45.9,38,0
    .goto 1424,33,35.2,40,0
    .goto 1424,30.9,37.6,40,0
    .complete -527,1 >>Kill |cMC_ENEMY_Hillsbrad Farmer|r
    .goto 1424,35.1,40.7,40,0
    .goto 1424,35.2,38,15,0
    .goto 1424,32.5,35.6,28,0
    .goto 1424,30.7,37.7,40,0
    .complete -527,2 >>Kill |cMC_ENEMY_Hillsbrad Farmhand|r
    .goto 1424,33.22,34.76
    .complete -527,3 >>Kill |cMC_ENEMY_Farmer Ray|r
    .goto 1424,35.2,38
    .complete -527,4 >>Kill |cMC_ENEMY_Farmer Getz|r
step
    >>|cffffd100Mountain Lion Blood|r
    >>Careful: When one lion is attacked, nearby lions come to its aid, and the Vicious Black Bears sharing those fields can also join the fight.
    .goto 1424,54.3,39.6,40,0
    .goto 1424,53.2,36.3,40,0
    .goto 1424,54.9,43.4,40,0
    .goto 1424,51.2,42.5,40,0
    .goto 1424,58.3,41,40,0
    .goto 1424,53.7,31.9,40,0
    .goto 1424,49.8,35,40,0
    .goto 1424,52.9,48.9,40,0
    .complete -501,1 >>Collect |cMC_LOOT_Mountain Lion Blood|r (Starving Mountain Lion)
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -527 >>Turn in Battle of Hillsbrad
    .goto 1424,62.12,20.32
    .accept 528 >>Accept Battle of Hillsbrad
    .req nivel=19;pre=527
    .goto 1424,61.41,19.09
    .turnin -501 >>Turn in Elixir of Pain - |cMC_FRIENDLY_Apothecary Lydon|r
    .goto 1424,61.41,19.09
    .accept 502 >>Accept Elixir of Pain - |cMC_FRIENDLY_Apothecary Lydon|r
    .req nivel=21;pre=501
    .goto 1424,61.41,19.09
    .turnin -496 >>Turn in Elixir of Suffering - |cMC_FRIENDLY_Apothecary Lydon|r
    .goto 1424,61.41,19.09
    .accept 499 >>Accept Elixir of Suffering - |cMC_FRIENDLY_Apothecary Lydon|r
    .req nivel=19;pre=496
    .goto 1424,61.43,19.24
    .turnin -499 >>Turn in Elixir of Suffering - |cMC_FRIENDLY_Umpi|r
step
    >>|cffffd100Stanley|r
    >>Stanley is Farmer Ray's dog, at the northern farmhouse in {area:286=Hillsbrad Fields}.
    .goto 1424,33.04,36.08
    .turnin -502 >>Turn in Elixir of Pain - |cMC_FRIENDLY_Stanley|r
step
    >>|cffffd100{area:286=Hillsbrad Fields}: kill these as you meet them|r
    >>The Peasants work the fields south of the farmhouses. Careful: A fleeing peasant that reaches the town hall can bring back many adds, including {area:287=Hillsbrad} footmen; snares, roots or similar effects keep them from escaping. Kirin Tor Guards (55) stand north of the farms, on the road up toward Alterac: keep to the fields.
    .goto 1424,30.2,41.7,40,0
    .goto 1424,35,46,40,0
    .complete -528,1 >>Kill |cMC_ENEMY_Hillsbrad Peasant|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -528 >>Turn in Battle of Hillsbrad
    >>Darthalia's next Battle of Hillsbrad, Samsa's Souvenirs of Death and Lydon's Elixir of Agony are for the next visit, at about 30.
step
    >>|cffffd100{area:275=Durnholde Keep}: kill these as you meet them|r
    >>Drull and Tog'thar are chained inside {area:275=Durnholde Keep}'s courtyard buildings. Their locks need keys: Jailor Eston carries the Dull Iron Key and Jailor Marlgen the Burnished Gold Key, both in the keep. Kill them, then open both locks. From {area:272=Tarren Mill} go south-east into the hills on the way to {area:275=Durnholde Keep}.
    .goto 1424,65.9,47.3,40,0
    .goto 1424,67.1,50.9,40,0
    .goto 1424,75.3,41.5,40,0
    .goto 1424,78.2,43,40,0
    .goto 1424,80.7,45.8,40,0
    .goto 1424,82.2,42.4,40,0
    .complete -549,1 >>Kill |cMC_ENEMY_Syndicate Rogue|r
    .goto 1424,66.9,48,40,0
    .goto 1424,77.1,45.1,40,0
    .goto 1424,79.9,45.3,40,0
    .goto 1424,79.5,40.4,40,0
    .goto 1424,82.3,41.4,40,0
    .goto 1424,76.1,40.5,40,0
    .complete -549,2 >>Kill |cMC_ENEMY_Syndicate Watchman|r |cff9a9a9a(Syndicate Watchman walks around here: look inside the circle on the map)|r
    .goto 1424,75.29,41.73,8,0
    .goto 1424,79.6,41.83,8,0
    .collect 3467,1 >>Collect |cMC_LOOT_Dull Iron Key|r (1) |cff9a9a9a(Dull Iron Key, from Jailor Eston)|r
    .goto 1424,78,40.16
    .collect 3499,1 >>Collect |cMC_LOOT_Burnished Gold Key|r (1) |cff9a9a9a(Burnished Gold Key, from Jailor Marlgen)|r
    .goto 1424,75.33,41.5
    .complete -498,1 >>Use |cMC_PICK_Locked ball and chain|r |cff9a9a9a(Drull's ball and chain)|r
    .goto 1424,79.79,39.65
    .complete -498,2 >>Use |cMC_PICK_Locked ball and chain|r |cff9a9a9a(Tog'thar's ball and chain)|r
    .goto 1424,78.9,40.1,40,0
    .goto 1424,75.9,41.5,40,0
    .goto 1424,80.6,44.3,40,0
    .goto 1424,80.3,46.9,40,0
    .goto 1424,82.7,40.1,40,0
    .goto 1424,66.02,47.75,40,0
    .complete -1066,1 >>Collect |cMC_LOOT_Vial of Innocent Blood|r (Syndicate Shadow Mage) |cff9a9a9a(Vial of Innocent Blood, from the Syndicate Shadow Mages)|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,63.35,20.75
    .turnin -498 >>Turn in The Rescue - |cMC_FRIENDLY_Krusk|r
    .goto 1424,62.36,20.52
    .turnin -549 >>Turn in WANTED: Syndicate Personnel
    .goto 1424,61.41,19.09
    .turnin -1066 >>Turn in Blood of Innocents - |cMC_FRIENDLY_Apothecary Lydon|r
    .goto 1424,61.41,19.09
    .accept 1067 >>Accept Return to Thunder Bluff - |cMC_FRIENDLY_Apothecary Lydon|r |cff9a9a9a(Apothecary Lydon: his toxin is for Apothecary Zamah, on the {zone:1413=Barrens} & Stonetalon guide's {zone:1456=Thunder Bluff} stop)|r
    .req nivel=13;pre=1066
step
    >>|cffffd100{area:228=The Sepulcher}|r
    >>From {area:272=Tarren Mill} fly to the {area:228=The Sepulcher}: Shadow Priest Allister stands by the crypt entrance.
    .fly The Sepulcher,228 >>Fly to {area:228=The Sepulcher}
step
    .se complete,95981
    >>|cffffd100Shadow Priest Allister|r
    .goto 1421,43.89,41
    .turnin -95981 >>Turn in Watching the Roads - |cMC_FRIENDLY_Shadow Priest Allister|r
step
    .se complete,479
    >>|cffffd100Shadow Priest Allister|r
    .goto 1421,43.89,41
    .turnin -479 >>Turn in Ambermill Investigations - |cMC_FRIENDLY_Shadow Priest Allister|r
step
    .se complete,516
    >>|cffffd100Shadow Priest Allister|r
    .goto 1421,43.89,41
    .turnin -516 >>Turn in Beren's Peril - |cMC_FRIENDLY_Shadow Priest Allister|r
step
    >>|cffffd100Fly to the {area:1497=Undercity}|r
    >>Fly on from Karos Razok, the bat handler just east of the crypt, to the {area:1497=Undercity}.
    .fly Undercity,1497 >>Fly to {area:1497=Undercity}
step << Undead Priest
    >>|cffffd100Aelthalyste|r
    >>Aelthalyste stands in the War Quarter.
    .goto 1458,49.08,18.34 << Undead
    .turnin -5646 >>Turn in Dark Sacrifice - |cMC_FRIENDLY_Aelthalyste|r << Undead
step
    >>|cffffd100The Undercity|r
    >>Train and restock in the {zone:1458=Undercity} before the zeppelin.
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,48.26,15.51 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,58.64,32.08
    .vendor >>Sell your junk
step << Warrior
    .se money,>=,1000
    .se !skill,55,1,Two-Handed Swords
    >>|cffffd100Archibald|r
    >>While you're here: learn {spell:202=Two-Handed Swords} from Archibald (War Quarter, 10 silver); two-handers level a Warrior fastest.
    .goto 1458,57.1,32.26
    .trainer >>Train your class spells
step << Warrior
    .se level,>=,20
    .se money,>=,10000
    .se !skill,229,1,Polearms
    >>|cffffd100Archibald|r
    >>While you're here: learn Polearms from Archibald (War Quarter, 1 gold); two-handers level a Warrior fastest.
    .goto 1458,57.1,32.26
    .trainer >>Train your class spells
step << Paladin
    .se money,>=,1000
    .se !skill,55,1,Two-Handed Swords
    >>|cffffd100Archibald|r
    >>While you're here: learn {spell:202=Two-Handed Swords} from Archibald (War Quarter, 10 silver); two-handers level a Paladin fastest.
    .goto 1458,57.1,32.26
    .trainer >>Train your class spells
step << Hunter
    .se level,>=,20
    .se money,>=,10000
    .se !skill,229,1,Polearms
    >>|cffffd100Archibald|r
    >>While you're here: learn Polearms from Archibald (War Quarter, 1 gold); a Hunter's melee weapon is mostly its stats, and two-handers carry the most.
    .goto 1458,57.1,32.26
    .trainer >>Train your class spells
step << Rogue
    .se money,>=,1000
    .se !skill,43,1,Swords
    >>|cffffd100Archibald|r
    >>While you're here: learn Swords from Archibald (War Quarter, 10 silver); a sword in the main hand levels a Rogue steadily.
    .goto 1458,57.1,32.26
    .trainer >>Train your class spells
step << Tauren Druid/Skyborne Druid
    .se onquest,30
    >>|cffffd100Trial of the Sea Lion|r
    >>Cast {spell:18960=Teleport: Moonglade}. Join the two pendant halves at the {area:2362=Shrine of Remulos}, on the north-west shore of the lake, before you see Dendrite Starblaze in {area:2361=Nighthaven}. Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
    .goto 1450,36,41.42
    .complete -30,1 >>Collect |cMC_LOOT_Pendant of the Sea Lion|r (Shrine Of Remulos) |cff9a9a9a(Pendant of the Sea Lion: use a half at the {area:2362=Shrine of Remulos})|r
    .goto 1450,56.07,30.38
    .turnin -30 >>Turn in Trial of the Sea Lion - |cMC_FRIENDLY_Dendrite Starblaze|r
step << Tauren Druid/Skyborne Druid
    .se turnedin,30
    .se !turnedin,31
    >>|cffffd100Aquatic Form|r
    >>Take Aquatic Form from Dendrite Starblaze, who stands upstairs in his building. Then Bunthen Plainswind in {area:2361=Nighthaven} flies druids to {area:1638=Thunder Bluff}: Turak Runetotem is on {area:1639=Elder Rise}.
    .goto 1450,56.07,30.38
    .accept 31 >>Accept Aquatic Form - |cMC_FRIENDLY_Dendrite Starblaze|r
    .req nivel=16;pre=30
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
    .goto 1456,76.21,27.6
    .turnin -31 >>Turn in Aquatic Form - |cMC_FRIENDLY_Turak Runetotem|r
step << Tauren Druid/Skyborne Druid
    .se zone,1638
    >>|cffffd100Back to the Crossroads|r
    >>Train with Turak Runetotem. Apothecary Zamah, in the {area:2197=Pools of Vision} under {area:1640=Spirit Rise}, takes Lydon's toxin if you carry it. Before you fly on, Tah Winterhoof and Zangen Stonehoof, a short walk east of the wind rider master, give two quests worked on the next guides' walks; then fly on to the Crossroads, where the next guide starts.
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Train your class spells
    .goto 1456,23.1,20.97
    .turnin -1067 >>Turn in Return to Thunder Bluff - |cMC_FRIENDLY_Apothecary Zamah|r
    .goto 1456,23.1,20.97
    .accept 1086 >>Accept The Flying Machine Airport - |cMC_FRIENDLY_Apothecary Zamah|r |cff9a9a9a(Apothecary Zamah: the Toxic Fogger, for {area:461=Windshear Crag} in the next guide)|r
    .req nivel=13;pre=1067
    .goto 1456,53.76,47.35
    .accept 97538 >>Accept Pigments for Paints - |cMC_FRIENDLY_Tah Winterhoof|r |cff9a9a9a(Tah Winterhoof: Pigments for Paints, the Mirkweed in {area:464=Mirkfallon Lake} by Sun Rock)|r
    .req nivel=20
    .fly Crossroads, >>Fly to Crossroads
step
    .se !turnedin,31
    >>|cffffd100Zeppelin to {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    .se !turnedin,31
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,45.3,63.7,20
step << Hunter/Shaman
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Train before you fly on: the next guide flies from here.
    .goto 1454,38.68,36.64 << Shaman
    .goto 1454,66.91,19.95 << Hunter
    .trainer >>Train your class spells
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/04-the-barrens
#levels 24-27
#name 24-27 {zone:1413=The Barrens} & {zone:1442=Stonetalon Mountains}
#group Magrão Community
#next P:horde/07-ashenvale

step
    .se !onquest,97538
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    >>Fly to {area:1638=Thunder Bluff} (without its flight path the arrow goes by {area:378=Camp Taurajo} and {zone:1412=Mulgore}): two of its elders give quests worked on this guide's and the next guide's walks, and Apothecary Zamah takes Lydon's toxin.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step
    .se onquest,1067
    >>|cffffd100Apothecary Zamah|r
    >>Apothecary Zamah stands in the {area:2197=Pools of Vision}, the caves under {area:1640=Spirit Rise}, west of Tal.
    .goto 1456,22.94,20.88
    .turnin -1067 >>Turn in Return to Thunder Bluff - |cMC_FRIENDLY_Apothecary Zamah|r
    .goto 1456,22.8,20.97
    .accept 1086 >>Accept The Flying Machine Airport - |cMC_FRIENDLY_Apothecary Zamah|r |cff9a9a9a(Apothecary Zamah: the Toxic Fogger goes on the Venture Co. Copter Pad at {area:461=Windshear Crag}, on this guide's Windshear trip)|r
    .req nivel=13;pre=1067
step
    .se turnedin,1067
    .se available,1086,13,1067,,
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Apothecary Zamah|r
    >>The toxin is already with Apothecary Zamah: take The Flying Machine Airport from her in the {area:2197=Pools of Vision}, under {area:1640=Spirit Rise}.
    .goto 1456,22.8,20.97
    .accept 1086 >>Accept The Flying Machine Airport - |cMC_FRIENDLY_Apothecary Zamah|r |cff9a9a9a(Apothecary Zamah: the Toxic Fogger goes on the Venture Co. Copter Pad at {area:461=Windshear Crag}, on this guide's Windshear trip)|r
    .req nivel=13;pre=1067
step
    .se !onquest,97538
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Tal, the wind rider master, stands on the central rise: take his flight path if you don't have it. Tah Winterhoof and Zangen Stonehoof stand a short walk east of him.
    .goto 1456,46.55,49.67
    .fp Thunder Bluff,22 >>Learn the flight path: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
    .goto 1456,53.73,47.68
    .accept 97538 >>Accept Pigments for Paints - |cMC_FRIENDLY_Tah Winterhoof|r |cff9a9a9a(Tah Winterhoof: the Mirkweed grows in {area:464=Mirkfallon Lake}, by Sun Rock)|r
    .req nivel=20
step
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Fly to {area:378=Camp Taurajo}|r
    >>Fly to {area:378=Camp Taurajo}: Tal on {zone:1456=Thunder Bluff}'s central rise, or the Crossroads' wind rider master if you start this guide there.
    .fly Camp Taurajo,378 >>Fly to {area:378=Camp Taurajo}
step
    #label camp-taurajo
    >>|cffffd100{area:378=Camp Taurajo}|r
    >>The flight lands at {area:378=Camp Taurajo}'s wind rider master. Tatternack Steelforge stands at the north edge of the camp, Jorn Skyseer and Mangletooth (in the cage) in the middle.
    .goto 1413,45.06,57.68
    .accept 893 >>Accept Weapons of Choice - |cMC_FRIENDLY_Tatternack Steelforge|r |cff9a9a9a(Tatternack Steelforge, at the north edge of the camp)|r
    .req nivel=17
    .goto 1413,44.78,59.14
    .accept 874 >>Accept Mahren Skyseer - |cMC_FRIENDLY_Jorn Skyseer|r
    .req nivel=9;pre=913
    .goto 1413,44.51,59.25
    .accept 879 >>Accept Betrayal from Within - |cMC_FRIENDLY_Mangletooth|r |cff9a9a9a(Mangletooth, in the cage)|r
    .req nivel=17;pre=5052
    .goto 1413,45.52,58.98
    .home 378 >>Set your Hearthstone: {area:378=Camp Taurajo}
step
    .se group
    >>|cffffd100Grunt Logmar|r
    >>Grunt Logmar stands by the flight master. His Outraged Pillager (23) is elite: grouping up is advised; the two Encroaching Soldiers are not.
    .goto 1413,44.58,59.22
    .accept 97250 >>Accept Wrongly Blamed, Justly Corrected - |cMC_FRIENDLY_Grunt Logmar|r |cff9a9a9a(Grunt Logmar: the soldiers and the pillager camp just east of Gann Stonespire, on the way south)|r
    .req nivel=18
step
    >>|cffffd100{area:390=Field of Giants}|r
    >>South of Camp Taurajo, on the road to Gann Stonespire, the Silithid Mounds dot the {area:390=Field of Giants}; the eggs lie in them, and Silithid Swarmers come out to defend them. Careful: Silithid Swarmers in the area release many tiny adds that interrupt spells; damage shields such as Thorns kill them in one hit.
    .goto 1413,42.45,69.72,8,0
    .goto 1413,42.6,69.98,8,0
    .goto 1413,42.66,71.29,8,0
    .goto 1413,42.87,71.07,8,0
    .goto 1413,42.88,70.12,8,0
    .goto 1413,42.91,71.5,8,0
    .goto 1413,42.92,69.55,8,0
    .goto 1413,43.05,71.78,8,0
    .complete -868,1 >>Collect |cMC_LOOT_Silithid Egg|r (Silithid Mound)
step << Shaman
    .se onquest,1536
    >>|cffffd100{zone:1413=The Barrens}|r
    .goto 1413,43.4,77.4,20
step << Shaman
    .se complete,1536
    >>|cffffd100Brine|r
    >>Brine's hut stands on the ridge above the quilboar watering hole, south of {area:378=Camp Taurajo}, on the way to {area:359=Bael Modan}.
    .goto 1413,43.41,77.46
    .turnin -1536 >>Turn in Call of Water - |cMC_FRIENDLY_Brine|r
step << Shaman
    >>|cffffd100Brine|r
    .goto 1413,43.41,77.46
    .accept 1534 >>Accept Call of Water - |cMC_FRIENDLY_Brine|r |cff9a9a9a(Brine: the blue waterskin is filled in {zone:1440=Ashenvale}, next guide)|r
    .req nivel=20;pre=1536
step
    >>|cffffd100Gann Stonespire|r
    >>Gann Stonespire walks the road south toward {area:359=Bael Modan}, between about 46,75 and 46,81: if he isn't at the arrow, follow the road until you meet him. Sulhasa sits up in the tree just east of the road at 47.9,77.5.
    .goto 1413,45.75,78.07
    .accept 843 >>Accept Gann's Reclamation - |cMC_FRIENDLY_Gann Stonespire|r |cff9a9a9a(Gann Stonespire walks around {area:1701=Blackthorn Ridge}: look inside the circle on the map)|r
    .req nivel=17
    .goto 1413,47.8,77.6
    .accept 98093 >>Accept Field to Clear - |cMC_FRIENDLY_Sulhasa|r |cff9a9a9a(Sulhasa, up in the tree just east of Gann Stonespire)|r
    .req nivel=18
step
    .se group
    >>|cffffd100Wrongly Blamed, Justly Corrected|r
    >>A few steps east of Sulhasa's tree, a small camp: two Encroaching Soldiers and the Outraged Pillager for Logmar. The Outraged Pillager is elite: grouping up is advised.
    .goto 1413,48.8,77
    .complete -97250,1 >>Kill |cMC_ENEMY_Encroaching Soldier|r
    .goto 1413,48.8,77
    .complete -97250,2 >>Kill |cMC_ENEMY_Outraged Pillager|r
step
    >>|cffffd100{area:359=Bael Modan}|r
    >>South of Gann, the Bael'dun dwarves dig at {area:359=Bael Modan}. Excavators and Foremen work the pit; Prospector Khazgorm (26) carries the journal: pull him alone. Careful: Excavators (level 21-22) and Foremen (level 22-23) run off for help once they fall to 15% health, so more dwarves can join the fight.
    .goto 1413,47.3,84.3,40,0
    .goto 1413,47.2,85.6,40,0
    .goto 1413,48,85,15,0
    .goto 1413,48.1,86.1,23,0
    .complete -843,1 >>Kill |cMC_ENEMY_Bael'dun Excavator|r
    .goto 1413,47.6,84.6,27,0
    .goto 1413,47.4,85.5,15,0
    .goto 1413,48.1,85.9,15,0
    .complete -843,2 >>Kill |cMC_ENEMY_Bael'dun Foreman|r |cff9a9a9a(Bael'dun Foreman walks around {area:359=Bael Modan}: look inside the circle on the map)|r
    .goto 1413,47.6,85.5,37,0
    .goto 1413,48.3,86.2,15,0
    .complete -843,3 >>Collect |cMC_LOOT_Khazgorm's Journal|r (Prospector Khazgorm)
step
    >>|cffffd100{area:1701=Blackthorn Ridge}|r
    >>West of Gann, the Razormane hold {area:1701=Blackthorn Ridge}. Kuz is on the east side, Nak to the south, Lok Orcbane at the west end. Lok (25) and the Warfrenzies (24-25) are a few levels above you; Hagg Taurenbane, a rare elite, sometimes walks the ridge: leave him. Pathfinders and Stalkers drop the Backstabber, Seers the Wand, Warfrenzies the War Shield. Washte Pawne, a rare red wind serpent, flies over the ridge: its feather starts a quest.
    .goto 1413,43.75,83.26
    .complete -879,2 >>Collect |cMC_LOOT_Nak's Skull|r (Nak)
    .goto 1413,43.2,82.9,40,0
    .goto 1413,41.9,81.9,40,0
    .goto 1413,42.4,78.7,34,0
    .goto 1413,41,80.6,40,0
    .goto 1413,41.3,78.9,25,0
    .complete -893,2 >>Collect |cMC_LOOT_Charred Razormane Wand|r (Razormane Seer)
    .goto 1413,41.9,81.7,36,0
    .goto 1413,42,80.8,25,0
    .goto 1413,40.8,81.1,25,0
    .goto 1413,41.5,79,40,0
    .complete -893,3 >>Collect |cMC_LOOT_Razormane War Shield|r (Razormane Warfrenzy)
    .goto 1413,40.15,80.54
    .complete -879,3 >>Collect |cMC_LOOT_Lok's Skull|r (Lok Orcbane)
    .goto 1413,42.7,81.5,40,0
    .goto 1413,43.1,82.9,40,0
    .goto 1413,44,80.5,36,0
    .goto 1413,44,82.2,31,0
    .goto 1413,41.9,79,18,0
    .goto 1413,44,83.5,40,0
    .goto 1413,44.7,81.2,15,0
    .goto 1413,45.4,80.1,15,0
    .complete -893,1 >>Collect |cMC_LOOT_Razormane Backstabber|r (Razormane Stalker, Razormane Pathfinder)
    .goto 1413,45.12,80.07
    .complete -879,1 >>Collect |cMC_LOOT_Kuz's Skull|r (Kuz)
step
    >>|cffffd100Field to Clear|r
    >>On the way back east to Gann Stonespire: Hecklefang Stalkers and Stormhide lizards roam the plain between the ridge and his camp. Careful: Qiraji Lieutenants (28, elite) sometimes stand on that plain: give them a wide berth.
    .goto 1413,45.3,77.7,40,0
    .goto 1413,44.2,76.6,40,0
    .goto 1413,44.4,74.8,40,0
    .goto 1413,45.5,75.3,40,0
    .goto 1413,47.1,77.4,40,0
    .goto 1413,46.7,79.9,40,0
    .goto 1413,46.8,81.3,40,0
    .goto 1413,48.3,81,40,0
    .complete -98093,1 >>Kill |cMC_ENEMY_Hecklefang Stalker|r |cff9a9a9a(Hecklefang Stalker walks around {area:1156=Southern Barrens}: look inside the circle on the map)|r
    .goto 1413,44.5,78.9,40,0
    .goto 1413,45.18,77.59,40,0
    .goto 1413,46.6,77.3,40,0
    .goto 1413,46.5,79.5,40,0
    .goto 1413,47.9,80.9,40,0
    .goto 1413,49.3,79.3,40,0
    .goto 1413,50.1,80.4,40,0
    .goto 1413,50.4,76.5,40,0
    .complete -98093,2 >>Kill |cMC_ENEMY_Stormhide|r
step
    >>|cffffd100Gann Stonespire|r
    .goto 1413,45.83,78.7
    .turnin -843 >>Turn in Gann's Reclamation - |cMC_FRIENDLY_Gann Stonespire|r
    .goto 1413,45.83,78.7
    .accept 846 >>Accept Revenge of Gann - |cMC_FRIENDLY_Gann Stonespire|r
    .req nivel=17;pre=843
    .goto 1413,47.8,77.6
    .turnin -98093 >>Turn in Field to Clear - |cMC_FRIENDLY_Sulhasa|r
step
    >>|cffffd100Bael'dun fortress|r
    >>The Bael'dun Soldiers, Riflemen and Officers guard the fortress on the east side of the dig; all three items drop from them. General Twinbraid (30) and his Officers stand on the bottom floor: work the soldiers and riflemen on the upper levels and keep away from him. Careful: Riflemen (level 24-25) Shoot from 5-30 yd, so nearby ones can join a fight from range.
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,1 >>Collect |cMC_LOOT_Nitroglycerin|r (Bael'dun Soldier, Bael'dun Officer, Lord Cyrik Blackforge)
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,2 >>Collect |cMC_LOOT_Wood Pulp|r (Bael'dun Soldier, Bael'dun Rifleman, Lord Cyrik Blackforge)
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,3 >>Collect |cMC_LOOT_Sodium Nitrate|r (Bael'dun Soldier, Bael'dun Officer, Lord Cyrik Blackforge)
step
    >>|cffffd100Gann Stonespire|r
    .goto 1413,46.09,81.28
    .turnin -846 >>Turn in Revenge of Gann - |cMC_FRIENDLY_Gann Stonespire|r
    .goto 1413,46.09,81.28
    .accept 849 >>Accept Revenge of Gann - |cMC_FRIENDLY_Gann Stonespire|r
    .req nivel=17;pre=846
step
    >>|cffffd100The flying machine|r
    >>The dwarves' flying machine sits on its platform inside the dig site. Use the Explosive Stick of Gann that Gann Stonespire gave you on it.
    .goto 1413,46.97,85.63
    .complete -849,1 >>Use |cMC_PICK_Bael Modan Flying Machine|r
step
    >>|cffffd100Gann Stonespire|r
    .goto 1413,46.09,81.28
    .turnin -849 >>Turn in Revenge of Gann - |cMC_FRIENDLY_Gann Stonespire|r
step
    >>|cffffd100To {area:378=Camp Taurajo}|r
    >>North up the road to {area:378=Camp Taurajo}: your hearthstone takes you there if it is ready.
    .goto 1413,45.6,59,20
step
    >>|cffffd100{area:378=Camp Taurajo}|r
    .goto 1413,44.51,59.25
    .turnin -879 >>Turn in Betrayal from Within - |cMC_FRIENDLY_Mangletooth|r
    .goto 1413,44.51,59.25
    .accept 906 >>Accept Betrayal from Within - |cMC_FRIENDLY_Mangletooth|r
    .req nivel=17;pre=879
    .goto 1413,44.78,59.14
    .turnin -885 >>Turn in Washte Pawne - |cMC_FRIENDLY_Jorn Skyseer|r
    .req pronta=1
    .goto 1413,45.06,58.99
    .vendor >>Sell your junk
    .goto 1413,45.06,57.68
    .turnin -893 >>Turn in Weapons of Choice - |cMC_FRIENDLY_Tatternack Steelforge|r
step
    .se group
    >>|cffffd100Grunt Logmar|r
    .goto 1413,44.58,59.22
    .turnin -97250 >>Turn in Wrongly Blamed, Justly Corrected - |cMC_FRIENDLY_Grunt Logmar|r
step
    >>|cffffd100Fly to Crossroads|r
    .fly Crossroads, >>Fly to Crossroads
step
    >>|cffffd100{area:380=The Crossroads}|r
    .goto 1413,51.47,30.83
    .turnin -906 >>Turn in Betrayal from Within - |cMC_FRIENDLY_Thork|r
    .goto 1413,51.03,29.57
    .turnin -868 >>Turn in Egg Hunt - |cMC_FRIENDLY_Korran|r
step
    .se onquest,1094+874+873
    >>|cffffd100Fly to {area:392=Ratchet}|r
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
step
    .se onquest,1094
    >>|cffffd100Sputtervalve|r
    >>Sputtervalve stands beside the flight master you land at. His new orders go back to Ziz Fizziks on the {area:1076=Webwinder Path}, later in this guide.
    .goto 1413,62.94,37.2
    .turnin -1094 >>Turn in Further Instructions - |cMC_FRIENDLY_Sputtervalve|r
    .goto 1413,62.94,37.2
    .accept 1095 >>Accept Further Instructions - |cMC_FRIENDLY_Sputtervalve|r |cff9a9a9a(Sputtervalve: for Ziz Fizziks, on the way up the {area:1076=Webwinder Path})|r
    .req nivel=16;pre=1094
step
    .se turnedin,1094
    .se available,1095,16,1094,,
    >>|cffffd100Sputtervalve|r
    >>Sputtervalve stands beside the flight master. His new orders go back to Ziz Fizziks on the {area:1076=Webwinder Path}, later in this guide.
    .goto 1413,62.94,37.2
    .accept 1095 >>Accept Further Instructions - |cMC_FRIENDLY_Sputtervalve|r |cff9a9a9a(Sputtervalve: for Ziz Fizziks, on the way up the {area:1076=Webwinder Path})|r
    .req nivel=16;pre=1094
step
    >>|cffffd100{area:391=Merchant Coast}|r
    >>Mahren Skyseer camps on the shore just north of {area:392=Ratchet}'s flight master.
    .goto 1413,65.8,43.81
    .turnin -874 >>Turn in Mahren Skyseer - |cMC_FRIENDLY_Mahren Skyseer|r
    .goto 1413,65.8,43.81
    .accept 873 >>Accept Isha Awak - |cMC_FRIENDLY_Mahren Skyseer|r
    .req nivel=10;pre=874
step
    >>|cffffd100Isha Awak|r
    >>Isha Awak, a big threshadon, swims in the shallows off the {area:391=Merchant Coast}, east of Mahren Skyseer.
    .goto 1413,65.5,47.2,15,0
    .goto 1413,64.27,50.54,25,0
    .goto 1413,63.6,53.9,15,0
    .complete -873,1 >>Collect |cMC_LOOT_Heart of Isha Awak|r (Isha Awak)
step
    >>|cffffd100{area:401=The Tidus Stair}|r
    .goto 1413,65.8,43.81
    .turnin -873 >>Turn in Isha Awak - |cMC_FRIENDLY_Mahren Skyseer|r
step
    .se turnedin,1062
    >>|cffffd100Seereth Stonebreak|r
    >>Follow the road west past Regthar's bunkers: Seereth Stonebreak camps beside it at the edge of Stonetalon.
    .goto 1413,35.23,27.84
    .accept 1068 >>Accept Shredding Machines - |cMC_FRIENDLY_Seereth Stonebreak|r |cff9a9a9a(Seereth Stonebreak: XT:9 and XT:4 roam east of Ziz Fizziks, on the way back down from Sun Rock)|r
    .req nivel=13;pre=1062
step
    >>|cffffd100The road west|r
    .goto 1413,35.3,27.9,20
step
    >>|cffffd100{area:2539=Malaka'jin}|r
    >>Follow the road on west past Seereth Stonebreak's camp into Stonetalon: Witch Doctor Jin'Zil waits below ground in {area:2539=Malaka'jin}, at the foot of the {area:1076=Webwinder Path}.
    .goto 1442,74.48,97.81
    .accept 1058 >>Accept Jin'Zil's Forest Magic - |cMC_FRIENDLY_Witch Doctor Jin'Zil|r |cff9a9a9a(Witch Doctor Jin'Zil, below ground)|r
    .req nivel=20
step
    .se onquest,1095
    >>|cffffd100Ziz Fizziks|r
    >>Up the {area:1076=Webwinder Path} to Ziz Fizziks' hut, where the road forks east to {area:461=Windshear Crag}: Sputtervalve's orders are for him.
    .goto 1442,58.94,62.61
    .turnin -1095 >>Turn in Further Instructions - |cMC_FRIENDLY_Ziz Fizziks|r
    .goto 1442,58.94,62.61
    .accept 1096 >>Accept Gerenzo Wrenchwhistle - |cMC_FRIENDLY_Ziz Fizziks|r |cff9a9a9a(Ziz Fizziks: Gerenzo Wrenchwhistle, at the top of the Venture Co. tower on {area:461=Windshear Crag})|r
    .req nivel=16;pre=1095
    >>Keep Gerenzo Wrenchwhistle (27) and Seereth Stonebreak's robots: {area:461=Windshear Crag} comes in one trip on the way back down from Sun Rock.
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    >>On up the {area:1076=Webwinder Path} from Ziz Fizziks' hut to {area:460=Sun Rock Retreat}.
    .goto 1442,47.4,64.19
    .accept 6562 >>Accept Trouble in the Deeps - |cMC_FRIENDLY_Tsunaman|r |cff9a9a9a(Tsunaman: Je'neu Sancrea at Zoram'gar, next guide)|r
    .req nivel=17;fechada=6563
    .goto 1442,47.4,64.19
    .accept 6393 >>Accept Elemental War - |cMC_FRIENDLY_Tsunaman|r
    .req nivel=19
    .goto 1442,47.1,61.11
    .accept 5881 >>Accept Calling in the Reserves - |cMC_FRIENDLY_Maggran Earthbinder|r |cff9a9a9a(Maggran Earthbinder: Grish is at the {area:1718=Great Lift}, on the next guide's way into {zone:1441=Thousand Needles})|r
    .req nivel=23
    .goto 1442,47.1,61.11
    .accept 86576 >>Accept Bloodfury Trinkets - |cMC_FRIENDLY_Maggran Earthbinder|r |cff9a9a9a(Maggran Earthbinder: Glittering Sunstones from the Bloodfury harpies)|r
    .req nivel=18
    .goto 1442,47.1,61.11
    .accept 6282 >>Accept Harpies Threaten - |cMC_FRIENDLY_Maggran Earthbinder|r
    .req nivel=18
    .goto 1442,47.38,58.42
    .accept 6301 >>Accept Cycle of Rebirth - |cMC_FRIENDLY_Tammra Windfield|r
    .req nivel=17
    .goto 1442,45.91,60.34
    .accept 1087 >>Accept Cenarius' Legacy - |cMC_FRIENDLY_Braelyn Firehand|r |cff9a9a9a(Braelyn Firehand, outside the gate)|r
    .req nivel=20
    .goto 1442,45.03,59.79
    .fp Sun Rock Retreat,29 >>Learn the flight path: {area:460=Sun Rock Retreat}
    .goto 1442,45.25,59.14
    .vendor >>Sell your junk
step
    .se onquest,6401
    >>|cffffd100Tammra Windfield|r
    >>Tammra Windfield stands by the bonfire inside Sun Rock: Makaba's news that Kaya is alive is for her.
    .goto 1442,47.38,58.42
    .turnin -6401 >>Turn in Kaya's Alive - |cMC_FRIENDLY_Tammra Windfield|r
step
    >>|cffffd100Gaea Seeds|r
    >>The Gaea Seeds lie in the grass around the southern shore of {area:464=Mirkfallon Lake}, north of Sun Rock. Careful: Pridewings around the lake can aggro as a linked group.
    .goto 1442,45.74,43.08,8,0
    .goto 1442,45.91,40.68,8,0
    .goto 1442,46.25,39.45,8,0
    .goto 1442,46.58,37.52,8,0
    .goto 1442,47.9,44.29,8,0
    .goto 1442,47.97,39.65,8,0
    .goto 1442,48.33,35.96,8,0
    .goto 1442,48.84,43.81,8,0
    .complete -6301,1 >>Collect |cMC_LOOT_Gaea Seed|r (Gaea Seed)
step
    >>|cffffd100{zone:1442=Stonetalon Mountains}: kill these as you meet them|r
    >>Follow the road north toward {area:467=Stonetalon Peak}. Antlered Coursers graze along the way; the Sap Beasts, Twilight Runners and Fey Dragons roam the woods below the Peak, and the Cenarion druids hold the grove there.
    .goto 1442,46.8,38.2,40,0
    .goto 1442,47.1,31.6,40,0
    .goto 1442,46.7,27.4,40,0
    .goto 1442,44.8,23.7,40,0
    .goto 1442,45.5,21,40,0
    .goto 1442,40.1,15.3,40,0
    .goto 1442,40.3,11.1,40,0
    .goto 1442,39.5,8.3,40,0
    .complete -1058,3 >>Collect |cMC_LOOT_Courser Eye|r (Antlered Courser, Great Courser)
    .goto 1442,36.8,19.5,40,0
    .goto 1442,38.2,15.4,40,0
    .goto 1442,33.9,17.5,40,0
    .goto 1442,40,12.5,40,0
    .goto 1442,38.1,10.1,40,0
    .complete -1058,1 >>Collect |cMC_LOOT_Stonetalon Sap|r (Sap Beast)
    .goto 1442,39.6,17.7,40,0
    .goto 1442,39.64,14.03,40,0
    .goto 1442,33.9,9,40,0
    .goto 1442,32,11,40,0
    .complete -1058,2 >>Collect |cMC_LOOT_Twilight Whisker|r (Twilight Runner)
    .goto 1442,33.13,13.21,8,0
    .goto 1442,37.41,20.93,8,0
    .goto 1442,39.77,13.76,8,0
    .complete -1058,4 >>Collect |cMC_LOOT_Fey Dragon Scale|r (Fey Dragon, Wily Fey Dragon)
    .goto 1442,38.3,13.3,15,0
    .goto 1442,36.5,13.1,15,0
    .goto 1442,36.7,15.6,15,0
    .goto 1442,35.3,11.6,19,0
    .complete -1087,2 >>Kill |cMC_ENEMY_Daughter of Cenarius|r
    .goto 1442,37.6,12.3,40,0
    .goto 1442,35.6,12.9,17,0
    .complete -1087,1 >>Kill |cMC_ENEMY_Son of Cenarius|r
    .goto 1442,36.5,14.8,28,0
    .goto 1442,36.4,11.9,15,0
    .goto 1442,34.7,12.4,15,0
    .complete -1087,3 >>Kill |cMC_ENEMY_Cenarion Botanist|r
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    .goto 1442,47.38,58.42
    .turnin -6301 >>Turn in Cycle of Rebirth - |cMC_FRIENDLY_Tammra Windfield|r
    .goto 1442,47.38,58.42
    .accept 6381 >>Accept New Life - |cMC_FRIENDLY_Tammra Windfield|r
    .req nivel=17;pre=6301
    .goto 1442,45.91,60.34
    .turnin -1087 >>Turn in Cenarius' Legacy - |cMC_FRIENDLY_Braelyn Firehand|r
    >>Braelyn Firehand's next quest, Ordanus, is on the Alliance side of {zone:1440=Ashenvale}. Skip it.
step
    >>|cffffd100{area:465=The Charred Vale}: kill these as you meet them|r
    >>South-west of Sun Rock lies the burned {area:465=The Charred Vale}. Plant the Gaea Seeds in the dirt mounds on the valley floor; the fire elementals drop Incendrites. Bloodfury Harpies and Ambushers nest on the north side, Slayers and Roguefeathers to the south. Careful: the Burning Destroyers, Scorched Basilisks and Bloodfury Storm Witches here are level 27 and the valley floor is crowded: pull one at a time and keep to its edges.
    .goto 1442,37,60.6,22,0
    .goto 1442,34.7,63.3,40,0
    .goto 1442,29.4,65.6,40,0
    .goto 1442,31.7,73.3,40,0
    .goto 1442,35.9,72.9,40,0
    .goto 1442,36.98,49.78,40,0
    .complete -6393,1 >>Collect |cMC_LOOT_Incendrites|r (Rogue Flame Spirit, Burning Ravager, Burning Destroyer)
    .goto 1442,35,62.8,40,0
    .goto 1442,37.3,65.7,40,0
    .goto 1442,32.6,64.9,40,0
    .goto 1442,36.2,67.4,40,0
    .goto 1442,32.7,60.2,40,0
    .goto 1442,35.1,68.4,40,0
    .goto 1442,36.9,69.4,40,0
    .goto 1442,35,70.3,40,0
    .complete -86576,1 >>Collect |cMC_LOOT_Glittering Sunstone|r (Bloodfury Windcaller, Bloodfury Storm Witch, Bloodfury Harpy) |cff9a9a9a(Glittering Sunstone, from any Bloodfury harpy)|r
    .goto 1442,34.9,62,40,0
    .goto 1442,32.1,65.1,40,0
    .goto 1442,31.7,59.8,40,0
    .complete -6282,1 >>Kill |cMC_ENEMY_Bloodfury Harpy|r
    .goto 1442,27.82,64.7,8,0
    .goto 1442,29.06,68.86,8,0
    .goto 1442,29.13,63.74,8,0
    .goto 1442,29.62,71.34,8,0
    .goto 1442,30.06,68.36,8,0
    .goto 1442,30.11,62.51,8,0
    .goto 1442,30.2,67.61,8,0
    .goto 1442,30.45,73.78,8,0
    .complete -6381,1 >>Use |cMC_PICK_Gaea Dirt Mound|r |cff9a9a9a(Gaea Dirt Mounds)|r
    .goto 1442,35.2,67.4,33,0
    .goto 1442,36.8,67.7,15,0
    .goto 1442,35,69.9,32,0
    .goto 1442,29.8,69.3,40,0
    .complete -6282,4 >>Kill |cMC_ENEMY_Bloodfury Roguefeather|r
    .goto 1442,35.71,68.72,40,0
    .goto 1442,30.1,68.6,40,0
    .goto 1442,27.8,70.1,40,0
    .complete -6282,3 >>Kill |cMC_ENEMY_Bloodfury Slayer|r
    .goto 1442,35.4,63.8,20,0
    .goto 1442,30.8,65.3,15,0
    .goto 1442,31.6,59.5,40,0
    .goto 1442,30.1,61.9,40,0
    .complete -6282,2 >>Kill |cMC_ENEMY_Bloodfury Ambusher|r
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    .goto 1442,47.38,58.42
    .turnin -6381 >>Turn in New Life - |cMC_FRIENDLY_Tammra Windfield|r
    .goto 1442,47.41,61.04
    .turnin -6282 >>Turn in Harpies Threaten - |cMC_FRIENDLY_Maggran Earthbinder|r
    .goto 1442,47.11,64.07
    .turnin -86576 >>Turn in Bloodfury Trinkets - |cMC_FRIENDLY_Mor'rogal|r
    .goto 1442,47.12,64.3
    .turnin -6393 >>Turn in Elemental War - |cMC_FRIENDLY_Tsunaman|r
step
    .se onquest,1068
    >>|cffffd100Shredding Machines|r
    >>Back down the {area:1076=Webwinder Path} to Ziz Fizziks' hut, then east along the road toward {area:461=Windshear Crag}: XT:9 patrols the road just east of the fork, XT:4 the slopes further north-east below the crag. Both are lone shredder robots; they roam, so follow the road until you meet them.
    .goto 1442,64.09,56.62
    .complete -1068,2 >>Kill |cMC_ENEMY_XT:9|r
    .goto 1442,67.2,46.69
    .complete -1068,1 >>Kill |cMC_ENEMY_XT:4|r
step
    .se onquest,1096
    >>|cffffd100Gerenzo Wrenchwhistle|r
    >>On east to {area:461=Windshear Crag}, past where XT:4 roams: Gerenzo Wrenchwhistle (27) stands at the top of the Venture Co. tower. Clear the Venture Co. on the way up. His Mechanical Arm is for Ziz.
    .goto 1442,64.5,40.3,15,0
    .goto 1442,63,39.9,20,0
    .complete -1096,1 >>Collect |cMC_LOOT_Gerenzo's Mechanical Arm|r (Gerenzo Wrenchwhistle) |cff9a9a9a(Gerenzo's Mechanical Arm, from Gerenzo Wrenchwhistle)|r
step
    .se complete,1096
    >>|cffffd100Ziz Fizziks|r
    >>Back west to Ziz Fizziks' hut, on the way down to {area:2539=Malaka'jin}.
    .goto 1442,58.94,62.61
    .turnin -1096 >>Turn in Gerenzo Wrenchwhistle - |cMC_FRIENDLY_Ziz Fizziks|r
step
    >>|cffffd100{area:2539=Malaka'jin}|r
    >>On down the {area:1076=Webwinder Path} to {area:2539=Malaka'jin}.
    .goto 1442,74.48,97.81
    .turnin -1058 >>Turn in Jin'Zil's Forest Magic - |cMC_FRIENDLY_Witch Doctor Jin'Zil|r
step
    .se complete,1068
    >>|cffffd100Seereth Stonebreak|r
    >>East along the road from {area:2539=Malaka'jin} to Seereth Stonebreak's camp.
    .goto 1413,35.23,27.84
    .turnin -1068 >>Turn in Shredding Machines - |cMC_FRIENDLY_Seereth Stonebreak|r
    >>The next guide flies to {area:2897=Zoram'gar Outpost}: hearth to {area:378=Camp Taurajo} if your hearthstone is ready, or walk on east to the Crossroads' flight master.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/07-ashenvale
#levels 27-29
#name 27-29 {zone:1440=Ashenvale} & {zone:1441=Thousand Needles}
#group Magrão Community
#next P:horde/30-40/01-hillsbrad-foothills

step
    >>|cffffd100Fly to {area:2897=Zoram'gar Outpost}|r
    >>East along the road from Seereth's camp to the Crossroads' wind rider master, and fly to {area:2897=Zoram'gar Outpost}. If your hearthstone is ready, hearth to {area:378=Camp Taurajo} and fly from there instead.
    .fly Zoram'gar Outpost,2897 >>Fly to {area:2897=Zoram'gar Outpost}
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Je'neu Sancrea, Karang Amakkar and Mitsuwa stand in the outpost.
    .goto 1440,11.52,34.3
    .turnin -6562 >>Turn in Trouble in the Deeps - |cMC_FRIENDLY_Je'neu Sancrea|r
    .goto 1440,11.52,34.3
    .accept 6563 >>Accept The Essence of Aku'Mai - |cMC_FRIENDLY_Je'neu Sancrea|r
    .req nivel=17
    .goto 1440,11.83,34.48
    .accept 216 >>Accept Between a Rock and a Thistlefur - |cMC_FRIENDLY_Karang Amakkar|r
    .req nivel=21
    .goto 1440,11.63,34.9
    .accept 6462 >>Accept Troll Charm - |cMC_FRIENDLY_Mitsuwa|r |cff9a9a9a(Mitsuwa: the troll charms are in Thistlefur Hold, east of the outpost)|r
    .req nivel=19
step
    >>|cffffd100{area:2797=Blackfathom Deeps} ruins|r
    >>The way to the Sapphires is through the sunken ruins at the north end of the strand: go down the stairs into the pit.
    .goto 1440,14.5,14.2,20
step
    >>|cffffd100Sapphires of Aku'Mai|r
    >>The Sapphires are blue crystals on the walls of the tunnels leading to the {area:2797=Blackfathom Deeps} portal, underground and outside the instance: swim down from the pit, under the wall, into the cave. The satyrs and naga in the tunnels are elite: grouping up is advised. The crystals respawn quickly, so there is no need to go deep.
    .goto 1440,12.9,13.22,8,0
    .goto 1440,13.07,12.87,8,0
    .goto 1440,13.17,13.49,8,0
    .goto 1440,13.35,12.78,8,0
    .goto 1440,13.45,12.56,8,0
    .goto 1440,13.53,11.85,8,0
    .goto 1440,13.59,13.14,8,0
    .goto 1440,13.69,12.27,8,0
    .complete -6563,1 >>Collect |cMC_LOOT_Sapphire of Aku'Mai|r (Sapphire of Aku'Mai)
step
    >>|cffffd100{area:2301=Thistlefur Village}|r
    >>East of Zoram'gar, the Thistlefur furbolgs fill the village and the hills around their hold. Careful: A Shaman at 15% health or lower runs off to find help, which can pull extra furbolgs.
    .goto 1440,32.1,38.9,40,0
    .goto 1440,33.4,37.1,40,0
    .goto 1440,36.7,36.1,40,0
    .goto 1440,37.7,34.2,40,0
    .goto 1440,36,32.5,40,0
    .goto 1440,39.92,31.96,15,0
    .goto 1440,39.5,37.2,40,0
    .goto 1440,32.3,42.7,40,0
    .complete -216,1 >>Kill |cMC_ENEMY_Thistlefur Avenger|r
    .goto 1440,31.6,39.6,40,0
    .goto 1440,33.9,38.9,40,0
    .goto 1440,35.9,36.9,40,0
    .goto 1440,38,35,40,0
    .goto 1440,39.6,36.6,40,0
    .goto 1440,39.92,32.01,15,0
    .goto 1440,35.7,32.3,40,0
    .goto 1440,32.6,42.8,40,0
    .complete -216,2 >>Kill |cMC_ENEMY_Thistlefur Shaman|r
step
    >>|cffffd100Thistlefur Hold|r
    >>Inside the hold, Troll Chests lie along the tunnels.
    .goto 1440,39.4,33.5,8,0
    .goto 1440,39.61,32.91,8,0
    .goto 1440,39.84,34.09,8,0
    .goto 1440,39.85,33.76,8,0
    .goto 1440,39.91,32.98,8,0
    .goto 1440,39.96,32.45,8,0
    .goto 1440,40.19,30.99,8,0
    .goto 1440,40.32,33.21,8,0
    .complete -6462,1 >>Collect |cMC_LOOT_Troll Charm|r (Troll Chest) |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Ruul Snowhoof|r
    >>Ruul Snowhoof is held deep inside Thistlefur Hold: free him and protect him all the way out, then he runs home to {area:428=Night Run}. Careful: Two scripted ambushes occur, each made up of three Thistlefurs (a Shaman, a Pathfinder and an Avenger, Ursa or Den Watcher): the first when you come back to the tunnel's fork inside the cave, the second just beyond the gate where Dal Bloodclaw roams.
    .goto 1440,41.43,34.49
    .accept 6482 >>Accept Freedom to Ruul - |cMC_FRIENDLY_Ruul Snowhoof|r |cff9a9a9a(Ruul Snowhoof, below ground)|r
    .req nivel=19
    .complete -6482 >>Complete Freedom to Ruul
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Back west to Zoram'gar from Thistlefur before heading east for good.
    >>Je'neu Sancrea offers a {area:2797=Blackfathom Deeps} quest next; leave it unless you have a group.
    .goto 1440,11.52,34.3
    .turnin -6563 >>Turn in The Essence of Aku'Mai - |cMC_FRIENDLY_Je'neu Sancrea|r
    .goto 1440,11.83,34.48
    .turnin -216 >>Turn in Between a Rock and a Thistlefur - |cMC_FRIENDLY_Karang Amakkar|r
    .goto 1440,11.63,34.9
    .turnin -6462 >>Turn in Troll Charm - |cMC_FRIENDLY_Mitsuwa|r
    .goto 1440,11.83,34.48
    .accept 6621 >>Accept King of the Foulweald - |cMC_FRIENDLY_Karang Amakkar|r |cff9a9a9a(Karang Amakkar: a banner defence in the Foulweald, east of {area:421=Mystral Lake}: furbolg waves, then Chief Murgut)|r
    .req nivel=21;pre=216
step << Shaman
    >>|cffffd100{area:418=Ruins of Stardust} fountain|r
    >>The fountain stands in the middle of the {area:418=Ruins of Stardust}, where Ursangous roams: use the Empty Blue Waterskin there.
    .goto 1440,33.55,67.47
    .complete -1534,1 >>Collect |cMC_LOOT_Filled Blue Waterskin|r (Ruins of Stardust Fountain)
step
    .se turnedin,6383
    >>|cffffd100Ursangous|r
    >>Follow the main road east past {area:415=Astranaar} (Alliance: keep to the road). Ursangous, a big grizzly, roams the {area:418=Ruins of Stardust} south of the road, west of {area:421=Mystral Lake}. His paw starts the next hunt quest.
    .goto 1440,39.8,65.2,15,0
    .goto 1440,40.7,66.4,15,0
    .goto 1440,42,68.7,15,0
    .goto 1440,43,63.1,15,0
    .goto 1440,43.7,68.8,15,0
    .collect 16303,1 >>Collect |cMC_LOOT_Ursangous's Paw|r (1)
    .accept 23 >>Accept Ursangous's Paw
    .req nivel=20;pre=6383;item=16303
step
    >>|cffffd100King of the Foulweald|r
    >>The Foulweald furbolgs hold the woods east of {area:421=Mystral Lake}, south of the road. Place Karang's Banner on the Foulweald Totem Mound and guard it: the furbolgs come to tear it down. Chief Murgut comes last; his totem drops in the basket.
    .goto 1440,56.4,63.5
    .complete -6621,1 >>Use |cMC_LOOT_Karang's Banner|r
    .use 16972
    .goto 1440,56.17,63.12,8,0
    .goto 1440,56.32,63.53,8,0
    .goto 1440,56.36,63.92,8,0
    .goto 1440,56.62,63.38,8,0
    .goto 1440,56.77,63.73,8,0
    .goto 1440,56.96,65.9,8,0
    .goto 1440,56.99,63.97,8,0
    .goto 1440,57.02,63.49,8,0
    .complete -6621,1 >>Collect |cMC_LOOT_Murgut's Totem|r (Murgut's Totem Basket)
step
    >>|cffffd100Torek's Assault|r
    >>Keep east on the road. Torek waits south-west of the Warsong lumber camp. He and his grunts storm the {area:2360=Silverwing Outpost}: let them take aggro and stay with Torek until Duriel Moonfire is dead.
    .goto 1440,68.27,75.27
    .accept 6544 >>Accept Torek's Assault - |cMC_FRIENDLY_Torek|r
    .req nivel=20
    .complete -6544 >>Complete Torek's Assault
step
    >>|cffffd100Warsong lumber camp|r
    >>From the {area:2360=Silverwing Outpost} head north-east to the Warsong lumber camp on the road: Kuray'bin stands there.
    .goto 1440,71.07,68.17
    .accept 6503 >>Accept Ashenvale Outrunners - |cMC_FRIENDLY_Kuray'bin|r
    .req nivel=19
step
    >>|cffffd100Ashenvale Outrunners|r
    >>The night elf Ashenvale Outrunners (23-24) stalk the woods south and south-east of the lumber camp; they stealth, so watch for them.
    .goto 1440,72.5,69.5
    .complete -6503,1 >>Kill |cMC_ENEMY_Ashenvale Outrunner|r
step
    >>|cffffd100Warsong lumber camp|r
    >>Back to Kuray'bin at the lumber camp, on the road north to Splintertree.
    .goto 1440,71.07,68.17
    .turnin -6503 >>Turn in Ashenvale Outrunners - |cMC_FRIENDLY_Kuray'bin|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.03,62.53
    .turnin -6544 >>Turn in Torek's Assault
    .goto 1440,73.05,61.41
    .accept 6441 >>Accept Satyr Horns
    .req nivel=21
step
    .se !turnedin,6383
    >>|cffffd100Senani Thunderheart|r
    >>Senani Thunderheart keeps the hunt board at {area:428=Night Run}, by the flight master: take The Ashenvale Hunt and hand it straight back. Ursangous, Sharptalon and Shadumbra drop their trophies only after it.
    .goto 1440,73.69,61.3
    .turnin -6383 >>Turn in The Ashenvale Hunt - |cMC_FRIENDLY_Senani Thunderheart|r
step
    .se onquest,23
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -23 >>Turn in Ursangous's Paw - |cMC_FRIENDLY_Senani Thunderheart|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .accept 25 >>Accept Stonetalon Standstill - |cMC_FRIENDLY_Mastok Wrilehiss|r
    .req nivel=23
    .goto 1440,74.03,60.91
    .turnin -6482 >>Turn in Freedom to Ruul - |cMC_FRIENDLY_Yama Snowhoof|r
    .goto 1440,69.94,71.1
    .turnin -6504 >>Turn in The Lost Pages - |cMC_FRIENDLY_Gurda Ragescar|r
    .req pronta=1
    .goto 1440,73.45,60.36
    .vendor >>Sell your junk
step
    >>|cffffd100Felmusk satyrs|r
    >>North-west of Splintertree, the Felmusk satyrs camp in the woods. Every satyr can drop horns. Careful: Felmusk Rogues and Shadowstalkers move in stealth and join fights without warning.
    .goto 1440,66.9,56.3,40,0
    .goto 1440,66.5,54.5,40,0
    .goto 1440,66.5,52.2,40,0
    .goto 1440,68.4,53.7,40,0
    .goto 1440,78.52,46.63,40,0
    .goto 1440,79.8,49.9,40,0
    .goto 1440,80.9,50.8,40,0
    .goto 1440,82.6,50.5,40,0
    .complete -6441,1 >>Collect |cMC_LOOT_Satyr Horns|r (Felmusk Shadowstalker, Xavian Felsworn, Xavian Betrayer)
step
    .se turnedin,6383
    >>|cffffd100Shadumbra|r
    >>Shadumbra, a shadow panther, stalks the woods around {area:426=Raynewood Retreat}, west of the Felmusk camp. Her head starts the next hunt quest.
    .goto 1440,60.4,52.2,15,0
    .goto 1440,59.3,54,15,0
    .goto 1440,61.4,49.8,15,0
    .goto 1440,57.5,56.1,15,0
    .goto 1440,54.4,54.9,15,0
    .collect 16304,1 >>Collect |cMC_LOOT_Shadumbra's Head|r (1)
    .accept 24 >>Accept Shadumbra's Head
    .req nivel=20;pre=6383;item=16304
step
    .se onquest,1195
    >>|cffffd100Laughing Sisters|r
    >>The Laughing Sisters, dryads, wander {area:426=Raynewood Retreat} around Shadumbra's woods; one of them drops Zangen Stonehoof's Etched Phial, which can take several kills.
    .goto 1440,59,56.1
    .collect 5867,1 >>Collect |cMC_LOOT_Etched Phial|r (1) |cff9a9a9a(Etched Phial, from a Laughing Sister)|r
step
    .se onquest,1195
    >>|cffffd100Ashenvale Moonwell|r
    >>South from Raynewood, the moonwell sits in a hollow west of the river, hard to see from the road; {area:421=Mystral Lake} is west of it. Use the Etched Phial at the moonwell to fill it.
    .goto 1440,60.2,72.9
    .complete -1195,1 >>Use |cMC_LOOT_Etched Phial|r |cff9a9a9a(Etched Phial, at the Ashenvale Moonwell)|r
    .use 5867
    .goto 1440,60.2,72.91
    .complete -1195,1 >>Collect |cMC_LOOT_Filled Etched Phial|r (Ashenvale Moonwell)
step
    >>|cffffd100Tideress|r
    >>Back south-west to {area:421=Mystral Lake}. Tideress, a corrupted water elemental, drifts around the lake's island and under the water. She drops the Befouled Water Globe only once you have Stonetalon Standstill from Mastok Wrilehiss; it starts a quest for Splintertree.
    .goto 1440,46,70
    .collect 16408,1 >>Collect |cMC_LOOT_Befouled Water Globe|r (1)
    .accept 1918 >>Accept The Befouled Element
    .req nivel=23;item=16408
step
    >>|cffffd100{area:421=Mystral Lake}|r
    >>Befouled Water Elementals drift around the lake's shores; the gazebo stands on the island, overlooking the Alliance outpost.
    .goto 1440,45.9,69.6,40,0
    .goto 1440,47.5,71.2,40,0
    .goto 1440,47.8,69.1,39,0
    .goto 1440,46.8,67.4,24,0
    .goto 1440,48.8,72.3,32,0
    .goto 1440,49.9,70.1,40,0
    .complete -25,1 >>Kill |cMC_ENEMY_Befouled Water Elemental|r |cff9a9a9a(Underwater)|r
    .complete -25 >>Complete Stonetalon Standstill
step
    .se turnedin,6383
    .se !onquest,23
    .se !turnedin,23
    >>|cffffd100Ursangous|r
    >>West of Mystral Lake, Ursangous, a big grizzly, roams the {area:418=Ruins of Stardust}: his paw now drops for you.
    .goto 1440,39.8,65.2
    .collect 16303,1 >>Collect |cMC_LOOT_Ursangous's Paw|r (1)
    .accept 23 >>Accept Ursangous's Paw
    .req nivel=20;pre=6383;item=16303
step
    .se turnedin,6383
    .se !onquest,2
    .se !turnedin,2
    .se level,>=,30
    >>|cffffd100Sharptalon|r
    >>On the way back north-east to Splintertree: Sharptalon prowls the woods south-east of the Warsong lumber camp. Her claw starts the next hunt quest. Careful: Sharptalon is a level 31 nightsaber and hits hard: pull her alone, away from the Outrunners.
    .goto 1440,75,70.1
    .collect 16305,1 >>Collect |cMC_LOOT_Sharptalon's Claw|r (1)
    .accept 2 >>Accept Sharptalon's Claw
    .req nivel=20;pre=6383;item=16305
step
    .se onquest,23+24
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -23 >>Turn in Ursangous's Paw - |cMC_FRIENDLY_Senani Thunderheart|r
    .goto 1440,73.69,61.3
    .turnin -24 >>Turn in Shadumbra's Head - |cMC_FRIENDLY_Senani Thunderheart|r
step
    .se onquest,2
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -2 >>Turn in Sharptalon's Claw - |cMC_FRIENDLY_Senani Thunderheart|r
step
    .se turnedin,2
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -247 >>Turn in The Hunt Completed - |cMC_FRIENDLY_Senani Thunderheart|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.05,61.41
    .turnin -6441 >>Turn in Satyr Horns
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .turnin -25 >>Turn in Stonetalon Standstill - |cMC_FRIENDLY_Mastok Wrilehiss|r
step
    .se onquest,1918
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .turnin -1918 >>Turn in The Befouled Element - |cMC_FRIENDLY_Mastok Wrilehiss|r
    .goto 1440,73.58,59.98
    .accept 824 >>Accept Je'neu of the Earthen Ring - |cMC_FRIENDLY_Mastok Wrilehiss|r
    .req nivel=23;pre=1918
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    .fly Zoram'gar Outpost,2897 >>Fly to {area:2897=Zoram'gar Outpost}
    .goto 1440,11.83,34.48
    .turnin -6621 >>Turn in King of the Foulweald - |cMC_FRIENDLY_Karang Amakkar|r
step
    .se onquest,824
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    .goto 1440,11.52,34.3
    .turnin -824 >>Turn in Je'neu of the Earthen Ring - |cMC_FRIENDLY_Je'neu Sancrea|r
step
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    >>Fly to {area:1638=Thunder Bluff} from Zoram'gar. If you don't know its flight path, fly to {area:378=Camp Taurajo} and walk north through {zone:1412=Mulgore} instead.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Orc Druid/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Troll Druid/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock/Undead Druid
    >>|cffffd100{area:17045=Skywatcher Plateau}|r
    >>The Earthen Ring camp and its three quests stand up on {area:17045=Skywatcher Plateau}, north of {zone:1456=Thunder Bluff}. Fly to {zone:1456=Thunder Bluff} if you know its flight path and take a lift down, else fly to {area:378=Camp Taurajo} and walk north through {zone:1412=Mulgore}; the arrow then leads round to the plateau's north end and up onto it.
    .goto 1412,40.6,22.2,20
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Orc Druid/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Troll Druid/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock/Undead Druid
    >>|cffffd100{area:17045=Skywatcher Plateau}|r
    .goto 1412,30.5,8.2,20
step
    >>|cffffd100The Earthen Ring|r
    >>The Earthen Ring camp stands north of the bluffs: Mazu'kon, Yorn Grimtotem and Muln Earthfury. From {zone:1456=Thunder Bluff}, take a lift down; coming on foot from {area:378=Camp Taurajo}, keep north past the bluffs.
    .goto 1412,32.43,20.03
    .accept 96260 >>Accept Stronger than Steel - |cMC_FRIENDLY_Yorn Grimtotem|r
    .req nivel=23
    .goto 1412,32.5,20.6
    .accept 96241 >>Accept Talkin' bout Toxins, Mon - |cMC_FRIENDLY_Mazu'kon|r
    .req nivel=23
    .goto 1412,33.34,22.48
    .accept 96259 >>Accept Defending the Dead - |cMC_FRIENDLY_Muln Earthfury|r |cff9a9a9a(Muln Earthfury: The Broodmother comes once this is handed in)|r
    .req nivel=23
step
    >>|cffffd100{area:17044=Gloomrise}: kill these as you meet them|r
    >>North of the camp, spiders overrun the burial ground at {area:17044=Gloomrise}. Use Mazu'kon's Toxin Extractor on the Gnawed Corpses; the Spinners drop the Crystalline Silk. Broodmother Valraxx (30, elite) sits at the north end: leave her unless you do The Broodmother with a group; her Bloody Parchment starts A Darker Truth.
    .goto 1412,33.1,13.8,40,0
    .goto 1412,32.7,10.9,40,0
    .goto 1412,35.7,12.4,40,0
    .goto 1412,34.8,10.1,32,0
    .goto 1412,33.6,7.9,40,0
    .complete -96260,1 >>Collect |cMC_LOOT_Crystalline Silk|r (Gloomrise Spinner) |cff9a9a9a(Crystalline Silk, from Gloomrise Spinners)|r
    .goto 1412,33.5,13.8,40,0
    .goto 1412,33.2,17.1,40,0
    .goto 1412,34.9,11.6,40,0
    .goto 1412,32.6,10.7,40,0
    .goto 1412,36.3,13.1,40,0
    .goto 1412,34.7,9.9,38,0
    .goto 1412,33.8,8,40,0
    .complete -96259,2 >>Kill |cMC_ENEMY_Gloomrise Soldier|r
    .goto 1412,33.2,16,34,0
    .goto 1412,33.4,13.3,40,0
    .goto 1412,34.9,11.5,40,0
    .goto 1412,36.1,12.5,40,0
    .goto 1412,33.2,10,40,0
    .goto 1412,33.7,7.9,38,0
    .complete -96259,1 >>Kill |cMC_ENEMY_Gloomrise Hatchling|r
    .goto 1412,33.3,15.8,40,0
    .goto 1412,32.9,13.5,40,0
    .goto 1412,34.2,12,40,0
    .goto 1412,33.3,18.7,40,0
    .goto 1412,35.7,12.1,40,0
    .goto 1412,32.6,10.6,40,0
    .goto 1412,34.9,10.3,40,0
    .goto 1412,36.6,17.4,40,0
    .complete -96241,1 >>Collect |cMC_LOOT_Gloomrise Toxin Sample|r (Gnawed Corpse) |cff9a9a9a(Gloomrise Toxin Samples, from the Gnawed Corpses)|r
step
    >>|cffffd100The Earthen Ring|r
    >>Muln Earthfury offers The Broodmother only once Defending the Dead is handed in.
    .goto 1412,32.43,20.03
    .turnin -96260 >>Turn in Stronger than Steel - |cMC_FRIENDLY_Yorn Grimtotem|r
    .goto 1412,32.49,20.64
    .turnin -96241 >>Turn in Talkin' bout Toxins, Mon - |cMC_FRIENDLY_Mazu'kon|r
    .goto 1412,33.34,22.48
    .turnin -96259 >>Turn in Defending the Dead - |cMC_FRIENDLY_Muln Earthfury|r
step
    .se group
    >>|cffffd100The Broodmother|r
    .goto 1412,33.34,22.48
    .accept 96261 >>Accept The Broodmother - |cMC_FRIENDLY_Muln Earthfury|r
    .req nivel=23;pre=96259
step
    .se group
    >>|cffffd100Broodmother Valraxx|r
    >>Broodmother Valraxx sits at the north end of {area:17044=Gloomrise}; her Bloody Parchment starts A Darker Truth. Broodmother Valraxx is elite: grouping up is advised.
    .goto 1412,33.74,6.77
    .complete -96261,1 >>Kill |cMC_ENEMY_Broodmother Valraxx|r
step
    .se group
    >>|cffffd100The Earthen Ring|r
    >>Back south to the camp, then up into {zone:1456=Thunder Bluff} for the flight to {area:378=Camp Taurajo}.
    .goto 1412,33.34,22.48
    .turnin -96261 >>Turn in The Broodmother - |cMC_FRIENDLY_Muln Earthfury|r
    .goto 1412,33.34,22.48
    .turnin -96294 >>Turn in A Darker Truth - |cMC_FRIENDLY_Muln Earthfury|r
    .req pronta=1
step << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    >>|cffffd100Class trainer|r
    .goto 1456,22.46,14.87 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,25.08,14.54 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,25.41,15.63 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,22.22,19.07 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,76.28,27.59 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,57.76,85.4 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,59.18,86.49 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .trainer >>Train your class spells << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
step
    .se complete,1086
    >>|cffffd100Apothecary Zamah|r
    >>Apothecary Zamah stands in the {area:2197=Pools of Vision}, the caves under {area:1640=Spirit Rise}, west of Tal.
    .goto 1456,22.94,20.88
    .turnin -1086 >>Turn in The Flying Machine Airport - |cMC_FRIENDLY_Apothecary Zamah|r
step
    .se onquest,1195+97538+1086
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,47,49.8,20
step
    .se onquest,1195+97538+1086
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Into {area:1638=Thunder Bluff} by a lift: Tal, the wind rider master, stands on the central rise. Take his flight path if you don't know it yet.
    .goto 1456,46.99,49.66
    .fp Thunder Bluff,22 >>Learn the flight path: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
step
    .se complete,1195
    >>|cffffd100Zangen Stonehoof|r
    >>Zangen Stonehoof stands a short walk east of Tal.
    .goto 1456,55.26,51.16
    .turnin -1195 >>Turn in The Sacred Flame - |cMC_FRIENDLY_Zangen Stonehoof|r
    .goto 1456,55.26,51.16
    .accept 1196 >>Accept The Sacred Flame - |cMC_FRIENDLY_Zangen Stonehoof|r |cff9a9a9a(Zangen Stonehoof: Rau Cliffrunner at {area:484=Freewind Post}, later in this guide)|r
    .req nivel=20;pre=1195
step
    .se turnedin,1195
    .se available,1196,20,1195,,
    >>|cffffd100Zangen Stonehoof|r
    >>The phial is already with Zangen Stonehoof: take The Sacred Flame from him, a short walk east of Tal.
    .goto 1456,55.26,51.16
    .accept 1196 >>Accept The Sacred Flame - |cMC_FRIENDLY_Zangen Stonehoof|r |cff9a9a9a(Zangen Stonehoof: Rau Cliffrunner at {area:484=Freewind Post}, later in this guide)|r
    .req nivel=20;pre=1195
step
    .se complete,97538
    >>|cffffd100Tah Winterhoof|r
    >>Tah Winterhoof stands beside Zangen Stonehoof, east of Tal.
    .goto 1456,54.29,47.65
    .turnin -97538 >>Turn in Pigments for Paints - |cMC_FRIENDLY_Tah Winterhoof|r
step << Warrior
    .se money,>=,1000
    .se !skill,160,1,Two-Handed Maces
    >>|cffffd100Ansekhwa|r
    >>While you're here: learn {spell:199=Two-Handed Maces} from Ansekhwa (10 silver); two-handers level a Warrior fastest.
    .goto 1456,41.01,62.08
    .trainer >>Train your class spells
step
    >>|cffffd100Melor Stonehoof|r
    >>Melor Stonehoof stands on {area:1641=Hunter Rise}, the southern rise, beside the hunter trainers: Steelsnap prowls the far north-west of {zone:1441=Thousand Needles}, beyond {area:2237=Whitereach Post}, later in this guide.
    .goto 1456,61.16,80.28
    .accept 1131 >>Accept Steelsnap - |cMC_FRIENDLY_Melor Stonehoof|r
    .req nivel=20
step
    >>|cffffd100Fly to {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Fly to {area:378=Camp Taurajo}
step
    >>|cffffd100Tatternack Steelforge|r
    >>Tatternack Steelforge works at his forge a few steps from the flight master: his ore sample comes from the Gravelsnout kobolds west of {area:2237=Whitereach Post}, later in this guide.
    .goto 1413,45.06,57.68
    .accept 1153 >>Accept A New Ore Sample - |cMC_FRIENDLY_Tatternack Steelforge|r
    .req nivel=25;pre=893
step << Shaman
    >>|cffffd100Brine|r
    >>Brine's hut stands on the ridge above the quilboar watering hole south of {area:378=Camp Taurajo}, on the road to the {area:485=Great Lift}.
    .goto 1413,43.41,77.46
    .turnin -1534 >>Turn in Call of Water - |cMC_FRIENDLY_Brine|r
    .goto 1413,43.41,77.46
    .accept 220 >>Accept Call of Water - |cMC_FRIENDLY_Brine|r |cff9a9a9a(for Islen Waterseer, south of {area:392=Ratchet}: next guide)|r
    .req nivel=20;pre=1534
step
    >>|cffffd100{area:485=Great Lift}|r
    >>Grish Longrunner and Brave Moonhorn wait at the top of the {area:485=Great Lift}: Maggran's letter is for Grish Longrunner, and Moonhorn's message goes down to {area:484=Freewind Post} with you.
    .goto 1441,31.92,21.97
    .turnin -5881 >>Turn in Calling in the Reserves - |cMC_FRIENDLY_Grish Longrunner|r
    .goto 1441,32.15,22.11
    .accept 4542 >>Accept Message to Freewind Post - |cMC_FRIENDLY_Brave Moonhorn|r |cff9a9a9a(Brave Moonhorn, at the top of the lift: Cliffwatcher Longhorn at {area:484=Freewind Post})|r
    .req nivel=23;fechada=4841
step
    >>|cffffd100{area:484=Freewind Post}'s lift|r
    .goto 1441,44.9,48.9,20
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Ride the lift down, then follow the road east through the canyons to {area:484=Freewind Post}, a Tauren village on top of the mesas. Its lift is on the north side.
    .goto 1441,45,49.07
    .fp Freewind Post,30 >>Learn the flight path: {area:484=Freewind Post}
    .goto 1441,45.04,48.91
    .accept 4767 >>Accept Wind Rider - |cMC_FRIENDLY_Elu|r |cff9a9a9a(Elu, by the wind rider master)|r
    .req nivel=25
    .goto 1441,44.63,50.2
    .accept 4821 >>Accept Alien Egg
    .req nivel=24
    .goto 1441,45.54,50.72
    .turnin -4542 >>Turn in Message to Freewind Post - |cMC_FRIENDLY_Cliffwatcher Longhorn|r
    .goto 1441,45.54,50.72
    .accept 4841 >>Accept Pacify the Centaur - |cMC_FRIENDLY_Cliffwatcher Longhorn|r
    .req nivel=23
    .goto 1441,45.9,50.78
    .accept 5147 >>Accept WANTED: Arnak Grimtotem |cff9a9a9a(The Wanted poster beside Cliffwatcher Longhorn)|r
    .req nivel=25
    >>Jandia's two harpy quests come on the next Freewind stop; their den is on the way back from {area:2237=Whitereach Post}.
step
    .se onquest,1196
    >>|cffffd100Rau Cliffrunner|r
    >>Rau Cliffrunner stands in {area:484=Freewind Post}: Zangen Stonehoof's filled phial is for him.
    .goto 1441,46.06,51.6
    .turnin -1196 >>Turn in The Sacred Flame - |cMC_FRIENDLY_Rau Cliffrunner|r
    .goto 1441,46.06,51.6
    .accept 1197 >>Accept The Sacred Flame - |cMC_FRIENDLY_Rau Cliffrunner|r |cff9a9a9a(Rau Cliffrunner: the Ancient Brazier in {area:1557=Splithoof Hold}, among the Galak camps)|r
    .req nivel=20;pre=1196
step
    >>|cffffd100Alien Egg|r
    >>Take the lift down. The egg lies in a nest on the canyon floor in one of three spots: south-east of the mesas (52.3,55.2), east (56.4,50.4) or south-west (37.6,56.1).
    .goto 1441,37.51,56.17,8,0
    .goto 1441,52.21,55.21,8,0
    .goto 1441,56.23,50.37,8,0
    .complete -4821,1 >>Collect |cMC_LOOT_Alien Egg|r (Alien Egg)
step
    >>|cffffd100Galak centaurs|r
    >>The Galak camps fill the canyon north of Freewind; Scouts, Wranglers and Windchasers share every camp. A lone Galak Messenger walks a long path between the camps: if you meet him, kill him, his note starts a quest for {area:2237=Whitereach Post}. Don't wait for him. Careful: storm elementals roam the canyon floor around the camps: Stormheart (30), the Ravaging Tempests (40) and Ailgrha Splittusk (38), all elite. Keep clear of them.
    .goto 1441,45.7,43.2,15,0
    .goto 1441,45.7,40.1,15,0
    .goto 1441,47.5,41.6,15,0
    .goto 1441,43.6,40.5,15,0
    .goto 1441,43.2,37.4,18,0
    .goto 1441,40.4,35.7,40,0
    .complete -4841,1 >>Kill |cMC_ENEMY_Galak Scout|r
    .goto 1441,46.5,40.9,35,0
    .goto 1441,48.2,40.9,23,0
    .goto 1441,44.2,40,40,0
    .goto 1441,41.7,37.6,31,0
    .goto 1441,40,37.6,40,0
    .complete -4841,2 >>Kill |cMC_ENEMY_Galak Wrangler|r
    .goto 1441,46.6,41.2,15,0
    .goto 1441,44.8,40.6,40,0
    .goto 1441,48.5,41.1,25,0
    .goto 1441,43.7,36.4,40,0
    .goto 1441,42.1,38.6,40,0
    .goto 1441,41.6,40.8,31,0
    .goto 1441,40.8,35.7,15,0
    .goto 1441,39.1,37.9,15,0
    .complete -4841,3 >>Kill |cMC_ENEMY_Galak Windchaser|r
step
    .se onquest,1197
    >>|cffffd100{area:1557=Splithoof Hold}|r
    >>A short walk north of the Galak camps, the cave of {area:1557=Splithoof Hold} leads down to its deepest chamber, where the Ancient Brazier burns. Use the Filled Etched Phial on it, then loot the Cloven Hoof at once: the flame only stays out briefly, and if it relights the phial is gone. Then east to Dorn Plainstalker's mesa.
    .goto 1441,42,31.5
    .complete -1197,1 >>Use |cMC_LOOT_Filled Etched Phial|r |cff9a9a9a(Filled Etched Phial, at the Ancient Brazier)|r
    .use 5868
    .goto 1441,42,31.5
    .complete -1197,1 >>Collect |cMC_LOOT_Cloven Hoof|r (Ancient Brazier) |cff9a9a9a(Cloven Hoof, from the Ancient Brazier)|r
step
    >>|cffffd100Dorn Plainstalker|r
    >>Dorn Plainstalker stands on a mesa top east of the Galak camps. Taking his Test of Faith puts you on a high cliff far to the west: follow the stone path to the end of the wooden planks and step off there, and you land safely. Jump from anywhere else and you fall to your death.
    .goto 1441,53.86,41.61
    .accept 1149 >>Accept Test of Faith - |cMC_FRIENDLY_Dorn Plainstalker|r |cff9a9a9a(Dorn Plainstalker, below ground)|r
    .req nivel=25
    .goto 1441,26.43,32.93
    .complete -1149 >>Complete Test of Faith |cff9a9a9a(the end of the planks)|r
    .goto 1441,53.86,41.61
    .turnin -1149 >>Turn in Test of Faith - |cMC_FRIENDLY_Dorn Plainstalker|r
    .goto 1441,53.86,41.61
    .accept 1150 >>Accept Test of Endurance - |cMC_FRIENDLY_Dorn Plainstalker|r |cff9a9a9a(Dorn Plainstalker: Grenka Bloodscreech, in the harpy den west of the post)|r
    .req nivel=25;pre=1149
    >>Test of Endurance (Grenka Bloodscreech, 31) waits for the next Freewind visit, at about 30: keep it.
step
    >>|cffffd100{area:484=Freewind Post}|r
    .goto 1441,45.54,50.72
    .turnin -4841 >>Turn in Pacify the Centaur - |cMC_FRIENDLY_Cliffwatcher Longhorn|r
    .goto 1441,45.54,50.72
    .accept 5064 >>Accept Grimtotem Spying - |cMC_FRIENDLY_Cliffwatcher Longhorn|r
    .req nivel=24;pre=4841
    .goto 1441,44.63,50.2
    .turnin -4821 >>Turn in Alien Egg
    .goto 1441,44.63,50.2
    .accept 4865 >>Accept Serpent Wild
    .req nivel=24;pre=4821
    .goto 1441,45.96,51.44
    .home 484 >>Set your Hearthstone: {area:484=Freewind Post}
    .goto 1441,46.06,51.57
    .accept 98070 >>Accept Stop the Screeching - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia, inside the inn: {area:487=Roguefeather Den}, south-west of the post, on the way back from Whitereach)|r
    .req nivel=25
    .goto 1441,46.06,51.57
    .accept 98069 >>Accept Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
    .req nivel=25
step
    .se complete,1197
    >>|cffffd100Rau Cliffrunner|r
    .goto 1441,46.06,51.6
    .turnin -1197 >>Turn in The Sacred Flame - |cMC_FRIENDLY_Rau Cliffrunner|r
step
    >>|cffffd100{area:2097=Darkcloud Pinnacle}|r
    >>West of Freewind, the Grimtotem camps below {area:2097=Darkcloud Pinnacle}. The Secret Notes are in Document Chests at the south-east, south-west and north-west camps.
    .goto 1441,39.3,41.5
    .complete -5064,3 >>Use |cMC_PICK_Document Chest|r |cff9a9a9a(Document Chest, south-east camp)|r
    .goto 1441,33.8,40
    .complete -5064,2 >>Use |cMC_PICK_Document Chest|r |cff9a9a9a(Document Chest, south-west camp)|r
    .goto 1441,31.8,32.6
    .complete -5064,1 >>Use |cMC_PICK_Document Chest|r |cff9a9a9a(Document Chest, north-west camp)|r
step
    .se level,<,28
    >>|cffffd100Level 28|r
    >>Short of 28? The Grimtotem around these camps (25-28) are the right level: kill a few more before the climb to Lakota Windsong. Past it, this step skips itself. Or, with a group, run the {area:2797=Blackfathom Deeps} dungeon instead.
    .goto 1441,35.1,31.4,19,0
    .goto 1441,33,27.2,15,0
    .goto 1441,33.9,36.3,40,0
    .goto 1441,38.1,35.3,16,0
    .goto 1441,34.5,38.6,33,0
    .xp 28 >>Reach level 28 |cff9a9a9a(grind on Grimtotem Stomper)|r
step
    >>|cffffd100Lakota Windsong|r
    >>{area:485=Great Lift} detour warning: the arrow may miss the path up {area:2097=Darkcloud Pinnacle}. If you are on the canyon floor, follow the path and rope bridges up {area:2097=Darkcloud Pinnacle}. Arnak Grimtotem (29) stands among his guards there: clear the guards, then Arnak Grimtotem.
    .goto 1441,38.1,26.9
    .complete -5147,1 >>Collect |cMC_LOOT_Arnak's Hoof|r (Arnak Grimtotem)
step
    >>|cffffd100Escort Lakota Windsong|r
    >>Lakota Windsong is held captive beside where Arnak Grimtotem stood: free her and protect her on the walk down; Grimtotem ambushers come at you on the way.
    .goto 1441,37.95,26.45
    .accept 4904 >>Accept Free at Last - |cMC_FRIENDLY_Lakota Windsong|r
    .req nivel=25
    .complete -4904 >>Complete Free at Last
step
    >>|cffffd100{area:482=Highperch}|r
    >>West of Whitereach the wyverns nest on the {area:482=Highperch} cliffs; the eggs lie in the nests. Careful: Wyverns at level 28-29 fly overhead and can be pulled without warning. A group of three wyverns can ambush you once you pass the first pillar at the bottom. Highperch Patriarchs (30-31) and the rare Heartrazor (32) nest here too: pull around them.
    .goto 1441,8.52,35.03,8,0
    .goto 1441,9.28,35.4,8,0
    .goto 1441,9.47,34.49,8,0
    .goto 1441,10.01,39.5,8,0
    .goto 1441,10.13,35.22,8,0
    .goto 1441,10.14,32.88,8,0
    .goto 1441,10.55,36.68,8,0
    .goto 1441,10.55,38.35,8,0
    .complete -4767,1 >>Collect |cMC_LOOT_Highperch Wyvern Egg|r (Highperch Wyvern Egg)
step
    >>|cffffd100Escort Pao'ka Swiftmountain|r
    >>Pao'ka Swiftmountain waits on the east side of the nesting grounds: free him and keep him alive on the walk back to {area:2237=Whitereach Post}.
    .goto 1441,17.79,40.59
    .accept 4770 >>Accept Homeward Bound - |cMC_FRIENDLY_Pao'ka Swiftmountain|r
    .req nivel=25
    .complete -4770 >>Complete Homeward Bound
step
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.32,32.37
    .turnin -4770 >>Turn in Homeward Bound - |cMC_FRIENDLY_Motega Firemane|r
    .goto 1441,21.32,32.37
    .turnin -4865 >>Turn in Serpent Wild - |cMC_FRIENDLY_Motega Firemane|r
    .goto 1441,21.32,32.37
    .accept 5062 >>Accept Sacred Fire - |cMC_FRIENDLY_Motega Firemane|r |cff9a9a9a(Motega Firemane: the Incendia Agave grows among the Grimtotem camps below {area:2097=Darkcloud Pinnacle}, on the way back east)|r
    .req nivel=24;pre=4865
step
    .se onquest,4881+4966
    >>|cffffd100Kanati Greycloud|r
    >>Only if the Galak Messenger dropped his plot for you: Kanati Greycloud stands at {area:2237=Whitereach Post}.
    .goto 1441,21.3,32.26
    .turnin -4881 >>Turn in Assassination Plot - |cMC_FRIENDLY_Kanati Greycloud|r
    .goto 1441,21.3,32.26
    .accept 4966 >>Accept Protect Kanati Greycloud - |cMC_FRIENDLY_Kanati Greycloud|r
    .req nivel=23;pre=4881
step
    .se group
    >>|cffffd100Wizlo Bearingshiner|r
    .goto 1441,21.32,32.49
    .accept 5151 >>Accept Hypercapacitor Gizmo - |cMC_FRIENDLY_Wizlo Bearingshiner|r
    .req nivel=24
step
    .se group
    >>|cffffd100Hypercapacitor Gizmo|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. Enraged Panther is a level 30 elite: most classes solo it at level 32, but you may need help. Skip it if you are alone.
    .goto 1441,22.8,24.6
    .complete -5151,1 >>Collect |cMC_LOOT_Hypercapacitor Gizmo|r (Enraged Panther)
step
    .se onquest,4966
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.25,32.06
    .complete -4966 >>Complete Protect Kanati Greycloud |cff9a9a9a(Kill the Galak Assassin that comes for Kanati Greycloud)|r
step
    .se onquest,4966
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.18,31.96
    .turnin -4966 >>Turn in Protect Kanati Greycloud - |cMC_FRIENDLY_Kanati Greycloud|r
step
    .se group
    >>|cffffd100Wizlo Bearingshiner|r
    .goto 1441,21.32,32.49
    .turnin -5151 >>Turn in Hypercapacitor Gizmo - |cMC_FRIENDLY_Wizlo Bearingshiner|r
step
    >>|cffffd100Gravelsnout kobolds and Steelsnap|r
    >>North-west of Whitereach Post the Gravelsnout Diggers and Surveyors dig in the far western hills; one of them drops the ore sample. Steelsnap, a lone hyena, prowls the same hills with the Pesterhide Snarlers: his rib is Melor Stonehoof's. Careful: Steelsnap is level 30 and the kobolds 28-29: pull them one at a time.
    .goto 1441,17.24,22.17,25,0
    .goto 1441,14.98,31.92,29,0
    .complete -1131,1 >>Collect |cMC_LOOT_Steelsnap's Rib|r (Steelsnap)
    .goto 1441,12.2,18.2,40,0
    .goto 1441,55.7,47.3,40,0
    .goto 1441,60.9,58.8,40,0
    .goto 1441,67.5,60.1,40,0
    .goto 1441,65.2,48.2,40,0
    .complete -1153,1 >>Collect |cMC_LOOT_Unrefined Ore Sample|r (Gravelsnout Surveyor, Gravelsnout Digger, Gibblesnik) |cff9a9a9a(Ore Sample, from the Gravelsnout Diggers and Surveyors)|r
step
    >>|cffffd100Incendia Agave|r
    >>Back east past {area:2237=Whitereach Post}: the Incendia Agave grows on the ground among the Grimtotem camps below {area:2097=Darkcloud Pinnacle}. Start with the three plants close together at the camps' north-western edge, where the arrow points, and stay on that side; the agave comes back while you work.
    .goto 1441,33.29,32.94,8,0
    .goto 1441,33.31,33.45,8,0
    .goto 1441,33.36,33.93,8,0
    .goto 1441,33.59,34.16,8,0
    .goto 1441,34.56,34.07,8,0
    .goto 1441,34.82,34.82,8,0
    .goto 1441,34.89,33.28,8,0
    .goto 1441,35.49,33.9,8,0
    .complete -5062,1 >>Collect |cMC_LOOT_Incendia Agave|r (Incendia Agave)
step
    >>|cffffd100{area:487=Roguefeather Den}|r
    >>South of Darkcloud Pinnacle the Screeching harpies hold {area:487=Roguefeather Den}; Jandia's stolen supplies lie on the ground around it. Careful: the harpies (28-29) stand in packs and the Windcallers cast from range: pull at the edge. Grenka Bloodscreech (31) waits deeper in the den: leave her for Dorn Plainstalker's Test of Endurance at about 30, in the next guide.
    .goto 1441,27.3,47.7,29,0
    .goto 1441,27.9,50.5,29,0
    .goto 1441,26.7,52.8,27,0
    .goto 1441,26.9,55.6,15,0
    .complete -98070,2 >>Kill |cMC_ENEMY_Screeching Roguefeather|r
    .goto 1441,26.6,53.2,40,0
    .goto 1441,26.3,56,15,0
    .complete -98070,3 >>Kill |cMC_ENEMY_Screeching Windcaller|r
    .goto 1441,26.5,52.3,15,0
    .goto 1441,26.4,55.3,20,0
    .goto 1441,28.1,48.4,28,0
    .complete -98070,1 >>Kill |cMC_ENEMY_Screeching Harpy|r
    .goto 1441,25.82,52.44,8,0
    .goto 1441,25.87,55.65,8,0
    .goto 1441,26.05,56,8,0
    .goto 1441,26.06,54.82,8,0
    .goto 1441,26.15,52.36,8,0
    .goto 1441,26.23,55.46,8,0
    .goto 1441,26.4,52.19,8,0
    .goto 1441,26.41,52.99,8,0
    .complete -98069,1 >>Collect |cMC_LOOT_Stolen Freewind Supplies|r (Stolen Freewind Supplies) |cff9a9a9a(Stolen Freewind Supplies, on the ground around the den)|r
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Back east to {area:484=Freewind Post}.
    .goto 1441,44.82,49.12
    .turnin -4767 >>Turn in Wind Rider - |cMC_FRIENDLY_Elu|r
    .goto 1441,45.54,50.72
    .turnin -5147 >>Turn in WANTED: Arnak Grimtotem - |cMC_FRIENDLY_Cliffwatcher Longhorn|r
    .goto 1441,45.54,50.72
    .turnin -5064 >>Turn in Grimtotem Spying - |cMC_FRIENDLY_Cliffwatcher Longhorn|r
    .goto 1441,45.96,51.54
    .turnin -4904 >>Turn in Free at Last - |cMC_FRIENDLY_Thalia Amberhide|r
    .goto 1441,46.06,51.57
    .turnin -98070 >>Turn in Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .goto 1441,46.06,51.57
    .turnin -98069 >>Turn in Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
    >>Keep Dorn Plainstalker's Test of Endurance: Grenka comes with the next Freewind visit, at about 30.
step
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step
    >>|cffffd100Melor Stonehoof|r
    >>Melor Stonehoof on {area:1641=Hunter Rise} takes Steelsnap's rib.
    .goto 1456,61.19,80.58
    .turnin -1131 >>Turn in Steelsnap - |cMC_FRIENDLY_Melor Stonehoof|r
step
    >>|cffffd100Magatha Grimtotem|r
    >>Magatha Grimtotem stands on the {area:1639=Elder Rise}, east across the bridges. Her next quest, Arikara, goes back to {area:2097=Darkcloud Pinnacle} and Whitereach: leave it, the route does not go back there.
    .goto 1456,69.94,31.29
    .turnin -5062 >>Turn in Sacred Fire - |cMC_FRIENDLY_Magatha Grimtotem|r
step
    >>|cffffd100Fly to {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Fly to {area:378=Camp Taurajo}
step
    >>|cffffd100Tatternack Steelforge|r
    >>Tatternack Steelforge takes the ore sample beside the flight master. The next guide flies on from here.
    .goto 1413,45.06,57.68
    .turnin -1153 >>Turn in A New Ore Sample - |cMC_FRIENDLY_Tatternack Steelforge|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/30-40/01-hillsbrad-foothills
#levels 29-31
#name 29-31 {zone:1424=Hillsbrad Foothills}
#group Magrão Community
#next P:horde/30-40/02-thousand-needles

step
    .se turnedin,1153
    >>|cffffd100{area:378=Camp Taurajo} flight master|r
    >>Coming from the {zone:1441=Thousand Needles} guide, you stand beside {area:378=Camp Taurajo}'s flight master: this guide flies on from here.
    .goto 1413,44.4,59.1,20
step << Shaman
    >>|cffffd100{area:392=Ratchet}|r
    >>Fly to {area:392=Ratchet} (from {area:378=Camp Taurajo} if you come from the {zone:1441=Thousand Needles} guide, else from the flight master nearest you). Islen Waterseer camps on the coast a short walk south of the town; fly on to the Crossroads from {area:392=Ratchet}.
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
    .goto 1413,65.77,43.76
    .turnin -220 >>Turn in Call of Water - |cMC_FRIENDLY_Islen Waterseer|r
    .goto 1413,65.77,43.76
    .accept 63 >>Accept Call of Water - |cMC_FRIENDLY_Islen Waterseer|r
    .req nivel=20;pre=220
step << Shaman
    >>|cffffd100Fly to the Crossroads|r
    .fly Crossroads, >>Fly to Crossroads
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock/Druid
    >>|cffffd100Fly to the Crossroads|r
    >>Fly to the Crossroads: from {area:378=Camp Taurajo} if you come from the {zone:1441=Thousand Needles} guide, else from the flight master nearest you.
    .fly Crossroads, >>Fly to Crossroads
step
    .se level,>=,29
    >>|cffffd100Korran|r
    >>Korran stands beside the Crossroads flight master. The Swarm Grows is offered from level 29.
    .goto 1413,51.03,29.57
    .accept 1145 >>Accept The Swarm Grows - |cMC_FRIENDLY_Korran|r |cff9a9a9a(Korran: for Belgrom Rockmaul in {zone:1454=Orgrimmar})|r
    .req nivel=29
step
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step << Skyborne
    >>|cffffd100Thrall|r
    >>Thrall waits in Grommash Hold, in the Valley of Wisdom.
    .goto 1454,31.82,37.79
    .turnin -93739 >>Turn in Exploring the Horde - |cMC_FRIENDLY_Thrall|r
    .req pronta=1
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Train|r
    >>Train your new spells.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,35.72,86.9 << Priest
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Train your class spells
step
    .se onquest,1145
    >>|cffffd100Belgrom Rockmaul|r
    >>Belgrom Rockmaul stands in the Valley of Honor, on the way out to the main gate.
    .goto 1454,74.9,34.28
    .turnin -1145 >>Turn in The Swarm Grows - |cMC_FRIENDLY_Belgrom Rockmaul|r
    .goto 1454,74.9,34.28
    .accept 1146 >>Accept The Swarm Grows - |cMC_FRIENDLY_Belgrom Rockmaul|r |cff9a9a9a(for Moktar Krin in the {area:439=Shimmering Flats}, next guide)|r
    .req nivel=29;pre=1145
step
    >>|cffffd100Zeppelin to {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Paladin
    >>|cffffd100Garen Largo|r
    >>Garen Largo trains Paladins in the {zone:1458=Undercity}.
    .goto 1458,47.36,15.24 << Paladin
    .trainer >>Train your class spells
step << Shaman
    >>|cffffd100{zone:1458=Undercity} flight master|r
    .goto 1458,63.1,48.3,20
step << Shaman
    >>|cffffd100Brazier of Everfount|r
    >>Fly to the {area:228=Sepulcher}. The Brazier of Everfount stands on the hill just south-west of it: beat the Corrupt Manifestation of Water beside it, place its bracers in the brazier, speak to the Minor Manifestation of Water and keep the Shard of Water for Islen Waterseer. Fly on to {area:272=Tarren Mill} from the {area:228=Sepulcher}.
    .fly The Sepulcher,228 >>Fly to {area:228=The Sepulcher}
    .goto 1421,38.5,44.4
    .complete -63,1 >>Use |cMC_LOOT_Water Sapta|r |cff9a9a9a(Water Sapta: drink it by the standing stone to see the elemental)|r
    .use 6637
    .goto 1421,38.78,44.26
    .complete -63,1 >>Collect |cMC_LOOT_Corrupt Manifestation's Bracers|r (Corrupt Minor Manifestation of Water)
    .goto 1421,38.15,44.62
    .turnin -63 >>Turn in Call of Water - |cMC_FRIENDLY_Brazier of Everfount|r
    .goto 1421,38.15,44.62
    .accept 100 >>Accept Call of Water - |cMC_FRIENDLY_Brazier of Everfount|r
    .req nivel=20;pre=63
    .goto 1421,38.65,44.55
    .turnin -100 >>Turn in Call of Water - |cMC_FRIENDLY_Minor Manifestation of Water|r
    .goto 1421,38.65,44.55
    .accept 96 >>Accept Call of Water - |cMC_FRIENDLY_Minor Manifestation of Water|r |cff9a9a9a(for Islen Waterseer, next guide)|r
    .req nivel=20;pre=100
step << Shaman
    >>|cffffd100Fly to {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Fly to {area:272=Tarren Mill}
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock/Druid
    >>|cffffd100Fly to {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Fly to {area:272=Tarren Mill}
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>The Dangerous! poster hangs by the inn; Apothecary Lydon stands inside it. Christoph Jeffcoat, the cook by the inn, wants turtle meat and sells the spices for it.
    .goto 1424,62.47,19.72
    .accept 567 >>Accept Dangerous! |cff9a9a9a(Dangerous!, the poster by the inn)|r
    .req nivel=19
    .goto 1424,61.41,19.09
    .accept 509 >>Accept Elixir of Agony - |cMC_FRIENDLY_Apothecary Lydon|r |cff9a9a9a(Apothecary Lydon, inside)|r
    .req nivel=24
    .goto 1424,62.16,19.17
    .accept 7321 >>Accept Soothing Turtle Bisque - |cMC_FRIENDLY_Christoph Jeffcoat|r |cff9a9a9a(Christoph Jeffcoat: Soothing Turtle Bisque, the Snapjaws of the river south of town)|r
    .req nivel=28;fechada=555;prof=185:1:Cooking
    .goto 1424,62.16,19.17
    .collect 3713,1 >>Collect |cMC_LOOT_Soothing Spices|r (1) |cff9a9a9a(Soothing Spices, from Christoph Jeffcoat)|r
step
    .se !turnedin,528
    >>|cffffd100High Executor Darthalia|r
    >>You missed Darthalia's first errands, from the 23-25 {area:287=Hillsbrad} guide: they come first now. They are a few levels below you and quick, and they open the rest of the Battle of Hillsbrad in this guide.
    .goto 1424,62.34,20.11
    .accept 527 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .req nivel=19
step
    .se !turnedin,498
    >>|cffffd100Krusk|r
    >>Krusk wants his two scouts freed from {area:275=Durnholde Keep}.
    .goto 1424,63.07,20.63
    .accept 498 >>Accept The Rescue - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, inside)|r
    .req nivel=17
step
    .se !turnedin,528
    >>|cffffd100{area:286=Hillsbrad Fields}|r
    >>West past the hills to the farms east of {area:287=Hillsbrad} town. Farmer Ray works the field by the northern farmhouse, Farmer Getz the one further south-east; Farmhands and Farmers are everywhere. Careful: Kirin Tor Guards (55) patrol {area:287=Hillsbrad}'s fields and roads and attack the Horde: keep an eye out for them and stay out of their way.
    .goto 1424,35.3,41,40,0
    .goto 1424,35,38,15,0
    .goto 1424,34.9,45.9,38,0
    .goto 1424,33,35.2,40,0
    .goto 1424,30.9,37.6,40,0
    .complete -527,1 >>Kill |cMC_ENEMY_Hillsbrad Farmer|r
    .goto 1424,35.1,40.7,40,0
    .goto 1424,35.2,38,15,0
    .goto 1424,32.5,35.6,28,0
    .goto 1424,30.7,37.7,40,0
    .complete -527,2 >>Kill |cMC_ENEMY_Hillsbrad Farmhand|r
    .goto 1424,33.22,34.76
    .complete -527,3 >>Kill |cMC_ENEMY_Farmer Ray|r
    .goto 1424,35.2,38
    .complete -527,4 >>Kill |cMC_ENEMY_Farmer Getz|r
step
    .se !turnedin,528
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Back east to {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -527 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .goto 1424,62.12,20.32
    .accept 528 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .req nivel=19;pre=527
step
    .se !turnedin,528
    >>|cffffd100Hillsbrad Peasants|r
    >>Back to the fields: the Peasants work south of the farmhouses. Careful: A fleeing peasant that reaches the town hall can bring back adds; snares or roots keep them from escaping.
    .goto 1424,35,46,40,0
    .goto 1424,30.2,41.7,40,0
    .complete -528,1 >>Kill |cMC_ENEMY_Hillsbrad Peasant|r
step
    .se !turnedin,528
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -528 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
step
    .se !turnedin,529
    >>|cffffd100High Executor Darthalia|r
    .goto 1424,62.12,20.32
    .accept 529 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .req nivel=19;pre=528
step
    .se !turnedin,498
    >>|cffffd100{area:275=Durnholde Keep}|r
    >>South-east of Tarren Mill. Drull and Tog'thar are chained in the keep's courtyard buildings, and each lock needs its key: Jailor Eston carries the Dull Iron Key for Drull's, Jailor Marlgen the Burnished Gold Key for Tog'thar's, both in the keep. Kill them first, then open both locks.
    .goto 1424,75.29,41.73,8,0
    .goto 1424,79.6,41.83,8,0
    .collect 3467,1 >>Collect |cMC_LOOT_Dull Iron Key|r (1) |cff9a9a9a(Dull Iron Key, from Jailor Eston)|r
    .goto 1424,78,40.16
    .collect 3499,1 >>Collect |cMC_LOOT_Burnished Gold Key|r (1) |cff9a9a9a(Burnished Gold Key, from Jailor Marlgen)|r
    .goto 1424,79.79,39.65
    .complete -498,2 >>Use |cMC_PICK_Locked ball and chain|r |cff9a9a9a(Tog'thar's ball and chain)|r
    .goto 1424,75.33,41.5
    .complete -498,1 >>Use |cMC_PICK_Locked ball and chain|r |cff9a9a9a(Drull's ball and chain)|r
step
    .se !turnedin,498
    >>|cffffd100Krusk|r
    >>Back to {area:272=Tarren Mill}.
    .goto 1424,63.35,20.75
    .turnin -498 >>Turn in The Rescue - |cMC_FRIENDLY_Krusk|r
step
    >>|cffffd100The river south of {area:272=Tarren Mill}: kill these as you meet them|r
    >>South from {area:272=Tarren Mill} along the river: Snapjaws (29-31) sun themselves on its banks all the way down to the hills above {area:271=Southshore}. Some of them carry Turtle Meat.
    .goto 1424,68.04,28.74,20,0
    .goto 1424,65.9,37.8,40,0
    .goto 1424,59.37,45.14,15,0
    .goto 1424,56.4,49.5,20,0
    .goto 1424,68.4,18.2,40,0
    .goto 1424,72.62,7.61,24,0
    .goto 1424,75.37,3.89,40,0
    .complete -7321,1 >>Collect |cMC_LOOT_Turtle Meat|r (Snapjaw) |cff9a9a9a(Turtle Meat, from the Snapjaws)|r
    .req prof=185:1:Cooking
step
    >>|cffffd100Mudsnout Blossoms|r
    >>South of the river's bend, the Mudsnout gnolls (26-28) camp in the hills above {area:290=Dun Garok}; the blossoms grow among their tents. The Shamans heal and call their friends: pull them first.
    .goto 1424,64.2,61.4
    .complete -509,1 >>Collect |cMC_LOOT_Mudsnout Blossoms|r (Mudsnout Blossom)
step
    >>|cffffd100North of Southshore|r
    >>From the blossoms, back north along the river and then west to {area:287=Hillsbrad} town, well north of {area:271=Southshore} (its guards are 55).
    .goto 1424,60,42,20
step
    .se !turnedin,529
    >>|cffffd100The smithy|r
    >>West across the foothills to {area:287=Hillsbrad} town: the smithy stands in the middle of it. Blacksmith Verringtan and his apprentices work at the forge; the Shipment of Iron is stacked beside it. Citizen Wilkes walks the west side of the town; Farmer Kalaba works the field south-east of the town.
    .goto 1424,32.11,44.42
    .complete -529,1 >>Kill |cMC_ENEMY_Blacksmith Verringtan|r
    .goto 1424,31.61,44.48
    .complete -529,2 >>Kill |cMC_ENEMY_Hillsbrad Apprentice Blacksmith|r
    .goto 1424,32,45.5
    .complete -529,3 >>Collect |cMC_LOOT_Shipment of Iron|r (Shipment of Iron) |cff9a9a9a(Inside)|r
    .goto 1424,30.6,40.5
    .complete -567,2 >>Kill |cMC_ENEMY_Citizen Wilkes|r |cff9a9a9a(Citizen Wilkes, on the west side of the town)|r
    .goto 1424,35.88,46.57
    .complete -567,4 >>Kill |cMC_ENEMY_Farmer Kalaba|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Back east to {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -529 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .goto 1424,62.12,20.32
    .accept 532 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .req nivel=19;pre=529
    .goto 1424,61.41,19.09
    .turnin -509 >>Turn in Elixir of Agony - |cMC_FRIENDLY_Apothecary Lydon|r
    .goto 1424,61.41,19.09
    .accept 513 >>Accept Elixir of Agony - |cMC_FRIENDLY_Apothecary Lydon|r |cff9a9a9a(for Master Apothecary Faranell, on the {zone:1458=Undercity} stop at the end of this guide)|r
    .req nivel=24;pre=509
    .goto 1424,63.72,19.56
    .accept 552 >>Accept Helcular's Revenge - |cMC_FRIENDLY_Novice Thaivand|r |cff9a9a9a(Novice Thaivand, in the town: Helcular's Rod, from the yetis on the way to the town hall)|r
    .req nivel=29
    .goto 1424,62,19.75
    .accept 546 >>Accept Souvenirs of Death - |cMC_FRIENDLY_Deathguard Samsa|r |cff9a9a9a(Deathguard Samsa, beside Christoph Jeffcoat: Hillsbrad Human Skulls, from the townsfolk and miners this guide fights next)|r
    .req nivel=20;pre=527
step
    >>|cffffd100Helcular's Rod|r
    >>West of Tarren Mill, the Cave and Ferocious Yetis (30-32) fill the {area:277=Foothill Caverns} in the hills; about one in sixteen carries the rod. Stay in these caverns: the Mountain and Giant Yetis (32-34) of the cave further north carry it too, but they hit hard and come in pairs.
    .goto 1424,44.5,29.4
    .complete -552,1 >>Collect |cMC_LOOT_Helcular's Rod|r (Cave Yeti, Ferocious Yeti, Giant Yeti)
step
    >>|cffffd100Town hall|r
    >>On to {area:287=Hillsbrad} town, south-west of the yeti caves. The town hall is on the town's west side: Magistrate Burnside (30) and Clerk Horrace Whitesteed are inside with the Town Registry; the Proclamation is pinned up beside it. Councilmen walk the town. Every {area:287=Hillsbrad} human you kill from here on can drop a skull for Samsa: keep them.
    .goto 1424,32.06,42.43
    .complete -532,2 >>Kill |cMC_ENEMY_Hillsbrad Councilman|r
    .goto 1424,29.73,41.75
    .complete -532,3 >>Use |cMC_PICK_Hillsbrad Proclamation|r |cff9a9a9a(Hillsbrad Proclamation, inside)|r
    .goto 1424,29.52,41.53
    .complete -532,4 >>Collect |cMC_LOOT_Hillsbrad Town Registry|r (Hillsbrad Town Registry) |cff9a9a9a(Inside)|r
    .goto 1424,29.51,42.41
    .complete -567,1 >>Kill |cMC_ENEMY_Clerk Horrace Whitesteed|r |cff9a9a9a(Inside)|r
    .goto 1424,29.67,41.64
    .complete -532,1 >>Kill |cMC_ENEMY_Magistrate Burnside|r |cff9a9a9a(Inside)|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Back east to {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -532 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .goto 1424,62.12,20.32
    .accept 539 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .req nivel=19;pre=532
    .goto 1424,63.72,19.56
    .turnin -552 >>Turn in Helcular's Revenge - |cMC_FRIENDLY_Novice Thaivand|r
    >>Thaivand's next errand, the flames, sends you among the Mountain and Giant Yetis (32-34) and to Helcular's grave inside {area:271=Southshore}: leave it.
step
    >>|cffffd100{area:288=Azurelode Mine}|r
    >>Head south-west past {area:287=Hillsbrad} town to the {area:288=Azurelode Mine}. The miners work inside the {area:288=Azurelode Mine}, below the hill: go in at its mouth on the west side, where the arrow leads first. Miners (26-27) work the tunnels; Foreman Bonds (30) and Miner Hackett (29) are deep inside. Keep killing Miners until Samsa's thirty skulls are in your bags: most {area:287=Hillsbrad} humans drop one.
    .goto 1424,28.2,56.5,40,0
    .goto 1424,29.7,53.7,40,0
    .goto 1424,30.9,58.3,40,0
    .goto 1424,31.9,54.7,22,0
    .goto 1424,31.8,52.5,23,0
    .complete -539,2 >>Kill |cMC_ENEMY_Hillsbrad Miner|r
    .goto 1424,31.8,52.7
    .complete -567,3 >>Kill |cMC_ENEMY_Miner Hackett|r
    .goto 1424,31.21,56.01
    .complete -539,1 >>Kill |cMC_ENEMY_Foreman Bonds|r |cff9a9a9a(Inside {area:288=Azurelode Mine})|r
    .goto 1424,29.5,56.5,40,0
    .goto 1424,29.5,52.8,40,0
    .goto 1424,31.5,53.4,40,0
    .goto 1424,34.9,45.9,40,0
    .goto 1424,35.2,40.8,40,0
    .goto 1424,35.1,38,40,0
    .goto 1424,32.8,35.3,40,0
    .goto 1424,27.1,60.3,40,0
    .complete -546,1 >>Collect |cMC_LOOT_Hillsbrad Human Skull|r (Hillsbrad Foreman, Syndicate Rogue, Syndicate Watchman) |cff9a9a9a(Hillsbrad Human Skull, from the Miners and every {area:287=Hillsbrad} human)|r
step
    .se onquest,7321
    .se !has,3712,10
    >>|cffffd100Finish the Turtle Meat|r
    >>Still short of ten Turtle Meat? The Snapjaws line the river just east of {area:272=Tarren Mill}, a short way from town.
    .goto 1424,68,24,15,0
    .goto 1424,68.4,18.2,40,0
    .complete -7321,1 >>Collect |cMC_LOOT_Turtle Meat|r (Snapjaw)
    .req prof=185:1:Cooking
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>North-east back to {area:272=Tarren Mill}, passing well north of {area:271=Southshore} (its guards are 55).
    .goto 1424,62.16,19.17
    .turnin -7321 >>Turn in Soothing Turtle Bisque - |cMC_FRIENDLY_Christoph Jeffcoat|r
    .req prof=185:1:Cooking
    .goto 1424,62.34,20.11
    .turnin -539 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .goto 1424,62.34,20.11
    .turnin -567 >>Turn in Dangerous! - |cMC_FRIENDLY_High Executor Darthalia|r
    .goto 1424,62,19.75
    .turnin -546 >>Turn in Souvenirs of Death - |cMC_FRIENDLY_Deathguard Samsa|r
    .goto 1424,63.07,20.63
    .accept 533 >>Accept Infiltration - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, inside: Infiltration, worked on the 38-39 visit (its Syndicate are 32-35))|r
    .req nivel=29;pre=498
    >>Keep Infiltration in your log: its Syndicate (32-35) are over you now, and the 38-39 guide (Alterac and Arathi) works it on its first {area:272=Tarren Mill} loop.
step
    .se level,<,30
    >>|cffffd100Level 30|r
    >>Magus Wordeen Voidglare's quests in the inn and Alliance Relations in {zone:1454=Orgrimmar}, the next guide's first stop, are offered from level 30. Still short of 30 after these hand-ins? The Snapjaws (29-31) line the river just east and south of {area:272=Tarren Mill}: kill them until level 30, then walk back into town. Or, with a group, run the Excavation Site dungeon (in the {zone:1437=Wetlands}) instead.
    .goto 1424,68.4,18.2,40,0
    .goto 1424,68.1,28.9,40,0
    .goto 1424,65.9,37.8,40,0
    .goto 1424,59.2,45,40,0
    .goto 1424,56.1,53.9,40,0
    .xp 30 >>Reach level 30 |cff9a9a9a(grind on Snapjaw)|r
step
    .se level,>=,30
    >>|cffffd100Voidglare, Bel'varil and Tallow|r
    >>Magus Wordeen Voidglare and Keeper Bel'varil are inside the inn, Tallow just outside it. Their quests are offered from level 30; below it, the 38-39 guide's first {area:272=Tarren Mill} stop takes them.
    .goto 1424,61.5,20.81
    .accept 544 >>Accept Prison Break In - |cMC_FRIENDLY_Magus Wordeen Voidglare|r |cff9a9a9a(Magus Wordeen Voidglare, inside: Prison Break In, for the 38-39 visit (the {area:279=Dalaran} crater's traitors are 33-35))|r
    .req nivel=30
    .goto 1424,61.5,20.81
    .accept 93680 >>Accept Key to the City - |cMC_FRIENDLY_Magus Wordeen Voidglare|r |cff9a9a9a(Magus Wordeen Voidglare: Key to the City, with Prison Break In on the 38-39 visit)|r
    .req nivel=30
    .goto 1424,61.46,20.91
    .accept 556 >>Accept Stone Tokens - |cMC_FRIENDLY_Keeper Bel'varil|r |cff9a9a9a(Keeper Bel'varil, inside: Stone Tokens, with the crater on the 38-39 visit)|r
    .req nivel=30
    .goto 1424,61.76,19.63
    .accept 676 >>Accept The Hammer May Fall - |cMC_FRIENDLY_Tallow|r |cff9a9a9a(Tallow, outside the inn: the Boulderfist ogres (32-34) on the 38-39 Arathi visit)|r
    .req nivel=30;fechada=677
    >>Keep these in your log: their camps are two to four levels over you now, and the 38-39 guide works them on its first {area:272=Tarren Mill} loop and in {area:321=Hammerfall}.
step
    .se group
    >>|cffffd100Battle of Hillsbrad with a group|r
    >>Darthalia's last battle is at {area:290=Dun Garok}, the dwarven keep south-east of {area:271=Southshore}: every dwarf there is elite (28-32), Captain Ironhill too. Great XP if you have a group for it.
    .goto 1424,62.12,20.32
    .accept 541 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .req nivel=19;pre=539
step
    .se group
    >>|cffffd100Humbert's Sword with a group|r
    >>Deathguard Humbert's sword drops from the same {area:290=Dun Garok} dwarves (about one in twelve).
    .goto 1424,62.6,20.3
    .accept 547 >>Accept Humbert's Sword - |cMC_FRIENDLY_Deathguard Humbert|r
    .req nivel=26
step
    .se onquest,541+547
    >>|cffffd100{area:290=Dun Garok}|r
    >>Clear {area:290=Dun Garok} from the gate in; the dwarves run for help at 30% health.
    .goto 1424,71.2,79,40,0
    .goto 1424,70.1,73.8,27,0
    .complete -541,1 >>Kill |cMC_ENEMY_Dun Garok Mountaineer|r
    .goto 1424,71,78.3,40,0
    .goto 1424,72,80.4,25,0
    .goto 1424,71.4,74.7,15,0
    .complete -541,2 >>Kill |cMC_ENEMY_Dun Garok Rifleman|r
    .goto 1424,71.6,79.2
    .complete -541,3 >>Kill |cMC_ENEMY_Dun Garok Priest|r
    .goto 1424,72.2,79.8
    .complete -541,4 >>Kill |cMC_ENEMY_Captain Ironhill|r
    .goto 1424,71.2,79
    .complete -547,1 >>Collect |cMC_LOOT_Humbert's Sword|r (Dun Garok Priest, Dun Garok Rifleman, Dun Garok Mountaineer)
step
    .se onquest,541
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.36,20.52
    .turnin -541 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r
    .goto 1424,62.36,20.52
    .accept 550 >>Accept Battle of Hillsbrad - |cMC_FRIENDLY_High Executor Darthalia|r |cff9a9a9a(for Varimathras in the {zone:1458=Undercity}, at the end of this guide)|r
    .req nivel=19;pre=541
step
    .se onquest,547
    >>|cffffd100Deathguard Humbert|r
    .goto 1424,62.6,20.3
    .turnin -547 >>Turn in Humbert's Sword - |cMC_FRIENDLY_Deathguard Humbert|r
step
    >>|cffffd100Fly to {area:1497=Undercity}|r
    .fly Undercity,1497 >>Fly to {area:1497=Undercity}
step
    >>|cffffd100Master Apothecary Faranell|r
    >>Master Apothecary Faranell stands in the Apothecarium, in the Royal Quarter.
    .goto 1458,48.68,69.35
    .turnin -513 >>Turn in Elixir of Agony - |cMC_FRIENDLY_Master Apothecary Faranell|r
    >>Faranell's next Elixir of Agony needs a Lesser Troll's Blood Elixir (Alchemy) and the {area:287=Hillsbrad} coast: leave it.
step
    .se onquest,550
    >>|cffffd100Varimathras|r
    >>Varimathras stands beside Sylvanas in the Royal Quarter.
    .goto 1458,55.87,91.49
    .turnin -550 >>Turn in Battle of Hillsbrad - |cMC_FRIENDLY_Varimathras|r
step
    .se group
    >>|cffffd100Calder Gray|r
    >>Calder Gray stands in the Apothecarium. His Thundering Hearts is for Stormheart, a level 30 elite who walks the canyon east of {area:484=Freewind Post}, on the next guide's way to the {area:439=Shimmering Flats}.
    .goto 1458,49.42,70.69
    .accept 97985 >>Accept Thundering Hearts - |cMC_FRIENDLY_Calder Gray|r |cff9a9a9a(Calder Gray: back to him on the next {zone:1458=Undercity} stop, at about 38)|r
    .req nivel=25
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100{zone:1458=Undercity} trainers|r
    >>Train while you are in the {zone:1458=Undercity}: the trainers stand in the War Quarter, the Rogues' Quarter and the Magic Quarter (Paladins: Garen Largo).
    .goto 1458,47.49,19.26 << Priest
    .goto 1458,83.91,72.08 << Rogue
    .goto 1458,47.08,17.04 << Warrior
    .goto 1458,47.36,15.24 << Paladin
    .goto 1458,85.07,14.36 << Mage
    .goto 1458,85.92,15.46 << Warlock
    .trainer >>Train your class spells
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/30-40/02-thousand-needles
#levels 30-34
#name 30-34 {zone:1441=Thousand Needles} & {zone:1443=Desolace}
#group Magrão Community
#next P:horde/30-40/03-stranglethorn-vale

step
    .se !zone,14
    .se !zone,1637
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Zeppelin to {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.8,20
step
    .se level,>=,30
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Alliance Relations|r
    >>The zeppelin lands at the tower outside {zone:1454=Orgrimmar}'s main gate. Craven Drok walks the Drag: if he isn't at the arrow, look along its streets to the south-west. Keldran stands in the Valley of Spirits on the west side of the city.
    .goto 1454,46.19,50.35
    .accept 1431 >>Accept Alliance Relations - |cMC_FRIENDLY_Craven Drok|r |cff9a9a9a(Craven Drok: offered from level 30)|r
    .req nivel=30
    .goto 1454,22.46,54.03
    .turnin -1431 >>Turn in Alliance Relations - |cMC_FRIENDLY_Keldran|r
    .goto 1454,22.46,54.03
    .accept 1432 >>Accept Alliance Relations - |cMC_FRIENDLY_Keldran|r |cff9a9a9a(for Takata Steelblade in {zone:1443=Desolace}, later in this guide)|r
    .req nivel=30;pre=1431
step << Hunter/Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100{zone:1454=Orgrimmar} trainers|r
    >>Train while you are in the city.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,66.25,18.6 << Hunter
    .trainer >>Train your class spells
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Searn Firewarder|r
    >>Searn Firewarder stands in the Valley of Wisdom.
    .goto 1454,37.9,37.59
    .accept 1531 >>Accept Call of Air - |cMC_FRIENDLY_Searn Firewarder|r |cff9a9a9a(Searn Firewarder: for Prate Cloudseer by {area:484=Freewind Post}, later in this guide)|r
    .req nivel=30;fechada=1532+96136
step
    .se !turnedin,1145
    .se !onquest,1145
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Fly to the Crossroads|r
    >>Korran's The Swarm Grows needed level 29 on the last guide's Crossroads stop: take it now, on a short flight to the Crossroads and back.
    .fly Crossroads, >>Fly to Crossroads
step
    .se !turnedin,1145
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Korran|r
    >>Korran stands beside the Crossroads flight master.
    .goto 1413,51.03,29.57
    .accept 1145 >>Accept The Swarm Grows - |cMC_FRIENDLY_Korran|r |cff9a9a9a(Korran: for Belgrom Rockmaul in {zone:1454=Orgrimmar})|r
    .req nivel=29
step
    .se onquest,1145
    >>|cffffd100Back to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    .se onquest,1145
    >>|cffffd100Belgrom Rockmaul|r
    >>Belgrom Rockmaul stands in the Valley of Honor.
    .goto 1454,75.11,34.13
    .turnin -1145 >>Turn in The Swarm Grows - |cMC_FRIENDLY_Belgrom Rockmaul|r
    .goto 1454,75.15,34.11
    .accept 1146 >>Accept The Swarm Grows - |cMC_FRIENDLY_Belgrom Rockmaul|r |cff9a9a9a(for Moktar Krin in the {area:439=Shimmering Flats}, later in this guide)|r
    .req nivel=29;pre=1145
step
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100{zone:1454=Orgrimmar} flight master|r
    .goto 1454,45.3,63.7,20
step << Druid
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Fly from {zone:1454=Orgrimmar} to {area:1638=Thunder Bluff} and train with Turak Runetotem on {area:1639=Elder Rise}; fly on to {area:484=Freewind Post} from there.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
    .goto 1456,76.88,27.24 << Druid
    .trainer >>Train your class spells
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Islen Waterseer|r
    >>Fly from {zone:1454=Orgrimmar} to {area:392=Ratchet}. Islen Waterseer camps on the coast a short walk south of the town; fly on to {area:484=Freewind Post} from {area:392=Ratchet}.
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
    .goto 1413,65.77,43.76
    .turnin -96 >>Turn in Call of Water - |cMC_FRIENDLY_Islen Waterseer|r
step << Druid
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Shaman
    #label freewind-post
    >>|cffffd100Prate Cloudseer|r
    >>Prate Cloudseer hides in a small cave in the canyon wall north-east of the post, on the way east.
    .goto 1441,53.52,42.66
    .turnin -1531 >>Turn in Call of Air - |cMC_FRIENDLY_Prate Cloudseer|r
    >>Prate Cloudseer also starts Elemental Aid ({area:1717=Razorfen Kraul}), the 33-40 chain to The Tempest's Weapons: forever/class/shaman/call-of-air-horde.
step
    .se !turnedin,1149
    >>|cffffd100Dorn Plainstalker|r
    >>You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it. Dorn Plainstalker waits on the mesa just north-east of {area:484=Freewind Post}, across the rope bridges. For the Test of Faith, walk off the end of the planks beside him: you land safely.
    .goto 1441,53.86,41.61
    .accept 1149 >>Accept Test of Faith - |cMC_FRIENDLY_Dorn Plainstalker|r
    .req nivel=25
    .complete -1149 >>Complete Test of Faith
    .goto 1441,53.86,41.61
    .turnin -1149 >>Turn in Test of Faith - |cMC_FRIENDLY_Dorn Plainstalker|r
step
    >>|cffffd100Dorn Plainstalker|r
    >>Dorn Plainstalker waits on the mesa just north-east of {area:484=Freewind Post}, across the rope bridges.
    .goto 1441,53.86,41.61
    .accept 1150 >>Accept Test of Endurance - |cMC_FRIENDLY_Dorn Plainstalker|r |cff9a9a9a(Dorn Plainstalker: Grenka Bloodscreech, in the harpy den west of the post)|r
    .req nivel=25;pre=1149
step
    .se !turnedin,98070
    >>|cffffd100Jandia|r
    >>Jandia, the trade supplies vendor, stands inside {area:484=Freewind Post}'s inn. The previous guide works her harpies; this is for a character who arrives without them.
    .goto 1441,46.06,51.57
    .accept 98070 >>Accept Stop the Screeching - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia: the Screeching harpies of {area:487=Roguefeather Den})|r
    .req nivel=25
    .goto 1441,46.06,51.57
    .accept 98069 >>Accept Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia: her stolen supplies lie in the same harpy den)|r
    .req nivel=25
step
    >>|cffffd100{area:483=The Screeching Canyon}: kill these as you meet them|r
    >>West of Freewind Post, below {area:2097=Darkcloud Pinnacle}, the harpies of {area:487=Roguefeather Den} (28-30). Grenka Bloodscreech (31) walks among them: thin out the harpies around her before you pull her, for Dorn Plainstalker's claw.
    .goto 1441,27.9,50.5,29,0
    .goto 1441,27.3,47.7,29,0
    .goto 1441,26.7,52.8,27,0
    .goto 1441,26.9,55.6,15,0
    .complete -98070,2 >>Kill |cMC_ENEMY_Screeching Roguefeather|r
    .goto 1441,26.6,53.2,40,0
    .goto 1441,26.3,56,15,0
    .complete -98070,3 >>Kill |cMC_ENEMY_Screeching Windcaller|r
    .goto 1441,26.5,52.3,15,0
    .goto 1441,26.4,55.3,20,0
    .goto 1441,28.1,48.4,28,0
    .complete -98070,1 >>Kill |cMC_ENEMY_Screeching Harpy|r
    .goto 1441,25.82,52.44,8,0
    .goto 1441,25.87,55.65,8,0
    .goto 1441,26.05,56,8,0
    .goto 1441,26.06,54.82,8,0
    .goto 1441,26.15,52.36,8,0
    .goto 1441,26.23,55.46,8,0
    .goto 1441,26.4,52.19,8,0
    .goto 1441,26.41,52.99,8,0
    .complete -98069,1 >>Collect |cMC_LOOT_Stolen Freewind Supplies|r (Stolen Freewind Supplies) |cff9a9a9a(Stolen Freewind Supplies, on the ground around the den)|r
    .goto 1441,26.8,55.4
    .complete -1150,1 >>Collect |cMC_LOOT_Grenka's Claw|r (Grenka Bloodscreech) |cff9a9a9a(Grenka's Claw, from Grenka Bloodscreech)|r
step
    .se !turnedin,98070
    >>|cffffd100Jandia|r
    >>Back east to {area:484=Freewind Post}.
    .goto 1441,46.06,51.57
    .turnin -98070 >>Turn in Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .goto 1441,46.06,51.57
    .turnin -98069 >>Turn in Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
step
    >>|cffffd100Dorn Plainstalker|r
    >>Back across to Dorn Plainstalker's mesa north-east of the post, then take the lift down to the canyon floor. Dorn Plainstalker's next test, Rok'Alim the Pounder, is an elite: leave it.
    .goto 1441,53.86,41.61
    .turnin -1150 >>Turn in Test of Endurance - |cMC_FRIENDLY_Dorn Plainstalker|r
step
    .se onquest,1146
    >>|cffffd100Moktar Krin|r
    >>Take the lift down and follow the canyon east. Moktar Krin camps on the north-western edge of the salt flats.
    .goto 1441,67.52,63.96
    .turnin -1146 >>Turn in The Swarm Grows - |cMC_FRIENDLY_Moktar Krin|r
    .goto 1441,67.52,63.96
    .accept 1147 >>Accept The Swarm Grows - |cMC_FRIENDLY_Moktar Krin|r
    .req nivel=29;pre=1146
step
    .se turnedin,1146
    .se available,1147,29,1146,,
    >>|cffffd100Moktar Krin|r
    >>The Swarm Grows' second part is already handed in: take the third part from Moktar Krin, on the north-western edge of the salt flats.
    .goto 1441,67.52,63.96
    .accept 1147 >>Accept The Swarm Grows - |cMC_FRIENDLY_Moktar Krin|r
    .req nivel=29;pre=1146
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>The goblins and gnomes of the {area:2240=Mirage Raceway} are neutral and give quests to both factions.
    .goto 1441,77.67,77.21
    .accept 1110 >>Accept Rocket Car Parts - |cMC_FRIENDLY_Kravel Koalbeard|r
    .req nivel=28
    .goto 1441,77.67,77.21
    .accept 5762 >>Accept Hemet Nesingwary - |cMC_FRIENDLY_Kravel Koalbeard|r |cff9a9a9a(Kravel Koalbeard's crate for Hemet Nesingwary in Stranglethorn, later on the route)|r
    .req nivel=28
    .goto 1441,77.95,77.15
    .accept 1104 >>Accept Salt Flat Venom - |cMC_FRIENDLY_Fizzle Brassbolts|r
    .req nivel=28
    .goto 1441,78.03,77.06
    .accept 1105 >>Accept Hardened Shells
    .req nivel=28
    .goto 1441,80.05,75.86
    .accept 1176 >>Accept Load Lightening - |cMC_FRIENDLY_Pozzik|r
    .req nivel=29
    .goto 1441,81.5,77.9
    .accept 1175 >>Accept A Bump in the Road
    .req nivel=28
step
    >>|cffffd100{area:439=Shimmering Flats}: kill these as you meet them|r
    >>North-east of the raceway onto the flats. The Saltstone Basilisks (30-31) sun themselves north-west of it, and the Sparkleshell Tortoises (30-31) wander among them on the western flats; the Salt Flats Scavengers and Vultures circle the eastern flats. Every vulture drops a bone, about one tortoise in three a shell. Careful: Scavengers and Vultures use Execute when your health is low.
    .goto 1441,75.7,57.3,40,0
    .goto 1441,77.4,59.3,40,0
    .goto 1441,74.5,60.5,40,0
    .goto 1441,76.3,53.3,40,0
    .goto 1441,77.6,64.9,40,0
    .goto 1441,68.7,61.9,40,0
    .goto 1441,71.1,66.9,40,0
    .complete -1175,1 >>Kill |cMC_ENEMY_Saltstone Basilisk|r
    .goto 1441,74.7,56.4,40,0
    .goto 1441,76.2,58.6,40,0
    .goto 1441,76.5,53.8,40,0
    .goto 1441,74.9,62.4,40,0
    .goto 1441,82.6,54.6,40,0
    .complete -1105,1 >>Collect |cMC_LOOT_Hardened Tortoise Shell|r (Sparkleshell Tortoise, Sparkleshell Borer) |cff9a9a9a(Hardened Tortoise Shell, from the Sparkleshell Tortoises of the western flats)|r
    .goto 1441,87.9,65.4
    .complete -1176,1 >>Collect |cMC_LOOT_Hollow Vulture Bone|r (Salt Flats Scavenger, Salt Flats Vulture)
    .goto 1441,74.7,56.4,40,0
    .goto 1441,73.4,58.9,40,0
    .goto 1441,74.1,60.7,40,0
    .goto 1441,71,57,40,0
    .goto 1441,78,53.6,40,0
    .goto 1441,72.3,62.8,40,0
    .goto 1441,74.1,63.7,40,0
    .goto 1441,79.5,59.1,40,0
    .complete -1110,1 >>Collect |cMC_LOOT_Rocket Car Parts|r (Rocket Car Rubble) |cff9a9a9a(Rocket Car Rubble, all over the northern flats: pick it on the western flats, away from the Snappers)|r
    .goto 1441,74.7,56.4,15,0
    .goto 1441,74.8,59.7,40,0
    .goto 1441,72.3,57,40,0
    .goto 1441,77,52.8,40,0
    .goto 1441,78.2,55.9,40,0
    .goto 1441,75.4,68.5,40,0
    .goto 1441,78.9,67.9,40,0
    .complete -1104,1 >>Collect |cMC_LOOT_Salty Scorpid Venom|r (Scorpid Reaver) |cff9a9a9a(Salt Flat Venom, from the Scorpid Reavers of the north half)|r
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>South-west back to the raceway.
    .goto 1441,77.67,77.21
    .turnin -1110 >>Turn in Rocket Car Parts - |cMC_FRIENDLY_Kravel Koalbeard|r
    .goto 1441,77.67,77.21
    .accept 1111 >>Accept Wharfmaster Dizzywig - |cMC_FRIENDLY_Kravel Koalbeard|r |cff9a9a9a(Kravel Koalbeard: his parts order goes to Wharfmaster Dizzywig in {area:392=Ratchet}, later on the route)|r
    .req nivel=30
    .goto 1441,77.95,77.15
    .turnin -1104 >>Turn in Salt Flat Venom - |cMC_FRIENDLY_Fizzle Brassbolts|r
    .goto 1441,78.03,77.06
    .turnin -1105 >>Turn in Hardened Shells
    .goto 1441,77.95,77.15
    .accept 1106 >>Accept Martek the Exiled - |cMC_FRIENDLY_Fizzle Brassbolts|r |cff9a9a9a(Fizzle Brassbolts: his letter goes to Martek in the {zone:1418=Badlands}, at 39)|r
    .req nivel=26;todas=1104+1105
    .goto 1441,80.05,75.86
    .turnin -1176 >>Turn in Load Lightening - |cMC_FRIENDLY_Pozzik|r
    .goto 1441,80.05,75.86
    .accept 1178 >>Accept Goblin Sponsorship - |cMC_FRIENDLY_Pozzik|r |cff9a9a9a(Pozzik: for Gazlowe in {area:392=Ratchet}, later on the route)|r
    .req nivel=29;pre=1176
step
    .se level,<,32
    >>|cffffd100Level 32|r
    >>The flats' south and the silithid dig are 32-35, {zone:1443=Desolace}'s quests 32-38. Still below 32 after the raceway's hand-ins? Back north on the flats, the Scorpid Reavers (31-32) roam among the basilisks and tortoises: kill them until level 32; leave the Sparkleshell Snappers (34-35) and the Scorpid Terrors (33-34) alone. Or, with a group, run the {area:1717=Razorfen Kraul} dungeon instead.
    .goto 1441,74.8,59.7,40,0
    .goto 1441,72.3,57,40,0
    .goto 1441,69.7,64.2,40,0
    .goto 1441,70.4,68.9,40,0
    .goto 1441,71.7,73.3,40,0
    .goto 1441,75.4,68.5,40,0
    .goto 1441,78.9,67.9,40,0
    .goto 1441,82.8,67.7,40,0
    .xp 32 >>Reach level 32 |cff9a9a9a(grind on Scorpid Reaver)|r
step
    >>|cffffd100The southern flats|r
    >>South of the raceway, the Saltstone Crystalhides (32-33) and Gazers (34-35) roam the far end of the flats. Careful: the level 35 Gazers can still be two over you: pull them one at a time from the camp's edge, never two together.
    .goto 1441,78.4,87.9
    .complete -1175,2 >>Kill |cMC_ENEMY_Saltstone Crystalhide|r
    .goto 1441,77.1,88.4,40,0
    .goto 1441,76.5,86.3,40,0
    .goto 1441,79.3,88.3,40,0
    .goto 1441,77.7,83.6,40,0
    .complete -1175,3 >>Kill |cMC_ENEMY_Saltstone Gazer|r
step
    .se onquest,1147
    >>|cffffd100{area:479=The Rustmaul Dig Site}|r
    >>West of them the silithid swarm the dig site. Searchers and Hive Drones walk among the mounds; the Invaders (34-35) stay inside the hive cave. The first silithid you kill drops a Cracked Silithid Carapace: open it. Careful: Hive Drones call for help when they fall to 20% health, and the Silithid Ravager (37, rare) walks the dig: take the Searchers and Drones (32-34) outside first, then pull the Invaders (34-35) one at a time from the cave mouth.
    .goto 1441,69.8,83.3,39,0
    .goto 1441,71.7,83.3,15,0
    .complete -1147,1 >>Kill |cMC_ENEMY_Silithid Searcher|r
    .goto 1441,68,85.7,40,0
    .goto 1441,69.7,83.1,40,0
    .goto 1441,70.6,86.2,40,0
    .complete -1147,2 >>Kill |cMC_ENEMY_Silithid Hive Drone|r
    .goto 1441,64.8,86
    .complete -1147,3 >>Kill |cMC_ENEMY_Silithid Invader|r
    .goto 1441,64.5,85.9,40,0
    .goto 1441,67.6,86,40,0
    .goto 1441,68.3,82.2,40,0
    .goto 1441,69.1,88.5,40,0
    .goto 1441,69.7,85.7,40,0
    .goto 1441,70.8,83.4,40,0
    .collect 5877,1 >>Collect |cMC_LOOT_Cracked Silithid Carapace|r (1)
    .accept 1148 >>Accept Parts of the Swarm
    .req nivel=28;item=5877
step
    >>|cffffd100Moktar Krin|r
    >>North from the dig to Moktar Krin's camp on the western edge of the flats.
    .goto 1441,67.52,63.96
    .turnin -1147 >>Turn in The Swarm Grows - |cMC_FRIENDLY_Moktar Krin|r
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>East to the raceway, on the way south to {area:976=Gadgetzan}.
    .goto 1441,81.5,77.9
    .turnin -1175 >>Turn in A Bump in the Road
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>South from the raceway over the {zone:1446=Tanaris} border to {area:976=Gadgetzan}, the walled goblin town: learn its flight path and fly back to {area:484=Freewind Post} from there, which is quicker than the walk west across the flats, and the next guides fly straight to {area:976=Gadgetzan}.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Learn the flight path: {area:976=Gadgetzan}
step
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Cliffwatcher Longhorn stands in the middle of the post, on the way to the flight master.
    .goto 1441,45.54,50.72
    .accept 5361 >>Accept Family Tree - |cMC_FRIENDLY_Cliffwatcher Longhorn|r |cff9a9a9a(Cliffwatcher Longhorn: for Nataka Longhorn in {zone:1443=Desolace}, next)|r
    .req nivel=32
    .goto 1441,44.89,50.51
    .vendor >>Sell your junk
step
    >>|cffffd100Fly to {area:460=Sun Rock Retreat}|r
    .fly Sun Rock Retreat,460 >>Fly to {area:460=Sun Rock Retreat}
step
    >>|cffffd100{zone:1443=Desolace}|r
    .goto 1443,60.9,61.9,20
step
    >>|cffffd100{area:2617=Scrabblescrew's Camp}|r
    >>Head south out of Stonetalon into {zone:1443=Desolace} and follow the road south to Smeed Scrabblescrew's camp.
    .goto 1443,60.76,61.84
    .accept 5561 >>Accept Kodo Roundup - |cMC_FRIENDLY_Smeed Scrabblescrew|r
    .req nivel=30
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>Felgur Twocuts stands in the post, Nataka Longhorn up on its rise; Takata Steelblade and Maurin Bonesplitter wait on the rise west of it, above the {area:596=Kodo Graveyard}.
    .goto 1443,56.17,59.49
    .accept 1365 >>Accept Khan Dez'hepah - |cMC_FRIENDLY_Felgur Twocuts|r
    .req nivel=30
    .goto 1443,55.34,55.71
    .turnin -5361 >>Turn in Family Tree - |cMC_FRIENDLY_Nataka Longhorn|r
step
    .se onquest,1432
    >>|cffffd100Takata Steelblade|r
    .goto 1443,52.5,54.31
    .turnin -1432 >>Turn in Alliance Relations - |cMC_FRIENDLY_Takata Steelblade|r
step
    >>|cffffd100Takata Steelblade and Maurin Bonesplitter|r
    .goto 1443,52.5,54.31
    .accept 1433 >>Accept Alliance Relations - |cMC_FRIENDLY_Takata Steelblade|r
    .req nivel=30;pre=1432
    .goto 1443,52.5,54.31
    .accept 1434 >>Accept Befouled by Satyr - |cMC_FRIENDLY_Takata Steelblade|r
    .req nivel=25;pre=1432
    .goto 1443,52.14,53.42
    .turnin -1433 >>Turn in Alliance Relations - |cMC_FRIENDLY_Maurin Bonesplitter|r
    .goto 1443,52.14,53.42
    .accept 1435 >>Accept The Burning of Spirits - |cMC_FRIENDLY_Maurin Bonesplitter|r
    .req nivel=25;pre=1433
step
    >>|cffffd100{area:2405=Ethel Rethor}|r
    >>From the rise, north-west across the plain to the ruined tower of {area:2405=Ethel Rethor}: Azore Aldamort waits inside. His errand is in {area:599=Thunder Axe Fortress}, the next stop; he takes it back on the walk up the coast later in this guide.
    .goto 1443,38.83,27.1
    .accept 5741 >>Accept Sceptre of Light - |cMC_FRIENDLY_Azore Aldamort|r
    .req nivel=30
step
    >>|cffffd100{area:599=Thunder Axe Fortress}|r
    >>Head east to {area:599=Thunder Axe Fortress}. Beat a Burning Blade cultist down, then use the Burning Gem on it before it dies to fill one Infused Burning Gem. The Burning Blade Seer stands on the fortress's top floor with the Sceptre. The cultists also drop a Flayed Demon Skin now and then (1-5%); if one drops, read it.
    .goto 1443,55,26.5,40,0
    .goto 1443,55.6,29.8,40,0
    .complete -1435,1 >>Collect |cMC_LOOT_Infused Burning Gem|r (Burning Blade Adept, Burning Blade Shadowmage, Burning Blade Felsworn)
    .goto 1443,55.2,30.1
    .complete -5741,1 >>Collect |cMC_LOOT_Sceptre of Light|r (Burning Blade Seer) |cff9a9a9a(On the top floor)|r
step
    >>|cffffd100{area:603=Sargeron}|r
    >>East from the fortress along the northern hills to the satyrs' ruins of {area:603=Sargeron}. The Shadowstalkers walk unseen. Careful: Hatefury Rogues use Hide when they spawn, so they are stealthed until you find them.
    .goto 1443,72.6,17.4,40,0
    .goto 1443,73.7,10.4,40,0
    .goto 1443,74.9,23.5,40,0
    .goto 1443,79.1,20,40,0
    .complete -1434,1 >>Kill |cMC_ENEMY_Hatefury Rogue|r
    .goto 1443,72.3,20.6,40,0
    .goto 1443,75.7,18.5,40,0
    .goto 1443,78,14.8,40,0
    .goto 1443,80.6,16.3,40,0
    .goto 1443,74.5,13.4,40,0
    .goto 1443,73.7,10.3,40,0
    .goto 1443,75,27,40,0
    .complete -1434,2 >>Kill |cMC_ENEMY_Hatefury Felsworn|r
    .goto 1443,72.4,16,40,0
    .goto 1443,76,21.6,40,0
    .goto 1443,76.4,25.4,40,0
    .goto 1443,79.2,18.9,40,0
    .complete -1434,3 >>Kill |cMC_ENEMY_Hatefury Betrayer|r
    .goto 1443,72.6,18,39,0
    .goto 1443,74.4,22.7,29,0
    .goto 1443,74.9,16,17,0
    .goto 1443,76,19.9,15,0
    .goto 1443,74.8,12,40,0
    .goto 1443,77.7,23.9,40,0
    .goto 1443,79.3,17.3,27,0
    .complete -1434,4 >>Kill |cMC_ENEMY_Hatefury Hellcaller|r
step
    >>|cffffd100Khan Dez'hepah|r
    >>South to {area:609=Kolkar Village}. Khan Dez'hepah (35) walks among the tents on the east side with a Battle Lord or two (32-33): clear around him, then pull him alone at full health. Careful: Khan Dez'hepah is level 35, about two levels over you here, and Kolkar Battle Lords call nearby allies within 30 yd once they fall to 20% health.
    .goto 1443,73.24,42.54,24,0
    .goto 1443,73.7,47.7,40,0
    .complete -1365,1 >>Collect |cMC_LOOT_Khan Dez'hepah's Head|r (Khan Dez'hepah)
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>South-west down the road to the post: Takata Steelblade and Maurin Bonesplitter on the rise west of it, Felgur Twocuts and Gurda Wildmane side by side in the post.
    .goto 1443,52.5,54.31
    .turnin -1434 >>Turn in Befouled by Satyr - |cMC_FRIENDLY_Takata Steelblade|r
    .goto 1443,52.14,53.42
    .turnin -1435 >>Turn in The Burning of Spirits - |cMC_FRIENDLY_Maurin Bonesplitter|r
    .goto 1443,52.14,53.42
    .turnin -1480 >>Turn in The Corrupter - |cMC_FRIENDLY_Maurin Bonesplitter|r
    .req pronta=1
    .goto 1443,52.5,54.31
    .accept 1436 >>Accept Alliance Relations - |cMC_FRIENDLY_Takata Steelblade|r |cff9a9a9a(Takata Steelblade: for Keldran in {zone:1454=Orgrimmar}, next guide)|r
    .req nivel=30;todas=1434+1435
    >>Takata Steelblade's next errand sends you after a demon lord with an elite guard, and Maurin Bonesplitter's next Corrupter errand back to {area:603=Sargeron}: leave them.
    .goto 1443,56.17,59.49
    .turnin -1365 >>Turn in Khan Dez'hepah - |cMC_FRIENDLY_Felgur Twocuts|r
    .goto 1443,56.17,59.49
    .accept 1366 >>Accept Centaur Bounty - |cMC_FRIENDLY_Felgur Twocuts|r |cff9a9a9a(Felgur Twocuts: the Magram centaurs south-east of the post, after Smeed Scrabblescrew's kodos)|r
    .req nivel=30;pre=1365
    .goto 1443,56.22,59.56
    .accept 93225 >>Accept Carved Centaur Totems - |cMC_FRIENDLY_Gurda Wildmane|r |cff9a9a9a(Gurda Wildmane: her totems drop from the same Magram centaurs)|r
    .req nivel=30;fechada=93224
step
    >>|cffffd100{area:596=Kodo Graveyard}|r
    >>Use Smeed Scrabblescrew's Kodo Kombobulator on an Aged, Dying or Ancient Kodo in the graveyard and walk the tamed kodo back to Smeed Scrabblescrew. At his camp, talk to the kodo: that counts it and lets you tame the next. Five kodos, one at a time. Careful: leave the kodo skulls on the ground alone: opening one raises a Kodo Apparition (37-38) that hits hard.
    .goto 1443,60.6,61.6
    .complete -5561,1 >>Talk to Aged Kodo |cff9a9a9a(the tamed kodo, at Smeed Scrabblescrew's camp: talk to it, five times)|r
step
    >>|cffffd100{area:2617=Scrabblescrew's Camp}|r
    .goto 1443,60.76,61.84
    .turnin -5561 >>Turn in Kodo Roundup - |cMC_FRIENDLY_Smeed Scrabblescrew|r
step
    >>|cffffd100{area:604=Magram Village}|r
    >>South-east of Smeed's camp, the Magram centaurs camp in the hills. The Scouts and Outrunners (32-33) and the Wranglers (33-34) hold the camp's north-western edge; any centaur can drop an ear for Felgur Twocuts and a Carved Centaur Totem for Gurda. Careful on the way: Scorpashi Venomlashes (38-39) and Dread Rippers (39-40) roam the ground just west of the camp's edge: give them room.
    .goto 1443,66,71,40,0
    .goto 1443,68.4,71.4,40,0
    .goto 1443,66.1,74.9,40,0
    .goto 1443,68.7,76.1,40,0
    .goto 1443,70,73.7,40,0
    .goto 1443,65.7,78.9,40,0
    .complete -1366,1 >>Collect |cMC_LOOT_Centaur Ear|r (Magram Windchaser, Magram Scout, Magram Wrangler) |cff9a9a9a(Centaur Ear, from the Magram Scouts, Outrunners and Wranglers)|r
    .goto 1443,66,71,40,0
    .goto 1443,67.2,69.8,38,0
    .goto 1443,67,75,40,0
    .goto 1443,69.1,71.4,40,0
    .goto 1443,69.9,74.6,40,0
    .goto 1443,65.8,78.5,40,0
    .goto 1443,70.9,72.6,39,0
    .goto 1443,68.9,77.5,40,0
    .complete -93225,1 >>Collect |cMC_LOOT_Carved Centaur Totem|r (Magram Windchaser, Magram Scout, Magram Wrangler) |cff9a9a9a(Carved Centaur Totem, from the same centaurs)|r
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>Back north-west to the post, on your way west.
    .goto 1443,56.17,59.49
    .turnin -1366 >>Turn in Centaur Bounty - |cMC_FRIENDLY_Felgur Twocuts|r
    .goto 1443,56.22,59.56
    .turnin -93225 >>Turn in Carved Centaur Totems - |cMC_FRIENDLY_Gurda Wildmane|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>Head west to the troll village on the coast, keeping clear of the {area:606=Gelkis Village} on the way.
    .goto 1443,24.03,68.25
    .home 2408 >>Set your Hearthstone: {area:2408=Shadowprey Village}
    .goto 1443,25.04,72.3
    .accept 5763 >>Accept Hunting in Stranglethorn - |cMC_FRIENDLY_Roon Wildmane|r |cff9a9a9a(Roon Wildmane: for Hemet Nesingwary in Stranglethorn, next guide)|r
    .req nivel=28
    .goto 1443,22.61,71.92
    .accept 6142 >>Accept Clam Bait - |cMC_FRIENDLY_Mai'Lahii|r
    .req nivel=31
    .goto 1443,21.49,74.17
    .fp Shadowprey Village,38 >>Learn the flight path: {area:2408=Shadowprey Village} - |cMC_FRIENDLY_Thalon|r
step
    .se level,>=,33.5
    >>|cffffd100Drulzegar Skraghook|r
    >>Drulzegar Skraghook stands at the village's south end, near Mai'Lahii. At your level his Other Fish to Fry fits the walk north along the coast: the southern half of {area:598=Sar'theris Strand}, from level 34.
    .goto 1443,23.21,72.88
    .accept 6143 >>Accept Other Fish to Fry - |cMC_FRIENDLY_Drulzegar Skraghook|r
    .req nivel=32
step
    >>|cffffd100{area:2405=Ethel Rethor}|r
    >>North along the coast, then inland to Azore Aldamort's tower. The coast's clams and naga come next, on one walk north to {area:2406=Ranazjar Isle}.
    .goto 1443,38.83,27.1
    .turnin -5741 >>Turn in Sceptre of Light - |cMC_FRIENDLY_Azore Aldamort|r
    >>Azore Aldamort's next errand, the Book of the Ancients, needs Lord Kragaru (38) out on {area:2406=Ranazjar Isle}: leave it, he is over your level.
step
    >>|cffffd100Rackmore's Log|r
    >>Rackmore's Log lies on the ground just south-west of Azore Aldamort's tower, on the way down to the shore: read it. Its two keys drop only while you have the quest.
    .goto 1443,36.08,30.32
    .accept 6161 >>Accept Claim Rackmore's Treasure! - |cMC_FRIENDLY_Rackmore's Log|r
    .req nivel=30
step
    >>|cffffd100Clam beds|r
    >>West to the shore. Giant Softshell Clams lie in the shallows and the Enraged Reef Crawlers walk the beach: each clam you open on the sea floor, and some crawlers, give a Soft-shelled Clam. Open each one in your bags for its meat. The Drysnap Crawlers and Pincers on the same beach carry Rackmore's Silver Key, about one in seven.
    .goto 1443,23.73,40.49,8,0
    .goto 1443,24.54,44.05,8,0
    .goto 1443,25.34,47.8,8,0
    .goto 1443,25.53,38.85,8,0
    .goto 1443,26.16,36.65,8,0
    .goto 1443,26.43,41.19,8,0
    .goto 1443,27.9,37.43,8,0
    .goto 1443,28.15,34.2,8,0
    .complete -6142,1 >>Use |cMC_PICK_Giant Softshell Clam|r |cff9a9a9a(Giant Softshell Clams, on the sea floor)|r
    .goto 1443,30.6,31.9
    .complete -6142,1 >>Use |cMC_LOOT_Soft-shelled Clam|r |cff9a9a9a(Soft-shelled Clam: open it in your bags)|r
    .use 15874
    .goto 1443,32.5,33.3,40,0
    .goto 1443,32.9,26.8,40,0
    .goto 1443,36,23.4,40,0
    .complete -6142,1 >>Collect |cMC_LOOT_Soft-shelled Clam Meat|r (Enraged Reef Crawler) |cff9a9a9a(Underwater)|r
    .goto 1443,33.4,30.1,40,0
    .goto 1443,34.9,31.4,40,0
    .goto 1443,34.5,34.2,40,0
    .goto 1443,31.8,34.8,40,0
    .complete -6161,1 >>Collect |cMC_LOOT_Rackmore's Silver Key|r (Drysnap Crawler, Drysnap Pincer) |cff9a9a9a(Rackmore's Silver Key, from the Drysnap crabs)|r
step
    >>|cffffd100{area:598=Sar'theris Strand}|r
    >>Keep north to {area:598=Sar'theris Strand} for Rackmore's Golden Key: any Slitherblade can drop it. Careful: the Myrmidons (34-35) hold the beach's northern half with the Sea Witches and Oracles (34-36, casters), up to two over you at 33: work the Naga and Sorceresses (32-33) of the southern half until the key drops, and leave the north for the second {zone:1443=Desolace} visit, at about 37.
    .goto 1443,28.44,7.86
    .complete -6161,2 >>Collect |cMC_LOOT_Rackmore's Golden Key|r (Accursed Slitherblade) |cff9a9a9a(Rackmore's Golden Key, from the Slitherblade naga)|r
step
    .se onquest,6143
    .se level,>=,34
    >>|cffffd100{area:598=Sar'theris Strand}: Other Fish to Fry|r
    >>Stay in the southern half of the strand, where Rackmore's key drops: eight Myrmidons (34-35) walk there among the Naga, Sorceresses and Warriors (32-34). Careful: the northern half belongs to the Sea Witches (35-36, casters) and, at its tip, the Tidehunters (36-37): keep south of the middle of the beach.
    .goto 1443,32.2,21.5
    .complete -6143,1 >>Kill |cMC_ENEMY_Slitherblade Myrmidon|r |cff9a9a9a(Slitherblade Myrmidon, in the strand's southern half)|r
    .goto 1443,36,23.3,40,0
    .goto 1443,35.5,27.2,24,0
    .goto 1443,36.7,21.2,26,0
    .goto 1443,38.5,23.7,15,0
    .goto 1443,38.5,21.3,18,0
    .goto 1443,41.7,19.4,20,0
    .complete -6143,2 >>Kill |cMC_ENEMY_Slitherblade Naga|r
    .goto 1443,31.42,22.13,8,0
    .goto 1443,31.57,17.02,8,0
    .goto 1443,32.94,23.32,8,0
    .goto 1443,35.91,28.84,8,0
    .goto 1443,36.05,24.78,8,0
    .goto 1443,38.97,20.12,8,0
    .complete -6143,3 >>Kill |cMC_ENEMY_Slitherblade Sorceress|r
step
    >>|cffffd100Rackmore's Chest|r
    >>Swim out to {area:2406=Ranazjar Isle} off the far northern tip: Rackmore's Chest stands on the shore beside the Serpent Statue. Open it with both keys; leave the statue alone.
    .goto 1443,30,8.7
    .turnin -6161 >>Turn in Claim Rackmore's Treasure! - |cMC_FRIENDLY_Rackmore's Chest|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>Hearth to Shadowprey (you bound it on the way in), or walk back south along the coast.
    .goto 1443,22.61,71.92
    .turnin -6142 >>Turn in Clam Bait - |cMC_FRIENDLY_Mai'Lahii|r
    >>Taiga's Hand of Iruxos, Drulzegar Skraghook's Other Fish to Fry (unless you did it on the strand) and {zone:1443=Desolace}'s other 37-40 quests wait for the second visit, at about 37: the next guides fly to {zone:1454=Orgrimmar} and take the zeppelin to {zone:1434=Stranglethorn Vale}.
step
    .se complete,6143
    >>|cffffd100Drulzegar Skraghook|r
    .goto 1443,23.21,72.88
    .turnin -6143 >>Turn in Other Fish to Fry - |cMC_FRIENDLY_Drulzegar Skraghook|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/30-40/03-stranglethorn-vale
#levels 34-36
#name 34-36 {zone:1434=Stranglethorn Vale}
#group Magrão Community
#next P:horde/30-40/04-dustwallow-marsh

step << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step << Druid
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Fly from {area:2408=Shadowprey Village} to {area:1638=Thunder Bluff} and train with Turak Runetotem on {area:1639=Elder Rise}; fly on to {zone:1454=Orgrimmar} from there.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
    .goto 1456,76.89,29.93 << Druid
    .trainer >>Train your class spells
step << Druid
    >>|cffffd100Back to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    >>|cffffd100Keldran|r
    >>Keldran stands in the Valley of Spirits on the west side of the city.
    .goto 1454,22.23,53.33
    .turnin -1436 >>Turn in Alliance Relations - |cMC_FRIENDLY_Keldran|r
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100{zone:1454=Orgrimmar} trainers|r
    >>Train while you are in the city.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,35.72,86.9 << Priest
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Train your class spells
step
    >>|cffffd100Fly to {area:392=Ratchet}|r
    >>{area:35=Booty Bay} first: the goblins' boat sails there from {area:392=Ratchet}, and every {area:35=Booty Bay} quest is for the north of the vale, which you then walk up into.
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
step
    >>|cffffd100{area:392=Ratchet}|r
    >>Gazlowe waits upstairs in the house by the flight master; Wharfmaster Dizzywig stands on the docks, beside the boat.
    .goto 1413,62.64,36.29
    .turnin -1178 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Gazlowe|r
    .goto 1413,62.64,36.29
    .accept 1180 >>Accept Goblin Sponsorship - |cMC_FRIENDLY_Gazlowe|r |cff9a9a9a(Gazlowe: for Wharfmaster Lozgil in {area:35=Booty Bay}, where the boat goes)|r
    .req nivel=29;pre=1178
    .goto 1413,63.3,38.43
    .turnin -1111 >>Turn in Wharfmaster Dizzywig
    >>Dizzywig's parts go back to Kravel in the {area:439=Shimmering Flats}, off the route: leave them.
step
    >>|cffffd100Boat to {area:35=Booty Bay}|r
    .goto 1413,63.4,38.5,20
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Wharfmaster Lozgil stands on the pier where the boat docks. Drizzlik's shop is in the building east of the inn; Crank Fizzlebub is on the inn's bottom floor, Baron Revilgaz, Kebok and Krazek upstairs, Gringer the flight master on the upper deck.
    .goto 1434,26.3,73.49
    .turnin -1180 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Wharfmaster Lozgil|r
    .goto 1434,26.3,73.49
    .accept 1181 >>Accept Goblin Sponsorship - |cMC_FRIENDLY_Wharfmaster Lozgil|r
    .req nivel=29;pre=1180
    .goto 1434,28.23,77.55
    .accept 575 >>Accept Supply and Demand - |cMC_FRIENDLY_Drizzlik|r |cff9a9a9a(Drizzlik, inside)|r
    .req nivel=26
    .goto 1434,28.15,77.54
    .vendor >>Sell your junk
    .goto 1434,27.05,77.15
    .accept 605 >>Accept Singing Blue Shards - |cMC_FRIENDLY_Crank Fizzlebub|r |cff9a9a9a(Crank Fizzlebub, inside, on the bottom floor)|r
    .req nivel=30
    .goto 1434,27.16,76.89
    .turnin -1181 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Baron Revilgaz|r
    .goto 1434,26.96,77.23
    .accept 213 >>Accept Hostile Takeover - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, upstairs)|r
    .req nivel=31
    .goto 1434,26.96,77.23
    .accept 189 >>Accept Bloodscalp Ears - |cMC_FRIENDLY_Kebok|r
    .req nivel=30
    .goto 1434,26.93,77.2
    .accept 201 >>Accept Investigate the Camp - |cMC_FRIENDLY_Krazek|r |cff9a9a9a(Krazek, upstairs)|r
    .req nivel=28
    .goto 1434,26.8,77.09
    .fp Booty Bay,18 >>Learn the flight path: {area:35=Booty Bay} - |cMC_FRIENDLY_Gringer|r
step
    >>|cffffd100Grom'gol|r
    >>Leave {area:35=Booty Bay} through the tunnel and follow the road north to Grom'gol, the orc camp on the west side of the vale. Stay on the road: the jungle beside it is above your level.
    .goto 1434,32.1,28.78
    .accept 568 >>Accept The Defense of Grom'gol - |cMC_FRIENDLY_Commander Aggro'gosh|r
    .req nivel=33
    .goto 1434,32.1,27.75
    .accept 638 >>Accept Trollbane - |cMC_FRIENDLY_Nimboya|r |cff9a9a9a(Nimboya: for Arathi, later on the route)|r
    .req nivel=32;fechada=639
    .goto 1434,32.1,27.75
    .accept 581 >>Accept Hunt for Yenniku - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30
    .goto 1434,32.18,27.72
    .accept 629 >>Accept The Vile Reef
    .req nivel=30
    .goto 1434,32.18,27.72
    .accept 596 >>Accept Bloody Bone Necklaces
    .req nivel=30
    .goto 1434,32.48,29.26
    .fp Grom'gol,20 >>Learn the flight path: Grom'gol
step
    >>|cffffd100Nesingwary's camp|r
    >>Follow the road north out of Grom'gol; Nesingwary's hunting camp sits on the hill north-east of the river. Krazek wants it investigated: walk among its tents. From here on, keep every page of The Green Hills of Stranglethorn you loot: Barnil Stonepot takes them on your next Stranglethorn visit.
    .goto 1434,35.58,10.5
    .accept 583 >>Accept Welcome to the Jungle - |cMC_FRIENDLY_Barnil Stonepot|r
    .req nivel=28
    .goto 1434,35.58,10.86
    .turnin -583 >>Turn in Welcome to the Jungle
    .goto 1434,35.58,10.86
    .turnin -5762 >>Turn in Hemet Nesingwary
    .goto 1434,35.58,10.86
    .turnin -5763 >>Turn in Hunting in Stranglethorn
    .goto 1434,35.58,10.86
    .accept 194 >>Accept Raptor Mastery
    .req nivel=28;pre=583
    .goto 1434,35.55,10.55
    .accept 185 >>Accept Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=583
    .goto 1434,35.49,10.55
    .accept 190 >>Accept Panther Mastery
    .req nivel=28;pre=583
    .goto 1434,35.65,10.59
    .complete -201 >>Complete Investigate the Camp
step
    >>|cffffd100{area:100=Nesingwary's Expedition}: kill these as you meet them|r
    >>River Crocolisks lie along the river below the camp. Young Stranglethorn Tigers prowl west of the camp, Young Panthers east of it. Head west past the camp. Stranglethorn Raptors (33-34) hunt the clearings, and the Bloodscalp trolls hold the ruins on the coast: every Bloodscalp can drop a tusk. A Pendant of Myzrael is a very rare drop from them: if one drops, read it.
    .goto 1434,34.34,9.2,40,0
    .goto 1434,36.84,10.43,22,0
    .goto 1434,40.6,13.6,40,0
    .complete -575,1 >>Collect |cMC_LOOT_Large River Crocolisk Skin|r (River Crocolisk)
    .goto 1434,34.7,12.7,40,0
    .goto 1434,32.9,10.2,40,0
    .goto 1434,31,8,40,0
    .goto 1434,35.9,7.3,21,0
    .goto 1434,37.21,8.3,19,0
    .goto 1434,37.2,11.4,40,0
    .goto 1434,37,14.1,40,0
    .goto 1434,38.9,14.4,40,0
    .complete -185,1 >>Kill |cMC_ENEMY_Young Stranglethorn Tiger|r
    .goto 1434,39.81,11,40,0
    .goto 1434,41.5,13.1,40,0
    .goto 1434,41.3,8.1,40,0
    .goto 1434,42.2,10.2,40,0
    .goto 1434,42.7,13,40,0
    .complete -190,1 >>Kill |cMC_ENEMY_Young Panther|r
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,31.7,14,40,0
    .goto 1434,31.4,12.2,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,29.4,19.5,40,0
    .complete -581,1 >>Collect |cMC_LOOT_Bloodscalp Tusk|r (Bloodscalp Warrior, Bloodscalp Scavenger, Bloodscalp Axe Thrower)
step
    >>|cffffd100Nesingwary's camp|r
    .goto 1434,35.55,10.55
    .turnin -185 >>Turn in Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
    .goto 1434,35.55,10.55
    .accept 186 >>Accept Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=185
    .goto 1434,35.49,10.55
    .turnin -190 >>Turn in Panther Mastery
    .goto 1434,35.49,10.55
    .accept 191 >>Accept Panther Mastery
    .req nivel=28;pre=190
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}: kill these as you meet them|r
    >>Stranglethorn Tigers (32) roam the hills west of the camp and east of it toward the lake: the arrow takes the eastern ones, on your way to the geologists. Panthers (32) roam the clearings west and south-west of the camp. The Venture Co. Geologists (34-36), who carry the Tumbled Crystals, work the camps by {area:37=Lake Nazferiti}, south-east of the camp. Careful: Venture Co.
    .goto 1434,45,15,40,0
    .goto 1434,44,13.4,40,0
    .goto 1434,46.4,12.8,40,0
    .goto 1434,46.7,17.7,40,0
    .goto 1434,47.7,12.4,40,0
    .complete -186,1 >>Kill |cMC_ENEMY_Stranglethorn Tiger|r
    .goto 1434,46.3,21.4,40,0
    .goto 1434,46.5,19.2,40,0
    .goto 1434,44.8,22.8,40,0
    .goto 1434,44,20.7,40,0
    .goto 1434,43.6,23,40,0
    .goto 1434,44.2,17.9,40,0
    .goto 1434,44.8,16.4,40,0
    .goto 1434,42.7,18.9,40,0
    .complete -213,1 >>Collect |cMC_LOOT_Tumbled Crystal|r (Venture Co. Geologist) |cff9a9a9a(Tumbled Crystals, from the geologists of the eastern camps)|r
    .goto 1434,30.4,11.3,40,0
    .goto 1434,30.5,13.4,40,0
    .goto 1434,30.3,9,40,0
    .goto 1434,28.9,9.8,40,0
    .goto 1434,28.4,12.6,40,0
    .goto 1434,28.9,14.5,40,0
    .goto 1434,30.2,15.7,40,0
    .goto 1434,28.5,16.3,40,0
    .complete -191,1 >>Kill |cMC_ENEMY_Panther|r
step
    >>|cffffd100Nesingwary's camp|r
    .goto 1434,35.49,10.55
    .turnin -191 >>Turn in Panther Mastery
    .goto 1434,35.49,10.55
    .accept 192 >>Accept Panther Mastery |cff9a9a9a(The Shadowmaw Panthers come much later, by Grom'gol)|r
    .req nivel=28;pre=191
    .goto 1434,35.55,10.55
    .turnin -186 >>Turn in Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
    .goto 1434,35.55,10.55
    .accept 187 >>Accept Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=186
step
    >>|cffffd100Elder Stranglethorn Tigers|r
    >>The Elder Stranglethorn Tigers (34-35) roam the hills south-west of the camp. Careful: Troll camps are close to the tiger area, and trolls can join a fight if you pull carelessly.
    .goto 1434,33.8,18.4,40,0
    .goto 1434,35.5,19.1,36,0
    .goto 1434,32.2,19.1,40,0
    .goto 1434,31.5,17,40,0
    .complete -187,1 >>Kill |cMC_ENEMY_Elder Stranglethorn Tiger|r
step
    >>|cffffd100Nesingwary's camp|r
    >>Back north to the camp.
    .goto 1434,35.55,10.55
    .turnin -187 >>Turn in Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
    .goto 1434,35.55,10.55
    .accept 188 >>Accept Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r |cff9a9a9a(Ajeck Rouack: Sin'Dall (37) comes at the end of this guide, from level 36)|r
    .req nivel=28;pre=187
step
    >>|cffffd100Thoroughly Scavenged Supplies|r
    >>On the walk west from Nesingwary's camp, a pile of Thoroughly Scavenged Supplies lies by the path: it starts Anything of Value, whose Stolen Shipments lie in the {area:102=Ruins of Zul'Kunda} on the coast ahead.
    .goto 1434,31.5,12.85
    .accept 97328 >>Accept Anything of Value - |cMC_FRIENDLY_Thoroughly Scavenged Supplies|r
    .req nivel=30
step
    >>|cffffd100{area:301=The Savage Coast}: kill these as you meet them|r
    >>West past the camp, Crystal Spine Basilisks (34-35) sit on the rocks; every Bloodscalp in the village beyond can drop an ear. Leave Sin'Dall, the level 37 tiger on the hilltop south-west of the camp, for now: he is two over you here, and this guide comes back to him at its end, from level 36. Careful: The raptor nest has young raptors that join the fight when you attack the adults.
    .goto 1434,34.2,6.6,40,0
    .goto 1434,36.1,7.5,40,0
    .goto 1434,30.7,3.27,39,0
    .goto 1434,26.7,18.3,40,0
    .goto 1434,24.2,17.5,40,0
    .goto 1434,47.3,6.1,40,0
    .goto 1434,48.7,9.3,40,0
    .complete -605,1 >>Collect |cMC_LOOT_Singing Crystal Shard|r (Stone Maw Basilisk, Crystal Spine Basilisk)
    .goto 1434,31.4,12.2,40,0
    .goto 1434,31.7,14,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,30,21.2,40,0
    .complete -189,1 >>Collect |cMC_LOOT_Bloodscalp Ear|r (Bloodscalp Scavenger, Bloodscalp Warrior, Bloodscalp Axe Thrower)
    .goto 1434,27.6,14.9,28,0
    .goto 1434,26.6,16.8,40,0
    .goto 1434,24.2,15.8,35,0
    .complete -194,1 >>Kill |cMC_ENEMY_Stranglethorn Raptor|r
step
    >>|cffffd100Zimmix Sputterspark|r
    >>Zimmix Sputterspark is held at the east edge of the {area:102=Ruins of Zul'Kunda}; the Stolen Shipments lie among the ruins around him. The Bloodscalp Scouts, Hunters and Mystics (34-35) there carry his Primitive Key: Wharfmaster Lozgil in {area:35=Booty Bay} takes the shipments.
    .goto 1434,23.46,12.79
    .accept 97329 >>Accept Where's the Key? - |cMC_FRIENDLY_Zimmix Sputterspark|r
    .req nivel=30
    .goto 1434,24.25,12.24,8,0
    .goto 1434,24.94,9.59,8,0
    .complete -97328,1 >>Collect |cMC_LOOT_Stolen Shipment|r (Stolen Shipment) |cff9a9a9a(Stolen Shipments, in the ruins)|r
    .goto 1434,23.4,12.9,40,0
    .goto 1434,23.4,10.7,40,0
    .goto 1434,25.6,11.7,40,0
    .goto 1434,25,9.7,40,0
    .goto 1434,23.2,9,40,0
    .goto 1434,26.2,13.4,15,0
    .complete -97329,1 >>Collect |cMC_LOOT_Primitive Key|r (Bloodscalp Mystic, Bloodscalp Beastmaster, Bloodscalp Headhunter) |cff9a9a9a(Primitive Key, from the Bloodscalp Scouts, Hunters and Mystics)|r
    .goto 1434,23.38,12.75
    .turnin -97329 >>Turn in Where's the Key? - |cMC_FRIENDLY_Zimmix Sputterspark|r
step
    >>|cffffd100Escort Zimmix Sputterspark|r
    >>Lead Zimmix Sputterspark out of the ruins and keep him alive: Lozgil takes the news once he is safe.
    .goto 1434,23.38,12.75
    .accept 97331 >>Accept Zimmix's Great Escape - |cMC_FRIENDLY_Zimmix Sputterspark|r
    .req nivel=30;pre=97329
    .goto 1434,26.8,11.4
    .complete -97331 >>Complete Zimmix's Great Escape
    >>Escort Zimmix Sputterspark out of the ruins and keep him alive: Lozgil takes the news once he is safe.
step
    >>|cffffd100Nesingwary's camp|r
    .goto 1434,35.58,10.86
    .turnin -194 >>Turn in Raptor Mastery
    .goto 1434,35.58,10.86
    .accept 195 >>Accept Raptor Mastery
    .req nivel=28;pre=194
step
    >>|cffffd100Lashtail Raptors|r
    >>On your way back south to Grom'gol, the Lashtail Raptors (35-36) hunt the jungle between the camp and Grom'gol: they count for Hemet and for Commander Aggro'gosh. Careful: the 36s can be two over you: pull them one at a time. Carnivorous Weeds (36-38) are rooted in the jungle south of the raptors: walk around them.
    .goto 1434,32.5,23.9,40,0
    .goto 1434,33.7,25,40,0
    .goto 1434,35.8,26.7,40,0
    .goto 1434,37.8,27.5,40,0
    .goto 1434,38.7,25.3,40,0
    .goto 1434,39,21.9,40,0
    .goto 1434,38.1,20.1,40,0
    .goto 1434,39.3,19.1,40,0
    .complete -568,1 >>Kill |cMC_ENEMY_Lashtail Raptor|r
step
    >>|cffffd100Grom'gol|r
    >>Commander Aggro'gosh stands in the middle of Grom'gol, Nimboya near the zeppelin tower, Far Seer Mok'thardin beside the flight master.
    .goto 1434,32.1,28.78
    .turnin -568 >>Turn in The Defense of Grom'gol - |cMC_FRIENDLY_Commander Aggro'gosh|r
    .goto 1434,32.1,28.78
    .accept 569 >>Accept The Defense of Grom'gol - |cMC_FRIENDLY_Commander Aggro'gosh|r
    .req nivel=33;pre=568
    .goto 1434,32.1,27.75
    .turnin -581 >>Turn in Hunt for Yenniku - |cMC_FRIENDLY_Nimboya|r
    .goto 1434,32.1,27.75
    .accept 582 >>Accept Headhunting - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30;pre=581
    .goto 1434,32.08,29.15
    .accept 570 >>Accept Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r |cff9a9a9a(Far Seer Mok'thardin: the Shadowmaw claws and the tigress fang come at the end of this guide)|r
    .req nivel=33
step
    >>|cffffd100Fly to {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Fly to {area:35=Booty Bay}
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Drizzlik's shop is in the building east of the inn; Crank Fizzlebub is on the inn's bottom floor, Baron Revilgaz, Kebok and Krazek upstairs beside the flight master. Wharfmaster Lozgil stands on the pier.
    .goto 1434,28.23,77.55
    .turnin -575 >>Turn in Supply and Demand - |cMC_FRIENDLY_Drizzlik|r
    .goto 1434,28.23,77.55
    .accept 577 >>Accept Some Assembly Required - |cMC_FRIENDLY_Drizzlik|r
    .req nivel=31;pre=575
    .goto 1434,27.05,77.15
    .turnin -605 >>Turn in Singing Blue Shards - |cMC_FRIENDLY_Crank Fizzlebub|r
    .goto 1434,26.96,77.23
    .turnin -213 >>Turn in Hostile Takeover - |cMC_FRIENDLY_Kebok|r
    .goto 1434,26.96,77.23
    .turnin -189 >>Turn in Bloodscalp Ears - |cMC_FRIENDLY_Kebok|r
    .goto 1434,26.93,77.2
    .turnin -201 >>Turn in Investigate the Camp - |cMC_FRIENDLY_Krazek|r
    .goto 1434,26.3,73.49
    .turnin -97328 >>Turn in Anything of Value - |cMC_FRIENDLY_Wharfmaster Lozgil|r
    .goto 1434,26.3,73.49
    .turnin -97331 >>Turn in Zimmix's Great Escape - |cMC_FRIENDLY_Wharfmaster Lozgil|r
step
    >>|cffffd100Fly to Grom'gol|r
    .fly Grom'gol, >>Fly to Grom'gol
step
    .se level,<,35
    >>|cffffd100Level 35|r
    >>The Vile Reef's and Zul'Kunda's quests are next, with Bloodscalp Headhunters of 36-37. Still below 35 after {area:35=Booty Bay}'s hand-ins? The Elder Stranglethorn Tigers (34-35) roam the hills north of Grom'gol, below Nesingwary's camp: kill them until level 35. The Lashtail Raptors (35-36) beside them are a level higher.
    .goto 1434,32.2,19.1,40,0
    .goto 1434,31.5,17,40,0
    .goto 1434,33.8,18.4,40,0
    .goto 1434,35.5,19.1,36,0
    .xp 35 >>Reach level 35 |cff9a9a9a(grind on Elder Stranglethorn Tiger)|r
step
    >>|cffffd100The Vile Reef|r
    >>North-west of Grom'gol the {area:104=Vile Reef} lies under the water off the coast. The Tablet Shard rests on the sea floor by the sunken ruins; watch your breath and the murlocs.
    .goto 1434,24.65,22.86,8,0
    .goto 1434,24.73,23.06,8,0
    .complete -629,1 >>Collect |cMC_LOOT_Tablet Shard|r (Gri'lek the Wanderer) |cff9a9a9a(Underwater)|r
step
    >>|cffffd100{area:102=Ruins of Zul'Kunda}: kill these as you meet them|r
    >>The Bloodscalp Headhunters (36-37) in the village on the coast carry the shrunken heads. Careful: the 37s can be two over you: pull them one at a time from the village's edge, never into the middle with the Witch Doctors. The Bloodscalp trolls hold the ruins up the coast north of the reef and the village beyond; every one can drop a Bloody Bone Necklace. Keep looting pages of The Green Hills of Stranglethorn.
    .goto 1434,29.4,19.5,40,0
    .goto 1434,30,21.2,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,31.4,12.2,40,0
    .complete -596,1 >>Collect |cMC_LOOT_Bloody Bone Necklace|r (Bloodscalp Axe Thrower, Bloodscalp Shaman, Bloodscalp Warrior)
    .goto 1434,24.3,10.4,40,0
    .goto 1434,23,10.2,38,0
    .goto 1434,23.3,8.5,37,0
    .goto 1434,21.3,10.2,15,0
    .complete -582,1 >>Collect |cMC_LOOT_Shrunken Head|r (Bloodscalp Headhunter)
step
    >>|cffffd100Grom'gol|r
    .goto 1434,32.1,27.75
    .turnin -582 >>Turn in Headhunting - |cMC_FRIENDLY_Nimboya|r
    .goto 1434,32.18,27.72
    .turnin -596 >>Turn in Bloody Bone Necklaces
    .goto 1434,32.18,27.72
    .turnin -629 >>Turn in The Vile Reef
    .goto 1434,32.29,27.92
    .vendor >>Sell your junk
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}: kill these as you meet them|r
    >>East of the Mosh'Ogg hills, Shadowmaw Panthers (37-38) stalk the jungle towards the lake; the Stranglethorn Tigresses roam the same ground and now and then drop a pristine fang. Snapjaw Crocolisks line the river just west of the jungle; keep their skins for Drizzlik.
    .goto 1434,36.5,35.2,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,37.3,39.1,40,0
    .goto 1434,37.78,41.74,25,0
    .goto 1434,39.7,40.5,40,0
    .goto 1434,41.1,40.3,40,0
    .complete -570,1 >>Collect |cMC_LOOT_Shadowmaw Claw|r (Shadowmaw Panther)
    .goto 1434,36.46,35.05,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,37.3,39.1,40,0
    .goto 1434,39.7,40.5,40,0
    .goto 1434,41.1,40.3,40,0
    .goto 1434,41.9,38.4,40,0
    .complete -570,2 >>Collect |cMC_LOOT_Pristine Tigress Fang|r (Stranglethorn Tigress)
step
    >>|cffffd100Mosh'Ogg camp|r
    >>The Mosh'Ogg ogres camp in the hills just east of Grom'gol, on your way back. Kill 10 Brutes and 5 Witch Doctors (36-37); pull them one at a time. Careful: the 37s can be two over you: take them from the camp's western edge, never two together.
    .goto 1434,37.3,31,40,0
    .goto 1434,35.6,30.9,15,0
    .complete -569,1 >>Kill |cMC_ENEMY_Mosh'Ogg Brute|r
    .goto 1434,38.2,30.1,15,0
    .goto 1434,37,28.7,15,0
    .goto 1434,36.9,31.3,40,0
    .complete -569,2 >>Kill |cMC_ENEMY_Mosh'Ogg Witch Doctor|r
step
    >>|cffffd100Grom'gol|r
    >>Back to Grom'gol.
    .goto 1434,32.1,28.78
    .turnin -569 >>Turn in The Defense of Grom'gol - |cMC_FRIENDLY_Commander Aggro'gosh|r
    .goto 1434,32.08,29.15
    .turnin -570 >>Turn in Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 572 >>Accept Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r |cff9a9a9a(Far Seer Mok'thardin: for the {zone:1434=Stranglethorn Vale} & {zone:1435=Swamp of Sorrows} guide, at about 40)|r
    .req nivel=33;pre=570
    .goto 1434,32.1,27.75
    .accept 584 >>Accept Bloodscalp Clan Heads - |cMC_FRIENDLY_Nimboya|r |cff9a9a9a(Nimboya: for the {zone:1434=Stranglethorn Vale} & {zone:1435=Swamp of Sorrows} guide, at about 40)|r
    .req nivel=30;pre=582
    >>After Sin'Dall, back here: the next guide takes the zeppelin to {zone:1454=Orgrimmar} from the tower on the west side of the camp.
step
    .se level,<,36
    >>|cffffd100Level 36|r
    >>Dustwallow's quests are 35-38, and Sin'Dall (37) is next. Still below 36 after Grom'gol's hand-ins? The Snapjaw Crocolisks (35-36) line the river just east of the camp, below the Mosh'Ogg hills: kill them until level 36. Leave the Mosh'Ogg ogres (36-37) above them alone.
    .goto 1434,38.8,31.3,40,0
    .goto 1434,39.7,28.5,40,0
    .goto 1434,40.3,23.7,40,0
    .goto 1434,41.1,20.6,40,0
    .goto 1434,40.2,17,40,0
    .goto 1434,41.9,16.3,40,0
    .xp 36 >>Reach level 36 |cff9a9a9a(grind on Snapjaw Crocolisk)|r
step
    .se onquest,188
    .se level,>=,36
    >>|cffffd100Sin'Dall|r
    >>North from Grom'gol to the hilltop just south-west of Nesingwary's camp: Sin'Dall prowls there alone. Careful: Sin'Dall (37) is a level over you: pull him at full health, clear of the Elder Stranglethorn Tigers (34-35) on the hill's slopes.
    .goto 1434,31.47,15.5,8,0
    .goto 1434,32.21,17.39,8,0
    .complete -188,1 >>Collect |cMC_LOOT_Paw of Sin'Dall|r (Sin'Dall)
step
    .se complete,188
    >>|cffffd100Nesingwary's camp|r
    >>North to Ajeck Rouack in Nesingwary's camp, then back south to Grom'gol's zeppelin tower.
    .goto 1434,35.55,10.55
    .turnin -188 >>Turn in Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/30-40/04-dustwallow-marsh
#levels 36-37
#name 36-37 {zone:1445=Dustwallow Marsh} & {zone:1443=Desolace}
#group Magrão Community
#next P:horde/30-40/05-arathi-highlands

step
    .se !zone,14
    .se !zone,1637
    .pular dustwallow,!onquest,1148
    >>|cffffd100Zeppelin to {zone:1454=Orgrimmar}|r
    .goto 1434,31.4,29.9,20
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>The {zone:1454=Orgrimmar} and Crossroads stops are on the way for players coming from the previous guide; opened with none of its quests in the log, the guide starts in {zone:1445=Dustwallow Marsh}.
    .goto 1454,51.5,45.6,20
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,57.57,53.13
    .collect 3713,3 >>Collect |cMC_LOOT_Soothing Spices|r (3) |cff9a9a9a(Soothing Spices, for "Swamp Eye" Jarl)|r
    .goto 1454,80.09,32.31 << Warrior
    .accept 1718 >>Accept The Islander - |cMC_FRIENDLY_Sorek|r |cff9a9a9a(Sorek, Valley of Honor: for {area:720=Fray Island}, later in this guide (offered from level 30))|r << Warrior
    .req nivel=30 << Warrior
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100Fly to the Crossroads|r
    .fly Crossroads, >>Fly to Crossroads
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100Korran|r
    >>Korran stands beside the Crossroads flight master.
    .goto 1413,51.03,29.57
    .turnin -1148 >>Turn in Parts of the Swarm - |cMC_FRIENDLY_Korran|r
    .goto 1413,51.03,29.57
    .accept 1184 >>Accept Parts of the Swarm - |cMC_FRIENDLY_Korran|r |cff9a9a9a(for Belgrom Rockmaul in {zone:1454=Orgrimmar}, at the end of this guide)|r
    .req nivel=28;pre=1148
step
    >>|cffffd100Fly to {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Fly to {area:378=Camp Taurajo}
step
    #label dustwallow
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,29.7,47.6,20
step
    >>|cffffd100{area:403=Shady Rest Inn}|r
    >>Head east from {area:378=Camp Taurajo} along the road into the marsh. The burned-out {area:403=Shady Rest Inn} stands beside it just past the border; the shield, the badge and the hoofprints are in and beside the ruin.
    .goto 1445,29.64,47.63
    .accept 1268 >>Accept Suspicious Hoofprints
    .req nivel=30
    .goto 1445,29.57,48.53
    .accept 1251 >>Accept The Black Shield
    .req nivel=30
    .goto 1445,29.74,48.21
    .accept 1269 >>Accept Lieutenant Paval Reethe
    .req nivel=30
step
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,35.1,38.3,20
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Take the road north at the fork to the ogre village of Brackenwall.
    .goto 1445,35.06,38.25
    .accept 1177 >>Accept Hungry! - |cMC_FRIENDLY_Mudcrush Durtfeet|r |cff9a9a9a(Mudcrush Durtfeet, at the south edge of the village where the road comes in)|r
    .req nivel=32
    .goto 1445,36.34,31.81
    .turnin -1269 >>Turn in Lieutenant Paval Reethe - |cMC_FRIENDLY_Krog|r
    .goto 1445,36.34,31.81
    .turnin -1251 >>Turn in The Black Shield - |cMC_FRIENDLY_Krog|r
    .goto 1445,36.34,31.81
    .accept 1321 >>Accept The Black Shield - |cMC_FRIENDLY_Krog|r
    .req nivel=30;pre=1251
    .goto 1445,36.34,31.81
    .turnin -1268 >>Turn in Suspicious Hoofprints - |cMC_FRIENDLY_Krog|r
    .goto 1445,35.51,31.89
    .fp Brackenwall Village,55 >>Learn the flight path: {area:496=Brackenwall Village}
    .goto 1445,35.21,30.55
    .accept 1201 >>Accept Theramore Spies - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .req nivel=30
    .goto 1445,36.45,30.85
    .turnin -1321 >>Turn in The Black Shield
    .goto 1445,36.45,30.85
    .accept 1322 >>Accept The Black Shield
    .req nivel=30;pre=1321
step
    .se level,>=,36
    >>|cffffd100Stinky Ignatz|r
    >>Head north to {area:502=Witch Hill}. Stinky stands at the foot of the hill; escort him while he gathers Bogbean Leaves just south of it.
    .goto 1445,46.82,17.53
    .accept 1270 >>Accept Stinky's Escape
    .req nivel=36
    .complete -1270 >>Complete Stinky's Escape
step
    >>|cffffd100Mirefin murlocs|r
    >>The Mirefin murlocs crowd the coast east and north-east of {area:502=Witch Hill}; every kind drops heads.
    .goto 1445,54.5,15.4,40,0
    .goto 1445,56.8,17,40,0
    .goto 1445,57.6,15.6,40,0
    .goto 1445,58.6,15.7,40,0
    .goto 1445,58.19,10.65,40,0
    .goto 1445,59.8,7.7,40,0
    .goto 1445,63,7.5,40,0
    .goto 1445,62.4,18.58,40,0
    .complete -1177,1 >>Collect |cMC_LOOT_Mirefin Head|r (Mirefin Murloc, Mirefin Oracle, Mirefin Coastrunner)
step
    >>|cffffd100Swamp Eye Jarl|r
    >>Jarl lives in the {area:497=Swamplight Manor} south-east of {area:502=Witch Hill}.
    .goto 1445,55.35,25.86
    .accept 1238 >>Accept The Lost Report - |cMC_FRIENDLY_Loose Dirt|r |cff9a9a9a(Loose Dirt, beside the manor)|r
    .req nivel=30
    .goto 1445,55.37,26.16
    .accept 1218 >>Accept Soothing Spices
    .req nivel=30
    .goto 1413,55.1,32.09
    .collect 3713,3 >>Collect |cMC_LOOT_Soothing Spices|r (3) |cff9a9a9a(Soothing Spices, if you did not buy them in {zone:1454=Orgrimmar})|r
    .goto 1445,55.37,26.16
    .turnin -1218 >>Turn in Soothing Spices
    .goto 1445,55.37,26.16
    .accept 1206 >>Accept Jarl Needs Eyes
    .req nivel=30;pre=1218
step
    >>|cffffd100{area:496=Brackenwall Village}: kill these as you meet them|r
    >>Head west back across the marsh. The Darkfang Lurkers (36-37) and Venomspitters (37-38) on the ridges north of Brackenwall drop the venom sacs. Theramore Infiltrators (35-36) sneak through the same woods: they are stealthed, so look closely. The Darkmist spiders swarm the cavern mouth north-west of Brackenwall; every kind drops eyes.
    .goto 1445,56.2,23.5,40,0
    .goto 1445,58.82,21.65,40,0
    .goto 1445,53,23.4,40,0
    .goto 1445,49.75,23.11,26,0
    .goto 1445,49,26.4,40,0
    .goto 1445,45.04,27.58,15,0
    .goto 1445,44.12,30.36,25,0
    .goto 1445,43.61,35.15,23,0
    .complete -1322,1 >>Collect |cMC_LOOT_Acidic Venom Sac|r (Darkfang Lurker, Darkfang Spider, Darkfang Venomspitter) |cff9a9a9a(Every Darkfang spider drops them: Lurkers, Spiders, Venomspitters and the Giant Darkfang Spiders)|r
    .goto 1445,34.6,24.7,34,0
    .goto 1445,34.9,21.4,40,0
    .goto 1445,32.8,22.5,40,0
    .goto 1445,30.8,21.4,40,0
    .complete -1206,1 >>Collect |cMC_LOOT_Unpopped Darkmist Eye|r (Darkmist Spider, Darkmist Recluse, Darkmist Lurker)
    .goto 1445,38.9,22.9,40,0
    .goto 1445,38.2,26.3,40,0
    .goto 1445,41.79,25.77,36,0
    .goto 1445,44.05,27.34,15,0
    .goto 1445,43.03,30.39,30,0
    .goto 1445,40.61,34.95,40,0
    .goto 1445,38.06,33.95,15,0
    .goto 1445,36.68,35.58,15,0
    .complete -1201,1 >>Kill |cMC_ENEMY_Theramore Infiltrator|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    .goto 1445,35.21,30.55
    .turnin -1238 >>Turn in The Lost Report - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .goto 1445,35.21,30.55
    .turnin -1201 >>Turn in Theramore Spies - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .goto 1445,35.21,30.55
    .accept 1202 >>Accept The Theramore Docks - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .req nivel=30;pre=1201
    .goto 1445,36.45,30.85
    .turnin -1322 >>Turn in The Black Shield
    .goto 1445,36.45,30.85
    .accept 1323 >>Accept The Black Shield
    .req nivel=30;pre=1322
    .goto 1445,36.34,31.81
    .turnin -1323 >>Turn in The Black Shield - |cMC_FRIENDLY_Krog|r
step
    >>|cffffd100Questioning Reethe|r
    >>On the way east, Ogron waits in the {area:2302=Quagmire} east of the village. Follow him to Reethe and keep him alive through the fight that breaks out: Private Hallan and Theramore Skirmishers (36) join it.
    .goto 1445,40.9,36.61
    .accept 1273 >>Accept Questioning Reethe - |cMC_FRIENDLY_Ogron|r
    .req nivel=30;pre=1269
    .goto 1445,42.6,38.1
    .complete -1273 >>Complete Questioning Reethe
step
    >>|cffffd100Swamp Eye Jarl|r
    >>On east to the {area:497=Swamplight Manor}.
    .goto 1445,55.35,25.86
    .accept 1239 >>Accept The Severed Head - |cMC_FRIENDLY_Loose Dirt|r |cff9a9a9a(Loose Dirt, now that Nazeer Bloodpike has read the report)|r
    .req nivel=30;pre=1238
    .goto 1445,55.37,26.16
    .turnin -1206 >>Turn in Jarl Needs Eyes
    .goto 1445,55.37,26.16
    .turnin -1203 >>Turn in Jarl Needs a Blade
    .req pronta=1
step
    >>|cffffd100The Theramore Docks|r
    >>South-east from the manor to {area:513=Theramore Isle}: the Captain's Footlocker lies on the sea floor off the docks on the isle's east side. Swim in and out and keep off the piers and the town: Theramore's guards are level 53-57, and a death here is a long run back from the spirit healer. Young Murk Threshers (40-41) circle in the water around the docks: grab the footlocker and swim straight out.
    .goto 1445,71.5,51.2
    .complete -1202,1 >>Collect |cMC_LOOT_Captain's Documents|r (Captain's Footlocker) |cff9a9a9a(Underwater)|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Head back west to Brackenwall with the head: Mudcrush Durtfeet stands at the south edge of the village where the road comes in, Nazeer Bloodpike and Krog in the village.
    .goto 1445,35.06,38.25
    .turnin -1177 >>Turn in Hungry! - |cMC_FRIENDLY_Mudcrush Durtfeet|r
    .goto 1445,35.21,30.55
    .turnin -1202 >>Turn in The Theramore Docks - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .goto 1445,35.21,30.55
    .turnin -1239 >>Turn in The Severed Head - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .goto 1445,35.21,30.55
    .accept 1240 >>Accept The Troll Witchdoctor - |cMC_FRIENDLY_Nazeer Bloodpike|r |cff9a9a9a(For Kin'weelay at Grom'gol, in the {zone:1434=Stranglethorn Vale} & {zone:1435=Swamp of Sorrows} guide)|r
    .req nivel=30;pre=1239
    .goto 1445,36.34,31.81
    .turnin -1273 >>Turn in Questioning Reethe - |cMC_FRIENDLY_Krog|r
step
    .se level,<,36
    >>|cffffd100Level 36|r
    >>{zone:1443=Desolace}'s last quests are 36-39. Still below 36 after Brackenwall's hand-ins? The Drywallow Crocolisks (35-36) along the river east of the village are the closest at your level: kill them until level 36.
    .goto 1445,46.1,21.1,40,0
    .goto 1445,44.8,19.3,40,0
    .goto 1445,48.9,22.1,40,0
    .goto 1445,51.4,20.2,40,0
    .goto 1445,40.6,26.8,40,0
    .goto 1445,38.1,28.9,40,0
    .goto 1445,36.7,26.6,40,0
    .xp 36 >>Reach level 36 |cff9a9a9a(grind on Drywallow Crocolisk)|r
step
    >>|cffffd100Fly to {area:392=Ratchet}|r
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
step
    >>|cffffd100{area:392=Ratchet}|r
    >>Mebok Mizzyrix stands below Gazlowe's house by the flight master, towards the docks.
    .goto 1413,62.33,37.65
    .turnin -1270 >>Turn in Stinky's Escape - |cMC_FRIENDLY_Mebok Mizzyrix|r
step << Warrior
    >>|cffffd100The Affray|r
    >>Head south along the coast from {area:392=Ratchet} to {area:720=Fray Island}. Klannoc Macleod stands by the arena: step on the grate to start the fight; the challengers come one at a time, then Big Will (33).
    .goto 1413,68.6,49.11
    .turnin -1718 >>Turn in The Islander - |cMC_FRIENDLY_Klannoc Macleod|r
    .goto 1413,68.6,49.11
    .accept 1719 >>Accept The Affray - |cMC_FRIENDLY_Klannoc Macleod|r
    .req nivel=30;pre=1718
    .goto 1413,68.6,48.7
    .complete -1719 >>Complete The Affray
    .goto 1413,68.6,49.11
    .turnin -1719 >>Turn in The Affray - |cMC_FRIENDLY_Klannoc Macleod|r
step << Warrior
    >>|cffffd100{area:392=Ratchet} flight master|r
    >>Back north along the coast to {area:392=Ratchet}'s flight master.
    .goto 1413,63.1,37.1,20
step
    >>|cffffd100Fly to {area:2408=Shadowprey Village}|r
    >>Fly to {area:2408=Shadowprey Village} from the flight master you are next to: {area:392=Ratchet}'s, or Brackenwall's if you had no errand in {area:392=Ratchet}.
    .fly Shadowprey Village,2408 >>Fly to {area:2408=Shadowprey Village}
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>Taiga Wisemane and Drulzegar Skraghook stand in the village.
    .goto 1443,23.21,72.88
    .accept 6143 >>Accept Other Fish to Fry - |cMC_FRIENDLY_Drulzegar Skraghook|r |cff9a9a9a(Drulzegar Skraghook: the Slitherblade of Sar'theris Strand, on the way back from {area:599=Thunder Axe Fortress})|r
    .req nivel=32
    .goto 1443,25.69,68.16
    .accept 5381 >>Accept Hand of Iruxos - |cMC_FRIENDLY_Taiga Wisemane|r |cff9a9a9a(Taiga Wisemane: the Hand of Iruxos, at {area:599=Thunder Axe Fortress} later on this visit)|r
    .req nivel=32
step
    >>|cffffd100Aka'rai|r
    >>Aka'rai stands by the path out of {area:2408=Shadowprey Village}, on your way east: her Hatefury satyrs are at {area:603=Sargeron}, past {area:599=Thunder Axe Fortress} later on this visit.
    .goto 1443,25.31,67.17
    .accept 97265 >>Accept Hate the Hatefury - |cMC_FRIENDLY_Aka'rai|r
    .req nivel=28
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>East along the road to {area:597=Ghost Walker Post}; Gurda Wildmane stands beside Felgur Twocuts.
    .goto 1443,56.22,59.56
    .accept 93225 >>Accept Carved Centaur Totems - |cMC_FRIENDLY_Gurda Wildmane|r
    .req nivel=30;fechada=93224
    .goto 1443,56.17,59.49
    .accept 1366 >>Accept Centaur Bounty - |cMC_FRIENDLY_Felgur Twocuts|r |cff9a9a9a(Felgur Twocuts: his Centaur Bounty, from the same Maraudine as Gurda's totems)|r
    .req nivel=30;pre=1365
step
    >>|cffffd100{area:607=Valley of Spears}|r
    >>West of the post, the Maraudine centaurs hold the {area:607=Valley of Spears}; every Maraudine can drop a Carved Centaur Totem and an ear for Felgur Twocuts's Centaur Bounty. Stay with the Scouts and Wranglers (36-38) at the valley's eastern edge; the Maulers and Windchasers (38-39) a little further in are up to two over you at 37: pull them one at a time.
    .goto 1443,33,54
    .complete -93225,1 >>Collect |cMC_LOOT_Carved Centaur Totem|r (Maraudine Mauler, Maraudine Wrangler, Maraudine Windchaser)
    .goto 1443,35.11,82.45,40,0
    .goto 1443,35.3,89.7,40,0
    .goto 1443,40.3,89,40,0
    .goto 1443,38.7,96.2,40,0
    .goto 1443,65.4,76.5,40,0
    .goto 1443,67,74.4,40,0
    .goto 1443,66.4,70.9,40,0
    .goto 1443,68.6,70.9,40,0
    .complete -1366,1 >>Collect |cMC_LOOT_Centaur Ear|r (Gelkis Windchaser, Gelkis Outrunner, Kolkar Centaur)
step
    >>|cffffd100Melizza Brimbuzzle|r
    >>Melizza Brimbuzzle is held in the Maraudine camp at the valley's western end; free her and escort her out east of the valley. Careful: six centaurs attack during the escort, and you can't clear them beforehand: they appear only during the escort and come linked. In players' recordings 14 of 30 people who took it failed at least once. Bring a friend, or skip it if you are alone. Clearing the normal centaurs on the path before you start does help.
    .goto 1443,33.9,53.5
    .accept 6132 >>Accept Get Me Out of Here! - |cMC_FRIENDLY_Melizza Brimbuzzle|r
    .req nivel=34
    .complete -6132 >>Complete Get Me Out of Here!
step
    .se complete,6132
    >>|cffffd100Hornizz Brimbuzzle|r
    >>Hornizz Brimbuzzle waits at the goblin camp on the west side of the {area:596=Kodo Graveyard}.
    .goto 1443,47.72,61.76
    .turnin -6132 >>Turn in Get Me Out of Here! - |cMC_FRIENDLY_Hornizz Brimbuzzle|r
    .goto 1443,47.72,61.76
    .accept 6134 >>Accept Ghost-o-plasm Round Up - |cMC_FRIENDLY_Hornizz Brimbuzzle|r |cff9a9a9a(Hornizz Brimbuzzle: the ghost-o-plasm, after {area:602=Mannoroc Coven} at the end of this visit)|r
    .req nivel=34
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,56.22,59.56
    .turnin -93225 >>Turn in Carved Centaur Totems - |cMC_FRIENDLY_Gurda Wildmane|r
    .goto 1443,56.17,59.49
    .turnin -1366 >>Turn in Centaur Bounty - |cMC_FRIENDLY_Felgur Twocuts|r
step
    >>|cffffd100{area:599=Thunder Axe Fortress}|r
    >>North up the road to {area:599=Thunder Axe Fortress}. Clear the middle of the largest building, then use the Demon Pick on the red Hand of Iruxos Crystal there. A Demon Spirit (37) comes out: kill it for the Demon Box. The Burning Blade around it are well under you now.
    .goto 1443,55,26.7
    .complete -5381,1 >>Use |cMC_LOOT_Demon Pick|r |cff9a9a9a(Demon Pick, on the Hand of Iruxos Crystal)|r
    .use 14523
    .goto 1443,55,26.6
    .complete -5381,1 >>Collect |cMC_LOOT_Demon Box|r (Demon Spirit)
step
    >>|cffffd100{area:603=Sargeron}|r
    >>East from the fortress to {area:603=Sargeron}, the Hatefury satyrs' ruins in the north-east (32-33, well under you now): two of each kind.
    .goto 1443,72.81,19.83,40,0
    .goto 1443,73.3,23.4,40,0
    .goto 1443,77,28.5,40,0
    .goto 1443,78.9,23.5,40,0
    .goto 1443,78.69,19.8,36,0
    .goto 1443,79.86,17.66,36,0
    .goto 1443,73.7,12.2,40,0
    .complete -97265,1 >>Kill |cMC_ENEMY_Hatefury Trickster|r
    .goto 1443,72.6,18,39,0
    .goto 1443,74.4,22.7,29,0
    .goto 1443,74.9,16,17,0
    .goto 1443,76,19.9,15,0
    .goto 1443,77,16.75,15,0
    .goto 1443,74.8,12,40,0
    .goto 1443,77.7,23.9,40,0
    .goto 1443,79.02,15.81,24,0
    .complete -97265,2 >>Kill |cMC_ENEMY_Hatefury Hellcaller|r
    .goto 1443,70.1,15.6,40,0
    .goto 1443,72.65,17.06,25,0
    .goto 1443,72.7,13.2,40,0
    .goto 1443,76.5,16.9,40,0
    .goto 1443,79.3,16,40,0
    .goto 1443,78.47,21.9,40,0
    .goto 1443,76.5,23.2,40,0
    .goto 1443,76.1,27.1,40,0
    .complete -97265,3 >>Kill |cMC_ENEMY_Hatefury Shadowstalker|r
    .goto 1443,72.3,20.6,40,0
    .goto 1443,75.7,18.5,40,0
    .goto 1443,78,14.8,40,0
    .goto 1443,80.6,16.3,40,0
    .goto 1443,78.79,21.66,34,0
    .goto 1443,76.86,25.12,40,0
    .goto 1443,75,27,40,0
    .goto 1443,74.5,13.4,40,0
    .complete -97265,4 >>Kill |cMC_ENEMY_Hatefury Felsworn|r
    .goto 1443,72.6,17.4,40,0
    .goto 1443,74.9,23.5,40,0
    .goto 1443,76.19,29.33,36,0
    .goto 1443,79.1,20,40,0
    .goto 1443,78.31,16.51,40,0
    .goto 1443,73.7,10.4,40,0
    .complete -97265,5 >>Kill |cMC_ENEMY_Hatefury Rogue|r
step
    >>|cffffd100{area:598=Sar'theris Strand}|r
    >>West past the fortress to the coast at {area:598=Sar'theris Strand}: the Slitherblade Myrmidons, Naga and Sorceresses hold the beach. Pull them one at a time; the Sea Witches and Oracles (34-36) cast from range.
    .goto 1443,35.06,15.61,40,0
    .goto 1443,31.4,18.6,40,0
    .goto 1443,32.6,22.8,40,0
    .goto 1443,29.7,14,40,0
    .goto 1443,27.8,9,40,0
    .goto 1443,33.21,8.14,40,0
    .goto 1443,39.64,8.69,32,0
    .goto 1443,39.41,15.67,40,0
    .complete -6143,1 >>Kill |cMC_ENEMY_Slitherblade Myrmidon|r
    .goto 1443,36.7,21.2,26,0
    .goto 1443,36,23.3,40,0
    .goto 1443,38.5,21.3,18,0
    .goto 1443,38.5,23.7,15,0
    .goto 1443,35.5,27.2,24,0
    .goto 1443,41.7,19.4,20,0
    .complete -6143,2 >>Kill |cMC_ENEMY_Slitherblade Naga|r
    .goto 1443,31.42,22.13,8,0
    .goto 1443,31.57,17.02,8,0
    .goto 1443,32.94,23.32,8,0
    .goto 1443,35.91,28.84,8,0
    .goto 1443,36.05,24.78,8,0
    .goto 1443,38.97,20.12,8,0
    .complete -6143,3 >>Kill |cMC_ENEMY_Slitherblade Sorceress|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>South down the coast to Shadowprey: Aka'rai first, on the path into the village; Taiga Wisemane takes the box and sends you to {area:602=Mannoroc Coven} with it; Drulzegar Skraghook takes the naga.
    .goto 1443,25.31,67.17
    .turnin -97265 >>Turn in Hate the Hatefury - |cMC_FRIENDLY_Aka'rai|r
    .goto 1443,25.69,68.16
    .turnin -5381 >>Turn in Hand of Iruxos - |cMC_FRIENDLY_Taiga Wisemane|r
    .goto 1443,25.69,68.16
    .accept 5581 >>Accept Portals of the Legion - |cMC_FRIENDLY_Taiga Wisemane|r
    .req nivel=32;pre=5381
    .goto 1443,23.21,72.88
    .turnin -6143 >>Turn in Other Fish to Fry - |cMC_FRIENDLY_Drulzegar Skraghook|r
step
    >>|cffffd100Portals of the Legion|r
    >>Head east to {area:602=Mannoroc Coven}. With the Hand of Iruxos from Taiga Wisemane in your bags, open a demon portal's ring: a Demon Portal Guardian (38-39) comes out; kill it to close that portal. Six portals. Careful: Infernals, Doomguards and Burning Blade Summoners walk close by many portals and may join in; kill nearby mobs first or drag the guardian away, for example toward the coven's central lake.
    .complete -5581 >>Complete Portals of the Legion
step
    >>|cffffd100The {area:2657=Valley of Bones}|r
    >>South-east of the coven, the bone fields of the {area:2657=Valley of Bones}, where Undead Ravagers roam, at {zone:1443=Desolace}'s southern edge: keep south of the Magram's village on the way. Use the Crate of Ghost Magnets at the arrow to draw the Magrami Spectres (38-39): they come in numbers, so fight them with your back to the valley's edge. They drop the ghost-o-plasm.
    .goto 1443,64.4,91.7
    .complete -6134,1 >>Use |cMC_LOOT_Crate of Ghost Magnets|r
    .use 15848
    .goto 1443,64.4,91.7
    .complete -6134,1 >>Collect |cMC_LOOT_Ghost-o-plasm|r (Magrami Spectre)
step
    >>|cffffd100Hornizz Brimbuzzle|r
    >>North-west to the goblin camp on the west side of the {area:596=Kodo Graveyard}, back past {area:602=Mannoroc Coven}: keep west of the Magram's village.
    .goto 1443,47.72,61.76
    .turnin -6134 >>Turn in Ghost-o-plasm Round Up - |cMC_FRIENDLY_Hornizz Brimbuzzle|r
step
    >>|cffffd100Shadowprey|r
    >>Hearth to Shadowprey: your hearthstone is still bound there.
    .goto 1443,25.69,68.16
    .turnin -5581 >>Turn in Portals of the Legion - |cMC_FRIENDLY_Taiga Wisemane|r
step << Druid
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Fly from {area:2408=Shadowprey Village} to {area:1638=Thunder Bluff} and train with Turak Runetotem on {area:1639=Elder Rise}; fly on to {zone:1454=Orgrimmar} from there.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Train your class spells
step << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step << Druid
    >>|cffffd100Back to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    >>|cffffd100Belgrom Rockmaul|r
    >>Belgrom Rockmaul stands in the Valley of Honor.
    .goto 1454,75.11,34.13
    .turnin -1184 >>Turn in Parts of the Swarm - |cMC_FRIENDLY_Belgrom Rockmaul|r
step
    .se complete,2841
    >>|cffffd100Nogg|r
    >>Nogg's workshop is in the Valley of Honor beside Belgrom Rockmaul: hand in Rig Wars if you ran {area:133=Gnomeregan}.
    .goto 1454,75.85,25.49
    .turnin -2841 >>Turn in Rig Wars - |cMC_FRIENDLY_Nogg|r
    .req pronta=1
step << Hunter/Shaman
    >>|cffffd100{zone:1454=Orgrimmar} trainers|r
    >>Train while you are in the city; everyone else trains in the {zone:1458=Undercity}, next.
    .goto 1454,67.65,18.06 << Hunter
    .goto 1454,38.61,35.9 << Shaman
    .trainer >>Train your class spells
    >>The next guide takes the {zone:1458=Undercity} zeppelin from the tower outside the main gate.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/30-40/05-arathi-highlands
#levels 37-39
#name 37-39 {zone:1416=Alterac Mountains} & {zone:1417=Arathi Highlands}
#group Magrão Community
#next P:horde/30-40/06-badlands

step
    .se !zone,85
    .se !zone,1497
    >>|cffffd100Zeppelin to {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100{zone:1458=Undercity} trainers|r
    >>Train while you are in the {zone:1458=Undercity}: the trainers stand in the War Quarter, the Rogues' Quarter and the Magic Quarter (Paladins: Garen Largo).
    .goto 1458,85.92,15.46 << Warlock
    .goto 1458,85.07,14.36 << Mage
    .goto 1458,83.91,72.08 << Rogue
    .goto 1458,46.98,15.5 << Warrior
    .goto 1458,49.03,18.27 << Priest
    .goto 1458,47.36,15.24 << Paladin
    .trainer >>Train your class spells
step
    .se complete,97985
    >>|cffffd100Calder Gray|r
    >>Calder Gray stands in the Apothecarium.
    .goto 1458,49.03,70.18
    .turnin -97985 >>Turn in Thundering Hearts - |cMC_FRIENDLY_Calder Gray|r
step
    >>|cffffd100Fly to {area:272=Tarren Mill}|r
    >>Warriors, Paladins, Rogues, Priests, Mages and Warlocks (not Hunters, Shamans or Druids): Genavie Callow stands beside the flight master. The Dabyrie family's farm lies on the road east through Arathi later in this guide, and your level 40 training brings you back to this flight master from {area:340=Kargath}: she takes the heads then.
    .goto 1458,63.85,49.85 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .accept 1164 >>Accept To Steal From Thieves - |cMC_FRIENDLY_Genavie Callow|r |cff9a9a9a(Genavie Callow, beside the flight master)|r << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .req nivel=27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .fly Tarren Mill,272 >>Fly to {area:272=Tarren Mill}
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Krusk, Magus Wordeen Voidglare and Keeper Bel'varil are inside the inn; Tallow stands outside it.
    .goto 1424,63.21,20.69
    .accept 533 >>Accept Infiltration - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, inside)|r
    .req nivel=29;pre=498
    .goto 1424,61.5,20.81
    .accept 544 >>Accept Prison Break In - |cMC_FRIENDLY_Magus Wordeen Voidglare|r |cff9a9a9a(Magus Wordeen Voidglare, inside)|r
    .req nivel=30
    .goto 1424,61.5,20.81
    .accept 93680 >>Accept Key to the City - |cMC_FRIENDLY_Magus Wordeen Voidglare|r |cff9a9a9a(Magus Wordeen Voidglare: Key to the City, the Grimy Key is by the traitors)|r
    .req nivel=30
    .goto 1424,61.46,20.91
    .accept 556 >>Accept Stone Tokens - |cMC_FRIENDLY_Keeper Bel'varil|r |cff9a9a9a(Keeper Bel'varil, inside)|r
    .req nivel=30
    .goto 1424,61.76,19.63
    .accept 676 >>Accept The Hammer May Fall - |cMC_FRIENDLY_Tallow|r |cff9a9a9a(Tallow: for Drum Fel in {area:321=Hammerfall}, later in this guide)|r
    .req nivel=30;fechada=677
    .goto 1424,62.63,19.09
    .home 272 >>Set your Hearthstone: {area:272=Tarren Mill}
step
    .se onquest,533
    .se !complete,533
    >>|cffffd100Southshore Stout|r
    .goto 1424,62.63,19.09
    .collect 3703,1 >>Collect |cMC_LOOT_Southshore Stout|r (1) |cff9a9a9a(Southshore Stout, for Henchman Valik)|r
step
    .se onquest,533
    .se !complete,533
    >>|cffffd100Henchman Valik|r
    >>Follow the road north out of {area:272=Tarren Mill} into the Alterac foothills: Valik waits by the Syndicate camp. He offers his errand only while you carry Krusk's Infiltration: hand him the stout at once, and his reward is the Syndicate Missive Krusk wants. A missive from the Syndicate here does the same: with one in your bags the guide passes Valik.
    .goto 1416,57.1,69.41
    .accept 535 >>Accept Valik - |cMC_FRIENDLY_Henchman Valik|r
    .req nivel=29;pai=533
    .goto 1416,57.21,69.28
    .turnin -535 >>Turn in Valik - |cMC_FRIENDLY_Henchman Valik|r
step
    >>|cffffd100Syndicate missives|r
    >>Only if Valik's missive didn't come your way: the Syndicate Footpads and Thieves (32-34) around the camps west of the road carry missives too; about one in three drops one.
    .goto 1416,57.07,69.43,15,0
    .goto 1416,47.8,81.7,40,0
    .complete -533,1 >>Collect |cMC_LOOT_Syndicate Missive|r (Syndicate Thief, Syndicate Footpad)
step
    >>|cffffd100{zone:1416=Alterac Mountains}|r
    >>West along the foot of the hills, south of the road: a Kirin Tor Guard (55) walks that road from the north-east down into the traitors' camp.
    .goto 1416,22,93.5,20
step
    >>|cffffd100The {area:279=Dalaran} crater|r
    >>From the south, walk up into the camp below the violet dome of {area:279=Dalaran}. Ricter, Alina and Dermot (33-34) stand together in the camp, Kegan Darkmar (35) a little west of them; each carries one Bloodstone piece. The Shield Guards and Theurgists (31-33) around them drop the Worn Stone Tokens: the ones on the camp's west side are furthest from the Guard's road.
    .goto 1416,19.3,91.5
    .complete -544,1 >>Collect |cMC_LOOT_Bloodstone Wedge|r (Dermot)
    .goto 1416,19.5,90
    .complete -544,2 >>Collect |cMC_LOOT_Bloodstone Marble|r (Ricter)
    .goto 1416,19.6,90.9
    .complete -544,3 >>Collect |cMC_LOOT_Bloodstone Shard|r (Alina)
    .goto 1416,16.8,89.4
    .complete -544,4 >>Collect |cMC_LOOT_Bloodstone Oval|r (Kegan Darkmar)
    .goto 1416,16.4,89.3
    .complete -93680,1 >>Collect |cMC_LOOT_Grimy Key|r (Warden's Footlocker) |cff9a9a9a(Grimy Key: an object to loot, by the traitors)|r
    .goto 1416,17.7,83.6,40,0
    .goto 1416,20.1,88.4,40,0
    .goto 1416,20.5,91.4,40,0
    .complete -556,1 >>Collect |cMC_LOOT_Worn Stone Token|r (Dalaran Shield Guard, Warden Belamoore, Dalaran Theurgist) |cff9a9a9a(Worn Stone Tokens, from the Shield Guards and Theurgists on the camp's west side)|r
step
    >>|cffffd100{zone:1424=Hillsbrad Foothills}|r
    .goto 1424,61.5,20.9,20
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Back east along the foothills to {area:272=Tarren Mill}: everything from the first loop is handed in inside the inn.
    .goto 1424,63.07,20.63
    .turnin -533 >>Turn in Infiltration - |cMC_FRIENDLY_Krusk|r
    .goto 1424,63.07,20.63
    .accept 503 >>Accept Gol'dir - |cMC_FRIENDLY_Krusk|r
    .req nivel=29;pre=533
    .goto 1424,61.46,20.91
    .turnin -556 >>Turn in Stone Tokens - |cMC_FRIENDLY_Keeper Bel'varil|r
    .goto 1424,61.46,20.91
    .accept 557 >>Accept Bracers of Binding - |cMC_FRIENDLY_Keeper Bel'varil|r
    .req nivel=30;pre=556
    .goto 1424,61.5,20.81
    .turnin -544 >>Turn in Prison Break In - |cMC_FRIENDLY_Magus Wordeen Voidglare|r
    .goto 1424,61.5,20.81
    .turnin -93680 >>Turn in Key to the City - |cMC_FRIENDLY_Magus Wordeen Voidglare|r
    .goto 1424,61.5,20.81
    .accept 545 >>Accept Dalaran Patrols - |cMC_FRIENDLY_Magus Wordeen Voidglare|r
    .req nivel=30;todas=544+93680
step
    .se onquest,503
    >>|cffffd100{zone:1416=Alterac Mountains}|r
    .goto 1416,60,43.7,20
step
    >>|cffffd100Gol'dir|r
    >>Head north up the road past Valik's camp to {area:280=Strahnbrad}, the Syndicate-held village (35-37). Jailor Borhuin carries the Rusted Iron Key; Gol'dir sits in a cage in the house on the north side. Careful: Stealthed Syndicate spies roam {area:280=Strahnbrad}, and the buildings hold many Syndicate mobs, mages among them.
    .goto 1416,60.4,43.8
    .complete -503,1 >>Collect |cMC_LOOT_Rusted Iron Key|r (Jailor Borhuin) |cff9a9a9a(Inside)|r
    .goto 1416,60.6,43.8
    .complete -503 >>Complete Gol'dir |cff9a9a9a(Find where Gol'dir is held, on the top floor)|r
    .goto 1416,59.95,43.87
    .turnin -503 >>Turn in Gol'dir
    .goto 1416,59.95,43.87
    .accept 506 >>Accept Blackmoore's Legacy
    .req nivel=29;pre=503
    >>Krusk will offer Lord Aliden Perenolde (41, in his manor far up {area:1339=Lordamere Lake}) for this: leave it, he is over your level.
step
    >>|cffffd100{area:17707=Old Dalaran Ruins}: kill these as you meet them|r
    >>From {area:280=Strahnbrad} follow the road south-west to {area:1357=Gallows' Corner} and on west to the ruins north of the {area:279=Dalaran} crater, along the lake shore. The Dalaran Summoners lead Elemental Slaves; the bracers drop from the slaves. Careful: Arcane Sentries (55, elite) and Kirin Tor Guards (55) guard the dome itself and attack the Horde: work the ruins' outer edge and don't go up to the dome.
    .goto 1416,22.4,58.6
    .complete -545,2 >>Kill |cMC_ENEMY_Elemental Slave|r
    .goto 1416,21.6,61.9,15,0
    .goto 1416,24.1,57.7,40,0
    .goto 1416,21.6,53.7,40,0
    .goto 1416,24.5,52.4,40,0
    .complete -557,1 >>Collect |cMC_LOOT_Bracers of Earth Binding|r (Elemental Slave)
    .goto 1416,22,57.9,15,0
    .goto 1416,24.3,56.7,40,0
    .goto 1416,25.5,60.5,34,0
    .complete -545,1 >>Kill |cMC_ENEMY_Dalaran Summoner|r
step
    >>|cffffd100Back to {area:272=Tarren Mill}|r
    >>Hearth back to {area:272=Tarren Mill} (your hearthstone is bound there), or walk back south-east along the road out of Alterac.
    .goto 1424,61.5,20.9,20
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Hearth back to {area:272=Tarren Mill}: your hearthstone is bound there.
    .goto 1424,63.07,20.63
    .turnin -506 >>Turn in Blackmoore's Legacy - |cMC_FRIENDLY_Krusk|r
    .goto 1424,61.46,20.91
    .turnin -557 >>Turn in Bracers of Binding - |cMC_FRIENDLY_Keeper Bel'varil|r
    .goto 1424,61.5,20.81
    .turnin -545 >>Turn in Dalaran Patrols - |cMC_FRIENDLY_Magus Wordeen Voidglare|r
    >>The magus offers a dungeon errand next: leave it.
step
    >>|cffffd100{area:1057=Thoradin's Wall}|r
    .goto 1417,32.6,40.4,20
step
    >>|cffffd100Boulderfist camp|r
    >>Head east out of {area:272=Tarren Mill} through {area:1057=Thoradin's Wall} and follow the road east. The Boulderfist Ogres and Enforcers (32-34) camp south of the road, south of {area:313=Northfold Manor}; the Enforcers stay in the cave there.
    .goto 1417,32.6,40.4,31,0
    .goto 1417,35.9,43.3,40,0
    .goto 1417,31.1,46.7,35,0
    .goto 1417,36.7,46.8,37,0
    .goto 1417,33.6,48.8,40,0
    .complete -676,1 >>Kill |cMC_ENEMY_Boulderfist Ogre|r
    .goto 1417,32.82,43.14
    .complete -676,2 >>Kill |cMC_ENEMY_Boulderfist Enforcer|r |cff9a9a9a(Below ground)|r
step
    >>|cffffd100The Shards of Myzrael|r
    >>Follow the road east. The violet shards glow just off the road a short way west of {area:321=Hammerfall}.
    .goto 1417,62.32,33.75
    .turnin -635 >>Turn in Crystal in the Mountains - |cMC_FRIENDLY_Shards of Myzrael|r
    .req pronta=1
    .goto 1417,62.32,33.75
    .accept 642 >>Accept The Princess Trapped - |cMC_FRIENDLY_Shards of Myzrael|r
    .req nivel=30
step
    >>|cffffd100{area:321=Hammerfall}|r
    >>The orc stronghold at the eastern end of the road. Urda, the wind rider master, stands by the gate. Rutherford Twing offers the Defiler's Basic Care Package only once you are Friendly with the Defilers ({zone:1461=Arathi Basin}): skip it if he doesn't offer it.
    .goto 1417,72.57,33.91
    .accept 655 >>Accept Hammerfall - |cMC_FRIENDLY_Gor'mul|r |cff9a9a9a(Gor'mul, by the gate)|r
    .req nivel=29
    .goto 1417,72.94,32.64
    .fp Hammerfall,17 >>Learn the flight path: {area:321=Hammerfall} - |cMC_FRIENDLY_Urda|r
    .goto 1417,73.27,29.73
    .turnin -8263 >>Turn in Defiler's Basic Care Package - |cMC_FRIENDLY_Rutherford Twing|r
    .req pronta=1
    .goto 1417,73.73,33.82
    .turnin -638 >>Turn in Trollbane - |cMC_FRIENDLY_Zengu|r
    .goto 1417,74.13,33.8
    .turnin -676 >>Turn in The Hammer May Fall - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,74.13,33.8
    .accept 677 >>Accept Call to Arms - |cMC_FRIENDLY_Drum Fel|r
    .req nivel=30
    .goto 1417,74.57,36.27
    .turnin -655 >>Turn in Hammerfall
    .goto 1417,74.57,36.27
    .accept 672 >>Accept Raising Spirits
    .req nivel=29;pre=655
    .goto 1417,73.27,36.88
    .accept 97539 >>Accept Silky Sutures - |cMC_FRIENDLY_Doctor Gregory Victor|r
    .req nivel=30
step
    .se group
    >>|cffffd100Stromgarde quests for a group|r
    >>Zengu's Sigil of Strom drops from the elite Syndicate (35-38) in Stromgarde's ruins, the west of the highlands. Great XP if you have a group for it: the route passes Stromgarde on its way to the inner circle.
    .goto 1417,73.73,33.82
    .accept 639 >>Accept Sigil of Strom - |cMC_FRIENDLY_Zengu|r
    .req nivel=32
step
    >>|cffffd100{area:318=Drywhisker Gorge}|r
    >>North-east of Hammerfall the Drywhisker kobolds mine the gorge; the Kobolds at the mouth and the Diggers and Surveyors deeper in all drop the Motes of Myzrael. Careful: Every kobold type runs off for help when low on health (Kobolds at 30%, Surveyors and Diggers at 15%), which can pull more of them.
    .goto 1417,78.4,35.6,40,0
    .goto 1417,79.5,33.1,15,0
    .goto 1417,82.4,36.8,40,0
    .goto 1417,84.3,33.3,40,0
    .goto 1417,84.8,30.5,40,0
    .goto 1417,86.5,30.9,26,0
    .goto 1417,78.9,40.6,40,0
    .goto 1417,76.6,43.7,33,0
    .complete -642,1 >>Collect |cMC_LOOT_Mote of Myzrael|r (Drywhisker Kobold, Drywhisker Digger, Drywhisker Surveyor)
step
    >>|cffffd100Iridescent Shards|r
    >>The Iridescent Shards lie at the far end of the gorge.
    .goto 1417,84.19,31.02
    .turnin -642 >>Turn in The Princess Trapped - |cMC_FRIENDLY_Iridescent Shards|r
    .goto 1417,84.19,31.02
    .accept 651 >>Accept Stones of Binding - |cMC_FRIENDLY_Iridescent Shards|r
    .req nivel=30;pre=642
step
    >>|cffffd100The Stone of East Binding|r
    >>Each Circle of Binding is a ring of standing stones; the key sits on the stone at its heart. The eastern circle is on the hills north-west of {area:321=Hammerfall}. Careful: Each center stone is guarded by around three elementals near level 39 that attack together if you click the stone without clearing them: Burning Exiles at West, Thundering Exiles at Outer, Cresting Exiles at East.
    .goto 1417,66.56,29.65,8,0
    .goto 1417,66.72,29.93,8,0
    .goto 1417,66.87,29.65,8,0
    .complete -651,2 >>Collect |cMC_LOOT_Cresting Key|r (Stone of East Binding)
step
    >>|cffffd100{area:317=Witherbark Village}|r
    >>South of Hammerfall, the Witherbark trolls hold the village in the hills. Axe Throwers guard the outer huts; the Witch Doctors and Headhunters hold the heart of the village. Careful: All three troll types flee for help at 15% health, which can pull more trolls from the nearby camps.
    .goto 1417,72.3,63.7,23,0
    .goto 1417,70.8,68.3,40,0
    .goto 1417,69.3,72.4,32,0
    .goto 1417,67.1,70.2,15,0
    .goto 1417,64.3,69,15,0
    .goto 1417,63,72.4,26,0
    .goto 1417,59.9,71.6,15,0
    .goto 1417,68.9,78,40,0
    .complete -677,2 >>Kill |cMC_ENEMY_Witherbark Headhunter|r
    .goto 1417,71.2,60.1,40,0
    .goto 1417,73.2,60.3,40,0
    .goto 1417,73.19,64.77,27,0
    .goto 1417,68.2,60.7,40,0
    .goto 1417,66.3,63.5,40,0
    .goto 1417,65.3,67.6,40,0
    .goto 1417,63.3,67.9,40,0
    .goto 1417,61.14,72.26,40,0
    .complete -677,1 >>Kill |cMC_ENEMY_Witherbark Axe Thrower|r
    .goto 1417,72.2,64,40,0
    .goto 1417,70.4,68.4,40,0
    .goto 1417,66.4,63.8,40,0
    .goto 1417,64.2,68.4,40,0
    .goto 1417,65.3,72.5,40,0
    .goto 1417,61.31,71.41,31,0
    .goto 1417,68.5,79.2,40,0
    .goto 1417,31.6,44.6,40,0
    .complete -677,3 >>Kill |cMC_ENEMY_Witherbark Witch Doctor|r
step
    >>|cffffd100Highland raptors and Plains Creepers|r
    >>On the way back north, Highland Striders roam the hills all around {area:321=Hammerfall} and drop the eyes, and south of it the Plains Creepers (32-33) spin their webs in the grass; they carry the spidersilk.
    .goto 1417,67.1,56.3,40,0
    .goto 1417,69.4,50.7,40,0
    .goto 1417,64,50.5,40,0
    .goto 1417,62.5,45.6,40,0
    .goto 1417,65.2,45.1,40,0
    .goto 1417,64.9,41.2,40,0
    .goto 1417,65.7,37.2,40,0
    .goto 1417,67.2,34.1,40,0
    .complete -672,1 >>Collect |cMC_LOOT_Highland Raptor Eye|r (Highland Strider, Highland Thrasher)
    .goto 1417,69.84,48.62,40,0
    .goto 1417,69,55.08,40,0
    .complete -97539,1 >>Collect |cMC_LOOT_Surgical Spidersilk|r (Plains Creeper, Giant Plains Creeper) |cff9a9a9a(Surgical Spidersilk, from Plains Creepers)|r
step
    >>|cffffd100{area:321=Hammerfall}|r
    >>Back north to {area:321=Hammerfall}: the doctor stands at the south gate.
    .goto 1417,73.27,36.88
    .turnin -97539 >>Turn in Silky Sutures - |cMC_FRIENDLY_Doctor Gregory Victor|r
    .goto 1417,73.27,36.88
    .accept 92519 >>Accept Ward Restocking - |cMC_FRIENDLY_Doctor Gregory Victor|r |cff9a9a9a(Doctor Gregory Victor, at the south gate)|r
    .req nivel=30;pre=97539
    .goto 1417,74.57,36.27
    .turnin -672 >>Turn in Raising Spirits
    .goto 1417,74.57,36.27
    .accept 674 >>Accept Raising Spirits
    .req nivel=29;pre=672
    .goto 1417,72.57,33.91
    .turnin -674 >>Turn in Raising Spirits - |cMC_FRIENDLY_Gor'mul|r
    .goto 1417,72.57,33.91
    .accept 675 >>Accept Raising Spirits - |cMC_FRIENDLY_Gor'mul|r
    .req nivel=29;pre=674
    .goto 1417,74.57,36.27
    .turnin -675 >>Turn in Raising Spirits
    .goto 1417,74.57,36.27
    .accept 701 >>Accept Guile of the Raptor
    .req nivel=29;pre=675
    .goto 1417,74.13,33.8
    .turnin -677 >>Turn in Call to Arms - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,74.13,33.8
    .accept 678 >>Accept Call to Arms - |cMC_FRIENDLY_Drum Fel|r
    .req nivel=30;pre=677
step
    >>|cffffd100{area:316=Boulderfist Hall}|r
    >>The Boulderfist Brutes camp outside the ogres' hall, far south-west of {area:321=Hammerfall}; the Magus stand among them. Pull them one at a time.
    .goto 1417,54.8,73.3,19,0
    .goto 1417,53,74.2,40,0
    .goto 1417,54.6,79.6,36,0
    .goto 1417,50.7,77.9,40,0
    .complete -678,1 >>Kill |cMC_ENEMY_Boulderfist Brute|r
    .goto 1417,54.1,71.8,15,0
    .goto 1417,52.1,75.8,40,0
    .goto 1417,54.2,79.7,40,0
    .complete -678,2 >>Kill |cMC_ENEMY_Boulderfist Magus|r
step
    >>|cffffd100Fleshstalker raptors|r
    >>Highland Fleshstalkers (36-37) hunt the southern highlands, a pack north of {area:316=Boulderfist Hall} and another on the plain to its west. Pull them one at a time.
    .goto 1417,54,68,40,0
    .goto 1417,54,64.6,40,0
    .goto 1417,51,64.3,40,0
    .goto 1417,50.7,68.8,40,0
    .goto 1417,47.6,75.2,40,0
    .goto 1417,46.1,77.7,40,0
    .goto 1417,47.8,81.6,40,0
    .complete -701,1 >>Collect |cMC_LOOT_Raptor Heart|r (Highland Fleshstalker)
step
    >>|cffffd100Go'shek Farm|r
    >>Apothecary Jorell's lab shack stands at Go'shek Farm, north-east of the raptors' plain on the way back to {area:321=Hammerfall}; the case of Packaged Tonics is inside.
    .goto 1417,60.04,59.05,8,0
    .goto 1417,60.06,58.56,8,0
    .goto 1417,60.28,58.87,8,0
    .complete -92519,1 >>Collect |cMC_LOOT_Packaged Tonics|r (Packaged Tonics)
step
    >>|cffffd100Back to {area:321=Hammerfall}|r
    >>Back north-east to {area:321=Hammerfall}.
    .goto 1417,73.27,36.88
    .turnin -92519 >>Turn in Ward Restocking - |cMC_FRIENDLY_Doctor Gregory Victor|r
    .goto 1417,74.57,36.27
    .turnin -701 >>Turn in Guile of the Raptor
    .goto 1417,74.57,36.27
    .accept 702 >>Accept Guile of the Raptor
    .req nivel=29;pre=701
    .goto 1417,74.13,33.8
    .turnin -678 >>Turn in Call to Arms - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,72.57,33.91
    .turnin -702 >>Turn in Guile of the Raptor - |cMC_FRIENDLY_Gor'mul|r
    .goto 1417,72.57,33.91
    .accept 847 >>Accept Guile of the Raptor - |cMC_FRIENDLY_Gor'mul|r
    .req nivel=29;pre=702
    .goto 1417,74.57,36.27
    .turnin -847 >>Turn in Guile of the Raptor
    .goto 1417,72.47,33.48
    .vendor >>Sell your junk
step
    .se group
    >>|cffffd100Boulderfist quests for a group|r
    >>Drum Fel's next Call to Arms and Korin Fel's The Real Threat are the elite ogres (38-40) in Stromgarde's ogre quarter, on the same group trip as the Sigil.
    .goto 1417,74.13,33.8
    .accept 679 >>Accept Call to Arms - |cMC_FRIENDLY_Drum Fel|r
    .req nivel=30;pre=678
    .goto 1417,73.96,33.05
    .accept 680 >>Accept The Real Threat - |cMC_FRIENDLY_Korin Fel|r |cff9a9a9a(Korin Fel, beside him)|r
    .req nivel=30;pre=678
step
    >>|cffffd100The Stone of Outer Binding|r
    >>Head west; the outer circle stands in the middle of the highlands.
    .goto 1417,51.89,50.68,8,0
    .goto 1417,52.1,50.93,8,0
    .goto 1417,52.18,50.59,8,0
    .complete -651,3 >>Collect |cMC_LOOT_Thundering Key|r (Stone of Outer Binding)
step
    >>|cffffd100{area:334=Circle of West Binding}|r
    >>The western circle is near {area:1057=Thoradin's Wall}, north-west of the outer one.
    .goto 1417,25.29,30.19,8,0
    .goto 1417,25.47,29.88,8,0
    .goto 1417,25.6,30.17,8,0
    .complete -651,1 >>Collect |cMC_LOOT_Burning Key|r (Stone of West Binding)
step
    >>|cffffd100The Stone of Inner Binding|r
    >>The inner circle lies south of the western circle, east of Stromgarde.
    .goto 1417,36.24,57.16
    .turnin -651 >>Turn in Stones of Binding - |cMC_FRIENDLY_Stone of Inner Binding|r
    >>The stone's next task needs Fozruk, a level 42 elite who roams west of {area:321=Hammerfall}: leave it.
step
    .se onquest,639+679+680
    >>|cffffd100Stromgarde|r
    >>West of the inner circle, Stromgarde's ruins: the Syndicate hold the east half (the Sigil drops from their Conjurors, Prowlers and Magi), the Boulderfist the west half by the {area:325=Tower of Arathor} (Or'Kalar waits in one of the roofless houses beside it).
    .goto 1417,27.3,63.8
    .complete -639,1 >>Collect |cMC_LOOT_Sigil of Strom|r (Syndicate Prowler, Syndicate Magus, Syndicate Conjuror)
    .goto 1417,20,67.4
    .complete -679,1 >>Kill |cMC_ENEMY_Boulderfist Shaman|r
    .goto 1417,19,67.8
    .complete -679,2 >>Kill |cMC_ENEMY_Boulderfist Lord|r
    .goto 1417,19.5,67.2
    .complete -680,1 >>Collect |cMC_LOOT_Or'Kalar's Head|r (Or'Kalar)
step
    >>|cffffd100{area:327=Faldir's Cove}|r
    >>Head south to the goblins' cove on the southern coast. Lolo the Lookout keeps watch on the cliff above it.
    .goto 1417,31.64,82.66
    .accept 663 >>Accept Land Ho! - |cMC_FRIENDLY_Lolo the Lookout|r
    .req nivel=35
    .goto 1417,32.15,81.45
    .turnin -663 >>Turn in Land Ho!
    .goto 1417,32.68,81.41
    .accept 662 >>Accept Deep Sea Salvage
    .req nivel=35;pre=663
    .goto 1417,33.86,80.74
    .accept 664 >>Accept Drowned Sorrows
    .req nivel=35;pre=663
    .goto 1417,33.78,80.62
    .accept 665 >>Accept Sunken Treasure - |cMC_FRIENDLY_Professor Phizzlethorpe|r
    .req nivel=35;pre=663
step
    >>|cffffd100Professor Phizzlethorpe|r
    >>Escort the professor up the hill to the cave above the cove and guard him while he works. Two level 40 water elementals ambush him there, and they are immune to frost. Hold them at the cave mouth, away from him: if the fight happens inside the cave, he joins in instead of working and more elementals keep coming.
    .complete -665 >>Complete Sunken Treasure
step
    >>|cffffd100Doctor Draxlegauge|r
    .goto 1417,33.74,80.51
    .turnin -665 >>Turn in Sunken Treasure - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .goto 1417,33.74,80.51
    .accept 666 >>Accept Sunken Treasure - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .req nivel=35;pre=665
step
    >>|cffffd100{area:328=The Drowned Reef}: kill these as you meet them|r
    >>Careful: west of the cove the Daggerspine Raiders and Sorceresses (38-40) stand close together on the shore: pull them one at a time. The two wrecks lie in the shallows off it, the charts and logs inside them; the gems lie on the sea floor around the wrecks. Careful: the charts and logs lie deep inside the wrecks: watch your breath bar and come up between them; a water breathing potion makes it easy.
    .goto 1417,23.8,85.7,40,0
    .goto 1417,25.1,89.2,40,0
    .goto 1417,22.4,89.6,40,0
    .goto 1417,20.6,85.6,40,0
    .goto 1417,17.6,89.3,31,0
    .complete -664,1 >>Kill |cMC_ENEMY_Daggerspine Raider|r |cff9a9a9a(Underwater)|r
    .goto 1417,23.7,85.1,40,0
    .goto 1417,24.3,88.9,40,0
    .goto 1417,22.1,90.6,40,0
    .goto 1417,20.07,85.96,39,0
    .goto 1417,17.69,88.83,15,0
    .complete -666,1 >>Collect |cMC_LOOT_Elven Gem|r (Calcified Elven Gem) |cff9a9a9a(Underwater)|r
    .goto 1417,22.2,84.5,40,0
    .goto 1417,22.8,89.8,36,0
    .goto 1417,18.2,87,15,0
    .complete -664,2 >>Kill |cMC_ENEMY_Daggerspine Sorceress|r |cff9a9a9a(Underwater)|r
    .goto 1417,23.35,85.16,8,0
    .goto 1417,23.53,84.9,8,0
    .complete -662,2 >>Collect |cMC_LOOT_Maiden's Folly Log|r (Maiden's Folly Log) |cff9a9a9a(Underwater)|r
    .goto 1417,22.89,84.6,8,0
    .goto 1417,23.01,84.27,8,0
    .complete -662,1 >>Collect |cMC_LOOT_Maiden's Folly Charts|r (Maiden's Folly Charts) |cff9a9a9a(Underwater)|r
    .goto 1417,20.57,84.97
    .complete -662,4 >>Collect |cMC_LOOT_Spirit of Silverpine Log|r (Spirit of Silverpine Log) |cff9a9a9a(Underwater)|r
    .goto 1417,20.3,85.52
    .complete -662,3 >>Collect |cMC_LOOT_Spirit of Silverpine Charts|r (Spirit of Silverpine Charts) |cff9a9a9a(Underwater)|r
step
    >>|cffffd100{area:327=Faldir's Cove}|r
    .goto 1417,32.68,81.41
    .turnin -662 >>Turn in Deep Sea Salvage
    .goto 1417,33.86,80.74
    .turnin -664 >>Turn in Drowned Sorrows
    .goto 1417,33.74,80.51
    .turnin -666 >>Turn in Sunken Treasure - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .goto 1417,33.74,80.51
    .accept 668 >>Accept Sunken Treasure - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .req nivel=35;pre=666
    .goto 1417,32.15,81.45
    .turnin -668 >>Turn in Sunken Treasure
    .goto 1417,32.15,81.45
    .accept 669 >>Accept Sunken Treasure |cff9a9a9a(for Fleet Master Seahorn in {area:35=Booty Bay}, around level 41)|r
    .req nivel=35;pre=668
    >>The next guide crosses the {area:880=Thandol Span} into the {zone:1437=Wetlands} and heads for the {zone:1418=Badlands}.
step
    .se onquest,639+679+680
    >>|cffffd100Back to {area:321=Hammerfall}|r
    >>Only if you ran Stromgarde with a group: back to {area:321=Hammerfall} for its hand-ins, then on to the {area:880=Thandol Span}.
    .goto 1417,73.73,33.82
    .turnin -639 >>Turn in Sigil of Strom - |cMC_FRIENDLY_Zengu|r
    .goto 1417,74.13,33.8
    .turnin -679 >>Turn in Call to Arms - |cMC_FRIENDLY_Drum Fel|r
    .goto 1417,73.96,33.05
    .turnin -680 >>Turn in The Real Threat - |cMC_FRIENDLY_Korin Fel|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/30-40/06-badlands
#levels 38-39
#name 38-39 {zone:1418=Badlands}
#group Magrão Community
#next P:horde/40-50/01-stranglethorn-vale

step
    >>|cffffd100Into the {zone:1418=Badlands}|r
    >>Head for the Thandol Span, the great bridge at Arathi's southern edge, cross it and follow the road south through the {zone:1437=Wetlands} to the Dun Algaz tunnel into {zone:1432=Loch Modan}. {area:144=Thelsamar}, the dwarf town on the road in the middle of {zone:1432=Loch Modan}, has guards who attack the Horde: leave the road before it and pass the town on the hills to its west.
    .goto 1418,42.3,52.8,20
step
    >>|cffffd100{area:1877=Valley of Fangs}|r
    .goto 1418,42.4,52.68
    .turnin -1106 >>Turn in Martek the Exiled - |cMC_FRIENDLY_Martek the Exiled|r
    .goto 1418,42.4,52.68
    .accept 1108 >>Accept Indurium - |cMC_FRIENDLY_Martek the Exiled|r
    .req nivel=28;pre=1106
    .goto 1418,42.37,52.62
    .accept 703 >>Accept Barbecued Buzzard Wings - |cMC_FRIENDLY_Rigglefuzz|r
    .req nivel=33
step
    .se has,4611,9
    >>|cffffd100Rigglefuzz: Pearl Diving|r
    >>Rigglefuzz buys nine Blue Pearls (Giant Clams on the sea floor, or the Auction House): this step shows only when you carry them.
    .goto 1418,42.17,52.87
    .turnin -705 >>Turn in Pearl Diving - |cMC_FRIENDLY_Rigglefuzz|r
    .req pronta=1
step
    >>|cffffd100{area:1878=The Dustbowl}|r
    >>Head west along the road towards {area:340=Kargath}; Lotwil Veriatus's camp sits in the {area:1878=The Dustbowl} halfway there.
    .goto 1418,26.05,45.76
    .accept 710 >>Accept Study of the Elements: Rock - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req nivel=35
step
    .se has,3829,1
    >>|cffffd100Lotwil Veriatus: Coolant Heads Prevail|r
    >>Lotwil Veriatus wants a Frost Oil (Alchemy or the Auction House): this step shows only when you carry one.
    .goto 1418,25.67,44.88
    .turnin -713 >>Turn in Coolant Heads Prevail - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req pronta=1
step
    .se turnedin,713
    .se has,4389,1
    >>|cffffd100Lotwil Veriatus: Gyro... What?|r
    >>Then a Gyrochronatom (Engineering, or the engineering supply vendors): this step shows only when you carry one.
    .goto 1418,25.67,44.88
    .turnin -714 >>Turn in Gyro... What? - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req pronta=1
step
    .se turnedin,714
    .se has,929,1
    .se has,3823,1
    >>|cffffd100Lucien Tosselwrench: Liquid Stone|r
    >>Lucien, beside Lotwil Veriatus, wants a Healing Potion and a Lesser Invisibility Potion (Alchemy or the Auction House): this step shows only when you carry both.
    .goto 1418,25.79,44.33
    .turnin -715 >>Turn in Liquid Stone - |cMC_FRIENDLY_Lucien Tosselwrench|r
    .req pronta=1
step
    >>|cffffd100{area:340=Kargath}|r
    >>{area:340=Kargath} is the Horde fortress built into the cliffs at the zone's western edge. Neeka Bloodscar stands on {area:340=Kargath}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart.
    .goto 1418,4.08,44.59
    .fp Kargath,21 >>Learn the flight path: {area:340=Kargath}
    .goto 1418,6.41,47.05
    .accept 1419 >>Accept Coyote Thieves - |cMC_FRIENDLY_Neeka Bloodscar|r
    .req nivel=30
    .goto 1418,6.41,47.05
    .accept 1420 >>Accept Report to Helgrum - |cMC_FRIENDLY_Neeka Bloodscar|r |cff9a9a9a(for Helgrum in {area:75=Stonard}, around level 42)|r
    .req nivel=30
    .goto 1418,2.43,46.19
    .accept 2258 >>Accept Badlands Reagent Run - |cMC_FRIENDLY_Jarkal Mossmeld|r |cff9a9a9a(Jarkal Mossmeld, inside)|r
    .req nivel=36
    .goto 1418,4.9,94.7
    .vendor >>Sell your junk
step
    >>|cffffd100Lesser Rock Elementals|r
    >>The small elementals drift across the flats between {area:340=Kargath} and Lotwil Veriatus's camp, on the road back east. Every rock elemental in the zone can drop Jarkal Mossmeld's Rock Elemental Shards.
    .goto 1418,14.5,38.8,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,21.9,46.1,40,0
    .complete -710,1 >>Collect |cMC_LOOT_Small Stone Shard|r (Lesser Rock Elemental)
    .goto 1418,13.7,39.7,40,0
    .goto 1418,14.7,35.2,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,21.9,46.1,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .complete -2258,3 >>Collect |cMC_LOOT_Rock Elemental Shard|r (Lesser Rock Elemental, Rock Elemental)
step
    >>|cffffd100Lotwil Veriatus|r
    .goto 1418,25.67,44.88
    .turnin -710 >>Turn in Study of the Elements: Rock - |cMC_FRIENDLY_Lotwil Veriatus|r
    .goto 1418,25.67,44.88
    .accept 711 >>Accept Study of the Elements: Rock - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req nivel=35;pre=710
step
    >>|cffffd100{zone:1418=Badlands}: kill these as you meet them|r
    >>The Elder Crag Coyotes and Giant Buzzards roam the basin south of the {area:1878=The Dustbowl}. Coyotes drop both the jawbones and the fangs; the Giant Buzzards drop the gizzards. Careful: Malevolent Mirages (42, elite) drift across the {zone:1418=Badlands}: give them a wide berth. Careful: the Giant Buzzards are 39-41, and the 41s are two over you at 39: pick the 39s and 40s and pull them one at a time.
    .goto 1418,28.3,47.6,40,0
    .goto 1418,25.9,54.5,40,0
    .goto 1418,23.3,51.6,40,0
    .goto 1418,22.4,57.5,40,0
    .goto 1418,18.8,53.9,40,0
    .goto 1418,16.9,65.7,40,0
    .goto 1418,13.3,67.1,40,0
    .goto 1418,11.4,64.4,40,0
    .complete -1419,1 >>Collect |cMC_LOOT_Coyote Jawbone|r (Elder Crag Coyote, Crag Coyote, Feral Crag Coyote)
    .goto 1418,28.3,47.6,40,0
    .goto 1418,25.9,54.5,40,0
    .goto 1418,23.3,51.6,40,0
    .goto 1418,22.4,57.5,40,0
    .goto 1418,18.8,53.9,40,0
    .goto 1418,16.9,65.7,40,0
    .goto 1418,13.3,67.1,40,0
    .goto 1418,11.4,64.4,40,0
    .complete -2258,2 >>Collect |cMC_LOOT_Crag Coyote Fang|r (Elder Crag Coyote, Crag Coyote, Feral Crag Coyote)
    .goto 1418,35.2,63.18,40,0
    .goto 1418,30.43,66.21,40,0
    .goto 1418,23.99,72.97,40,0
    .goto 1418,19.88,78.39,40,0
    .goto 1418,12.78,68.85,40,0
    .goto 1418,16.09,60.06,33,0
    .goto 1418,18.08,49.3,40,0
    .complete -2258,1 >>Collect |cMC_LOOT_Buzzard Gizzard|r (Wayward Buzzard)
step
    >>|cffffd100Rock Elementals|r
    >>South-east across the basin, the bigger Rock Elementals (39) stand on the slopes west of {area:345=Agmond's End}; each one drops a slab. Every rock elemental can drop Jarkal Mossmeld's Rock Elemental Shards. Careful: Malevolent Mirages (42, elite) drift across these slopes too.
    .goto 1418,40.4,77.1,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,46.1,77.6,40,0
    .complete -711,1 >>Collect |cMC_LOOT_Large Stone Slab|r (Rock Elemental)
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .goto 1418,46.1,77.6,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,21.9,46.1,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,13.7,39.7,40,0
    .complete -2258,3 >>Collect |cMC_LOOT_Rock Elemental Shard|r (Rock Elemental, Lesser Rock Elemental)
step
    .se group
    >>|cffffd100{area:345=Agmond's End}|r
    >>Theldurin sits among the dwarven ruins at {area:345=Agmond's End}, just east of the elementals. His tablet lies just inside {area:1517=Uldaman}'s cave mouth, beside level 38 elites: a quest for a group.
    .goto 1418,51.05,76.88
    .accept 709 >>Accept Solution to Doom
    .req nivel=30
step
    >>|cffffd100Stonevault troggs|r
    >>The Stonevault troggs dig around the cave mouths south of the {area:1877=Valley of Fangs}, on the way north from {area:345=Agmond's End}; the Bonesnappers and Shamans drop the flakes. The Buzzards for Rigglefuzz's wings circle the hills between the {area:1877=Valley of Fangs} and {area:345=Agmond's End}.
    .goto 1418,49.8,69.6,40,0
    .goto 1418,51,66.1,40,0
    .complete -1108,1 >>Collect |cMC_LOOT_Indurium Flake|r (Stonevault Bonesnapper, Stonevault Shaman)
    .goto 1418,50.1,77.9,40,0
    .goto 1418,58,73.8,40,0
    .goto 1418,55.25,62.74,40,0
    .goto 1418,62.5,54.9,40,0
    .goto 1418,62.21,45.01,40,0
    .goto 1418,55.89,46.43,32,0
    .goto 1418,58.8,27.7,40,0
    .goto 1418,48.9,27.4,40,0
    .complete -703,1 >>Collect |cMC_LOOT_Buzzard Wing|r (Buzzard, Giant Buzzard, Starving Buzzard)
step
    >>|cffffd100{area:1877=Valley of Fangs}|r
    >>The road north to {area:1517=Uldaman} runs through the {area:1877=Valley of Fangs}: Rigglefuzz and Martek the Exiled take the wings and the flakes on the way.
    .goto 1418,42.34,53.13
    .turnin -703 >>Turn in Barbecued Buzzard Wings - |cMC_FRIENDLY_Rigglefuzz|r
    .goto 1418,42.2,53.01
    .turnin -1108 >>Turn in Indurium - |cMC_FRIENDLY_Martek the Exiled|r
    .goto 1418,42.2,53.01
    .accept 1137 >>Accept News for Fizzle - |cMC_FRIENDLY_Martek the Exiled|r |cff9a9a9a(for Fizzle at the {area:2240=Mirage Raceway}, on the way from {area:484=Freewind Post} to {zone:1446=Tanaris} around level 43)|r
    .req nivel=28;pre=1108
step
    .se group
    >>|cffffd100Ancient Chest|r
    >>Keep north on the road to {area:1517=Uldaman}'s entrance, in the north of the {zone:1418=Badlands}: the chest lies just inside the cave mouth. Magregan Deepshadow and the Obsidian Golems (38) stand beside it and Shadowforge Diggers (35-36) work the tunnel, all elite: keep your group together.
    .goto 1418,39.12,18.6,8,0
    .goto 1418,39.2,19.11,8,0
    .goto 1418,39.34,18.82,8,0
    .goto 1418,39.37,18.39,8,0
    .complete -709,1 >>Collect |cMC_LOOT_Tablet of Ryun'eh|r (Ancient Chest) |cff9a9a9a(Below ground)|r
step
    .se group
    >>|cffffd100{area:345=Agmond's End}|r
    >>Head back south down the road, past the {area:1877=Valley of Fangs}.
    .goto 1418,51.08,76.56
    .turnin -709 >>Turn in Solution to Doom
    .goto 1418,51.08,76.56
    .accept 728 >>Accept To the Undercity for Yagyin's Digest
    .req nivel=30;pre=709
step
    >>|cffffd100{area:1878=The Dustbowl}|r
    >>North-west across the basin to Lotwil Veriatus's camp. Short of Jarkal's shards? The Lesser Rock Elementals (37) on the flats west of the camp drop them about one kill in five.
    .goto 1418,26.05,45.76
    .turnin -711 >>Turn in Study of the Elements: Rock - |cMC_FRIENDLY_Lotwil Veriatus|r
    >>Lotwil Veriatus's next study wants bracers from the Greater Rock Elementals (42-44) in the south-western gulches, well above you: leave it.
    .goto 1418,21.9,46.1,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,13.7,39.7,40,0
    .goto 1418,14.7,35.2,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .complete -2258,3 >>Collect |cMC_LOOT_Rock Elemental Shard|r (Lesser Rock Elemental, Rock Elemental)
step
    >>|cffffd100{area:340=Kargath}|r
    >>Head west back to {area:340=Kargath}. Neeka Bloodscar stands on {area:340=Kargath}'s upper level, high above the flight master: take the ramps up, the arrow cannot tell the levels apart.
    .goto 1418,6.45,47.35
    .turnin -1419 >>Turn in Coyote Thieves - |cMC_FRIENDLY_Neeka Bloodscar|r
    .goto 1418,2.43,46.19
    .turnin -2258 >>Turn in Badlands Reagent Run - |cMC_FRIENDLY_Jarkal Mossmeld|r
    >>The next guide flies from {area:340=Kargath} to Grom'gol; Warriors, Paladins, Rogues, Priests, Mages and Warlocks go by the {zone:1458=Undercity} first, for their training and Genavie Callow.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/01-stranglethorn-vale
#levels 39-42
#name 39-42 {zone:1434=Stranglethorn Vale} & {zone:1435=Swamp of Sorrows}
#group Magrão Community
#next P:horde/40-50/01b-riverglades

step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Fly to the {area:1497=Undercity}|r
    >>Your level 40 training is in the {area:1497=Undercity}: fly there from {area:340=Kargath}, train, and take the zeppelin from the towers outside the city to Grom'gol.
    .fly Undercity,1497 >>Fly to {area:1497=Undercity}
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .se complete,1164
    >>|cffffd100Genavie Callow|r
    >>Genavie Callow stands beside the flight master you land at: the Dabyrie heads from the {zone:1417=Arathi Highlands}.
    .goto 1458,63.85,49.39
    .turnin -1164 >>Turn in To Steal From Thieves - |cMC_FRIENDLY_Genavie Callow|r
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100{zone:1458=Undercity} trainers|r
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.08,17.04 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step << Undead Warrior/Undead Paladin/Undead Rogue/Undead Priest/Undead Mage
    #completewith next
    .se level,>=,40
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Velma Warnam in {area:159=Brill}, a short ride north of the zeppelin towers, with Zachariah Post's skeletal horses (20 gold each) beside her. Ride back to the towers for the Grom'gol zeppelin.
    >>Skeletal horses: Zachariah Post, beside Velma Warnam in {area:159=Brill}.
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Zeppelin to Grom'gol|r
    .goto 1420,61.8,59.2,20
step << Hunter/Shaman/Druid
    >>|cffffd100Fly to Grom'gol|r
    .fly Grom'gol, >>Fly to Grom'gol
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,31.42,29.71
    .home 117 >>Set your Hearthstone: {area:117=Grom'gol Base Camp}
    .goto 1434,32.18,27.72
    .turnin -1240 >>Turn in The Troll Witchdoctor - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 95748 >>Accept The Gurubashi Legends of Old - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: the legend lies in Zul'Kunda, where this guide goes for Gan'zulah)|r
    .req nivel=30;pre=629
    .goto 1434,32.15,27.54
    .accept 1261 >>Accept Marg Speaks - |cMC_FRIENDLY_Bubbling Cauldron|r
    .req nivel=30;pre=1240
    .goto 1434,32.18,27.72
    .accept 598 >>Accept Split Bone Necklace - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: Split Bone Necklace, the trophy skulls stand in the Skullsplitter ruins, on this guide's second loop)|r
    .req nivel=30;todas=596+629
    .goto 1434,32.1,27.75
    .accept 2932 >>Accept Grim Message - |cMC_FRIENDLY_Nimboya|r |cff9a9a9a(Nimboya: Grim Message, for the {zone:1425=Hinterlands}, around level 48)|r
    .req nivel=35
step
    >>|cffffd100Jungle Stalkers|r
    >>The Jungle Stalkers (40-41) hunt the coast south of Grom'gol. They are well above you: pull one at a time and rest between fights. Careful: Tethis, a level 43 elite raptor, roams among the stalkers: leave him for Raptor Mastery's group step.
    .goto 1434,33,37,40,0
    .goto 1434,32.7,39.2,40,0
    .goto 1434,34.6,39.5,40,0
    .goto 1434,31.7,41.8,40,0
    .goto 1434,30.7,43.7,40,0
    .goto 1434,28.6,43.4,40,0
    .goto 1434,28.4,45.7,40,0
    .goto 1434,27.5,48.2,40,0
    .complete -572,1 >>Collect |cMC_LOOT_Jungle Stalker Feather|r (Jungle Stalker)
step
    >>|cffffd100Far Seer Mok'thardin|r
    .goto 1434,32.08,29.15
    .turnin -572 >>Turn in Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 571 >>Accept Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
    .req nivel=33;pre=572
step
    >>|cffffd100Fly to {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Fly to {area:35=Booty Bay}
step
    .se complete,577
    >>|cffffd100Drizzlik|r
    >>Drizzlik's shop is in the building east of the inn.
    .goto 1434,28.23,77.55
    .turnin -577 >>Turn in Some Assembly Required - |cMC_FRIENDLY_Drizzlik|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Gringer, the flight master, waits on {area:35=Booty Bay}'s upper deck. The quest givers stand on the boardwalks around the harbour and in the inn.
    .goto 1434,28.23,77.55
    .accept 628 >>Accept Excelsior - |cMC_FRIENDLY_Drizzlik|r |cff9a9a9a(Drizzlik: the Elder Saltwater Crocolisk suns on the coast between Zul'Kunda and Grom'gol, later on this loop)|r
    .req nivel=31;pre=577
step
    .se complete,213
    >>|cffffd100Kebok|r
    >>Kebok stands upstairs, beside the flight master.
    .goto 1434,26.96,77.23
    .turnin -213 >>Turn in Hostile Takeover - |cMC_FRIENDLY_Kebok|r
step
    .se turnedin,189
    >>|cffffd100Kebok|r
    >>Kebok, upstairs, has his next errand now: the Skullsplitter tusks come from the trolls of Zul'Mamwe, later on this loop.
    .goto 1434,26.96,77.23
    .accept 209 >>Accept Skullsplitter Tusks - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, upstairs)|r
    .req nivel=37;pre=189
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,26.3,73.49
    .turnin -1180 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Wharfmaster Lozgil|r
    .goto 1434,26.3,73.49
    .accept 1181 >>Accept Goblin Sponsorship - |cMC_FRIENDLY_Wharfmaster Lozgil|r
    .req nivel=29;pre=1180
    .goto 1434,26.3,73.49
    .accept 97332 >>Accept Twice Misplaced Trust - |cMC_FRIENDLY_Wharfmaster Lozgil|r
    .req nivel=36;todas=97328+97331
    .goto 1434,27.71,77.1
    .accept 606 >>Accept Scaring Shaky |cff9a9a9a("Sea Wolf" MacKinley, on the top floor)|r
    .req nivel=30
    .goto 1434,27.16,76.89
    .turnin -1181 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Baron Revilgaz|r
    .goto 1434,27.16,76.89
    .accept 1182 >>Accept Goblin Sponsorship - |cMC_FRIENDLY_Baron Revilgaz|r |cff9a9a9a(Baron Revilgaz: Cozzle's footlocker is in his house by {area:37=Lake Nazferiti}, on your way north to Nesingwary)|r
    .req nivel=29;pre=1181
    .goto 1434,27.1,76.89
    .turnin -669 >>Turn in Sunken Treasure - |cMC_FRIENDLY_Fleet Master Seahorn|r
    .goto 1434,27.05,77.15
    .accept 621 >>Accept Zanzil's Secret |cff9a9a9a(Inside)|r
    .req nivel=35
    .goto 1434,27.05,77.15
    .accept 600 >>Accept Venture Company Mining
    .req nivel=30;pre=605
    .goto 1434,27.05,76.84
    .accept 617 >>Accept Akiris by the Bundle
    .req nivel=38
    .goto 1434,27.41,77.45
    .vendor >>Sell your junk
    .goto 1434,28.03,76.22
    .accept 595 >>Accept The Bloodsail Buccaneers
    .req nivel=37
step
    >>|cffffd100Bloodsail Correspondence|r
    >>Leave town by the tunnel; the note lies in the pirates' cove just north of {area:35=Booty Bay}.
    .goto 1434,27.19,69.48
    .turnin -595 >>Turn in The Bloodsail Buccaneers - |cMC_FRIENDLY_Bloodsail Correspondence|r
    .goto 1434,27.19,69.48
    .accept 597 >>Accept The Bloodsail Buccaneers - |cMC_FRIENDLY_Bloodsail Correspondence|r
    .req nivel=37;pre=595
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,28.03,76.22
    .turnin -597 >>Turn in The Bloodsail Buccaneers
    .goto 1434,28.03,76.22
    .accept 599 >>Accept The Bloodsail Buccaneers
    .req nivel=37;pre=597
    .goto 1434,27.1,76.89
    .turnin -599 >>Turn in The Bloodsail Buccaneers - |cMC_FRIENDLY_Fleet Master Seahorn|r
step
    .se level,>=,40
    .se onquest,571
    .se !complete,571
    >>|cffffd100Mistvale gorillas|r
    >>The gorillas roam the valley around Unbagwa. The elders drop the giblets; any of them can drop a fang: if you will take Stranglethorn Fever with a group, keep ten for Unbagwa, whose Mokk (44) waits for your Stranglethorn stop at about 45. Careful: the Elder Mistvale Gorillas (40-41) stand close together in the valley: pull one at a time.
    .goto 1434,33,66.1
    .complete -571,1 >>Collect |cMC_LOOT_Aged Gorilla Sinew|r (Elder Mistvale Gorilla)
    .goto 1434,33.03,66.12
    .complete -606,1 >>Collect |cMC_LOOT_Mistvale Giblets|r (Elder Mistvale Gorilla)
step
    .se level,>=,40
    .se onquest,606
    .se !complete,606
    >>|cffffd100Mistvale giblets|r
    .goto 1434,33.03,66.12,40,0
    .goto 1434,34.5,64.8,35,0
    .goto 1434,31.6,67.7,40,0
    .complete -606,1 >>Collect |cMC_LOOT_Mistvale Giblets|r
step
    .se level,>=,39
    .se level,<,40
    .se onquest,571+606
    >>|cffffd100Mistvale gorillas at 39|r
    >>Look for lone level 40 elders in this same camp for the sinew and giblets. Leave level 41 gorillas alone; don't stay just for extra fangs.
    .goto 1434,33.03,66.12,22,0
    .goto 1434,32.57,66.64,22,0
    .complete -571,1 >>Collect |cMC_LOOT_Aged Gorilla Sinew|r
    .goto 1434,33.03,66.12,22,0
    .goto 1434,32.57,66.64,22,0
    .complete -606,1 >>Collect |cMC_LOOT_Mistvale Giblets|r
step
    >>|cffffd100Venture Co. mine|r
    >>Further north, the goblins of the Venture Co. dig at the mine east of the road; miners, foremen, surveyors and tinkerers all drop the crystals. Careful: Stealthed Shadowmaw Panthers and Stranglethorn Tigresses roam the area around the camp.
    .goto 1434,42,45.1,40,0
    .goto 1434,41.1,43.5,40,0
    .goto 1434,41.8,42.1,40,0
    .complete -600,1 >>Collect |cMC_LOOT_Singing Blue Crystal|r (Venture Co. Strip Miner, Foreman Cozzle, Venture Co. Tinkerer)
step
    .se onquest,192
    >>|cffffd100Shadowmaw Panthers|r
    >>Panther Mastery is still open: the Shadowmaw Panthers (37-38) stalk the jungle north of the mine, towards the Mosh'Ogg hills. They use Sneak, so they show only when you are close: pull them one at a time, and leave the Elder Shadowmaw Panthers (42-43) alone.
    .goto 1434,41.3,34.8,40,0
    .goto 1434,40.2,37.7,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,41.9,38.4,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,41.1,40.3,40,0
    .goto 1434,39.7,40.5,40,0
    .complete -192,1 >>Kill |cMC_ENEMY_Shadowmaw Panther|r
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.08,29.15
    .turnin -571 >>Turn in Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 573 >>Accept Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
    .req nivel=33;pre=571
step
    .se onquest,195
    >>|cffffd100Lashtail Raptors|r
    >>Raptor Mastery is still open: the Lashtail Raptors (35-36) hunt the jungle between Grom'gol and Nesingwary's camp, on your way north.
    .goto 1434,32.4,23.2,40,0
    .goto 1434,32.2,21.1,40,0
    .goto 1434,33.7,25,40,0
    .goto 1434,35.8,26.7,40,0
    .goto 1434,38.1,20.1,40,0
    .goto 1434,37.8,27.5,40,0
    .goto 1434,38.7,25.3,40,0
    .goto 1434,39,21.9,40,0
    .complete -195,1 >>Kill |cMC_ENEMY_Lashtail Raptor|r
step
    .se onquest,1182
    >>|cffffd100Foreman Cozzle's house|r
    >>On the way north, a short way east of the road: Foreman Cozzle's house stands on the north shore of {area:37=Lake Nazferiti}. Foreman Cozzle (38) carries the key to his footlocker, inside the house; the Venture Co. Agents (39) stand in and around it: pull them one at a time. Then on north-west to Nesingwary's camp.
    .goto 1434,42.6,18.4
    .collect 5851,1 >>Collect |cMC_LOOT_Cozzle's Key|r (1)
    .goto 1434,43.3,20.4
    .complete -1182,1 >>Collect |cMC_LOOT_Fuel Regulator Blueprints|r (Cozzle's Footlocker) |cff9a9a9a(Cozzle's Footlocker, inside the house)|r
step
    >>|cffffd100Nesingwary's camp|r
    >>Head north up the road; the hunters camp on the hill above the river.
    .goto 1434,35.58,10.86
    .turnin -195 >>Turn in Raptor Mastery - |cMC_FRIENDLY_Hemet Nesingwary|r
    .goto 1434,35.58,10.86
    .accept 196 >>Accept Raptor Mastery - |cMC_FRIENDLY_Hemet Nesingwary|r
    .req nivel=28;pre=195
    .goto 1434,35.49,10.55
    .turnin -192 >>Turn in Panther Mastery - |cMC_FRIENDLY_Sir S. J. Erlgadin|r
step
    .se onquest,188
    >>|cffffd100Sin'Dall|r
    >>Sin'Dall, the tiger Ajeck Rouack sent you after on your last visit, prowls the hilltop just south-west of the camp.
    .goto 1434,31.47,15.5,8,0
    .goto 1434,32.21,17.39,8,0
    .complete -188,1 >>Collect |cMC_LOOT_Paw of Sin'Dall|r (Sin'Dall)
step
    .se onquest,188
    >>|cffffd100Nesingwary's camp|r
    .goto 1434,35.55,10.55
    .turnin -188 >>Turn in Tiger Mastery - |cMC_FRIENDLY_Ajeck Rouack|r
step
    .se group
    >>|cffffd100Nesingwary's camp|r
    .goto 1434,35.49,10.55
    .accept 193 >>Accept Panther Mastery - |cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .req nivel=28;pre=192
step
    .se !turnedin,583
    >>|cffffd100Nesingwary's camp|r
    >>You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
    .goto 1434,35.58,10.5
    .accept 583 >>Accept Welcome to the Jungle - |cMC_FRIENDLY_Barnil Stonepot|r
    .req nivel=28
    .goto 1434,35.58,10.86
    .turnin -583 >>Turn in Welcome to the Jungle - |cMC_FRIENDLY_Hemet Nesingwary|r
step
    .se onquest,338
    .se has,2725,1
    .se has,2728,1
    .se has,2730,1
    .se has,2732,1
    >>|cffffd100Chapter I|r
    .goto 1434,35.58,10.5
    .accept 339 >>Accept Chapter I - |cMC_FRIENDLY_Barnil Stonepot|r |cff9a9a9a(Barnil Stonepot: every page of chapter I is in your bags)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -339 >>Turn in Chapter I - |cMC_FRIENDLY_Barnil Stonepot|r
step
    .se onquest,338
    .se has,2734,1
    .se has,2735,1
    .se has,2738,1
    .se has,2740,1
    >>|cffffd100Chapter II|r
    .goto 1434,35.58,10.5
    .accept 340 >>Accept Chapter II - |cMC_FRIENDLY_Barnil Stonepot|r |cff9a9a9a(Barnil Stonepot: every page of chapter II is in your bags)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -340 >>Turn in Chapter II - |cMC_FRIENDLY_Barnil Stonepot|r
step
    .se onquest,338
    .se has,2742,1
    .se has,2744,1
    .se has,2745,1
    .se has,2748,1
    >>|cffffd100Chapter III|r
    .goto 1434,35.58,10.5
    .accept 341 >>Accept Chapter III - |cMC_FRIENDLY_Barnil Stonepot|r |cff9a9a9a(Barnil Stonepot: every page of chapter III is in your bags)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -341 >>Turn in Chapter III - |cMC_FRIENDLY_Barnil Stonepot|r
step
    .se onquest,338
    .se has,2749,1
    .se has,2750,1
    .se has,2751,1
    >>|cffffd100Chapter IV|r
    .goto 1434,35.58,10.5
    .accept 342 >>Accept Chapter IV - |cMC_FRIENDLY_Barnil Stonepot|r |cff9a9a9a(Barnil Stonepot: every page of chapter IV is in your bags)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -342 >>Turn in Chapter IV - |cMC_FRIENDLY_Barnil Stonepot|r
step
    .se onquest,338
    .se has,2756,1
    .se has,2757,1
    .se has,2758,1
    .se has,2759,1
    >>|cffffd100The Green Hills of Stranglethorn|r
    .goto 1434,35.58,10.5
    .turnin -338 >>Turn in The Green Hills of Stranglethorn - |cMC_FRIENDLY_Barnil Stonepot|r
step
    >>|cffffd100Zul'Kunda|r
    >>West of the expedition, the Bloodscalp chiefs Gan'zulah and Nezzliok the Dire stand together in the ruins of Zul'Kunda. Clear their guards first, then pull them. On the coast between Zul'Kunda and Grom'gol an Elder Saltwater Crocolisk (level 38 elite) shares the spawns of the ordinary crocolisks: kill it if it is up and take its skin for Drizzlik.
    .goto 1434,23.44,8.12
    .complete -584,1 >>Collect |cMC_LOOT_Gan'zulah's Head|r (Gan'zulah)
    .goto 1434,23,12
    .complete -95748,1 >>Collect |cMC_LOOT_The Third Troll Legend|r (Fall of Gurubashi) |cff9a9a9a(from the Fall of Gurubashi, in the ruins)|r
    .goto 1434,23.52,9.53
    .complete -584,2 >>Collect |cMC_LOOT_Nezzliok's Head|r (Nezzliok the Dire)
step
    >>|cffffd100Grom'gol|r
    .goto 1434,32.15,27.54
    .turnin -584 >>Turn in Bloodscalp Clan Heads - |cMC_FRIENDLY_Bubbling Cauldron|r
    .goto 1434,32.18,27.72
    .turnin -95748 >>Turn in The Gurubashi Legends of Old - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.15,27.54
    .accept 585 >>Accept Speaking with Nezzliok - |cMC_FRIENDLY_Bubbling Cauldron|r
    .req nivel=30;pre=584
    .goto 1434,32.18,27.72
    .accept 598 >>Accept Split Bone Necklace - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay, if you didn't take it on the first stop: the trophy skulls stand in the Skullsplitter ruins, later on this loop)|r
    .req nivel=30;todas=596+629
    .goto 1434,32.18,27.72
    .accept 95770 >>Accept Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: the cavern entrance under the {area:104=Vile Reef}, west of the camp)|r
    .req nivel=30;pre=95748
step << Orc Warrior/Orc Paladin/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548=Riverglades} after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to {zone:1454=Orgrimmar}: Kildar teaches Orcs in the Valley of Honor, by Ogunaro Wolfrunner's kennel (wolves 20 gold each). Then hearth back to Grom'gol, or take the zeppelin if your hearthstone is cooling down. Short of gold?
    .goto 1454,69.22,13.09
    .trainer >>Train your class spells |cff9a9a9a(Kildar, riding trainer)|r
step << Troll Warrior/Troll Paladin/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548=Riverglades} after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to {zone:1454=Orgrimmar} and go south down the {zone:1411=Durotar} road to {area:367=Sen'jin Village}: Xar'Ti teaches Trolls there, with Zjolnir's raptors (20 gold each).
    .goto 1411,55.17,75.5
    .trainer >>Train your class spells |cff9a9a9a(Xar'Ti, riding trainer)|r
step << Tauren
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548=Riverglades} after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to {zone:1454=Orgrimmar}, fly to {zone:1456=Thunder Bluff} and ride down to {area:222=Bloodhoof Village}: Kar Stormsinger teaches Tauren there, with Harb Clawhoof's kodos (20 gold each).
    .goto 1412,46.75,61.92
    .trainer >>Train your class spells |cff9a9a9a(Kar Stormsinger, riding trainer)|r
step << Skyborne Warrior/Skyborne Paladin/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage/Skyborne Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a Galestrider, and the {zone:2548=Riverglades} after Stranglethorn are a long walk without one.
    .goto 2521,53.75,81.29
    .trainer >>Train your class spells |cff9a9a9a(Genn Fairweather, riding trainer, at the {area:17684=Fairweather Stables} in {area:16638=Valanaar})|r
step << Undead Warrior/Undead Paladin/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount, and the {zone:2548=Riverglades} after Stranglethorn are a long walk without one. Take the zeppelin from Grom'gol's tower to the {zone:1458=Undercity}'s towers: Velma Warnam teaches the Forsaken in {area:159=Brill}, a short ride north, with Zachariah Post's skeletal horses (20 gold each). Then hearth back to Grom'gol, or take the zeppelin if your hearthstone is cooling down.
    .goto 1420,60.02,52.49
    .trainer >>Train your class spells |cff9a9a9a(Velma Warnam, riding trainer)|r
step << Warlock
    #completewith next
    .se level,>=,40
    >>|cffffd100Your mount at 40|r
    >>Warlocks don't buy riding: your mount is the Felsteed, from your class quest. Zevrost in {zone:1454=Orgrimmar}'s Cleft of Shadow starts it and Strahad Farsan in {area:392=Ratchet} teaches it, both on the {zone:1444=Feralas} guide's {zone:1454=Orgrimmar} stop at about 45.
    >>Felsteed: Zevrost in {zone:1454=Orgrimmar}, then Strahad Farsan in {area:392=Ratchet}, on the {zone:1444=Feralas} guide's {zone:1454=Orgrimmar} stop.
step
    .se onquest,95770
    .se !complete,95770
    >>|cffffd100The Vile Reef|r
    >>Locating the Lost City: west of Grom'gol, swim out over the {area:104=Vile Reef} and dive to the cavern entrance in the reef; the quest completes as you find it. Leave the cavern for now: the jungle stalkers are south along the coast.
    .goto 1434,21.8,27.6
    .complete -95770 >>Complete Locating the Lost City |cff9a9a9a(the {area:16550=Drowned City}'s entrance, underwater)|r
step
    >>|cffffd100Jungle stalkers|r
    >>The stalker raptors hunt the jungle south of Grom'gol, out towards the west coast. Careful: the Jungle Stalkers (40-41) are thick here: pull one at a time and rest between fights.
    .goto 1434,28.6,43.4,40,0
    .goto 1434,28.4,45.7,40,0
    .goto 1434,27.5,48.2,40,0
    .goto 1434,26.7,50.4,40,0
    .goto 1434,24.9,51.2,40,0
    .goto 1434,23.4,50.3,40,0
    .goto 1434,23.5,48.6,40,0
    .goto 1434,30.7,43.7,40,0
    .complete -196,1 >>Kill |cMC_ENEMY_Jungle Stalker|r
    >>The naga explorers on the coast south of here (43-44) are for Bloads and Mok'thardin: keep both quests for your Stranglethorn stop at about 45.
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Head south to {area:35=Booty Bay}. Shaky Phillipe waits on the docks.
    .goto 1434,26.84,73.57
    .turnin -606 >>Turn in Scaring Shaky
    .goto 1434,26.84,73.57
    .accept 607 >>Accept Return to MacKinley
    .req nivel=30;pre=606
    .goto 1434,27.05,77.15
    .turnin -600 >>Turn in Venture Company Mining
    .goto 1434,27.16,76.89
    .turnin -1182 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Baron Revilgaz|r
    .goto 1434,27.16,76.89
    .accept 1183 >>Accept Goblin Sponsorship - |cMC_FRIENDLY_Baron Revilgaz|r |cff9a9a9a(Baron Revilgaz: for Pozzik at the {area:2240=Mirage Raceway}, on the {zone:1444=Feralas} & {zone:1446=Tanaris} guide's way)|r
    .req nivel=29;pre=1182
    .goto 1434,26.96,77.23
    .accept 209 >>Accept Skullsplitter Tusks - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, upstairs: the tusks come from the Skullsplitters, later on this loop)|r
    .req nivel=37;pre=189
    .goto 1434,27.71,77.1
    .turnin -607 >>Turn in Return to MacKinley
    .goto 1434,27.71,77.1
    .accept 609 >>Accept Voodoo Dues |cff9a9a9a(MacKinley: keep it, the ghost pirates (43-44) wait for your Stranglethorn stop at about 45)|r
    .req nivel=30;pre=607
    .goto 1434,28.23,77.55
    .turnin -628 >>Turn in Excelsior - |cMC_FRIENDLY_Drizzlik|r
    .req pronta=1
    .goto 1434,28.52,75.87
    .accept 576 >>Accept Keep An Eye Out - |cMC_FRIENDLY_Dizzy One-Eye|r |cff9a9a9a(Dizzy One-Eye: keep it for the {area:43=Wild Shore} at about 45)|r
    .req nivel=37;pre=597
    .goto 1434,27.1,76.89
    .accept 604 >>Accept The Bloodsail Buccaneers - |cMC_FRIENDLY_Fleet Master Seahorn|r |cff9a9a9a(Fleet Master Seahorn: keep it for the {area:43=Wild Shore} at about 45)|r
    .req nivel=37;pre=599
    .goto 1434,26.93,77.34
    .accept 587 >>Accept Up to Snuff - |cMC_FRIENDLY_Deeg|r |cff9a9a9a(Deeg, on the top floor: keep it for the {area:43=Wild Shore} at about 45)|r
    .req nivel=37;pre=597
    .goto 1434,27.41,77.45
    .vendor >>Sell your junk
step
    .se level,>=,40
    >>|cffffd100Whiskey Slim and Fin Fizracket|r
    >>Whiskey Slim, in the inn, and "Sea Wolf" MacKinley, on the top floor, offer these quests from level 40: pick them up now. Under 40, the {zone:1444=Feralas} & {zone:1446=Tanaris} guide's {area:35=Booty Bay} stop offers them again.
    .goto 1434,27.07,77.36
    .accept 580 >>Accept Whiskey Slim's Lost Grog - |cMC_FRIENDLY_Whiskey Slim|r |cff9a9a9a(Whiskey Slim, in the inn: his bottles wash up on the {zone:1425=Hinterlands} coast, around level 48)|r
    .req nivel=40
    .goto 1434,27.71,77.1
    .accept 2872 >>Accept Stoley's Debt |cff9a9a9a(MacKinley, on the top floor: Stoley's Debt, for Stoley in {zone:1446=Tanaris})|r
    .req nivel=40;fechada=2873
step
    .se level,>=,40
    .se group
    >>|cffffd100Fin Fizracket|r
    >>Group quest: Stranglethorn Fever ends at Witch Doctor Unbagwa in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then Mokk the Savage (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along.
    .goto 1434,27.62,76.71
    .accept 348 >>Accept Stranglethorn Fever - |cMC_FRIENDLY_Fin Fizracket|r |cff9a9a9a(Fin Fizracket, beside the inn: Unbagwa's part on the {zone:1444=Feralas} guide's Grom'gol stop)|r
    .req nivel=40
step
    .se group
    >>|cffffd100The Bloodsail ships|r
    >>The scroll, Cortello's Riddle, lies on the decks of the three ships off the {area:43=Wild Shore}, crewed by pirates of 42-45 who come in pairs, with captains of 45-48: take it with a group. Its chain runs on through the {zone:1435=Swamp of Sorrows}, {zone:1445=Dustwallow Marsh} and the {zone:1425=Hinterlands}.
    .goto 1434,29.19,88.6,8,0
    .goto 1434,29.22,88.29,8,0
    .goto 1434,29.52,89.25,8,0
    .goto 1434,30.59,90.13,8,0
    .goto 1434,30.65,90.67,8,0
    .goto 1434,30.68,89.55,8,0
    .goto 1434,33.41,88.11,8,0
    .goto 1434,33.64,88.37,8,0
    .collect 4056,1 >>Collect |cMC_LOOT_Cortello's Riddle|r (1)
    .accept 624 >>Accept Cortello's Riddle |cff9a9a9a(for a later stop in the {zone:1435=Swamp of Sorrows})|r
    .req nivel=35;item=4056
step
    >>|cffffd100Fly to Grom'gol|r
    >>Fly back to Grom'gol: Zul'Mamwe's Skullsplitters are just east of it.
    .fly Grom'gol, >>Fly to Grom'gol
step
    .se level,>=,39
    .se onquest,209+598
    >>|cffffd100Zul'Mamwe|r
    >>The warriors in the northern ruins (39-40) drop both tusks and necklaces. Pull from the edge; leave the chief and his two guards to the south alone.
    .goto 1434,45.06,34.07,40,0
    .goto 1434,45.65,32.25,40,0
    .goto 1434,43.6,35.5,40,0
    .goto 1434,43,33.1,40,0
    .goto 1434,45.5,38,40,0
    .goto 1434,43.7,37.5,40,0
    .goto 1434,42.2,35.7,40,0
    .goto 1434,43.8,39.7,40,0
    .complete -598,1 >>Collect |cMC_LOOT_Split Bone Necklace|r
step
    >>|cffffd100Zul'Mamwe and Balia'mah trophy skulls|r
    >>Look for the trophy skulls in the small ruins north of Zul'Mamwe's warriors. The last skulls are in the ruins a short walk west, on the way back to Grom'gol.
    .goto 1434,47.57,39.51
    .complete -585,3 >>Collect |cMC_LOOT_Zul'Mamwe Trophy|r (Zul'Mamwe Trophy Skulls)
    .goto 1434,46.07,32.29
    .complete -585,1 >>Collect |cMC_LOOT_Balia'mah Trophy|r (Balia'mah Trophy Skulls)
    .goto 1434,42.13,36.17
    .complete -585,2 >>Collect |cMC_LOOT_Ziata'jai Trophy|r (Ziata'jai Trophy Skulls)
step
    .se complete,598
    .se complete,95770
    >>|cffffd100Kin'weelay|r
    >>Head west to Grom'gol.
    .goto 1434,32.18,27.72
    .turnin -598 >>Turn in Split Bone Necklace - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -95770 >>Turn in Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,598
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -598 >>Turn in Split Bone Necklace - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,95770
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -95770 >>Turn in Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.15,27.54
    .turnin -585 >>Turn in Speaking with Nezzliok - |cMC_FRIENDLY_Bubbling Cauldron|r
    .goto 1434,32.1,28.78
    .accept 95141 >>Accept Report to Rog'mar - |cMC_FRIENDLY_Commander Aggro'gosh|r |cff9a9a9a(Commander Aggro'gosh: for Krom'rosh in {area:16743=Rog'mar}, the {zone:2548=Riverglades}' Horde fort, in the next guide)|r
    .req nivel=36
    >>Keep Mok'thardin's Enchantment, Zanzil's Secret and Kebok's tusks: the Skullsplitter chief, Zanzil's camps, the naga coast and {area:35=Booty Bay} come on your Stranglethorn stop at about 45, after the {zone:2548=Riverglades}.
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}|r
    .goto 1434,35.7,10.8,20
step
    >>|cffffd100{area:100=Nesingwary's Expedition}|r
    >>Head north up the road to the hunters' camp.
    .goto 1434,35.58,10.86
    .turnin -196 >>Turn in Raptor Mastery - |cMC_FRIENDLY_Hemet Nesingwary|r
step
    .se group
    >>|cffffd100{area:100=Nesingwary's Expedition}|r
    .goto 1434,35.58,10.86
    .accept 197 >>Accept Raptor Mastery - |cMC_FRIENDLY_Hemet Nesingwary|r
    .req nivel=28;pre=196
step
    .se group
    >>|cffffd100Raptor Mastery|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. Tethis is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone.
    .goto 1434,31.5,41.2,15,0
    .goto 1434,32.2,42.8,15,0
    .complete -197,1 >>Collect |cMC_LOOT_Talon of Tethis|r (Tethis)
step
    .se group
    >>|cffffd100Panther Mastery|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. Bhag'thera is a level 40 elite: most classes solo it at level 42, but you may need help. Skip it if you are alone.
    .goto 1434,49.4,24
    .complete -193,1 >>Collect |cMC_LOOT_Fang of Bhag'thera|r (Bhag'thera)
step
    .se group
    >>|cffffd100Sir S. J. Erlgadin|r
    .goto 1434,35.49,10.55
    .turnin -193 >>Turn in Panther Mastery - |cMC_FRIENDLY_Sir S. J. Erlgadin|r
step
    .se group
    >>|cffffd100Hemet Nesingwary|r
    .goto 1434,35.58,10.86
    .turnin -197 >>Turn in Raptor Mastery - |cMC_FRIENDLY_Hemet Nesingwary|r
step
    .se group
    >>|cffffd100Hemet Nesingwary|r
    .goto 1434,35.58,10.86
    .accept 208 >>Accept Big Game Hunter - |cMC_FRIENDLY_Hemet Nesingwary|r
    .req nivel=28;todas=188+193+197
step
    .se group
    >>|cffffd100Big Game Hunter|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. King Bangalash is a level 43 elite: most classes solo it at level 45, but you may need help. Skip it if you are alone. Careful: Tigers and stealthed shadowmaw panthers roam close to him. Clear them before you pull him. When he is pulled, King Bangalash calls for help from creatures within 20 yd.
    .goto 1434,38.2,35.6
    .complete -208,1 >>Collect |cMC_LOOT_Head of Bangalash|r (King Bangalash)
step
    .se group
    >>|cffffd100Hemet Nesingwary|r
    .goto 1434,35.58,10.86
    .turnin -208 >>Turn in Big Game Hunter - |cMC_FRIENDLY_Hemet Nesingwary|r
step
    >>|cffffd100{zone:1431=Duskwood}|r
    .goto 1431,87.8,35.6,20
step
    >>|cffffd100Deathstalker Zraedus|r
    .goto 1431,87.71,35.74
    .accept 1372 >>Accept Nothing But The Truth - |cMC_FRIENDLY_Deathstalker Zraedus|r
    .req nivel=37
    .goto 1431,87.4,35.34
    .turnin -1372 >>Turn in Nothing But The Truth
step
    >>|cffffd100{zone:1435=Swamp of Sorrows}|r
    .goto 1435,26,31.4,20
step
    >>|cffffd100Into the {zone:1435=Swamp of Sorrows}|r
    >>Follow the road east from {zone:1431=Duskwood} through {zone:1430=Deadwind Pass} into the swamp. Magtoor waits at the {area:657=Harborage}, the draenei camp just off the road where it comes in from {zone:1430=Deadwind Pass}.
    .goto 1435,26.09,31.31
    .accept 1389 >>Accept Draenethyst Crystals - |cMC_FRIENDLY_Magtoor|r
    .req nivel=30
step
    >>|cffffd100{area:75=Stonard}|r
    >>Head east to {area:75=Stonard}, in the reeds south of the road.
    .goto 1435,44.82,56.89
    .accept 698 >>Accept Lack of Surplus - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, inside)|r
    .req nivel=35
    .goto 1435,44.82,56.89
    .accept 1430 >>Accept Fresh Meat - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, inside)|r
    .req nivel=35
    .goto 1435,45.86,54.83
    .fp Stonard,56 >>Learn the flight path: {area:75=Stonard}
    .goto 1435,47.72,55.11
    .turnin -1420 >>Turn in Report to Helgrum - |cMC_FRIENDLY_Helgrum the Swift|r
    .goto 1435,47.82,54.85
    .accept 1424 >>Accept Pool of Tears - |cMC_FRIENDLY_Fel'zerul|r |cff9a9a9a(Fel'zerul, on the top floor)|r
    .req nivel=38
step
    >>|cffffd100Sawtooth crocolisks|r
    >>The crocolisks wallow in the pools around Galen Goodward's camp and south towards {area:75=Stonard}; about one in four drops a flank.
    .goto 1435,54.9,56.2,40,0
    .goto 1435,55.8,48.7,40,0
    .goto 1435,50.4,41.5,40,0
    .goto 1435,56.5,37.3,40,0
    .goto 1435,62,31.5,40,0
    .goto 1435,70.9,17.2,40,0
    .goto 1435,80.14,19.71,40,0
    .goto 1435,83.6,33.5,40,0
    .complete -698,1 >>Collect |cMC_LOOT_Unprepared Sawtooth Flank|r (Sawtooth Crocolisk, Sawtooth Snapper)
step
    >>|cffffd100Noboru the Cudgel|r
    >>Noboru wanders the clearing south-west of the {area:76=Fallow Sanctuary}; his cudgel starts a quest.
    .goto 1435,54.9,34.1
    .collect 6196,1 >>Collect |cMC_LOOT_Noboru's Cudgel|r (1)
    .accept 1392 >>Accept Noboru the Cudgel
    .req nivel=29;item=6196
step
    >>|cffffd100Draenethyst crystals|r
    >>Head north-east to the {area:76=Fallow Sanctuary}. The crystals stand along the way up to Galen Goodward's cage.
    .goto 1435,55.67,30.11,19,0
    .goto 1435,59.2,24.5,40,0
    .goto 1435,63.2,22.7,40,0
    .goto 1435,65.7,20.6,40,0
    .complete -1389,1 >>Collect |cMC_LOOT_Draenethyst Crystal|r (Draenethyst Crystals)
step
    >>|cffffd100Galen's Escape|r
    >>Galen Goodward is held in the {area:76=Fallow Sanctuary} in the swamp's north-east. Free him and follow him out, fighting off the swamp creatures that chase him.
    .goto 1435,65.26,18.27
    .accept 1393 >>Accept Galen's Escape - |cMC_FRIENDLY_Galen Goodward|r
    .req nivel=30
    .complete -1393 >>Complete Galen's Escape
step
    >>|cffffd100Galen's Strongbox|r
    >>His strongbox waits at his old camp north of {area:75=Stonard}, on the way back west.
    .goto 1435,47.93,39.81
    .turnin -1393 >>Turn in Galen's Escape - |cMC_FRIENDLY_Galen's Strongbox|r
step
    >>|cffffd100{area:657=Harborage}|r
    >>Head west along the road to the draenei camp at the {area:657=Harborage}, near the way in from {zone:1430=Deadwind Pass}.
    .goto 1435,26.12,31.65
    .turnin -1392 >>Turn in Noboru the Cudgel - |cMC_FRIENDLY_Magtoor|r
    .goto 1435,26.12,31.65
    .turnin -1389 >>Turn in Draenethyst Crystals - |cMC_FRIENDLY_Magtoor|r
step
    >>|cffffd100Pool of Tears|r
    >>Back east along the road, past {area:75=Stonard}: the Atal'ai artifacts lie in the water and on the banks of the Pool of Tears. Only Sawfin Frenzies (38-40) swim there.
    .goto 1435,62.44,53.12,15,0
    .goto 1435,65.4,53.5,40,0
    .goto 1435,61.5,57.9,15,0
    .goto 1435,67.5,47.3,40,0
    .goto 1435,67.5,59.8,40,0
    .goto 1435,66.6,43.4,40,0
    .goto 1435,70.7,46.2,40,0
    .goto 1435,71.7,59.89,40,0
    .complete -1424,1 >>Collect |cMC_LOOT_Atal'ai Artifact|r (Atal'ai Artifact)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    >>Follow the road south-east to the small Horde post on the shore: Tok'Kar takes the crocolisk flanks, and Katar stands beside him.
    .goto 1435,81.11,80.8
    .turnin -698 >>Turn in Lack of Surplus - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.11,80.8
    .accept 699 >>Accept Lack of Surplus - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=698
step
    >>|cffffd100Sawtooth snappers|r
    >>The Sawtooth Snappers (41-42) line the strand south of the post; nearly every one drops a claw. Leave the murlocs further along the shore for your next swamp visit. Careful: a Methuselah Crab (level 60) walks the south-east strand: give it a wide berth.
    .goto 1435,82.48,98.02,34,0
    .goto 1435,75.7,99.1,40,0
    .goto 1435,88.84,93.7,40,0
    .goto 1435,94.92,97.01,40,0
    .goto 1435,84.7,64.1,40,0
    .goto 1435,86.7,56.2,40,0
    .goto 1435,86.21,36.42,40,0
    .goto 1435,86.2,20,40,0
    .complete -699,1 >>Collect |cMC_LOOT_Sawtooth Snapper Claw|r (Sawtooth Snapper)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.13,81.16
    .turnin -699 >>Turn in Lack of Surplus - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.13,81.16
    .accept 1422 >>Accept Threat From the Sea - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=699
    .goto 1435,83.54,80.47
    .turnin -1422 >>Turn in Threat From the Sea - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1426 >>Accept Threat From the Sea - |cMC_FRIENDLY_Katar|r |cff9a9a9a(Katar: the murlocs (41-44) wait for your next swamp visit)|r
    .req nivel=35;pre=1422
step
    >>|cffffd100{area:75=Stonard}|r
    >>Back north-west along the road to {area:75=Stonard}: Fel'zerul, on the top floor, takes the artifacts. Fresh Meat's crawlers and Katar's murlocs wait for your next swamp visit.
    .goto 1435,48.04,55.06
    .turnin -1424 >>Turn in Pool of Tears - |cMC_FRIENDLY_Fel'zerul|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/01b-riverglades
#levels 41-44
#name 41-44 {zone:2548=Riverglades}
#group Magrão Community
#next P:horde/40-50/02-feralas

step
    .se taxi,21
    .se zone,8
    >>|cffffd100Fly to {area:340=Kargath}|r
    >>The {zone:2548=Riverglades} lie south of the {area:3=Badlands}. Fly from {area:75=Stonard} to {area:340=Kargath}: the way down into the zone starts there.
    .fly Kargath,340 >>Fly to {area:340=Kargath}
step
    .se taxi,21
    .se !zone,16591
    >>|cffffd100Into the {area:16591=Riverglades}|r
    >>New in Forever: this guide follows what players did in the {area:16591=Riverglades}. From {area:340=Kargath}, ride south-east across the {area:3=Badlands} to the zone's southern edge: the pass of {area:16685=Twilight's Shroud} leads down into the {area:16591=Riverglades}. {area:16743=Rog'mar}, the Horde's fort, stands in the middle of the zone, east along the valley.
    .goto 2548,32,29.9
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    >>New in Forever: this guide follows what players did in the {zone:2548=Riverglades}. The {zone:2548=Riverglades} lie across the sea from {zone:1446=Tanaris}: a goblin boat sails from {area:977=Steamwheedle Port}, north-east of {area:976=Gadgetzan}, to {area:16727=Powderfuse Port}. Fly to {area:484=Freewind Post} in {zone:1441=Thousand Needles} and head south-east through the {area:439=Shimmering Flats} to {area:976=Gadgetzan}.
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Learn {area:976=Gadgetzan}'s flight path: it saves the ride next time.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Learn the flight path: {area:976=Gadgetzan}
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100Boat to {area:16727=Powderfuse Port}|r
    >>{area:977=Steamwheedle Port} is on the coast north-east of {area:976=Gadgetzan}: wait on the pier for the goblin boat to {area:16727=Powderfuse Port}.
    .goto 1446,67.57,23.1,20
step
    .se !taxi,21
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Friz Frazzlespark keeps a stall at the west end of the docks. The port's other jobs are for later in this guide: this crate goes to the Horde's fort.
    .goto 2548,77,52.83
    .accept 95062 >>Accept Frazzlespark's Crate - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Frazzlespark's Crate: for Krom'rosh in {area:16743=Rog'mar})|r
    .req nivel=36
step
    .se !taxi,21
    >>|cffffd100Sleebo Fizzlespout's workshop|r
    >>West up the road from the port: Sleebo Fizzlespout has his workshop on the hill. The gas vents are in the marsh south-west of it, on your first hunt for Neza Bloodsnout.
    .goto 2548,68.1,48.6
    .accept 96063 >>Accept Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Gaseous Gold)|r
    .req nivel=36
step
    >>|cffffd100{area:16743=Rog'mar}|r
    >>West to {area:16743=Rog'mar}, the Horde's fort in the middle of the zone. Neza Bloodsnout stands on its east side, Kreza Darkthorn and Krom'rosh in the middle with Grakna, the wind rider master; Innkeeper Toka and Tan'jani on the west side.
    .goto 2548,60.5,47.8
    .accept 96107 >>Accept Feathers for Fletching - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Neza Bloodsnout: Feathers for Fletching)|r
    .req nivel=36
    .goto 2548,59.82,45.98
    .accept 93788 >>Accept Borrowed Blades - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(Kreza Darkthorn: Borrowed Blades)|r
    .req nivel=36
    .goto 2548,59.28,45.64
    .turnin -95141 >>Turn in Report to Rog'mar - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 93786 >>Accept A Message in Blood - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(A Message in Blood)|r
    .req nivel=35
    .goto 2548,59.28,45.64
    .accept 93787 >>Accept Food for the Taking - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(Food for the Taking)|r
    .req nivel=36
    .goto 2548,59.51,45.01
    .fp Rog'mar,3203 >>Learn the flight path: {area:16743=Rog'mar} - |cMC_FRIENDLY_Grakna|r
    .goto 2548,58.01,45.12
    .home 16743 >>Set your Hearthstone: {area:16743=Rog'mar}
    .goto 2548,58.05,45.27
    .accept 95951 >>Accept Fetch 'n' Fletch - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Tan'jani: Fetch 'n' Fletch)|r
    .req nivel=36
    .goto 2548,58.05,45.27
    .accept 95033 >>Accept On the Other Side - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Tan'jani: On the Other Side, for Witch Doctor Uzer'i at {area:1099=Camp Mojache} in the {zone:1444=Feralas} guide)|r
    .req nivel=40
step
    .se onquest,95062
    >>|cffffd100Krom'rosh|r
    >>Frazzlespark's crate from the port goes to Krom'rosh, in the middle of the fort.
    .goto 2548,59.28,45.64
    .turnin -95062 >>Turn in Frazzlespark's Crate - |cMC_FRIENDLY_Krom'rosh|r
step
    .se available,96063,36,,,
    >>|cffffd100Sleebo Fizzlespout's workshop|r
    >>East of Rog'mar, on the hill above the road to {area:16727=Powderfuse Port}: Sleebo Fizzlespout has his workshop there. The gas vents are in the marsh south-west of it, on your first hunt for Neza Bloodsnout.
    .goto 2548,68.1,48.6
    .accept 96063 >>Accept Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Gaseous Gold)|r
    .req nivel=36
step
    >>|cffffd100The plains and the marsh|r
    >>South-east of Rog'mar the plains run down to {area:16729=Terral's Watch}. The Low Plains Buzzards circle everywhere; a picked carcass lies in the grass (its skull starts A Feast for Buzzards), and the marsh vents are just past it.
    .goto 2548,68.7,48.2,40,0
    .goto 2548,68.1,50.2,40,0
    .goto 2548,67.5,52.9,40,0
    .goto 2548,69.4,52.7,40,0
    .goto 2548,68.4,55.6,40,0
    .goto 2548,69.9,57.25,26,0
    .goto 2548,71.5,58.2,40,0
    .goto 2548,68.3,60.4,40,0
    .complete -96107,1 >>Collect |cMC_LOOT_Plains Buzzard Feather|r (Low Plains Buzzard)
    .goto 2548,61.7,58.8
    .accept 96103 >>Accept A Feast for Buzzards - |cMC_FRIENDLY_Picked Carcass|r |cff9a9a9a(Picked Carcass: A Feast for Buzzards)|r
    .req nivel=36
    .goto 2548,59.5,59.3,8,0
    .goto 2548,60.1,58.5,8,0
    .goto 2548,60.2,60.8,8,0
    .goto 2548,60.6,59.4,8,0
    .goto 2548,60.8,57.6,8,0
    .goto 2548,60.9,61,8,0
    .goto 2548,61.7,60.8,8,0
    .goto 2548,62.2,55.2,8,0
    .complete -96063,1 >>Collect |cMC_LOOT_Marsh Gas Vial|r (Marsh Gas Vial)
step
    .se onquest,96063
    >>|cffffd100Sleebo Fizzlespout|r
    >>North-east to the workshop. Sleebo Fizzlespout's stress test is a fight with his G45-B4G beside the workshop: hand the quest in once it's beaten.
    .goto 2548,68.1,48.6
    .turnin -96063 >>Turn in Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r
    .goto 2548,68.1,48.6
    .accept 96067 >>Accept Rock 'em and Sock 'em - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Rock 'em and Sock 'em)|r
    .req nivel=36;pre=96063
    .goto 2548,68.2,48.6
    .complete -96067 >>Complete Rock 'em and Sock 'em |cff9a9a9a(the stress test: beat G45-B4G beside the workshop)|r
    .goto 2548,68.1,48.6
    .turnin -96067 >>Turn in Rock 'em and Sock 'em - |cMC_FRIENDLY_Sleebo Fizzlespout|r
step
    >>|cffffd100Neza Bloodsnout|r
    >>West back to {area:16743=Rog'mar}'s east side.
    .goto 2548,60.5,47.8
    .turnin -96107 >>Turn in Feathers for Fletching - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96108 >>Accept Poison Tips - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Poison Tips)|r
    .req nivel=36;pre=96107
    .goto 2548,60.5,47.8
    .turnin -96103 >>Turn in A Feast for Buzzards - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96104 >>Accept Song of the Strider - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Song of the Strider)|r
    .req nivel=36;pre=96103
step
    >>|cffffd100The vipers and the tallstriders|r
    >>The Glade Vipers hide in the long grass south-east of town; the Roving Tallstriders graze beside them. Cavalry Scout Alturin, an Alliance elite (level 45), rides the road from {area:16729=Terral's Watch} to {area:16725=Wheeler's Grange} along the grass's south-west edge: keep clear of him.
    .goto 2548,62.2,52.3,40,0
    .goto 2548,60.4,54.5,40,0
    .goto 2548,64.1,51.8,40,0
    .goto 2548,61.7,56.5,40,0
    .goto 2548,63.4,55.4,40,0
    .goto 2548,58.3,55.1,40,0
    .goto 2548,60.2,58.7,40,0
    .goto 2548,63.1,58.9,40,0
    .complete -96108,1 >>Collect |cMC_LOOT_Glade Viper Venom|r (Glade Viper)
    .goto 2548,63.7,53,40,0
    .goto 2548,66.49,55.19,15,0
    .goto 2548,68.6,53.8,40,0
    .goto 2548,68.5,48.1,40,0
    .goto 2548,66.17,44.82,35,0
    .goto 2548,65.9,41.4,40,0
    .goto 2548,62.01,47.05,15,0
    .goto 2548,58.3,54.2,40,0
    .complete -96104,1 >>Collect |cMC_LOOT_Intact Tallstrider Beak|r (Roving Tallstrider)
step
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96108 >>Turn in Poison Tips - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96109 >>Accept A Hunter's Quiver - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(A Hunter's Quiver)|r
    .req nivel=36;pre=96108
    .goto 2548,60.5,47.8
    .turnin -96104 >>Turn in Song of the Strider - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100King of the Wild Plains|r
    >>Ombassa, an elite lion (level 41), prowls the plains south of {area:16743=Rog'mar}, where the lions are: grouping up is advised.
    .goto 2548,60.5,47.8
    .accept 96105 >>Accept King of the Wild Plains - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36;pre=96104
step
    >>|cffffd100The lions|r
    >>The Wildplains lions roam the plains just south of {area:16743=Rog'mar}. Careful: Ombassa, an elite lion (level 41), prowls the same plains around 59.6,53.2: keep an eye out for him and pull the lions away from where he walks.
    .goto 2548,61.5,49.7,40,0
    .goto 2548,59.6,49,40,0
    .goto 2548,63.3,50.4,40,0
    .goto 2548,59.2,46.9,40,0
    .goto 2548,62,52.4,40,0
    .goto 2548,59.6,52.1,40,0
    .goto 2548,60.7,54.4,40,0
    .goto 2548,59.3,56.2,40,0
    .complete -96109,1 >>Collect |cMC_LOOT_Prized Lion Hide|r (Wildplains Patriarch, Wildplains Huntress)
step
    .se group
    >>|cffffd100Ombassa|r
    .goto 2548,59.6,53.6
    .complete -96105,1 >>Collect |cMC_LOOT_Ombassa's Hide|r (Ombassa)
step
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96109 >>Turn in A Hunter's Quiver - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 94532 >>Accept Gnoll Infestation - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Gnoll Infestation)|r
    .req nivel=36;pre=96109;fechada=94678
step
    .se onquest,96105
    >>|cffffd100Neza Bloodsnout's elites|r
    .goto 2548,60.5,47.8
    .turnin -96105 >>Turn in King of the Wild Plains - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100Snargl's Snout|r
    >>Snargl is an elite gnoll (level 40) who roams the south-western camps of the {area:16737=Bristle Hills}: grouping up is advised.
    .goto 2548,60.5,47.8
    .accept 94533 >>Accept Snargl's Snout - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36;pre=96109;fechada=94679
step
    >>|cffffd100Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .accept 94535 >>Accept Bristle Hills Bandits - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(Bristle Hills Bandits)|r
    .req nivel=36;pre=96109
step
    >>|cffffd100{area:16736=Turner's Logging Camp}|r
    >>South-west across the river to the Alliance lumber camp. The lumberjacks carry the axes. Loot Wood Bundles from the Peasant Woodpiles around the camp and use them to fletch Makeshift Stickin' Spears. Ghostmaw, an elite (level 42), prowls the river by the camp: if he comes your way, back off and let him pass.
    .goto 2548,43.4,57.5,32,0
    .goto 2548,42.6,58.8,40,0
    .goto 2548,42.3,61.2,40,0
    .goto 2548,39.7,57.3,40,0
    .goto 2548,39.9,60.2,40,0
    .goto 2548,43.2,63,40,0
    .goto 2548,38.1,59.1,40,0
    .goto 2548,40,63.3,40,0
    .complete -93788,1 >>Collect |cMC_LOOT_Woodworker's Axe|r (Turner's Mill Lumberjack)
    .goto 2548,37.3,61.4,8,0
    .goto 2548,37.7,60,8,0
    .goto 2548,37.8,58.5,8,0
    .goto 2548,38.3,63.5,8,0
    .goto 2548,38.5,65.4,8,0
    .goto 2548,38.7,62.4,8,0
    .goto 2548,39.5,62.3,8,0
    .goto 2548,39.8,62.8,8,0
    .collect 271629,1 >>Collect |cMC_LOOT_Wood Bundle|r (1) |cff9a9a9a(Wood Bundle, from the Peasant Woodpiles)|r
    .goto 2548,39.2,62.8
    .complete -95951,1 >>Use |cMC_LOOT_Wood Bundle|r |cff9a9a9a(Wood Bundle: fletch it into Makeshift Stickin' Spears)|r
    .use 271629
step
    >>|cffffd100The {area:16737=Bristle Hills}|r
    >>West into the {area:16737=Bristle Hills}: the Redridge gnolls camp along the slopes and carry the stolen ore. Work south-west through their camps. Careful: Snargl, an elite gnoll (level 40), roams the south-western camps: pull the gnolls away from him.
    .goto 2548,33.1,62.3,40,0
    .goto 2548,32.3,60.3,40,0
    .goto 2548,30.7,61.3,40,0
    .goto 2548,31.3,63.8,40,0
    .goto 2548,31.9,66.2,40,0
    .goto 2548,30.4,66.2,40,0
    .goto 2548,30.4,68.2,40,0
    .goto 2548,29.6,59.1,40,0
    .complete -94532,1 >>Kill |cMC_ENEMY_Redridge Mystic|r
    .goto 2548,33.2,62,40,0
    .goto 2548,32.6,60.2,40,0
    .goto 2548,31.2,62.5,40,0
    .goto 2548,30.5,65.4,40,0
    .goto 2548,30.2,70,40,0
    .goto 2548,29.1,59.8,40,0
    .goto 2548,29.3,58,40,0
    .goto 2548,28.8,56.4,40,0
    .complete -94532,2 >>Kill |cMC_ENEMY_Redridge Trapper|r
    .goto 2548,33.5,61.2,40,0
    .goto 2548,32.4,63.1,40,0
    .goto 2548,30.7,62.8,40,0
    .goto 2548,30.6,66.3,40,0
    .goto 2548,31.8,66.1,40,0
    .goto 2548,30.2,69.2,40,0
    .goto 2548,28.4,66.3,40,0
    .goto 2548,28.1,60.2,40,0
    .complete -94532,3 >>Kill |cMC_ENEMY_Redridge Brute|r
    .goto 2548,32.8,62.6,40,0
    .goto 2548,32.5,60.2,40,0
    .goto 2548,30.3,60.2,40,0
    .goto 2548,29.1,57.8,40,0
    .goto 2548,27.9,59.9,40,0
    .goto 2548,31,63.2,40,0
    .goto 2548,30.6,65.7,40,0
    .goto 2548,31.9,65.9,40,0
    .complete -94535,1 >>Collect |cMC_LOOT_Stolen Ore|r (Redridge Brute, Redridge Trapper, Redridge Scout)
step
    .se group
    >>|cffffd100Snargl|r
    .goto 2548,16.1,73.2
    .complete -94533,1 >>Collect |cMC_LOOT_Snargl's Snout|r (Snargl)
step
    >>|cffffd100Gelinda Coppergleam|r
    >>South-east out of the hills: Gelinda Coppergleam, a prospector who deals with both sides, has camped by the Cinderscale dragonkin's hollow.
    .goto 2548,30.2,69.2
    .accept 95792 >>Accept Clear 'em Out - |cMC_FRIENDLY_Gelinda Coppergleam|r |cff9a9a9a(Clear 'em Out)|r
    .req nivel=36
    .goto 2548,30.2,69.2
    .accept 95934 >>Accept Proof of Profit - |cMC_FRIENDLY_Gelinda Coppergleam|r |cff9a9a9a(Proof of Profit)|r
    .req nivel=36
step
    >>|cffffd100The Cinderscale hollow|r
    >>The whelps nest all over the hollow; the warriors guard its back, by the Cubic Draconia. The warriors are level 41-42: pull them one at a time. Scaldaron, a rare elite drake, can be up here too: leave him be unless you have a group.
    .goto 2548,30,72.2,40,0
    .goto 2548,31.1,73.4,26,0
    .goto 2548,29.7,74.5,40,0
    .complete -95792,1 >>Kill |cMC_ENEMY_Cinderscale Whelp|r
    .goto 2548,29.6,73.1
    .complete -95792,2 >>Kill |cMC_ENEMY_Cinderscale Warrior|r
    .goto 2548,30,73.3
    .complete -95934,1 >>Collect |cMC_LOOT_Cubic Draconia|r (Cubic Draconia)
step
    >>|cffffd100Gelinda Coppergleam|r
    .goto 2548,30.2,69.2
    .turnin -95792 >>Turn in Clear 'em Out - |cMC_FRIENDLY_Gelinda Coppergleam|r
    .goto 2548,30.2,69.2
    .turnin -95934 >>Turn in Proof of Profit - |cMC_FRIENDLY_Gelinda Coppergleam|r
step
    >>|cffffd100{area:16735=Meadowsbrook}|r
    >>East to {area:16735=Meadowsbrook}, the Alliance farm by the river: the farmhands work the fields and the feed satchels lie by the barns. {area:16744=Southern Watch}, the Alliance outpost on the road, has guards: pass south of it. Careful: Ghostmaw, an elite (level 42), hunts along the river by the farm: keep an eye on the riverbank.
    .goto 2548,43.1,77.4,40,0
    .goto 2548,42.7,79.8,27,0
    .goto 2548,45.3,77,40,0
    .goto 2548,43.7,81.8,40,0
    .goto 2548,45.4,79.7,40,0
    .goto 2548,46.6,77.7,40,0
    .goto 2548,46,82.8,40,0
    .goto 2548,47.3,81,40,0
    .complete -93786,1 >>Kill |cMC_ENEMY_Meadowsbrook Farmhand|r
    .goto 2548,43.2,82.4,8,0
    .goto 2548,44.6,79.8,8,0
    .goto 2548,45,80.4,8,0
    .goto 2548,45.3,81.8,8,0
    .goto 2548,45.8,79.1,8,0
    .goto 2548,46,82.3,8,0
    .goto 2548,46.1,79.8,8,0
    .goto 2548,46.1,82.8,8,0
    .complete -93787,1 >>Collect |cMC_LOOT_Feed Satchel|r (Feed Satchel)
step
    >>|cffffd100{area:16743=Rog'mar}|r
    >>Back to {area:16743=Rog'mar}, where your Hearthstone is set: Tan'jani on the fort's west side first, then Krom'rosh, Gorg by the cook fire, Kreza Darkthorn and Neza Bloodsnout on your way east through the fort.
    .goto 2548,58.05,45.27
    .turnin -95951 >>Turn in Fetch 'n' Fletch - |cMC_FRIENDLY_Tan'jani|r
    .goto 2548,58.05,45.27
    .accept 95955 >>Accept Stick 'Em - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Stick 'Em)|r
    .req nivel=36;pre=95951
    .goto 2548,59.28,45.64
    .turnin -93786 >>Turn in A Message in Blood - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .turnin -93787 >>Turn in Food for the Taking - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 94480 >>Accept A Gift From Our Enemies - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(A Gift From Our Enemies)|r
    .req nivel=36;pre=93787
    .goto 2548,59.28,45.64
    .accept 94483 >>Accept Show Them How It's Done - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(Show Them How It's Done)|r
    .req nivel=36;todas=93786+93787
    .goto 2548,58.54,44.59
    .turnin -94480 >>Turn in A Gift From Our Enemies - |cMC_FRIENDLY_Gorg|r
    .goto 2548,58.54,44.59
    .accept 94481 >>Accept A Serving of Strength - |cMC_FRIENDLY_Gorg|r |cff9a9a9a(A Serving of Strength)|r
    .req nivel=36;pre=94480
    .goto 2548,59.82,45.98
    .turnin -93788 >>Turn in Borrowed Blades - |cMC_FRIENDLY_Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .turnin -94535 >>Turn in Bristle Hills Bandits - |cMC_FRIENDLY_Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .accept 93976 >>Accept The Goblin Trader - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(The Goblin Trader: for Friz Frazzlespark in {area:16727=Powderfuse Port}, keep it)|r
    .req nivel=36;pre=93788
    .goto 2548,60.5,47.8
    .turnin -94532 >>Turn in Gnoll Infestation - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se onquest,94533
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -94533 >>Turn in Snargl's Snout - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100WANTED: Ghostmaw|r
    >>Ghostmaw is an elite (level 42) who hunts along the river south-west of {area:16743=Rog'mar}, by the Farholde camp you go to next: grouping up is advised. The poster hangs in the middle of the fort.
    .goto 2548,59.5,47
    .accept 95992 >>Accept WANTED: Ghostmaw - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(the WANTED! poster)|r
    .req nivel=38
step
    >>|cffffd100The training grounds|r
    >>North of the fort the Rog'mar Trainees drill: use Gorg's Hearty Stew on them. Careful: Ghostmaw, an elite (level 42), can come up from the river south of the fort: let him pass.
    .goto 2548,60.8,37
    .complete -94481,1 >>Use |cMC_LOOT_Hearty Stew|r
    .use 265066
step
    >>|cffffd100Gorg|r
    .goto 2548,58.54,44.59
    .turnin -94481 >>Turn in A Serving of Strength - |cMC_FRIENDLY_Gorg|r
step
    >>|cffffd100The river and the Farholde camp|r
    >>South-west of Rog'mar the river runs between the farms: impale the Freshwater Crocolisks with Tan'jani's spears. The Alliance trains its scouts and priests at a camp on the far bank. Cavalry Scout Alturin, the Alliance elite, rides the road just east of the camp: pull the scouts and priests away from it. Careful: Ghostmaw, an elite (level 42), hunts along this river: if he comes your way, back off and let him pass.
    .goto 2548,51.75,51.97
    .complete -95955,1 >>Use |cMC_LOOT_Makeshift Stickin' Spear|r |cff9a9a9a(Tan'jani's spears, on the Freshwater Crocolisks in the river)|r
    .use 271639
    .goto 2548,48.4,66,40,0
    .goto 2548,46.3,65.9,40,0
    .goto 2548,46.6,68.7,40,0
    .goto 2548,44.5,63.1,40,0
    .goto 2548,51.4,69.8,37,0
    .complete -94483,1 >>Kill |cMC_ENEMY_Farholde Priest|r
    .goto 2548,47.72,65.62,40,0
    .goto 2548,51.36,69.93,40,0
    .goto 2548,44.74,65.44,40,0
    .complete -94483,2 >>Kill |cMC_ENEMY_Farholde Scout|r
step
    .se group
    >>|cffffd100Ghostmaw|r
    .goto 2548,50,54.4
    .complete -95992,1 >>Collect |cMC_LOOT_Ghostmaw's Fang|r (Ghostmaw)
step
    >>|cffffd100{area:16743=Rog'mar}|r
    .goto 2548,58.05,45.27
    .turnin -95955 >>Turn in Stick 'Em - |cMC_FRIENDLY_Tan'jani|r
    .goto 2548,59.28,45.64
    .turnin -94483 >>Turn in Show Them How It's Done - |cMC_FRIENDLY_Krom'rosh|r
step
    .se onquest,95992
    >>|cffffd100Tan'jani|r
    .goto 2548,58.05,45.27
    .turnin -95992 >>Turn in WANTED: Ghostmaw - |cMC_FRIENDLY_Tan'jani|r
step
    >>|cffffd100Tran'gul|r
    >>Tran'gul stands beside Krom'rosh in the middle of {area:16743=Rog'mar}: now that the Farholde camp has had its lesson, he has work in {area:16723=Sunnyglade}.
    .goto 2548,59.46,44.05
    .accept 94672 >>Accept Encroaching Twilight - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Encroaching Twilight)|r
    .req nivel=36;pre=94483
    .goto 2548,59.46,44.05
    .accept 94680 >>Accept Twilight Missives - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Twilight Missives)|r
    .req nivel=36;pre=94483
step
    >>|cffffd100Fuzzle|r
    >>West of Rog'mar the Twilight cult holds the farm town of {area:16723=Sunnyglade}. Fuzzle, a kobold who wants out, waits in a cage at the arrow.
    .goto 2548,47.2,51.2
    .accept 94961 >>Accept Biting the Hand - |cMC_FRIENDLY_Fuzzle|r |cff9a9a9a(Biting the Hand, Fuzzle in his cage)|r
    .req nivel=36
step
    >>|cffffd100{area:16723=Sunnyglade}|r
    >>The cultists fill the streets and fields; the Shadowmancers on the town's northern side carry the missives. The finger bones drop from all of them. Careful: Chogg'Zac, an elite ogre (level 41), walks the western streets of {area:16723=Sunnyglade}, around 44-47,47-52. Pull the cultists out towards you and let him pass.
    .goto 2548,46.1,54.1,40,0
    .goto 2548,48.3,59,40,0
    .goto 2548,50.3,52.5,40,0
    .goto 2548,52.2,52,40,0
    .goto 2548,51.5,48.5,40,0
    .goto 2548,53.1,48.3,40,0
    .goto 2548,54.8,46.3,40,0
    .goto 2548,52.4,45.1,40,0
    .complete -94672,1 >>Kill |cMC_ENEMY_Twilight Raider|r
    .goto 2548,47.8,52.2,40,0
    .goto 2548,47.7,49.3,40,0
    .goto 2548,49.6,47.5,40,0
    .goto 2548,48.4,44.7,40,0
    .goto 2548,46.5,46.3,40,0
    .goto 2548,45.6,44,40,0
    .goto 2548,45,48.1,40,0
    .goto 2548,43,46.9,40,0
    .complete -94672,2 >>Kill |cMC_ENEMY_Twilight Shadowmancer|r
    .goto 2548,45.35,50.69,35,0
    .goto 2548,43.8,52.6,40,0
    .goto 2548,47.6,50.1,40,0
    .goto 2548,49,52.5,40,0
    .goto 2548,50,50.1,40,0
    .goto 2548,49.1,47.6,40,0
    .goto 2548,48,45,40,0
    .goto 2548,46.3,47.2,40,0
    .complete -94672,3 >>Kill |cMC_ENEMY_Twilight Neophyte|r
    .goto 2548,45.6,55,40,0
    .goto 2548,43.9,52.1,40,0
    .goto 2548,45.7,50.6,40,0
    .goto 2548,45,48.1,40,0
    .goto 2548,46.5,46.3,40,0
    .goto 2548,45.6,44,40,0
    .goto 2548,48.4,44.7,40,0
    .goto 2548,49.6,47.5,40,0
    .complete -94680,1 >>Collect |cMC_LOOT_Twilight Missive|r (Twilight Shadowmancer)
    .goto 2548,45.7,54.9,40,0
    .goto 2548,48.6,58.8,40,0
    .goto 2548,53.2,58,40,0
    .goto 2548,55.7,52.4,40,0
    .goto 2548,58.3,48.5,40,0
    .goto 2548,55.1,42.1,40,0
    .goto 2548,52.8,48.5,40,0
    .goto 2548,49.3,47.3,40,0
    .complete -94961,1 >>Collect |cMC_LOOT_Twilight Finger Bone|r (Twilight Shadowmancer, Twilight Raider, Twilight Neophyte)
step
    >>|cffffd100Fuzzle|r
    >>Fuzzle wants out of {area:16723=Sunnyglade}: lead him west to his treasure at the edge of town and keep the cultists off him.
    .goto 2548,47.2,51.2
    .turnin -94961 >>Turn in Biting the Hand - |cMC_FRIENDLY_Fuzzle|r
    .goto 2548,47.2,51.2
    .accept 94963 >>Accept Biting the Hand - |cMC_FRIENDLY_Fuzzle|r |cff9a9a9a(Biting the Hand)|r
    .req nivel=36;pre=94961
    .goto 2548,41.6,47.7
    .complete -94963 >>Complete Biting the Hand |cff9a9a9a(lead Fuzzle out of {area:16723=Sunnyglade} to his treasure, west of the town)|r
    .goto 2548,41.6,47.7
    .turnin -94963 >>Turn in Biting the Hand
step
    >>|cffffd100Tran'gul|r
    >>East back to {area:16743=Rog'mar}.
    .goto 2548,59.46,44.05
    .turnin -94672 >>Turn in Encroaching Twilight - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .turnin -94680 >>Turn in Twilight Missives - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .accept 94727 >>Accept Digging for Answers - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Digging for Answers: for Clubtoe in {area:16723=Sunnyglade})|r
    .req nivel=36;pre=94680;todas=94672+94680
step
    >>|cffffd100Clubtoe|r
    >>West to {area:16723=Sunnyglade} again: Clubtoe, a Twilight miner who wants out, waits inside the cave under the town's eastern edge, a floor below the street. Talk him round, then hand Tran'gul's quest in; one of the missing ogres stands a few steps west.
    .goto 2548,49.9,46.9
    .complete -94727 >>Complete Digging for Answers |cff9a9a9a(talk Clubtoe round)|r
    .goto 2548,49.9,47.1
    .turnin -94727 >>Turn in Digging for Answers - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .accept 95417 >>Accept The Purple Ones - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(The Purple Ones)|r
    .req nivel=36;pre=94727
    .goto 2548,49.9,47.1
    .accept 95602 >>Accept Sickening Lights - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(Sickening Lights)|r
    .req nivel=36;pre=94727
    .goto 2548,49.2,46.8
    .turnin -95417 >>Turn in The Purple Ones - |cMC_FRIENDLY_Twilight Brute|r
    .goto 2548,49.2,46.8
    .accept 95601 >>Accept The Purple Ones - |cMC_FRIENDLY_Twilight Brute|r |cff9a9a9a(The Purple Ones)|r
    .req nivel=36;pre=95417
step
    >>|cffffd100The ritual grounds|r
    >>The ritualists and their empowered brutes gather at the ritual circles in the middle of {area:16723=Sunnyglade}: wreck five of the circles. Careful: Chogg'Zac, the elite ogre (level 41), walks through here from the western streets: watch for him before each pull.
    .goto 2548,48.6,48.2,40,0
    .goto 2548,49.3,45.7,40,0
    .goto 2548,50.4,46.6,27,0
    .goto 2548,49.8,50,40,0
    .goto 2548,47.8,50.6,40,0
    .goto 2548,45.6,51.2,33,0
    .complete -95601,1 >>Kill |cMC_ENEMY_Empowered Brute|r
    .goto 2548,48.5,44.5,40,0
    .goto 2548,49,47.9,40,0
    .goto 2548,50.3,45.1,40,0
    .goto 2548,51,46.7,40,0
    .goto 2548,49.7,50,40,0
    .goto 2548,47.6,50.4,40,0
    .complete -95601,2 >>Kill |cMC_ENEMY_Twilight Ritualist|r
    .goto 2548,47.7,49.9
    .complete -95602 >>Complete Sickening Lights |cff9a9a9a(destroy 5 Twilight Ritual Circles)|r
step
    >>|cffffd100Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95601 >>Turn in The Purple Ones - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95602 >>Turn in Sickening Lights - |cMC_FRIENDLY_Clubtoe|r
step
    .se group
    >>|cffffd100Twilight No More!|r
    >>Chogg'Zac, the two-headed ogre at the western edge of {area:16723=Sunnyglade}, is an elite (level 41): grouping up is advised. Clubtoe wants both his heads, and the rest of the zone's ogre story waits on them: Land of Giants, Clugfist's quests and the Bloodmaster's Ring in {area:16726=Bolder'ok}, then Da'grosh's camp in the west (about 21,000 XP in all). Skip him and the guide leaves those out.
    .goto 2548,49.9,47.1
    .accept 95427 >>Accept Twilight No More! - |cMC_FRIENDLY_Clubtoe|r
    .req nivel=36;pre=95601;todas=95601+95602
step
    .se group
    >>|cffffd100Chogg'Zac|r
    >>Clear the cultists around him first and come in with full health and mana.
    .goto 2548,44.9,51
    .complete -95427,2 >>Collect |cMC_LOOT_Chogg's Head|r (Chogg'Zac)
    .goto 2548,44.9,51
    .complete -95427,1 >>Collect |cMC_LOOT_Zac's Head|r (Chogg'Zac)
step
    .se complete,95427
    >>|cffffd100Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95427 >>Turn in Twilight No More! - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .accept 95418 >>Accept Spread the Word - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(Spread the Word: for Tran'gul in {area:16743=Rog'mar})|r
    .req nivel=36;pre=95427
step
    .se onquest,95418
    >>|cffffd100Tran'gul|r
    >>East back to {area:16743=Rog'mar}: Clubtoe's word goes to Tran'gul, and Tran'gul's to Clugfist, the ogres' chieftain.
    .goto 2548,59.46,44.05
    .turnin -95418 >>Turn in Spread the Word - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .accept 95420 >>Accept Land of Giants - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Land of Giants: for Clugfist in {area:16726=Bolder'ok})|r
    .req nivel=36;todas=95418+94672+94680+94727+95417+95427+95601+95602
step
    .se group
    >>|cffffd100WANTED: Scoutmaster Vargas|r
    >>Scoutmaster Vargas is an elite (level 42) at the Alliance scouts' camp in the hills south-east of Na'zok, where you go next: grouping up is advised. The poster hangs in the middle of the fort; Neza Bloodsnout takes the eye, later in this guide.
    .goto 2548,59.6,46.9
    .accept 95882 >>Accept WANTED: Scoutmaster Vargas |cff9a9a9a(the Wanted poster)|r
    .req nivel=38
step
    >>|cffffd100Na'zok's camp|r
    >>North-east from {area:16743=Rog'mar} up into the hills: Na'zok watches the Paletusk boars from his camp.
    .goto 2548,70.63,28.13
    .accept 95163 >>Accept Drive Them Back - |cMC_FRIENDLY_Na'zok|r |cff9a9a9a(Drive Them Back)|r
    .req nivel=38
    .goto 2548,70.63,28.13
    .accept 95162 >>Accept Paletusk Harvesting - |cMC_FRIENDLY_Na'zok|r |cff9a9a9a(Paletusk Harvesting)|r
    .req nivel=38
step
    .se onquest,95420
    >>|cffffd100{area:16726=Bolder'ok}|r
    >>North-west to {area:16726=Bolder'ok}, the ogres' town. Clugfist, its chieftain, sits on the hill. The ogres are friendly while you leave them alone.
    .goto 2548,64.42,14.65
    .turnin -95420 >>Turn in Land of Giants - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .accept 95424 >>Accept Might Makes Right - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Might Makes Right)|r
    .req nivel=36;pre=95420
    .goto 2548,64.42,14.65
    .accept 95425 >>Accept Unworthy Champion - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Unworthy Champion)|r
    .req nivel=36;pre=95420
step
    .se onquest,95424+95425
    >>|cffffd100The Twilight ogres' camp|r
    >>The Twilight Maulers and Firecallers camp on the ridge east of Na'zok. Klunk, who carries the Skullbasher, stands among them. Just south of the ogres, Scoutmaster Vargas (an Alliance elite, level 42) and his Farholde Ambushers hold the scouts' camp: keep north of it unless you came with a group for him.
    .goto 2548,67.6,28.5,40,0
    .goto 2548,66.8,31.3,40,0
    .goto 2548,69.7,31.9,40,0
    .goto 2548,69.9,28.8,40,0
    .goto 2548,72.3,34.4,40,0
    .goto 2548,74.7,32.2,40,0
    .goto 2548,76.5,33.5,40,0
    .goto 2548,77.8,31.5,40,0
    .complete -95424,1 >>Kill |cMC_ENEMY_Twilight Mauler|r
    .goto 2548,75.7,26.9
    .complete -95424,2 >>Kill |cMC_ENEMY_Twilight Firecaller|r
    .goto 2548,76.1,27.3,37,0
    .goto 2548,74.06,26.9,18,0
    .goto 2548,73.8,25.1,23,0
    .complete -95425,1 >>Collect |cMC_LOOT_Skullbasher|r (Klunk) |cff9a9a9a(Skullbasher, from Klunk)|r
step
    .se group
    >>|cffffd100Scoutmaster Vargas|r
    .goto 2548,75.4,34.3
    .complete -95882,1 >>Collect |cMC_LOOT_Scoutmaster's Eye|r (Scoutmaster Vargas)
step
    >>|cffffd100The paletusks|r
    >>South down the hills, round the west side of the Alliance scouts' camp: tap the Young Paletusks with Na'zok's staff to send them home; the Mature Paletusks around the hills drop the boar meat.
    .goto 2548,72.4,39.5
    .complete -95163,1 >>Use |cMC_LOOT_Swineherd's Staff|r |cff9a9a9a(Swineherd's Staff, on the Young Paletusks)|r
    .use 268521
    .goto 2548,70.58,31.48,40,0
    .goto 2548,66.65,27.1,40,0
    .goto 2548,71.81,26.54,15,0
    .complete -95162,1 >>Collect |cMC_LOOT_Chunk of Boar Meat|r |cff9a9a9a(Chunk of Boar Meat, from the Mature Paletusks)|r
step
    >>|cffffd100Na'zok|r
    .goto 2548,70.63,28.13
    .turnin -95163 >>Turn in Drive Them Back - |cMC_FRIENDLY_Na'zok|r
    .goto 2548,70.63,28.13
    .turnin -95162 >>Turn in Paletusk Harvesting - |cMC_FRIENDLY_Na'zok|r
step
    >>|cffffd100Jom-jom's Escape|r
    >>Jom-jom waits at the back of the cave by the Twilight ogres' camp north-east of Na'zok: go all the way in to find him, then take him home to {area:16726=Bolder'ok} and keep the cultists off him. If he falls, take the quest from him again.
    .goto 2548,73.4,24.7
    .accept 94556 >>Accept Jom-jom's Escape - |cMC_FRIENDLY_Jom-jom|r |cff9a9a9a(Jom-jom, in the cave)|r
    .req nivel=36
    .goto 2548,64.4,15.6
    .complete -94556 >>Complete Jom-jom's Escape |cff9a9a9a(help Jom-jom reach {area:16726=Bolder'ok})|r
step
    >>|cffffd100{area:16726=Bolder'ok}|r
    >>Back to Clugfist on his hill. Jezap Jinglesprocket runs the Bloodmaster's Ring just below it.
    .goto 2548,64.42,14.65
    .turnin -94556 >>Turn in Jom-jom's Escape - |cMC_FRIENDLY_Clugfist|r
step
    .se turnedin,95420
    >>|cffffd100Clugfist|r
    .goto 2548,64.42,14.65
    .turnin -95424 >>Turn in Might Makes Right - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .turnin -95425 >>Turn in Unworthy Champion - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .accept 95428 >>Accept Clugfist's Decree - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Clugfist's Decree: for Krom'rosh in {area:16743=Rog'mar}, later in this guide)|r
    .req nivel=36;pre=95424;todas=95424+95425
    .goto 2548,64.42,14.65
    .accept 94668 >>Accept Bloodmaster's Ring - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Bloodmaster's Ring)|r
    .req nivel=36;pre=95424;todas=95424+95425
    .goto 2548,65.6,21.19
    .turnin -94668 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se onquest,94669
    >>|cffffd100The Bloodmaster's Ring: Buzzbeak|r
    >>Each bout is a fight in the ring below Clugfist's hill against an elite: Buzzbeak (41), Kronk and Bonegnaw (42), Mog'thar (43), Snufflesnout (44) and Chub'chob (45). Come in rested, with full health and mana; if a bout goes wrong, Jezap Jinglesprocket offers it again.
    .goto 2548,65.6,21.19
    .turnin -94669 >>Turn in Pay to Play - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .goto 2548,65.7,20.2
    .complete -94670 >>Complete Bloodmaster's Ring |cff9a9a9a(beat Buzzbeak)|r
    .goto 2548,65.6,21.19
    .turnin -94670 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94670
    >>|cffffd100The Bloodmaster's Ring: Kronk and Bonegnaw|r
    .goto 2548,65.7,20.2
    .complete -94739 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94739 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .goto 2548,65.7,20.2
    .complete -94962 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94962 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94962
    .se group
    >>|cffffd100The Bloodmaster's Ring: Mog'thar|r
    >>Mog'thar is a level 43 elite, at or above your level here: a hard one-on-one fight in the ring, where nobody can help you. Take it only rested, with full health and mana; Gobam's and Hamur's errands and the last two bouts come after him.
    .goto 2548,65.6,21.19
    .accept 94964 >>Accept Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r |cff9a9a9a(Mog'thar (43))|r
    .req nivel=36;pre=94962
    .goto 2548,65.7,20.2
    .complete -94964 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94964 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94964
    >>|cffffd100Gobam and Hamur|r
    >>With Mog'thar beaten, Jezap Jinglesprocket sends you to Gobam, who keeps the Ring's beasts a few steps north-east of the ring; Hamur, just south of the ring, wants good rock.
    .goto 2548,65.6,21.19
    .accept 94733 >>Accept Our Ogre Friend - |cMC_FRIENDLY_Jezap Jinglesprocket|r |cff9a9a9a(Jezap Jinglesprocket: Our Ogre Friend)|r
    .req nivel=36;pre=94964
    .goto 2548,66.89,17.25
    .turnin -94733 >>Turn in Our Ogre Friend - |cMC_FRIENDLY_Gobam|r
    .goto 2548,66.89,17.25
    .accept 94734 >>Accept A Boar's Delight - |cMC_FRIENDLY_Gobam|r |cff9a9a9a(A Boar's Delight)|r
    .req nivel=36;pre=94733
    .goto 2548,67.11,21.71
    .accept 95183 >>Accept Step One: Rock - |cMC_FRIENDLY_Hamur|r |cff9a9a9a(Hamur: Step One: Rock)|r
    .req nivel=38;pre=95424
step
    .se onquest,95183
    >>|cffffd100The rock piles|r
    >>South-east from {area:16726=Bolder'ok} on the way down to the port: Hamur's rock piles lie in the hills just south of the town and on the slopes west of the Twilight ogres' camp.
    .goto 2548,65.2,25,8,0
    .goto 2548,66.4,25.5,8,0
    .goto 2548,67.1,29,8,0
    .goto 2548,68.4,29.2,8,0
    .goto 2548,68.5,25.5,8,0
    .goto 2548,70.8,34.9,8,0
    .goto 2548,71.7,34,8,0
    .goto 2548,72.4,34.9,8,0
    .complete -95183,1 >>Collect |cMC_LOOT_Good Rock|r (Rock Pile)
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>South-east down out of the hills to {area:16727=Powderfuse Port}, the goblins' harbour on the coast. Friz Frazzlespark keeps a stall at the west end of the docks, Fimbo Greasemitz cooks by the inn, and Wharfmaster Whizzbuzz works the north pier.
    .goto 2548,77,52.83
    .turnin -93976 >>Turn in The Goblin Trader - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95288 >>Accept Smuggler's Paradise - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Smuggler's Paradise)|r
    .req nivel=38;pre=94928+93976
    .goto 2548,78.91,54.15
    .accept 95121 >>Accept A Taste of the Sea - |cMC_FRIENDLY_Fimbo Greasemitz|r |cff9a9a9a(Fimbo Greasemitz: A Taste of the Sea)|r
    .req nivel=36
    .goto 2548,78.5,53.9
    .accept 95254 >>Accept WANTED: Trapclaw - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(The WANTED! poster by the inn: Trapclaw)|r
    .req nivel=36
    .goto 2548,79.34,52.69
    .accept 95118 >>Accept Saltwater Savages - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Wharfmaster Whizzbuzz: Saltwater Savages)|r
    .req nivel=36
    .goto 2548,79.34,52.69
    .accept 95119 >>Accept Unfriendly Competition - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Unfriendly Competition)|r
    .req nivel=38
step
    .se onquest,97332
    >>|cffffd100Wharfmaster Whizzbuzz|r
    >>Wharfmaster Whizzbuzz on the north pier takes Lozgil's Twice Reordered Package.
    .goto 2548,79.34,52.69
    .turnin -97332 >>Turn in Twice Misplaced Trust - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
step
    .se group
    >>|cffffd100WANTED: Old Rot-Chum|r
    >>Old Rot-Chum is an elite (level 42) on the south shore: grouping up is advised.
    .goto 2548,78.5,53.9
    .accept 95120 >>Accept WANTED: Old Rot-Chum - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(The WANTED! poster by the inn)|r
    .req nivel=36
step
    >>|cffffd100The murlocs, south-west|r
    >>South-west along the shore from the port: the saltwater murlocs camp on the beaches. On the way, a painted hide is stretched beside the path: it starts Terrors From the Deep for Argo Brinewhistle at the docks.
    .goto 2548,72.22,61.89
    .accept 95260 >>Accept Terrors From the Deep - |cMC_FRIENDLY_Painted Hide|r |cff9a9a9a(Painted Hide: Terrors From the Deep)|r
    .goto 2548,72.8,61.2,40,0
    .goto 2548,71.9,62.8,40,0
    .goto 2548,70.6,65.7,40,0
    .goto 2548,70.3,68.3,40,0
    .goto 2548,70.1,72.1,40,0
    .goto 2548,73,71.4,40,0
    .goto 2548,74.1,67.8,40,0
    .goto 2548,74.3,65.9,40,0
    .complete -95121,1 >>Collect |cMC_LOOT_Saltwater Murloc Eye|r (Murloc Warrior, Murloc Tideskimmer, Murloc Oracle)
    .goto 2548,71.8,62.8,40,0
    .goto 2548,70.6,67,40,0
    .goto 2548,70.1,72.1,40,0
    .goto 2548,66.79,74.02,36,0
    .goto 2548,73.8,75.1,40,0
    .goto 2548,74.1,77.4,40,0
    .goto 2548,76.4,72,40,0
    .goto 2548,78,72.8,40,0
    .complete -95118,1 >>Kill |cMC_ENEMY_Murloc Warrior|r
    .goto 2548,72.9,61,40,0
    .goto 2548,71.9,62.9,40,0
    .goto 2548,74.6,62.1,40,0
    .goto 2548,74.14,67.5,40,0
    .goto 2548,76.2,71.9,40,0
    .goto 2548,77.5,73.7,40,0
    .goto 2548,74.1,75.5,40,0
    .goto 2548,74.6,78,40,0
    .complete -95118,2 >>Kill |cMC_ENEMY_Murloc Oracle|r
step
    .se group
    >>|cffffd100Old Rot-Chum|r
    .goto 2548,77.4,72.3
    .complete -95120,1 >>Collect |cMC_LOOT_Rot-Covered Harpoon|r (Old Rot-Chum)
step
    >>|cffffd100Back through the port|r
    >>Back north along the shore: hand in the murlocs and the hide on the docks on your way to the crawlers.
    .goto 2548,79.34,52.69
    .turnin -95118 >>Turn in Saltwater Savages - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.85,52.43
    .turnin -95260 >>Turn in Terrors From the Deep - |cMC_FRIENDLY_Argo Brinewhistle|r
    .goto 2548,79.85,52.43
    .accept 95261 >>Accept It Takes Guts - |cMC_FRIENDLY_Argo Brinewhistle|r |cff9a9a9a(It Takes Guts: the beasts' entrails come as you go; the mushrooms grow on the ridge west of the pirates)|r
    .req nivel=38;pre=95260
step
    #completewith argo
    >>|cffffd100Beast Entrails as you go|r
    >>Most beasts in the {zone:2548=Riverglades} drop Beast Entrails for Argo Brinewhistle: the shore crawlers on this coast and the boars on the ridge west of the pirates. Careful: Old Rot-Chum (elite, 42) wanders the shore and Ghostmaw (elite, 42) the river: take your beasts away from them.
    .goto 2548,81.6,51.5,40,0
    .goto 2548,80.69,53.41,31,0
    .goto 2548,81.2,49.1,40,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .goto 2548,85,41.4,40,0
    .goto 2548,86.3,43.6,40,0
    .complete -95261,1 >>Collect |cMC_LOOT_Beast Entrails|r (Shore Crawler, Young Paletusk, High Plains Buzzard)
step
    >>|cffffd100The crawlers and Trapclaw|r
    >>North along the beach from the docks: the crawlers drop the meat for Fimbo Greasemitz, and their entrails count for Argo Brinewhistle. Trapclaw, a big crab, scuttles along the rocks east of the docks. Gul'gash, a rare elite of level 49, roams this coast from the docks up to the pirates' camp: if you see him, keep well away.
    .goto 2548,81.6,51.5,40,0
    .goto 2548,81.2,49.1,40,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .goto 2548,85,41.4,40,0
    .goto 2548,86.3,43.6,40,0
    .goto 2548,87.6,44.8,40,0
    .complete -95121,2 >>Collect |cMC_LOOT_Sand Crawler Meat|r (Shore Crawler, Sand Crawler)
    .goto 2548,81.6,54.9,40,0
    .goto 2548,82.1,52.3,40,0
    .goto 2548,83.3,55.2,40,0
    .goto 2548,80,56.1,40,0
    .goto 2548,79.4,52.9,40,0
    .goto 2548,84.4,53,36,0
    .goto 2548,80.6,50.1,40,0
    .goto 2548,83.9,50.6,40,0
    .complete -95254,1 >>Collect |cMC_LOOT_Trapclaw's Pincer|r (Trapclaw)
step
    >>|cffffd100The Eastsea pirates|r
    >>North-east along the coast to the pirates' camp on the cliffs. The buccaneers and musketeers carry the smuggled goods. Gul'gash walks the camp too: keep an eye out for him.
    .goto 2548,82,45.1,40,0
    .goto 2548,84,45.4,40,0
    .goto 2548,85.5,40.4,40,0
    .goto 2548,87,38,40,0
    .goto 2548,87.7,40.7,40,0
    .goto 2548,90,39.9,40,0
    .goto 2548,88.3,35.3,40,0
    .goto 2548,88.1,32.2,40,0
    .complete -95119,1 >>Kill |cMC_ENEMY_Eastsea Buccaneer|r
    .goto 2548,83.5,43.7,40,0
    .goto 2548,83.4,41.2,40,0
    .goto 2548,85.4,42.3,40,0
    .goto 2548,85.2,39.1,40,0
    .goto 2548,87.1,38.6,40,0
    .goto 2548,88.1,41.1,40,0
    .goto 2548,88.8,43.3,40,0
    .goto 2548,90.2,40.2,40,0
    .complete -95119,2 >>Kill |cMC_ENEMY_Eastsea Musketeer|r
    .goto 2548,83.5,43.5,40,0
    .goto 2548,83.1,41,40,0
    .goto 2548,85.3,41.6,40,0
    .goto 2548,85.3,39.2,40,0
    .goto 2548,85.6,36.8,40,0
    .goto 2548,85.8,34,40,0
    .goto 2548,88.2,34.3,40,0
    .goto 2548,87.9,36.7,40,0
    .complete -95288,1 >>Collect |cMC_LOOT_Smuggled Goods|r (Eastsea Musketeer, Eastsea Buccaneer)
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Back to the port, from the north pier west through the docks.
    .goto 2548,79.34,52.69
    .turnin -95119 >>Turn in Unfriendly Competition - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .accept 95122 >>Accept Unchecked Expansion - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Unchecked Expansion)|r
    .req nivel=38;pre=95119
    .goto 2548,79.34,52.69
    .accept 95123 >>Accept A Blast Ye Scurvy Dogs! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(A Blast Ye Scurvy Dogs!)|r
    .req nivel=38;pre=95119
    .goto 2548,78.91,54.15
    .turnin -95254 >>Turn in WANTED: Trapclaw - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .goto 2548,78.91,54.15
    .turnin -95121 >>Turn in A Taste of the Sea - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .goto 2548,77,52.83
    .turnin -95288 >>Turn in Smuggler's Paradise - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95293 >>Accept Smuggler's Special - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Smuggler's Special: for Captain Bentcoin at the pirates' camp)|r
    .req nivel=38;pre=95288
step
    .se onquest,95120
    .se complete,95120
    >>|cffffd100Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95120 >>Turn in WANTED: Old Rot-Chum - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
step
    >>|cffffd100The pirates' second wave|r
    >>North along the coast from the port: the Eastsea raiders and bombardiers have dug in on the slopes west of the buccaneers' camp, among their powder kegs. Watch for Gul'gash on these cliffs. Careful: the Eastsea Raiders are level 44-45, a level or two over you here: pull them one at a time from the edge of the slopes and keep clear of the camp behind them.
    .goto 2548,78.7,40.6,40,0
    .goto 2548,78.5,37.6,40,0
    .goto 2548,80.2,37,40,0
    .goto 2548,78.9,34.5,40,0
    .goto 2548,80.3,32.4,40,0
    .goto 2548,78.6,31.3,40,0
    .goto 2548,77.5,29,40,0
    .goto 2548,81.1,26.5,40,0
    .complete -95122,1 >>Kill |cMC_ENEMY_Eastsea Raider|r
    .goto 2548,79.1,33.8
    .complete -95122,2 >>Kill |cMC_ENEMY_Eastsea Bombardier|r
    .goto 2548,77.6,33.7,8,0
    .goto 2548,77.7,31.7,8,0
    .goto 2548,78.2,34.7,8,0
    .goto 2548,78.2,37.3,8,0
    .goto 2548,78.6,31.8,8,0
    .goto 2548,78.6,35.9,8,0
    .goto 2548,79.2,31.9,8,0
    .goto 2548,79.5,30.9,8,0
    .complete -95123,1 >>Collect |cMC_LOOT_Eastsea Powder Keg|r (Eastsea Powder Keg)
step
    .se onquest,94734
    >>|cffffd100Sweetberries|r
    >>Gobam's Sweetberry bushes grow on these slopes among the raiders' powder kegs, the last one a little to the north.
    .goto 2548,78.5,37.1,8,0
    .goto 2548,78.7,38.2,8,0
    .goto 2548,78.8,30.9,8,0
    .goto 2548,79.2,37.5,8,0
    .goto 2548,79.3,36.9,8,0
    .complete -94734,1 >>Collect |cMC_LOOT_Sweetberry|r (Sweetberry)
step
    >>|cffffd100Captain Bentcoin|r
    >>East along the cliffs to the far end of the pirates' camp: Captain Bentcoin waits by the water, Captain Haynes beside him.
    .goto 2548,91.2,39.7
    .turnin -95293 >>Turn in Smuggler's Special - |cMC_FRIENDLY_Captain Bentcoin|r
    .goto 2548,91.2,39.8
    .accept 95294 >>Accept Smuggler's Bargain - |cMC_FRIENDLY_Captain Haynes|r |cff9a9a9a(Captain Haynes: Smuggler's Bargain)|r
    .req nivel=38;pre=95293
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Back to the port.
    .goto 2548,79.34,52.69
    .turnin -95122 >>Turn in Unchecked Expansion - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95123 >>Turn in A Blast Ye Scurvy Dogs! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .accept 95165 >>Accept See Ya, Scallywags! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(See Ya, Scallywags!)|r
    .req nivel=38;pre=95123
    .goto 2548,79.34,52.69
    .accept 95124 >>Accept Admiral Lamora - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Admiral Lamora)|r
    .req nivel=38;pre=95123
    .goto 2548,77,52.83
    .turnin -95294 >>Turn in Smuggler's Bargain - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95296 >>Accept Shipping and Handling - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Friz Frazzlespark: Shipping and Handling, for Wharfmaster Steamfizzle at {area:977=Steamwheedle Port} in the {zone:1444=Feralas} & {zone:1446=Tanaris} guide)|r
    .req nivel=36;pre=95294
step
    >>|cffffd100The pirates' ships|r
    >>Out to the pirates' cliffs once more. Plant Whizzbuzz's charges on the three ships moored below the camp, south to north. Admiral Lamora walks the middle ship's top deck; her loot chest is below deck. Keep an eye out for Gul'gash on the way. Careful: Admiral Lamora is level 45, a level or two over you here: clear the deck around her first and come in with full health.
    .goto 2548,90.9,39.5
    .complete -95165,3 >>Use |cMC_LOOT_Remote Explosive Charge|r |cff9a9a9a(on board, at the arrow)|r
    .use 268505
    .goto 2548,90.6,30
    .complete -95124,1 >>Kill |cMC_ENEMY_Admiral Lamora|r
    .goto 2548,90.5,29.4
    .complete -95124,2 >>Collect |cMC_LOOT_Lamora's Loot|r (Lamora's Loot)
    .goto 2548,90.6,29.6
    .complete -95165,2 >>Use |cMC_LOOT_Remote Explosive Charge|r |cff9a9a9a(on board, at the arrow)|r
    .use 268505
    .goto 2548,88.3,25.8
    .complete -95165,1 >>Use |cMC_LOOT_Remote Explosive Charge|r |cff9a9a9a(on board, at the arrow)|r
    .use 268505
step
    >>|cffffd100Rotflesh Mushrooms|r
    >>West from the northern ship, up the ridge: the Rotflesh Mushrooms grow among the rocks, close to the Twilight ogres' camp. The Mature Paletusks on the ridge give entrails too.
    .goto 2548,73.3,24.7,8,0
    .goto 2548,74,24.5,8,0
    .goto 2548,74,25.4,8,0
    .goto 2548,74.5,27.2,8,0
    .goto 2548,74.7,25.6,8,0
    .goto 2548,75.1,25.1,8,0
    .goto 2548,75.4,27.3,8,0
    .goto 2548,75.6,26,8,0
    .complete -95261,2 >>Collect |cMC_LOOT_Rotflesh Mushroom|r (Rotflesh Mushroom)
step
    .se !has,268632,15
    >>|cffffd100Finish the Beast Entrails|r
    >>South-east back towards the port: the shore crawlers on the beach north of the docks are the quickest entrails. Gul'gash wanders down to this beach too.
    .goto 2548,81.2,49.1,40,0
    .goto 2548,81.6,51.5,40,0
    .goto 2548,80.69,53.41,31,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,83.9,49.2,40,0
    .goto 2548,82.7,43.2,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .complete -95261,1 >>Collect |cMC_LOOT_Beast Entrails|r (Shore Crawler, Mature Paletusk, Plains Prowler)
step
    #label argo
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Down to the port.
    .goto 2548,79.34,52.69
    .turnin -95165 >>Turn in See Ya, Scallywags! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95124 >>Turn in Admiral Lamora - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.85,52.43
    .turnin -95261 >>Turn in It Takes Guts - |cMC_FRIENDLY_Argo Brinewhistle|r
step
    .se onquest,95267
    >>|cffffd100The Monster Surfaces|r
    >>The Monstrous Threshadon comes up when you call him: right-click the thing floating in the water at the arrow, in the shallows south-west of the port, and he surfaces there. Old Rot-Chum, an elite, walks the shore close by: give him room.
    .goto 2548,74.4,72.4
    .complete -95267,1 >>Collect |cMC_LOOT_Sea Monster's Head|r (Monstrous Threshadon) |cff9a9a9a(Sea Monster's Head, where the Threshadon surfaces when you call him)|r
step
    .se onquest,95267
    >>|cffffd100Argo Brinewhistle|r
    .goto 2548,79.85,52.43
    .turnin -95267 >>Turn in The Monster Surfaces - |cMC_FRIENDLY_Argo Brinewhistle|r
step
    .se onquest,94734
    >>|cffffd100The river: Riverweed|r
    >>From the port, ride north-west to the river and follow it upstream towards {area:16726=Bolder'ok}: Gobam's Riverweed grows along its banks between {area:16743=Rog'mar} and {area:16726=Bolder'ok}.
    .goto 2548,41.8,65.1,8,0
    .goto 2548,42.4,66.9,8,0
    .goto 2548,42.6,59.8,8,0
    .goto 2548,43.3,56.4,8,0
    .goto 2548,45.5,69.6,8,0
    .goto 2548,49,79.2,8,0
    .goto 2548,49.7,78.9,8,0
    .goto 2548,49.9,81.3,8,0
    .complete -94734,2 >>Collect |cMC_LOOT_Riverweed|r (Riverweed)
step
    .se onquest,95183
    >>|cffffd100{area:16726=Bolder'ok}|r
    .goto 2548,67.11,21.71
    .turnin -95183 >>Turn in Step One: Rock - |cMC_FRIENDLY_Hamur|r
step
    .se onquest,94734
    >>|cffffd100Gobam|r
    >>North up the river to {area:16726=Bolder'ok}: Hamur just south of the ring, Gobam north-east of it, then Jezap Jinglesprocket.
    .goto 2548,66.89,17.25
    .turnin -94734 >>Turn in A Boar's Delight - |cMC_FRIENDLY_Gobam|r
    .goto 2548,66.89,17.25
    .accept 94737 >>Accept A Treat for a Friend - |cMC_FRIENDLY_Gobam|r |cff9a9a9a(A Treat for a Friend)|r
    .req nivel=36;pre=94734
    .goto 2548,65.6,21.19
    .turnin -94737 >>Turn in A Treat for a Friend - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94737
    .se group
    >>|cffffd100The Bloodmaster's Ring: Snufflesnout|r
    >>Snufflesnout (44) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana.
    .goto 2548,65.6,21.19
    .accept 94965 >>Accept Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r |cff9a9a9a(Snufflesnout (44))|r
    .req nivel=36;todas=94737+94734
    .goto 2548,65.7,20.2
    .complete -94965 >>Complete Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94965 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94965
    .se group
    >>|cffffd100The Bloodmaster's Ring: Chub'chob|r
    >>Chub'chob (45) is elite: a hard one-on-one fight in the ring, where nobody can help you. Come in rested, with full health and mana.
    .goto 2548,65.6,21.19
    .accept 95063 >>Accept Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r |cff9a9a9a(Chub'chob (45))|r
    .req nivel=36;todas=94965+94734+94737
    .goto 2548,65.7,20.2
    .complete -95063 >>Complete Bloodmaster's Ring
    .goto 2548,64.42,14.65
    .turnin -95063 >>Turn in Bloodmaster's Ring - |cMC_FRIENDLY_Clugfist|r
step
    .se onquest,95428
    >>|cffffd100{area:16743=Rog'mar}|r
    >>Back to {area:16743=Rog'mar}: from {area:16726=Bolder'ok} south-west down the river, or from the port, where your Hearthstone is set. Krom'rosh in the middle of the fort: Clugfist's word sends him looking for Da'grosh, his warrior in the west.
    .goto 2548,59.28,45.64
    .turnin -95428 >>Turn in Clugfist's Decree - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 94744 >>Accept The Wayward Warrior - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(The Wayward Warrior: for Da'grosh, west of {area:16723=Sunnyglade})|r
    .req nivel=38;pre=95428
step
    .se onquest,95882
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -95882 >>Turn in WANTED: Scoutmaster Vargas - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se !onquest,94744
    .se !turnedin,94744
    .se taxi,21
    >>|cffffd100Fly to {area:340=Kargath}|r
    >>The rest of this guide is Da'grosh's camp in the west, which waits on Chogg'Zac: without him the {zone:2548=Riverglades} end here. Back to {area:16743=Rog'mar} from the port, where your Hearthstone is set: Grakna, the wind rider master in the middle of the fort, flies to {area:340=Kargath} in the {area:3=Badlands}, where the next guide starts.
    .fly Kargath,340 >>Fly to {area:340=Kargath}
step
    .se onquest,94744
    >>|cffffd100Da'grosh|r
    >>West from {area:16743=Rog'mar} through {area:16723=Sunnyglade} and on up the valley towards {area:16685=Twilight's Shroud}: Da'grosh, Krom'rosh's wayward warrior, keeps a camp in the hills below the Twilight cult's fortress.
    .goto 2548,33.4,38
    .turnin -94744 >>Turn in The Wayward Warrior - |cMC_FRIENDLY_Da'grosh|r
    .goto 2548,33.4,38
    .accept 95431 >>Accept Rumblings of Discontent - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Rumblings of Discontent)|r
    .req nivel=38;pre=94744
    .goto 2548,33.4,38
    .accept 94745 >>Accept Carving a Path - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Carving a Path)|r
    .req nivel=38;pre=94744
    .goto 2548,33.4,38
    .accept 94748 >>Accept Break Their Chains - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Break Their Chains)|r
    .req nivel=38;pre=94744
step
    .se onquest,95431
    >>|cffffd100Crag'rog|r
    >>Crag'rog, a {area:16726=Bolder'ok} ogre, hides in the cave west of Da'grosh's camp.
    .goto 2548,27.29,36.97
    .turnin -95431 >>Turn in Rumblings of Discontent - |cMC_FRIENDLY_Crag'rog|r
    .goto 2548,27.29,36.97
    .accept 95432 >>Accept Rise Up! - |cMC_FRIENDLY_Crag'rog|r |cff9a9a9a(Rise Up!)|r
    .req nivel=36;pre=95431
step
    .se onquest,94745+94748
    >>|cffffd100The Twilight camps|r
    >>The cult's camps fill the valley south and west of Da'grosh. Twilight Champions drop the Twilight Key that frees a captive Rog'mar Scout: free them as you find them. Twilight Enforcers (elites, level 45) patrol through the camps: watch where they walk before each pull. Overlord Kilgar and Executioner Morg (elites, 46) hold the fortress at the valley's head: pull the cultists away from them.
    .goto 2548,28,36.7,40,0
    .goto 2548,29.1,39.8,40,0
    .goto 2548,29.9,36,40,0
    .goto 2548,26.7,40.6,40,0
    .goto 2548,31.2,39.1,40,0
    .goto 2548,29.9,42.2,40,0
    .goto 2548,31.72,43.1,23,0
    .goto 2548,29.9,45.3,40,0
    .complete -94745,1 >>Kill |cMC_ENEMY_Twilight Fanatic|r
    .goto 2548,28.5,37.1,40,0
    .goto 2548,28.6,39.9,40,0
    .goto 2548,30.1,35.5,40,0
    .goto 2548,26.7,41.1,40,0
    .goto 2548,30.7,38.8,40,0
    .goto 2548,30.5,41.4,40,0
    .goto 2548,31.99,45.85,15,0
    .complete -94745,2 >>Kill |cMC_ENEMY_Twilight Corrupter|r
    .goto 2548,28.6,36.4,40,0
    .goto 2548,28.5,39.3,40,0
    .goto 2548,29.7,41.4,40,0
    .goto 2548,32.1,42.07,15,0
    .goto 2548,34,40.1,40,0
    .goto 2548,34.5,43.9,40,0
    .goto 2548,37.9,46.1,40,0
    .goto 2548,31.6,49.6,40,0
    .complete -94745,3 >>Kill |cMC_ENEMY_Twilight Champion|r
    .goto 2548,29.4,40.5
    .complete -94748 >>Complete Break Their Chains |cff9a9a9a(free five captive Rog'mar Scouts)|r
step
    .se onquest,95432
    >>|cffffd100The ogre mine|r
    >>North of the camps the cult works ogre miners in a mine: talk five of them into rising up against their masters. Careful: Twilight Enforcers (elites, level 45) walk past the mine's mouth on their way through the camps. Wait for one to pass before you go in.
    .goto 2548,26.9,34.9
    .complete -95432 >>Complete Rise Up! |cff9a9a9a(recruit five Ogre Miners)|r
step
    .se onquest,95432
    >>|cffffd100Crag'rog|r
    .goto 2548,27.29,36.97
    .turnin -95432 >>Turn in Rise Up! - |cMC_FRIENDLY_Crag'rog|r
step
    .se onquest,94745+94748
    >>|cffffd100Da'grosh|r
    .goto 2548,33.4,38
    .turnin -94745 >>Turn in Carving a Path - |cMC_FRIENDLY_Da'grosh|r
    .goto 2548,33.4,38
    .turnin -94748 >>Turn in Break Their Chains - |cMC_FRIENDLY_Da'grosh|r
step
    .se group
    .se turnedin,94745
    >>|cffffd100Bring Me His Head|r
    >>Overlord Kilgar is an elite (level 46) in the fortress at the head of the valley, with the Enforcers around him: grouping up is advised.
    .goto 2548,33.4,38
    .accept 94768 >>Accept Bring Me His Head - |cMC_FRIENDLY_Da'grosh|r
    .req nivel=38;todas=94745+94748
    .goto 2548,26.1,43.9
    .complete -94768,1 >>Collect |cMC_LOOT_Kilgar's Head|r (Overlord Kilgar)
    .goto 2548,33.4,38
    .turnin -94768 >>Turn in Bring Me His Head - |cMC_FRIENDLY_Da'grosh|r
step
    .se !zone,3
    >>|cffffd100{area:16685=Twilight's Shroud}|r
    >>The next guide flies from {area:340=Kargath} in the {area:3=Badlands}: up through {area:16685=Twilight's Shroud}, the pass at the valley's north-west end, just north of Da'grosh's camp. Coming from {area:16743=Rog'mar}, ride west through {area:16723=Sunnyglade} and keep north of the Twilight camps below the pass.
    .goto 2548,32,29.9,20
step
    >>|cffffd100{area:340=Kargath}|r
    >>Across the {area:3=Badlands} to {area:340=Kargath}, the Horde fortress built into the cliffs at the zone's western edge: its flight master stands at the foot of the fortress.
    .goto 1418,4,44.73
    .fp Kargath,21 >>Learn the flight path: {area:340=Kargath}
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/02-feralas
#levels 44-47
#name 44-47 {zone:1434=Stranglethorn Vale}, {zone:1435=Swamp of Sorrows}, {zone:1446=Tanaris} & {zone:1444=Feralas}
#group Magrão Community
#next P:40-50/shendralas

step
    .se zone,3
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100Fly to Grom'gol|r
    >>Coming from the {zone:2548=Riverglades}: {area:340=Kargath}'s flight master stands at the foot of the fortress.
    .fly Grom'gol, >>Fly to Grom'gol
step
    .se zone,8
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100Fly to Grom'gol|r
    .fly Grom'gol, >>Fly to Grom'gol
step
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>The flight lands at Grom'gol. Stranglethorn's harder errands, carried from your first visit, fit you now: the Skullsplitter chief, Zanzil's camps, {area:35=Booty Bay}'s pirates, the naga coast and Mokk the Savage, before the {zone:1435=Swamp of Sorrows} and the {zone:1458=Undercity}. The Bubbling Cauldron beside Nimboya has the Skullsplitter chief's quest.
    .goto 1434,32.15,27.54
    .accept 586 >>Accept Speaking with Gan'zulah - |cMC_FRIENDLY_Bubbling Cauldron|r |cff9a9a9a(the Bubbling Cauldron: Speaking with Gan'zulah)|r
    .req nivel=30;pre=584
step
    #completewith cauldron
    .se level,>=,44
    .se onquest,586
    .se !complete,586
    .se onquest,209+598
    >>|cffffd100Tusks and necklaces on the Skullsplitter hunt|r
    >>The hunters also drop Kebok's tusks and Kin'weelay's necklaces. Collect any you still need during the cauldron hunt.
    .goto 1434,45.56,38.64,40,0
    .goto 1434,47.4,39,15,0
    .goto 1434,45.7,43.3,40,0
    .complete -209,1 >>Collect |cMC_LOOT_Skullsplitter Tusk|r
    .goto 1434,45.56,38.64,40,0
    .goto 1434,47.01,39.95,40,0
    .complete -598,1 >>Collect |cMC_LOOT_Split Bone Necklace|r
step
    >>|cffffd100Zul'Mamwe|r
    >>Ride east to the Skullsplitter ruins east of the Venture Co. mine. The headhunters, berserkers and hunters roam the ruins. Ana'thek the Cruel (45) carries the Broken Armor for Speaking with Gan'zulah: he walks the south-western ruins with two guards and sometimes stands in a small cave there. Pull the guards first.
    .goto 1434,45.2,40,40,0
    .goto 1434,45.7,43.3,40,0
    .complete -586,1 >>Kill |cMC_ENEMY_Skullsplitter Hunter|r |cff9a9a9a(Skullsplitter Hunter walks around here: look inside the circle on the map)|r
    .goto 1434,47.8,43,30,0
    .goto 1434,46.1,44.7,15,0
    .goto 1434,43.6,45.6,15,0
    .complete -586,2 >>Kill |cMC_ENEMY_Skullsplitter Headhunter|r
    .goto 1434,47.9,43.7,32,0
    .goto 1434,47,44.5,32,0
    .goto 1434,44.42,44.72,29,0
    .complete -586,3 >>Kill |cMC_ENEMY_Skullsplitter Berserker|r
    .goto 1434,44.3,45
    .complete -586,4 >>Collect |cMC_LOOT_Broken Armor of Ana'thek|r (Ana'thek the Cruel)
step
    #label cauldron
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>Back west to Grom'gol.
    .goto 1434,32.15,27.54
    .turnin -586 >>Turn in Speaking with Gan'zulah - |cMC_FRIENDLY_Bubbling Cauldron|r
    .goto 1434,32.15,27.54
    .accept 588 >>Accept The Fate of Yenniku - |cMC_FRIENDLY_Bubbling Cauldron|r |cff9a9a9a(the Bubbling Cauldron again: Yenniku's fate)|r
    .req nivel=30;todas=585+586
    .goto 1434,32.18,27.72
    .turnin -588 >>Turn in The Fate of Yenniku - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 589 >>Accept The Singing Crystals - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: the basilisks bask beside the road south, on the ride to {area:35=Booty Bay})|r
    .req nivel=30;pre=588
step
    .se complete,598
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -598 >>Turn in Split Bone Necklace - |cMC_FRIENDLY_Kin'weelay|r
step
    >>|cffffd100Ironjaw Basilisks|r
    >>Ride south along the road towards {area:35=Booty Bay}; the basilisks bask on the rocks east of it in the middle of the jungle. Their shards drop often.
    .goto 1434,43.4,46.3,40,0
    .goto 1434,42.4,47.6,40,0
    .goto 1434,43.8,48.4,38,0
    .goto 1434,42.7,49,32,0
    .complete -589,1 >>Collect |cMC_LOOT_Pulsing Blue Shard|r (Ironjaw Basilisk) |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Pirate ghosts and Zanzil's camps|r
    >>On south-west to the jungle north-east of Mistvale: the three ghostly pirates haunt it beside Zanzil's camps. Maury "Club Foot" Wilkins and Jon-Jon stand together, Chucky "Ten Thumbs" further east. Every one of Zanzil's followers can carry the mixture. Careful: the Zanzil Witch Doctors (44) cast and the camps are packed: pull from the edge, one at a time.
    .goto 1434,40,58.24
    .complete -609,3 >>Collect |cMC_LOOT_Chucky's Huge Ring|r (Chucky "Ten Thumbs")
    .goto 1434,35.26,51.27
    .complete -609,1 >>Collect |cMC_LOOT_Maury's Clubbed Foot|r (Maury "Club Foot" Wilkins)
    .goto 1434,34.92,51.84
    .complete -609,2 >>Collect |cMC_LOOT_Jon-Jon's Golden Spyglass|r (Jon-Jon the Crow)
    .goto 1434,34.73,51.59,40,0
    .goto 1434,38.8,57.1,40,0
    .goto 1434,39.2,58.7,40,0
    .goto 1434,40.2,57.9,40,0
    .goto 1434,40.5,59.1,40,0
    .goto 1434,41.54,56.94,27,0
    .complete -621,1 >>Collect |cMC_LOOT_Zanzil's Mixture|r (Jon-Jon the Crow, Zanzil Witch Doctor, Zanzil Naga)
step
    .se onquest,348
    .se group
    >>|cffffd100Witch Doctor Unbagwa|r
    >>West into Mistvale: Witch Doctor Unbagwa sits among the gorillas. Any gorilla can drop a fang: hand him ten and stay by him, he calls three waves of gorillas, then Mokk the Savage. Careful: three waves of gorillas come one after another with little rest between, then Mokk the Savage. Start at full health and mana, and stay near Unbagwa. Some classes find it hard alone: a friend makes it easy.
    .goto 1434,32.4,58.6,40,0
    .goto 1434,33.7,63.3,40,0
    .goto 1434,31.6,67,40,0
    .goto 1434,37.8,61.3,40,0
    .goto 1434,41.2,77.7,40,0
    .goto 1434,39.4,86.3,40,0
    .goto 1434,44.9,36.9,40,0
    .goto 1434,47.9,37.6,40,0
    .collect 2799,10 >>Collect |cMC_LOOT_Gorilla Fang|r (10)
    .goto 1434,35.19,60.47
    .turnin -349 >>Turn in Stranglethorn Fever - |cMC_FRIENDLY_Witch Doctor Unbagwa|r
    .goto 1434,35.05,60.88
    .complete -348,1 >>Collect |cMC_LOOT_Heart of Mokk|r (Mokk the Savage)
step
    .se level,>=,43
    .se onquest,573+617
    >>|cffffd100{area:1577=The Cape of Stranglethorn}: kill these as you meet them|r
    >>West to the coast: the naga explorers wade along the shore and carry the reed bundles; the Holy Spring bubbles in the hills just east of them. Follow the coast south. If you still need the {area:43=Wild Shore} pirates, take the road past the {area:35=Booty Bay} tunnel to the beach before going into town.
    .goto 1434,27.9,62,18,0
    .goto 1434,26.8,60.5,40,0
    .goto 1434,28,64,38,0
    .goto 1434,26.6,63,40,0
    .goto 1434,25.1,61.1,38,0
    .goto 1434,25.3,59.3,35,0
    .goto 1434,24.5,63.4,40,0
    .complete -617,1 >>Collect |cMC_LOOT_Akiris Reed|r (Naga Explorer)
    .goto 1434,27.9,62,18,0
    .goto 1434,26.8,60.5,40,0
    .goto 1434,28,64,38,0
    .goto 1434,26.6,63,40,0
    .goto 1434,25.1,61.1,38,0
    .goto 1434,25.3,59.3,35,0
    .goto 1434,24.5,63.4,40,0
    .complete -573,1 >>Kill |cMC_ENEMY_Naga Explorer|r
    .goto 1434,28.9,61.96
    .complete -573,2 >>Collect |cMC_LOOT_Holy Spring Water|r (Holy Spring)
step
    .se level,>=,42
    .se onquest,604+576+587
    >>|cffffd100The {area:43=Wild Shore}|r
    >>From the north, take the outer shore east of the {area:35=Booty Bay} tunnel. Work south-west through the swashbucklers (41-43) into the camp; the charts and the orders lie in their tents and in the rowboat beside the larger camp. Stay ashore.
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -604,1 >>Kill |cMC_ENEMY_Bloodsail Swashbuckler|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -576,1 >>Collect |cMC_LOOT_Dizzy's Eye|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -587,1 >>Collect |cMC_LOOT_Snuff|r
step
    .se level,>=,42
    .se onquest,604
    >>|cffffd100Bloodsail tents and rowboat|r
    >>Search the tents and the rowboat for both papers; if one place is empty, try the next. Neither paper is on a ship.
    .goto 1434,29.51,80.84,22,0
    .goto 1434,27.7,83,22,0
    .goto 1434,27.11,82.77,26,0
    .goto 1434,26.96,82.5,22,0
    .complete -604,2 >>Collect |cMC_LOOT_Bloodsail Charts|r (Bloodsail Charts)
    .goto 1434,29.51,80.84,22,0
    .goto 1434,27.7,83,22,0
    .goto 1434,27.11,82.77,26,0
    .goto 1434,26.96,82.5,22,0
    .complete -604,3 >>Collect |cMC_LOOT_Bloodsail Orders|r (Bloodsail Orders)
step
    .se complete,576
    >>|cffffd100Dizzy One-Eye|r
    .goto 1434,28.52,75.87
    .turnin -576 >>Turn in Keep An Eye Out - |cMC_FRIENDLY_Dizzy One-Eye|r
step
    .se complete,617
    >>|cffffd100Privateer Bloads|r
    .goto 1434,27.37,76.96
    .turnin -617 >>Turn in Akiris by the Bundle - |cMC_FRIENDLY_Privateer Bloads|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>In {area:35=Booty Bay}: Privateer Bloads on the docks, Crank Fizzlebub inside the inn, MacKinley, Kebok and Krazek upstairs.
    .goto 1434,27.05,77.15
    .turnin -621 >>Turn in Zanzil's Secret - |cMC_FRIENDLY_Crank Fizzlebub|r
    .goto 1434,27.71,77.1
    .turnin -609 >>Turn in Voodoo Dues
step
    .se complete,348
    >>|cffffd100Fin Fizracket|r
    .goto 1434,27.62,76.71
    .turnin -348 >>Turn in Stranglethorn Fever - |cMC_FRIENDLY_Fin Fizracket|r
step
    .se !onquest,348
    .se !turnedin,348
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100Whiskey Slim and Fin Fizracket|r
    >>Under 40 on your first {area:35=Booty Bay} visit? Whiskey Slim, in the inn, and "Sea Wolf" MacKinley, on the top floor, have their quests for you now.
    .goto 1434,27.07,77.36
    .accept 580 >>Accept Whiskey Slim's Lost Grog - |cMC_FRIENDLY_Whiskey Slim|r |cff9a9a9a(Whiskey Slim, in the inn: his bottles wash up on the {zone:1425=Hinterlands} coast, around level 48)|r
    .req nivel=40
    .goto 1434,27.71,77.1
    .accept 2872 >>Accept Stoley's Debt |cff9a9a9a(MacKinley, on the top floor: Stoley's Debt, for Stoley in {zone:1446=Tanaris} on this guide)|r
    .req nivel=40;fechada=2873
step
    .se !onquest,348
    .se !turnedin,348
    .se group
    >>|cffffd100Fin Fizracket|r
    >>Group quest: Stranglethorn Fever ends at Witch Doctor Unbagwa in Mistvale. Hand him ten gorilla fangs and he calls three waves of gorillas (41-42), one after another, then Mokk the Savage (44). In players' recordings, 12 of the 27 people who started it died there. Take it if you have a friend or two along.
    .goto 1434,27.62,76.71
    .accept 348 >>Accept Stranglethorn Fever - |cMC_FRIENDLY_Fin Fizracket|r |cff9a9a9a(Fin Fizracket, beside the inn: Stranglethorn Fever)|r
    .req nivel=40
step
    .se onquest,348
    .se group
    .se !complete,348
    >>|cffffd100Witch Doctor Unbagwa|r
    >>North into Mistvale, a short ride from {area:35=Booty Bay}: Witch Doctor Unbagwa sits among the gorillas. Hand him ten gorilla fangs and stay by him: three waves of gorillas, then Mokk the Savage. Start at full health and mana.
    .goto 1434,31.6,67,40,0
    .goto 1434,33.7,63.3,40,0
    .goto 1434,32.4,58.6,40,0
    .goto 1434,37.8,61.3,40,0
    .goto 1434,41.2,77.7,40,0
    .goto 1434,39.4,86.3,40,0
    .goto 1434,44.9,36.9,40,0
    .goto 1434,47.9,37.6,40,0
    .collect 2799,10 >>Collect |cMC_LOOT_Gorilla Fang|r (10)
    .goto 1434,35.19,60.47
    .turnin -349 >>Turn in Stranglethorn Fever - |cMC_FRIENDLY_Witch Doctor Unbagwa|r
    .goto 1434,35.05,60.88
    .complete -348,1 >>Collect |cMC_LOOT_Heart of Mokk|r (Mokk the Savage)
step
    .se complete,348
    >>|cffffd100Fin Fizracket|r
    .goto 1434,27.62,76.71
    .turnin -348 >>Turn in Stranglethorn Fever - |cMC_FRIENDLY_Fin Fizracket|r
step
    .se complete,209
    >>|cffffd100Kebok|r
    .goto 1434,26.96,77.23
    .turnin -209 >>Turn in Skullsplitter Tusks - |cMC_FRIENDLY_Kebok|r
step
    >>|cffffd100Krazek|r
    .goto 1434,26.93,77.2
    .accept 2864 >>Accept Tran'rek - |cMC_FRIENDLY_Krazek|r |cff9a9a9a(Krazek, upstairs: for Tran'rek in {area:976=Gadgetzan}, later in this guide)|r
    .req nivel=40;fechada=2865
step
    .se complete,587
    >>|cffffd100Deeg|r
    .goto 1434,26.93,77.34
    .turnin -587 >>Turn in Up to Snuff - |cMC_FRIENDLY_Deeg|r
step
    .se complete,604
    >>|cffffd100Fleet Master Seahorn|r
    .goto 1434,27.1,76.89
    .turnin -604 >>Turn in The Bloodsail Buccaneers - |cMC_FRIENDLY_Fleet Master Seahorn|r
step
    .se level,>=,42
    .se onquest,604+576+587
    >>|cffffd100Unfinished {area:43=Wild Shore} errands|r
    >>If the town rewards just brought you to 42 and you still owe pirate work, use the shore tents, not the ships.
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,1 >>Kill |cMC_ENEMY_Bloodsail Swashbuckler|r
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,2 >>Collect |cMC_LOOT_Bloodsail Charts|r (Bloodsail Charts)
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,3 >>Collect |cMC_LOOT_Bloodsail Orders|r (Bloodsail Orders)
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -576,1 >>Collect |cMC_LOOT_Dizzy's Eye|r
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -587,1 >>Collect |cMC_LOOT_Snuff|r
step
    .se complete,576
    >>|cffffd100Dizzy One-Eye|r
    .goto 1434,28.52,75.87
    .turnin -576 >>Turn in Keep An Eye Out - |cMC_FRIENDLY_Dizzy One-Eye|r
step
    .se complete,587
    >>|cffffd100Deeg|r
    .goto 1434,26.93,77.34
    .turnin -587 >>Turn in Up to Snuff - |cMC_FRIENDLY_Deeg|r
step
    .se complete,604
    >>|cffffd100Fleet Master Seahorn|r
    .goto 1434,27.1,76.89
    .turnin -604 >>Turn in The Bloodsail Buccaneers - |cMC_FRIENDLY_Fleet Master Seahorn|r
step
    >>|cffffd100Fly to Grom'gol|r
    .fly Grom'gol, >>Fly to Grom'gol
step
    .se complete,589
    .se complete,573
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>The flight lands at Grom'gol: Kin'weelay and Far Seer Mok'thardin, then back to the flight master.
    .goto 1434,32.18,27.72
    .turnin -589 >>Turn in The Singing Crystals - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.08,29.15
    .turnin -573 >>Turn in Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
step
    .se complete,589
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -589 >>Turn in The Singing Crystals - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,573
    >>|cffffd100Far Seer Mok'thardin|r
    .goto 1434,32.08,29.15
    .turnin -573 >>Turn in Mok'thardin's Enchantment - |cMC_FRIENDLY_Far Seer Mok'thardin|r
step
    .se taxi,56
    >>|cffffd100Fly to {area:75=Stonard}|r
    >>Stranglethorn's errands are done: from Grom'gol's flight master, fly on to {area:75=Stonard} for the swamp's coast and {area:1978=Misty Reed Post}, which fit you now.
    .fly Stonard,75 >>Fly to {area:75=Stonard}
step
    .se !taxi,56
    >>|cffffd100To {area:75=Stonard}|r
    >>No flight path to {area:75=Stonard} yet: ride north-east from Grom'gol through {zone:1431=Duskwood} and {zone:1430=Deadwind Pass} into the swamp, then east along the road to {area:75=Stonard}, and learn its flight path.
    .goto 1435,45.99,54.74
    .fp Stonard,56 >>Learn the flight path: {area:75=Stonard}
step
    >>|cffffd100{area:75=Stonard}|r
    >>The Stranglethorn & Swamp guide already finished Lack of Surplus' first part and the Pool of Tears with you; its Fresh Meat and Katar's murlocs are in your log. Starting here: Dar stands inside {area:75=Stonard}'s great hall and Fel'zerul on its top floor.
    .goto 1435,44.82,56.89
    .accept 698 >>Accept Lack of Surplus - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, inside)|r
    .req nivel=35
    .goto 1435,44.82,56.89
    .accept 1430 >>Accept Fresh Meat - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, inside)|r
    .req nivel=35
    .goto 1435,47.82,54.85
    .accept 1424 >>Accept Pool of Tears - |cMC_FRIENDLY_Fel'zerul|r |cff9a9a9a(Fel'zerul, on the top floor)|r
    .req nivel=38
step
    .se onquest,624
    >>|cffffd100A Soggy Scroll|r
    >>Ride west along the road; the scroll lies at the water's edge in the swamp's far west.
    .goto 1435,22.88,48.39
    .turnin -624 >>Turn in Cortello's Riddle - |cMC_FRIENDLY_A Soggy Scroll|r
step
    >>|cffffd100Sawtooth crocolisks|r
    >>The crocolisks wallow in the pools around Galen's old camp, just north of {area:75=Stonard}, on the way back east; about one in four drops a flank.
    .goto 1435,50.4,41.5,40,0
    .goto 1435,56.5,37.3,40,0
    .goto 1435,62,31.5,40,0
    .goto 1435,55.8,48.7,40,0
    .goto 1435,54.9,56.2,40,0
    .goto 1435,70.9,17.2,40,0
    .goto 1435,80.14,19.71,40,0
    .goto 1435,82.8,12.3,40,0
    .complete -698,1 >>Collect |cMC_LOOT_Unprepared Sawtooth Flank|r (Sawtooth Crocolisk, Sawtooth Snapper)
step
    >>|cffffd100Pool of Tears|r
    >>Back east past {area:75=Stonard}: the Atal'ai artifacts lie in the water and on the banks of the Pool of Tears.
    .goto 1435,62.44,53.12,15,0
    .goto 1435,65.4,53.5,40,0
    .goto 1435,61.5,57.9,15,0
    .goto 1435,67.5,47.3,40,0
    .goto 1435,67.5,59.8,40,0
    .goto 1435,66.6,43.4,40,0
    .goto 1435,70.7,46.2,40,0
    .goto 1435,71.7,59.89,40,0
    .complete -1424,1 >>Collect |cMC_LOOT_Atal'ai Artifact|r (Atal'ai Artifact)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    >>Follow the road south-east to the small Horde post on the shore: Tok'Kar and Katar.
    .goto 1435,81.11,80.8
    .turnin -698 >>Turn in Lack of Surplus - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.11,80.8
    .accept 699 >>Accept Lack of Surplus - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=698
step
    >>|cffffd100{area:2403=The Forbidding Sea}: kill these as you meet them|r
    >>The snappers line the strand south of the post. The Monstrous Crawlers walk the beaches of the east coast, few and far between: kill every one you see, the ones on the ride down from the pool too. Careful: a Methuselah Crab (level 60) walks the south-east strand: give it a wide berth.
    .goto 1435,82.48,98.02,34,0
    .goto 1435,75.7,99.1,40,0
    .goto 1435,88.84,93.7,40,0
    .goto 1435,94.92,97.01,40,0
    .goto 1435,84.7,64.1,40,0
    .goto 1435,86.7,56.2,40,0
    .goto 1435,86.21,36.42,40,0
    .goto 1435,86.2,20,40,0
    .complete -699,1 >>Collect |cMC_LOOT_Sawtooth Snapper Claw|r (Sawtooth Snapper)
    .goto 1435,91.6,96,40,0
    .goto 1435,90.58,87.77,40,0
    .goto 1435,93.9,81.4,40,0
    .goto 1435,95.3,78.5,40,0
    .goto 1435,98.4,78.2,40,0
    .goto 1435,93.8,70.6,40,0
    .goto 1435,97.1,66.4,40,0
    .goto 1435,95.9,60.4,40,0
    .complete -1430,1 >>Collect |cMC_LOOT_Monstrous Crawler Leg|r (Monstrous Crawler) |cff9a9a9a(Underwater)|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.42,80.85
    .turnin -699 >>Turn in Lack of Surplus - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.42,80.85
    .accept 1422 >>Accept Threat From the Sea - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=699
    .goto 1435,83.54,80.47
    .turnin -1422 >>Turn in Threat From the Sea - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1426 >>Accept Threat From the Sea - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1422
step
    >>|cffffd100Murlocs of the Misty Reed|r
    >>The Marsh Murlocs live on the strand south of the post; the Inkspewers are along the shore east of it and the Flesheaters further west, around the huts on the western shore.
    .goto 1435,85.6,85.9,40,0
    .goto 1435,83.1,93.9,15,0
    .complete -1426,1 >>Kill |cMC_ENEMY_Marsh Murloc|r
    .goto 1435,71.8,97.6,40,0
    .goto 1435,63.5,89.6,40,0
    .goto 1435,62,83.3,40,0
    .goto 1435,66.4,83.1,40,0
    .goto 1435,66.1,77.6,40,0
    .goto 1435,84.05,89.46,27,0
    .goto 1435,88.1,78.2,40,0
    .goto 1435,93.32,64.1,40,0
    .complete -1426,3 >>Kill |cMC_ENEMY_Marsh Flesheater|r |cff9a9a9a(Below ground)|r
    .goto 1435,68.9,96.9,40,0
    .goto 1435,65,87.2,40,0
    .goto 1435,64.2,80.9,40,0
    .goto 1435,67.1,75.8,40,0
    .goto 1435,82.6,91.4,40,0
    .goto 1435,85.1,87.7,40,0
    .goto 1435,87.2,82.2,40,0
    .goto 1435,88.32,78.11,39,0
    .complete -1426,2 >>Kill |cMC_ENEMY_Marsh Inkspewer|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,83.54,80.47
    .turnin -1426 >>Turn in Threat From the Sea - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1427 >>Accept Threat From the Sea - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1426
    .goto 1435,81.42,80.85
    .turnin -1427 >>Turn in Threat From the Sea - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,83.54,80.47
    .accept 1428 >>Accept Continued Threat - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1427
step
    >>|cffffd100Continued Threat|r
    >>The same murloc shore again: Inkspewers east of the post, Flesheaters around the western huts, and the Oracles among both.
    .goto 1435,87.2,82.2,40,0
    .goto 1435,89.6,77.4,40,0
    .goto 1435,91.77,69.87,39,0
    .goto 1435,95,60.7,40,0
    .goto 1435,95.1,52.3,40,0
    .goto 1435,85.1,87.7,40,0
    .goto 1435,82.6,91.4,40,0
    .goto 1435,68.9,96.9,40,0
    .complete -1428,1 >>Kill |cMC_ENEMY_Marsh Inkspewer|r
    .goto 1435,71.8,97.6,40,0
    .goto 1435,63.5,89.6,40,0
    .goto 1435,66.4,83.1,40,0
    .goto 1435,62,83.3,40,0
    .goto 1435,66.1,77.6,40,0
    .complete -1428,2 >>Kill |cMC_ENEMY_Marsh Flesheater|r
    .goto 1435,61.9,86.2,40,0
    .goto 1435,63.2,80.4,40,0
    .goto 1435,88.37,77.91,31,0
    .goto 1435,94.43,61,22,0
    .goto 1435,94.54,50.95,23,0
    .goto 1435,94.2,30.5,40,0
    .complete -1428,3 >>Kill |cMC_ENEMY_Marsh Oracle|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,83.54,80.47
    .turnin -1428 >>Turn in Continued Threat - |cMC_FRIENDLY_Katar|r
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,48.04,55.06
    .turnin -1424 >>Turn in Pool of Tears - |cMC_FRIENDLY_Fel'zerul|r
    .goto 1435,48.04,55.06
    .accept 1429 >>Accept The Atal'ai Exile - |cMC_FRIENDLY_Fel'zerul|r |cff9a9a9a(for the Atal'ai Exile in the {zone:1425=Hinterlands}, around level 49)|r
    .req nivel=38;pre=1424
    .goto 1435,44.82,56.89
    .turnin -1430 >>Turn in Fresh Meat - |cMC_FRIENDLY_Dar|r
step
    >>|cffffd100Fly to the {area:1497=Undercity}|r
    >>From {area:75=Stonard}'s flight master, fly to the {area:1497=Undercity} (by way of {area:340=Kargath}): Apothecary Zinge's errands and your {area:1497=Undercity} training, then the zeppelin from the towers outside the city to {zone:1454=Orgrimmar}.
    .fly Undercity,1497 >>Fly to {area:1497=Undercity}
step
    >>|cffffd100Apothecary Zinge|r
    .goto 1458,49.86,68.19
    .accept 232 >>Accept Errand for Apothecary Zinge - |cMC_FRIENDLY_Apothecary Zinge|r
    .req nivel=38
    .goto 1458,58.26,55.28
    .turnin -232 >>Turn in Errand for Apothecary Zinge
    .goto 1458,58.26,55.28
    .accept 238 >>Accept Errand for Apothecary Zinge
    .req nivel=38;pre=232
    .goto 1458,54.09,54.37
    .turnin -728 >>Turn in To the Undercity for Yagyin's Digest - |cMC_FRIENDLY_Keeper Bel'dugur|r
    .goto 1458,49.69,67.63
    .turnin -238 >>Turn in Errand for Apothecary Zinge - |cMC_FRIENDLY_Apothecary Zinge|r
    .goto 1458,49.69,67.63
    .accept 243 >>Accept Into the Field - |cMC_FRIENDLY_Apothecary Zinge|r
    .req nivel=38;pre=238
    .goto 1458,58.26,55.28
    .collect 8523,1 >>Collect |cMC_LOOT_Field Testing Kit|r (1) |cff9a9a9a(the Field Testing Kit from these errands: keep it, Tanaris Field Sampling hands it back in {area:976=Gadgetzan})|r
step
    >>|cffffd100{zone:1458=Undercity}|r
    .goto 1458,73.09,33.29
    .accept 2995 >>Accept Lines of Communication - |cMC_FRIENDLY_Oran Snakewrithe|r |cff9a9a9a(Oran Snakewrithe, the Royal Quarter)|r
    .req nivel=42
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,48.26,15.51 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,84.78,71.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step << Undead Warrior/Undead Paladin/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Velma Warnam in {area:159=Brill}, a short ride north of the zeppelin towers, with Zachariah Post's skeletal horses (20 gold each) beside her. Ride back to the towers for the {zone:1454=Orgrimmar} zeppelin.
    >>Skeletal horses: Zachariah Post, beside Velma Warnam in {area:159=Brill}.
step
    >>|cffffd100Zeppelin to {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,51.5,45.6,20
step << Hunter/Shaman/Warlock
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,38.68,36.64 << Hunter/Shaman
    .goto 1454,66.91,19.95 << Hunter/Shaman
    .trainer >>Train your class spells |cff9a9a9a(the {zone:1458=Undercity}'s classes trained there on the way)|r << Hunter/Shaman
    .goto 1454,48.35,45.64 << Warlock
    .accept 3631 >>Accept Summon Felsteed - |cMC_FRIENDLY_Zevrost|r |cff9a9a9a(Zevrost, Cleft of Shadow)|r << Warlock
    .req nivel=40;fechada=4487+4488+4489 << Warlock
step << Orc Warrior/Orc Paladin/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Druid/Skyborne Warrior/Skyborne Paladin/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage/Skyborne Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount. Kildar teaches Orcs in the Valley of Honor, by Ogunaro Wolfrunner's kennel. Skyborne learn it from Genn Fairweather at the {area:17684=Fairweather Stables} in {area:16638=Valanaar} on Zephras Isle, with a Galestrider: the skyboat to the isle leaves the cliffs south of {area:17045=Skywatcher Plateau}, north of {zone:1456=Thunder Bluff}, about every five minutes.
    >>Wolves: Ogunaro Wolfrunner, beside Kildar. << Orc
    >>Riding and Galestriders: Genn Fairweather, at the {area:17684=Fairweather Stables} in {area:16638=Valanaar} on Zephras Isle. << Skyborne
step
    >>|cffffd100Belgrom Rockmaul|r
    .goto 1454,74.96,33.87
    .accept 2981 >>Accept A Threat in Feralas - |cMC_FRIENDLY_Belgrom Rockmaul|r
    .req nivel=38;fechada=2975
step << Troll Warrior/Troll Paladin/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Xar'Ti in {area:367=Sen'jin Village}, a short ride south of {zone:1454=Orgrimmar} down the {zone:1411=Durotar} road, with Zjolnir's raptors (20 gold each) beside him. Ride back to {zone:1454=Orgrimmar}'s flight master afterwards.
    >>Raptors: Zjolnir, beside Xar'Ti in {area:367=Sen'jin Village}.
step << Paladin/Druid
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    #label tauren-riding
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Paladin/Druid
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Your trainer is in {zone:1456=Thunder Bluff}: Turak Runetotem (Druids) on {area:1639=Elder Rise}, Alodan the Hopeful (Paladins).
    .goto 1456,76.88,27.24 << Druid
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Train your class spells
step << Tauren
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100{zone:1412=Mulgore}|r
    .goto 1412,46.8,62,20
step << Tauren
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Riding at 40|r
    >>Riding needs level 40 and costs 100 gold; learning it gives you a mount. Each race learns it from its own race's trainer: yours is Kar Stormsinger in {area:222=Bloodhoof Village}, with Harb Clawhoof's kodos (20 gold each) beside him. Ride back up to {zone:1456=Thunder Bluff}'s flight master afterwards.
    >>Kodos: Harb Clawhoof, beside Kar Stormsinger in {area:222=Bloodhoof Village}.
step << Paladin/Druid
    .se !taxi,40
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Paladin/Druid
    .se taxi,40
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    .se !taxi,40
    .se done,tauren-riding
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    .se taxi,40
    .se done,tauren-riding
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step << Warlock
    >>|cffffd100{area:392=Ratchet} for the Felsteed|r
    >>Fly from {zone:1454=Orgrimmar} to {area:392=Ratchet}; Strahad Farsan stands on the hill above the docks.
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
    .goto 1413,62.58,35.31
    .turnin -3631 >>Turn in Summon Felsteed - |cMC_FRIENDLY_Strahad Farsan|r
    .goto 1413,62.58,35.31
    .accept 4490 >>Accept Summon Felsteed - |cMC_FRIENDLY_Strahad Farsan|r
    .req nivel=40;pre=3631+4487+4488+4489
    .goto 1413,62.58,35.31
    .turnin -4490 >>Turn in Summon Felsteed - |cMC_FRIENDLY_Strahad Farsan|r
step << Warlock
    .se !taxi,40
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Warlock
    .se taxi,40
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Skyborne Warrior/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage
    .se !taxi,40
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Skyborne Warrior/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage
    .se taxi,40
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage
    .se !taxi,40
    .se !done,tauren-riding
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage
    .se taxi,40
    .se !done,tauren-riding
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step
    .se taxi,40
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Flown in: {area:976=Gadgetzan}'s quests first, by the flight master, then the {area:2240=Mirage Raceway} is a short ride north over the {zone:1446=Tanaris} border.
    .goto 1446,50.18,27.49
    .accept 992 >>Accept Gadgetzan Water Survey
    .req nivel=38
    .goto 1446,51.5,26.73
    .turnin -2864 >>Turn in Tran'rek
    .goto 1446,52.31,28.36
    .accept 1690 >>Accept Wastewander Justice - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .req nivel=40
    .goto 1446,52.31,28.36
    .turnin -243 >>Turn in Into the Field - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,52.31,28.36
    .accept 379 >>Accept Slake That Thirst - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r |cff9a9a9a(Chief Engineer Bilgewhizzle: the water pouches come from the same Wastewander camps)|r
    .req nivel=38;pre=243
    .goto 1446,52.41,28.44
    .accept 1707 >>Accept Water Pouch Bounty
    .req nivel=40
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>Flown in to {area:976=Gadgetzan}: the raceway is a short ride north over the {zone:1446=Tanaris} border. The road from {area:484=Freewind Post} to {zone:1446=Tanaris} runs past the {area:2240=Mirage Raceway} on the {area:439=Shimmering Flats}: Fizzle Brassbolts is in the gnomes' camp beside the track, Pozzik and Zamek by the goblins' camp.
    .goto 1441,77.95,77.15
    .turnin -1137 >>Turn in News for Fizzle - |cMC_FRIENDLY_Fizzle Brassbolts|r
    .goto 1441,80.05,75.86
    .turnin -1183 >>Turn in Goblin Sponsorship - |cMC_FRIENDLY_Pozzik|r
    .goto 1441,80.05,75.86
    .accept 1186 >>Accept The Eighteenth Pilot - |cMC_FRIENDLY_Pozzik|r
    .req nivel=29;pre=1183
    .goto 1441,80.21,76.14
    .turnin -1186 >>Turn in The Eighteenth Pilot - |cMC_FRIENDLY_Razzeric|r
    .goto 1441,80.05,75.86
    .accept 1190 >>Accept Keeping Pace - |cMC_FRIENDLY_Pozzik|r
    .req nivel=29;pre=1137
    .goto 1441,79.71,77.03
    .turnin -1191 >>Turn in Zamek's Distraction - |cMC_FRIENDLY_Zamek|r
    .goto 1441,77.22,77.43
    .turnin -1190 >>Turn in Keeping Pace
    .goto 1441,77.22,77.43
    .accept 1194 >>Accept Rizzle's Schematics
    .req nivel=29;pre=1190
    .goto 1441,80.05,75.86
    .turnin -1194 >>Turn in Rizzle's Schematics - |cMC_FRIENDLY_Pozzik|r
step
    .se !taxi,40
    >>|cffffd100To {area:976=Gadgetzan}|r
    .goto 1446,50.2,27.5,20
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>{area:976=Gadgetzan} is the walled goblin town just past the {zone:1446=Tanaris} border.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Learn the flight path: {area:976=Gadgetzan}
    .goto 1446,50.18,27.49
    .accept 992 >>Accept Gadgetzan Water Survey
    .req nivel=38
    .goto 1446,51.5,26.73
    .turnin -2864 >>Turn in Tran'rek
    .goto 1446,52.31,28.36
    .accept 1690 >>Accept Wastewander Justice - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .req nivel=40
    .goto 1446,52.31,28.36
    .turnin -243 >>Turn in Into the Field - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,52.31,28.36
    .accept 379 >>Accept Slake That Thirst - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r |cff9a9a9a(Chief Engineer Bilgewhizzle: the water pouches come from the same Wastewander camps)|r
    .req nivel=38;pre=243
    .goto 1446,52.41,28.44
    .accept 1707 >>Accept Water Pouch Bounty
    .req nivel=40
step
    >>|cffffd100{area:1937=Noonshade Ruins}: kill these as you meet them|r
    >>The bandits and thieves camp in the dunes east of {area:976=Gadgetzan}. Every Wastewander can carry a water pouch: Luglunket wants five, and Bilgewhizzle five more. Careful: Wastewander Rogues (level 43-44) move stealthed, so they can approach unseen.
    .goto 1446,59.6,23.7,40,0
    .goto 1446,60.5,22.9,40,0
    .goto 1446,60.7,24.1,40,0
    .goto 1446,63.8,29.4,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.3,33.3,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,60.7,32.8,40,0
    .complete -1707,1 >>Collect |cMC_LOOT_Wastewander Water Pouch|r (Wastewander Thief, Wastewander Shadow Mage, Wastewander Bandit)
    .goto 1446,59.6,23.7,40,0
    .goto 1446,60.5,22.9,40,0
    .goto 1446,60.7,24.1,40,0
    .goto 1446,63.8,29.4,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.3,33.3,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,60.7,32.8,40,0
    .complete -379,1 >>Collect |cMC_LOOT_Wastewander Water Pouch|r (Wastewander Thief, Wastewander Shadow Mage, Wastewander Bandit)
    .goto 1446,60.1,23.6,40,0
    .goto 1446,63.9,29.3,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.4,33.1,40,0
    .goto 1446,65.2,33.1,40,0
    .complete -1690,2 >>Kill |cMC_ENEMY_Wastewander Thief|r
    .goto 1446,60.3,23.61,40,0
    .goto 1446,63.5,30,40,0
    .goto 1446,65.4,32.4,40,0
    .goto 1446,63.2,33.7,40,0
    .complete -1690,1 >>Kill |cMC_ENEMY_Wastewander Bandit|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -1690 >>Turn in Wastewander Justice - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,52.31,28.36
    .accept 1691 >>Accept More Wastewander Justice - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .req nivel=40;pre=1690
    .goto 1446,52.41,28.44
    .turnin -1707 >>Turn in Water Pouch Bounty
    .goto 1446,52.31,28.36
    .turnin -379 >>Turn in Slake That Thirst - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    >>Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, for the {zone:1446=Tanaris} guide at about 48, on the way back north from Scrimshank's hive.
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    >>Ride north-east to the goblin harbour on the coast.
    .goto 1446,66.5,22.33
    .accept 8365 >>Accept Pirate Hats Ahoy! - |cMC_FRIENDLY_Haughty Modiste|r
    .req nivel=40
    .goto 1446,66.77,22.32
    .accept 2781 >>Accept WANTED: Caliph Scorpidsting
    .req nivel=39
    .goto 1446,66.77,22.32
    .accept 2875 >>Accept WANTED: Andre Firebeard
    .req nivel=40
    .goto 1446,66.98,23.85
    .accept 8366 >>Accept Southsea Shakedown - |cMC_FRIENDLY_Security Chief Bilgewhizzle|r |cff9a9a9a(Security Chief Bilgewhizzle, inside)|r
    .req nivel=40
    .goto 1446,67.04,23.93
    .turnin -2872 >>Turn in Stoley's Debt - |cMC_FRIENDLY_Stoley|r
    .goto 1446,67.04,23.93
    .accept 2873 >>Accept Stoley's Shipment - |cMC_FRIENDLY_Stoley|r
    .req nivel=40
    .goto 1446,66.91,22.36
    .accept 3520 >>Accept Screecher Spirits - |cMC_FRIENDLY_Yeh'kinya|r |cff9a9a9a(Yeh'kinya: the screechers live in {zone:1444=Feralas}, on this guide's west sweep)|r
    .req nivel=40
    .goto 1446,67.52,23.11
    .turnin -95296 >>Turn in Shipping and Handling - |cMC_FRIENDLY_Wharfmaster Steamfizzle|r
step
    >>|cffffd100{area:1336=Lost Rigger Cove}: kill these as you meet them|r
    >>South along the coast, the Southsea pirates hold the cove. Andre Firebeard and the stolen cargo are on the docks at its far end. Any pirate can drop a hat, the kidnappers most often. Careful: Two or three pirates stand with Andre Firebeard (45), and many more pirates from the town join the fight once it starts: pull his guards away from him first.
    .goto 1446,71.1,43.1,40,0
    .goto 1446,72.3,44.4,39,0
    .goto 1446,71.4,45.8,40,0
    .goto 1446,73.6,46.2,40,0
    .goto 1446,72.1,47.9,40,0
    .goto 1446,73.4,48.3,17,0
    .complete -8366,1 >>Kill |cMC_ENEMY_Southsea Pirate|r
    .goto 1446,71.1,43.1,40,0
    .goto 1446,72.2,44.6,40,0
    .goto 1446,71.6,46.6,40,0
    .goto 1446,73.4,46.2,40,0
    .goto 1446,73,48,40,0
    .goto 1446,74.5,47.4,40,0
    .complete -8365,1 >>Collect |cMC_LOOT_Southsea Pirate Hat|r (Southsea Pirate, Southsea Swashbuckler, Southsea Freebooter)
    .goto 1446,71.1,43.3,15,0
    .goto 1446,72,44.6,28,0
    .goto 1446,71.3,46.6,40,0
    .goto 1446,73,45.2,24,0
    .goto 1446,72.4,48,36,0
    .goto 1446,73.4,47,29,0
    .goto 1446,75.9,45.3,22,0
    .complete -8366,2 >>Kill |cMC_ENEMY_Southsea Freebooter|r
    .goto 1446,72.7,47.3,40,0
    .goto 1446,75.4,45.6,40,0
    .complete -8366,4 >>Kill |cMC_ENEMY_Southsea Swashbuckler|r
    .goto 1446,72.1,46.7
    .complete -2873,1 >>Collect |cMC_LOOT_Stoley's Shipment|r (Stolen Cargo) |cff9a9a9a(Upstairs)|r
    .goto 1446,72.94,47.83
    .complete -8366,3 >>Kill |cMC_ENEMY_Southsea Dock Worker|r
    .goto 1446,73.4,47.1
    .complete -2875,1 >>Collect |cMC_LOOT_Firebeard's Head|r (Andre Firebeard)
step
    >>|cffffd100{area:985=Waterspring Field}: kill these as you meet them|r
    >>The shadow mages, rogues and assassins camp south-east of {area:976=Gadgetzan}. South-east of Gadgetzan the Wastewander bandits camp in the dunes; Caliph Scorpidsting stands in the eastern camp. Careful: Wastewander Rogues keep Sneak up while out of combat, so hidden rogues can join a fight you start at a camp. Careful: Two stealthed Wastewander Rogues travel with him wherever he goes.
    .goto 1446,65.2,39.6,40,0
    .goto 1446,63.8,40.6,40,0
    .goto 1446,63.7,37.9,40,0
    .goto 1446,65.6,36.6,40,0
    .goto 1446,60.9,39.1,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,63.39,33.01,40,0
    .goto 1446,59.9,37.2,40,0
    .complete -1691,3 >>Kill |cMC_ENEMY_Wastewander Shadow Mage|r
    .goto 1446,64.2,40,40,0
    .goto 1446,65.4,37.1,40,0
    .goto 1446,60.7,32.8,40,0
    .goto 1446,59.5,37.5,40,0
    .goto 1446,59,40,40,0
    .complete -1691,2 >>Kill |cMC_ENEMY_Wastewander Assassin|r
    .goto 1446,64,39.5,40,0
    .goto 1446,63.5,38,40,0
    .goto 1446,61.7,38.2,40,0
    .goto 1446,60.6,39.2,40,0
    .goto 1446,60.1,37,40,0
    .goto 1446,58.6,36.7,40,0
    .goto 1446,59,38.9,40,0
    .goto 1446,61.8,35,40,0
    .complete -1691,1 >>Kill |cMC_ENEMY_Wastewander Rogue|r
    .goto 1446,62.65,36.04,40,0
    .goto 1446,59.73,38.17,40,0
    .complete -2781,1 >>Collect |cMC_LOOT_Caliph Scorpidsting's Head|r (Caliph Scorpidsting)
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    >>Ride north-east back to the port: Stoley, the Haughty Modiste and the Security Chief take what {area:1336=Lost Rigger Cove} gave you. {area:976=Gadgetzan} is west of it.
    .goto 1446,66.5,22.33
    .turnin -8365 >>Turn in Pirate Hats Ahoy! - |cMC_FRIENDLY_Haughty Modiste|r
    .goto 1446,67.04,23.93
    .turnin -2873 >>Turn in Stoley's Shipment - |cMC_FRIENDLY_Stoley|r
    .goto 1446,67.04,23.93
    .accept 2874 >>Accept Deliver to MacKinley - |cMC_FRIENDLY_Stoley|r |cff9a9a9a(for {area:35=Booty Bay}, around level 51 (40-50/06))|r
    .req nivel=40;pre=2873
    .goto 1446,66.98,23.85
    .turnin -2875 >>Turn in WANTED: Andre Firebeard - |cMC_FRIENDLY_Security Chief Bilgewhizzle|r
    .goto 1446,66.98,23.85
    .turnin -2876 >>Turn in Ship Schedules - |cMC_FRIENDLY_Security Chief Bilgewhizzle|r
    .goto 1446,66.98,23.85
    .turnin -8366 >>Turn in Southsea Shakedown - |cMC_FRIENDLY_Security Chief Bilgewhizzle|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -2781 >>Turn in WANTED: Caliph Scorpidsting - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,52.31,28.36
    .turnin -1691 >>Turn in More Wastewander Justice - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,51.41,28.74
    .vendor >>Sell your junk
step
    >>|cffffd100Fly to {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Fly to {area:484=Freewind Post}
step
    #label feralas
    >>|cffffd100{zone:1444=Feralas}|r
    .goto 1444,75.7,44.3,20
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.38,44.32
    .fp Camp Mojache,42 >>Learn the flight path: {area:1099=Camp Mojache}
    .goto 1444,75.64,44.28
    .accept 2987 >>Accept Gordunni Cobalt
    .req nivel=38
    .goto 1444,74.73,45.26
    .home 1099 >>Set your Hearthstone: {area:1099=Camp Mojache}
    .goto 1444,74.25,44.63
    .turnin -2981 >>Turn in A Threat in Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,74.25,44.63
    .accept 2975 >>Accept The Ogres of Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38
    .goto 1444,74.35,43.63
    .turnin -95033 >>Turn in On the Other Side - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3121 >>Accept A Strange Request - |cMC_FRIENDLY_Witch Doctor Uzer'i|r |cff9a9a9a(Witch Doctor Uzer'i: for {zone:1454=Orgrimmar}, around level 47)|r
    .req nivel=40
    .goto 1444,74.39,42.92
    .accept 2822 >>Accept The Mark of Quality - |cMC_FRIENDLY_Jangdor Swiftstrider|r |cff9a9a9a(Jangdor Swiftstrider, inside)|r
    .req nivel=40
    .goto 1444,74.87,42.54
    .accept 2862 >>Accept War on the Woodpaw - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .req nivel=39
    .goto 1444,75.94,42.77
    .accept 2973 >>Accept A New Cloak's Sheen
    .req nivel=38
step
    >>|cffffd100{area:1103=Gordunni Outpost}|r
    >>North of the gnolls the ogres hold a hilltop outpost; pull the ogre-magi to you. The cobalt is in the dirt mounds around the outpost, and the scroll lies on the ground inside it. Careful: Ohk'zi (level 43, elite) stands in the outpost: pull the ogres out to you, away from him. Use Orwin's Shovel on each Gordunni Dirt Mound around the outpost: the arrow goes from mound to mound.
    .goto 1444,74.25,29.09,8,0
    .goto 1444,74.3,28.78,8,0
    .goto 1444,74.48,30.06,8,0
    .goto 1444,74.65,30.33,8,0
    .goto 1444,74.72,26.63,8,0
    .goto 1444,74.87,24.97,8,0
    .goto 1444,75.07,25.27,8,0
    .goto 1444,75.08,32.44,8,0
    .complete -2987,1 >>Collect |cMC_LOOT_Gordunni Cobalt|r (Gordunni Dirt Mound)
    .goto 1444,74.5,30.2
    .complete -2987,1 >>Use |cMC_LOOT_Orwin's Shovel|r
    .use 9466
    .goto 1444,75.2,29.6,40,0
    .goto 1444,74.6,28.4,40,0
    .goto 1444,74.8,26,40,0
    .goto 1444,76.6,29.8,40,0
    .goto 1444,75.3,32.8,40,0
    .goto 1444,75.4,34.5,40,0
    .goto 1444,79.4,34.9,40,0
    .goto 1444,81,35.2,40,0
    .complete -2975,1 >>Kill |cMC_ENEMY_Gordunni Ogre|r
    .goto 1444,75,28.9,40,0
    .goto 1444,76.2,29.8,40,0
    .goto 1444,75.61,33.91,40,0
    .goto 1444,79.74,34.8,40,0
    .complete -2975,2 >>Kill |cMC_ENEMY_Gordunni Ogre Mage|r
    .goto 1444,75.1,29.4,40,0
    .goto 1444,74.7,27.7,40,0
    .goto 1444,75.1,25.7,40,0
    .goto 1444,76.6,33.4,40,0
    .goto 1444,77.5,34.8,40,0
    .goto 1444,78.6,33.7,40,0
    .goto 1444,80.1,34.6,40,0
    .goto 1444,61.6,54.9,40,0
    .complete -2975,3 >>Kill |cMC_ENEMY_Gordunni Brute|r
    .goto 1444,74.5,27.95,8,0
    .goto 1444,75.11,29.64,8,0
    .goto 1444,75.16,28.71,8,0
    .goto 1444,80.51,34.33,8,0
    .goto 1444,80.81,35,8,0
    .collect 9370,1 >>Collect |cMC_LOOT_Gordunni Scroll|r (1)
    .accept 2978 >>Accept The Gordunni Scroll
    .req nivel=38;item=9370
step
    >>|cffffd100Woodpaw north camp|r
    >>The Woodpaw gnolls camp in the hills just north-west of Mojache; any of them can drop a mane. Careful: Every Woodpaw gnoll except the Alpha runs off for help at 15% health, which can pull more gnolls into the fight.
    .goto 1444,72.9,35.9,40,0
    .goto 1444,73.2,37.2,40,0
    .goto 1444,72.2,37.3,40,0
    .goto 1444,72.7,39.3,40,0
    .goto 1444,69.7,51,40,0
    .goto 1444,71.5,54.5,40,0
    .goto 1444,71.8,56.6,40,0
    .goto 1444,73.1,56.6,40,0
    .complete -2862,1 >>Collect |cMC_LOOT_Woodpaw Gnoll Mane|r (Woodpaw Mongrel, Woodpaw Trapper, Woodpaw Mystic)
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.87,42.54
    .turnin -2862 >>Turn in War on the Woodpaw - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .goto 1444,74.87,42.54
    .accept 2863 >>Accept Alpha Strike - |cMC_FRIENDLY_Hadoken Swiftstrider|r |cff9a9a9a(Alpha Strike: one hour from now)|r
    .req nivel=39;pre=2862
    .goto 1444,75.09,43.75
    .turnin -2975 >>Turn in The Ogres of Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .turnin -2978 >>Turn in The Gordunni Scroll - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .accept 2979 >>Accept Dark Ceremony - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38;pre=2978
    .goto 1444,75.09,43.75
    .accept 2980 >>Accept The Ogres of Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38;pre=2975
    .goto 1444,75.64,44.28
    .turnin -2987 >>Turn in Gordunni Cobalt
step
    >>|cffffd100{zone:1444=Feralas}: kill these as you meet them|r
    >>The sprite darters flit over the grove just west of Mojache; nearly every one drops a wing. The Woodpaw alphas lead the camps south-west of it: kill them within the hour. Careful: Most Alphas sit in small tent camps with 2-4 other gnolls that join the fight, and other gnolls patrol between the camps.
    .goto 1444,69.7,46.8,40,0
    .goto 1444,69.4,48.2,15,0
    .goto 1444,68.4,48.5,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,64.7,48.4,37,0
    .complete -2973,1 >>Collect |cMC_LOOT_Iridescent Sprite Darter Wing|r (Sprite Darter, Captured Sprite Darter)
    .goto 1444,65.94,52.29,40,0
    .goto 1444,68.98,55.25,40,0
    .goto 1444,72.4,56.2,40,0
    .goto 1444,75.43,56.69,28,0
    .goto 1444,77.3,56.8,40,0
    .complete -2863,1 >>Kill |cMC_ENEMY_Woodpaw Alpha|r
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.94,42.77
    .turnin -2973 >>Turn in A New Cloak's Sheen
    .goto 1444,75.94,42.77
    .accept 2974 >>Accept A Grim Discovery
    .req nivel=38;pre=2973
    .goto 1444,74.87,42.54
    .turnin -2863 >>Turn in Alpha Strike - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .goto 1444,74.87,42.54
    .accept 2902 >>Accept Woodpaw Investigation - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .req nivel=39;pre=2863
step
    >>|cffffd100Grimtotem camp|r
    >>The Grimtotem tauren camp beside the sprite darters' grove; raiders, naturalists and shamans all carry horns. Careful: Namida Grimtotem (level 43, elite) stands in the camp: pull the raiders and shamans away from her.
    .goto 1444,69.1,40,40,0
    .goto 1444,68.9,38.4,40,0
    .goto 1444,69.7,38.6,40,0
    .goto 1444,67.08,38.96,25,0
    .goto 1444,66.8,46.3,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,68.63,46.87,39,0
    .complete -2974,1 >>Collect |cMC_LOOT_Grimtotem Horn|r (Grimtotem Shaman, Grimtotem Raider, Grimtotem Naturalist)
step
    >>|cffffd100Woodpaw battle map|r
    >>The battle map lies in the Woodpaw camp south of Mojache.
    .goto 1444,71.56,55.92
    .turnin -2902 >>Turn in Woodpaw Investigation
    .goto 1444,71.56,55.92
    .accept 2903 >>Accept The Battle Plans
    .req nivel=39;pre=2902
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    >>Carrying Tabetha's Task? Hadoken Swiftstrider doesn't offer Stinglasher while it is in your quest log: hand it in to Tabetha in {zone:1445=Dustwallow Marsh} or abandon it first.
    .goto 1444,75.94,42.77
    .turnin -2974 >>Turn in A Grim Discovery
    .goto 1444,75.94,42.77
    .accept 2976 >>Accept A Grim Discovery |cff9a9a9a(for {zone:1454=Orgrimmar}, around level 47)|r
    .req nivel=37;pre=2974
    .goto 1444,74.87,42.54
    .turnin -2903 >>Turn in The Battle Plans - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .goto 1444,74.87,42.54
    .accept 7730 >>Accept Zukk'ash Infestation - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .req nivel=39;pre=2903
    .goto 1444,74.87,42.54
    .accept 7731 >>Accept Stinglasher - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .req nivel=39;pre=2903
step
    >>|cffffd100{area:1101=The Writhing Deep}|r
    >>The Zukk'ash hive burrows into the hills south-east of the camp; Stinglasher waits in its deepest chamber. Careful: Stinglasher is level 47: clear the hive around him and pull him alone at full health.
    .goto 1444,76.2,59.8,32,0
    .goto 1444,75.5,61.5,35,0
    .goto 1444,74.6,60.1,40,0
    .goto 1444,77.2,61.8,22,0
    .goto 1444,75.7,62.9,15,0
    .goto 1444,77.3,63.2,40,0
    .goto 1444,73.8,62.1,40,0
    .goto 1444,74.3,63.4,40,0
    .complete -7730,1 >>Collect |cMC_LOOT_Zukk'ash Carapace|r (Zukk'ash Worker, Zukk'ash Wasp, Stinglasher)
    .goto 1444,75.41,60.82,34,0
    .goto 1444,76.86,61.5,25,0
    .goto 1444,73.49,63.22,25,0
    .complete -7731,1 >>Collect |cMC_LOOT_Stinglasher's Glands|r (Stinglasher)
step
    >>|cffffd100{area:2522=Ruins of Isildien}: kill these as you meet them|r
    >>Ride west from the hive to the ogre ruins below {area:1105=Feral Scar Vale}. Shamans, warlocks and maulers fill them; the Mage-Lords at the southern end carry the orb. Careful: the Mage-Lords (45-46) and the Shamans cast from range and the ruins are packed: pull one at a time from the edge.
    .goto 1444,61.3,55.1,40,0
    .goto 1444,59.7,56.6,40,0
    .goto 1444,60.9,58,40,0
    .goto 1444,59.9,62.9,40,0
    .goto 1444,58.38,65.77,40,0
    .complete -2980,3 >>Kill |cMC_ENEMY_Gordunni Mauler|r |cff9a9a9a(Gordunni Mauler walks around {area:2522=Ruins of Isildien}: look inside the circle on the map)|r
    .goto 1444,61.07,55.94,40,0
    .goto 1444,59.84,65.82,40,0
    .goto 1444,59.2,69.7,40,0
    .goto 1444,58.4,72.3,40,0
    .goto 1444,61,71.8,40,0
    .complete -2980,2 >>Kill |cMC_ENEMY_Gordunni Warlock|r
    .goto 1444,60.2,64,40,0
    .goto 1444,60.1,66.3,40,0
    .goto 1444,61,67.9,15,0
    .goto 1444,58.7,68.7,40,0
    .goto 1444,63.4,68.8,40,0
    .goto 1444,61.4,73,40,0
    .complete -2980,1 >>Kill |cMC_ENEMY_Gordunni Shaman|r
    .goto 1444,60.62,68.19,40,0
    .goto 1444,59.29,68.09,29,0
    .goto 1444,60.8,70.4,40,0
    .goto 1444,62.6,68.8,36,0
    .goto 1444,58.1,71,40,0
    .complete -2979,1 >>Collect |cMC_LOOT_Gordunni Orb|r (Gordunni Mage-Lord)
step
    >>|cffffd100{area:1105=Feral Scar Vale} yetis|r
    >>North-west of the ruins, the yetis den in {area:1105=Feral Scar Vale}; every yeti there can drop a thick hide.
    .goto 1444,55.9,56.8,40,0
    .goto 1444,54.9,56,40,0
    .goto 1444,55.4,54.4,32,0
    .goto 1444,53.2,55.9,38,0
    .goto 1444,52.3,60.2,40,0
    .goto 1444,52.1,57.9,40,0
    .goto 1444,50.9,59,40,0
    .complete -2822,1 >>Collect |cMC_LOOT_Thick Yeti Hide|r (Feral Scar Yeti, Enraged Feral Scar, Hulking Feral Scar)
step
    >>|cffffd100Homing Robot OOX-22/FE|r
    >>Only with the distress beacon: any beast, gnoll or ogre in {zone:1444=Feralas} can drop it, about one kill in a hundred; use it to start the quest. The robot sits in a small cave on the north side of {area:1105=Feral Scar Vale}, just north-west of the ruins. Escort it to the dock on the {area:1108=Forgotten Coast}; yetis and gorillas ambush you on the way. Its reward waits in {area:35=Booty Bay} for a later visit.
    .goto 1444,53.29,55.78
    .turnin -2766 >>Turn in Find OOX-22/FE! - |cMC_FRIENDLY_Homing Robot OOX-22/FE|r
    .req pronta=1
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.87,42.54
    .turnin -7730 >>Turn in Zukk'ash Infestation - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .goto 1444,74.87,42.54
    .turnin -7731 >>Turn in Stinglasher - |cMC_FRIENDLY_Hadoken Swiftstrider|r
    .goto 1444,74.39,42.92
    .turnin -2822 >>Turn in The Mark of Quality - |cMC_FRIENDLY_Jangdor Swiftstrider|r
    .goto 1444,74.39,42.92
    .accept 7734 >>Accept Improved Quality - |cMC_FRIENDLY_Jangdor Swiftstrider|r |cff9a9a9a(the Rage Scar yetis, on the next visit to {zone:1444=Feralas})|r
    .req nivel=40;pre=2822
    .goto 1444,74.87,42.54
    .accept 7732 >>Accept Zukk'ash Report - |cMC_FRIENDLY_Hadoken Swiftstrider|r |cff9a9a9a(Hadoken Swiftstrider: for Zilzibin Drumlore in {zone:1454=Orgrimmar})|r
    .req nivel=39;todas=7730+7731
    .goto 1444,75.09,43.75
    .turnin -2980 >>Turn in The Ogres of Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .turnin -2979 >>Turn in Dark Ceremony - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .accept 3002 >>Accept The Gordunni Orb - |cMC_FRIENDLY_Rok Orhan|r |cff9a9a9a(for {zone:1454=Orgrimmar}, after {zone:2652=Shen'dralas})|r
    .req nivel=38;pre=2979
    >>{zone:2652=Shen'dralas} is next, a ride north from {area:1099=Camp Mojache} into {zone:1443=Desolace}: keep your {zone:1454=Orgrimmar} hand-ins (Neeru, Zilzibin, Belgrom Rockmaul, Uthel'nay) for the flight there after it.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:40-50/shendralas
#levels 45-47
#name 45-47 {zone:2652=Shen'dralas}
#group Magrão Community
#next P:horde/40-50/03-feralas

step
    .se zone,357
    >>|cffffd100North into {area:405=Desolace}|r
    >>New in Forever: this guide follows what players did in {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} lies south of {area:405=Desolace}, through the {area:2657=Valley of Bones}, and has no flight path of its own. From {area:1099=Camp Mojache} ride north-west on the road past {area:2577=Dire Maul} and on north into {area:405=Desolace}: the road comes out on {area:405=Desolace}'s southern edge.
    .goto 1443,43,96,20
step
    .se !zone,16651
    .se !zone,405
    .se !zone,357
    >>|cffffd100Fly to {area:2408=Shadowprey Village}|r
    >>New in Forever: this guide follows what players did in {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} lies south of {area:405=Desolace}, through the {area:2657=Valley of Bones}, and has no flight path of its own. Its quests are for levels 41-45. Coming from the Eastern Kingdoms, take the zeppelin to {zone:1454=Orgrimmar} first (from Grom'gol or the {zone:1458=Undercity}).
    .fly Shadowprey Village,2408 >>Fly to {area:2408=Shadowprey Village}
step << skip
    .se !zone,16651
    .se !zone,405
    >>|cffffd100Fly to {area:608=Nijel's Point}|r
    >>New in Forever: this guide follows what players did in {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} lies south of {area:405=Desolace}, through the {area:2657=Valley of Bones}, and has no flight path of its own. Its quests are for levels 41-45. Coming from the Eastern Kingdoms, take the boat from {area:150=Menethil Harbor} to Theramore first.
    .fly Nijel's Point,608 >>Fly to {area:608=Nijel's Point}
step
    .se !zone,16651
    >>|cffffd100Into the {area:2657=Valley of Bones}|r
    >>Ride east along {area:405=Desolace}'s southern edge (from {area:2408=Shadowprey Village}: past {area:606=Gelkis Village}): the {area:2657=Valley of Bones} opens there into {area:16651=Shen'dralas}.
    .goto 2652,21.2,22.4
step << skip
    .se !zone,16651
    >>|cffffd100Into the {area:2657=Valley of Bones}|r
    >>Ride south from {area:608=Nijel's Point} down the road through eastern {area:405=Desolace} to {area:604=Magram Village}: just past its western edge the path climbs into the {area:2657=Valley of Bones} and {area:16651=Shen'dralas}.
    .goto 2652,33,5.8
step
    >>|cffffd100The {area:2657=Valley of Bones}: a Tattered Journal|r
    >>The Outcast Necromancers and the Magram Necromancers of the valley drop a Tattered Journal whose writer lives in {zone:2652=Shen'dralas}: players got it within a few kills. Take it from the Outcast Necromancers and leave the Magram alone: the Magram centaurs leave you be until you attack, but once you have killed Magram the whole clan turns on you, and their Necrokhans (level 45, elites) stand around the western pylon you repair later.
    .goto 2652,27.3,23.95,8,0
    .goto 2652,26.59,27.52,8,0
    .collect 260347,1 >>Collect |cMC_LOOT_Tattered Journal|r (1)
    .accept 93644 >>Accept Tattered Journal
    .req item=260347
step
    >>|cffffd100The western pylon|r
    >>East through the valley to the strange crystal on its pedestal: clicking it starts Strange Pylons. The Decrepit Pylon Protectors (levels 42-43) around it are the mana elementals that guard it. Corpsefeeders (level 45, elite) roam the valley east of here.
    .goto 2652,43.44,34.08
    .accept 92914 >>Accept Strange Pylons
    .req nivel=35
step
    >>|cffffd100{area:16677=Bristleback Retreat}: the eastern pylon|r
    >>East along the valley road to the quilboar of {area:16677=Bristleback Retreat}: the second pylon stands at the eastern end of their camp. A Corpsefeeder (level 45, elite) walks this road: let it pass. The Bristlebacks (levels 42-43) attack on sight; Kog'thug the Brave (level 43, elite) and his bodyguards hold the south side of the camp.
    .goto 2652,73.2,23.2,20
step
    >>|cffffd100The temple of {zone:2652=Shen'dralas}: the third pylon|r
    >>South to the Shen'dralar temple at the zone's heart, keeping west of Kog'thug's bodyguards: the third pylon stands inside. The temple's guards are neutral: leave them be.
    .goto 2652,47.6,76.7
    .complete -92914 >>Complete Strange Pylons
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    >>North-west from the temple to Mordent Evenshade's camp on the overlook, beside the spirit healer: the Tattered Journal is his, and he wants to hear about the pylons.
    .goto 2652,34.94,46.85
    .turnin -93644 >>Turn in Tattered Journal - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,34.94,46.85
    .turnin -92914 >>Turn in Strange Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,34.94,46.85
    .accept 96010 >>Accept Fragments of the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=35;pre=92914
step
    >>|cffffd100North into {area:405=Desolace}|r
    >>Mordent Evenshade wants a fragment and a shard of the pylons back from {area:405=Desolace}'s two centaur villages: {area:604=Magram Village} lies just beyond the valley's northern way out. Careful: if you have killed Magram or Gelkis centaurs, that clan's guards may attack you when you walk into its village.
    .goto 1443,64,80.4
step
    >>|cffffd100{area:604=Magram Village}|r
    >>The Pylon Fragment lies at the western edge of the village; Magram Guardians (levels 39-41) watch over it. They leave you be unless you have fought the Magram: pick the fragment up without a fight. Every Magram you kill turns the clan against you, and back in the valley that means the Necrokhans (level 45, elites) at the western pylon as well.
    .goto 1443,68.1,79.2
    .complete -96010,1 >>Collect |cMC_LOOT_Pylon Fragment|r (Pylon Fragment)
step
    >>|cffffd100{area:606=Gelkis Village}|r
    >>West along {area:405=Desolace}'s southern edge to {area:606=Gelkis Village}: the Pylon Shard lies at its southern end, watched by Gelkis Guardians (levels 39-41).
    .goto 1443,36.1,85.6
    .complete -96010,2 >>Collect |cMC_LOOT_Pylon Shard|r (Pylon Shard)
step
    >>|cffffd100Back into the {area:2657=Valley of Bones}|r
    >>East again along {area:405=Desolace}'s southern edge: the {area:2657=Valley of Bones} opens into {area:16651=Shen'dralas}.
    .goto 2652,21.2,22.4
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    .goto 2652,35.07,46.23
    .turnin -96010 >>Turn in Fragments of the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.07,46.23
    .accept 96018 >>Accept Powering the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=35;pre=96010
step
    >>|cffffd100The temple: the Mana Sieve|r
    >>Mordent Evenshade sends you for the Mana Sieve, kept inside the temple beside Historian Biraxas. Powering the Pylons asks you to gather mana with the Sieve before you repair the pylons: with it in your bags you can handle the Unstable Mana Rifts, the floating sparks of mana all along the road north.
    .goto 2652,45.9,78.2
    .collect 255662,1 >>Collect |cMC_LOOT_Mana Sieve|r (1)
step
    .se onquest,96018
    .se !done,western-pylon-repaired
    >>|cffffd100Unstable Mana Rifts: mana for the western pylon|r
    >>Use the Mana Sieve on the Unstable Mana Rifts, the floating sparks along the road north: each pylon takes four Coalesced Mana Crystals, and the repair uses them up.
    .goto 2652,46.32,42.94
    .collect 255667,4 >>Collect |cMC_LOOT_Coalesced Mana Crystal|r (4) |cff9a9a9a(Coalesced Mana Crystal, from the Unstable Mana Rifts with the Mana Sieve)|r
step
    #label western-pylon-approach
    >>|cffffd100The road south of the western pylon|r
    >>North up the road to the first pylon, gathering mana from the Unstable Mana Rifts on the way. Stop where the arrow points, on the road just south of the pylon, keeping to its west edge: the quiet side, with no Protectors behind you.
    .goto 2652,43.9,37,20
step
    #label western-pylon-repaired
    >>|cffffd100The western pylon: repair it|r
    >>Pull a single Protector down to the road, then use the Pile of Pylon Parts on the pylon's west side.
    .goto 2652,43.97,35.59,8,0
    .goto 2652,43.89,35.64,8,0
    .complete -96018,2 >>Use |cMC_LOOT_Pile of Pylon Parts|r |cff9a9a9a(Pile of Pylon Parts: {spell:1289727=Repair and Recharge Pylon} on the pylon's west side)|r
    .use 271882
step
    .se onquest,96018
    .se !complete,96018
    >>|cffffd100Unstable Mana Rifts: mana for the eastern pylon|r
    >>The western repair used up your crystals: on the way east, use the Mana Sieve on the Unstable Mana Rifts again for four more Coalesced Mana Crystals. The Pile of Pylon Parts needs all four for the next repair.
    .goto 2652,46.1,35.4,40,0
    .goto 2652,37.9,46.9,40,0
    .goto 2652,37,59.4,40,0
    .goto 2652,42.9,60.8,40,0
    .goto 2652,46,52.5,40,0
    .goto 2652,54,49.4,40,0
    .goto 2652,55.1,62.7,40,0
    .goto 2652,63.7,57.4,40,0
    .collect 255667,4 >>Collect |cMC_LOOT_Coalesced Mana Crystal|r (4) |cff9a9a9a(Coalesced Mana Crystal, from the Unstable Mana Rifts with the Mana Sieve)|r
step
    >>|cffffd100{area:16677=Bristleback Retreat}: repair the eastern pylon|r
    >>East along the valley road to the eastern pylon and repair it the same way with the Pile of Pylon Parts, coming in from the west and pulling the nearest Decrepit Pylon Protector away first: Kog'thug the Brave (level 43, elite) and his bodyguards hold the south side of the quilboar camp, and a Corpsefeeder (level 45, elite) walks the road.
    .goto 2652,73.4,23.91
    .complete -96018,3 >>Use |cMC_LOOT_Pile of Pylon Parts|r |cff9a9a9a(Pile of Pylon Parts: {spell:1289727=Repair and Recharge Pylon} on the eastern pylon)|r
    .use 271882
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    >>Back west along the valley road and south to Mordent Evenshade. A Brief History Lesson asks you to hear him out: talk to him once more, then hand it in.
    .goto 2652,35.21,46.57
    .turnin -96018 >>Turn in Powering the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.21,46.57
    .accept 93016 >>Accept A Brief History Lesson - |cMC_FRIENDLY_Mordent Evenshade|r
    .req pre=96018
    .goto 2652,35.21,46.57
    .complete -93016,1 >>Talk to |cMC_FRIENDLY_Mordent Evenshade|r |cff9a9a9a(Mordent Evenshade: hear him out)|r
    .goto 2652,35.21,46.57
    .turnin -93016 >>Turn in A Brief History Lesson - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.21,46.57
    .accept 93394 >>Accept Meeting the Magister - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=37;pre=93016
step
    .se has,259461,1
    .se turnedin,93016
    >>|cffffd100Liranne|r
    >>A Prowler gave up a Partially Digested Collar: Liranne, north of the temple, knows whose it was.
    .accept 93568 >>Accept Partially Digested Collar
    .req item=259461
    .goto 2652,47.27,65.72
    .turnin -93568 >>Turn in Partially Digested Collar - |cMC_FRIENDLY_Liranne|r
step
    >>|cffffd100The temple: Magister Kirandis|r
    >>Magister Kirandis waits inside the temple. Then Mithera, on the temple's eastern side, has work in the Forlorn Gardens.
    .goto 2652,47.29,76.4
    .turnin -93394 >>Turn in Meeting the Magister - |cMC_FRIENDLY_Magister Kirandis|r
    .goto 2652,53.05,76.07
    .accept 93341 >>Accept Forlorn Gardens - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93394
step
    >>|cffffd100The Forlorn Gardens: the pedestal|r
    >>East of the temple the Forlorn Gardens have run wild, and their plants attack on sight. Examine the pedestal at the gardens' southern end.
    .goto 2652,70.3,79.7
    .complete -93341 >>Complete Forlorn Gardens
step
    >>|cffffd100Mithera|r
    .goto 2652,53.49,76.1
    .turnin -93341 >>Turn in Forlorn Gardens - |cMC_FRIENDLY_Mithera|r
    .goto 2652,53.49,76.1
    .accept 93362 >>Accept What They've Done to My Peonies - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93341
    .goto 2652,53.49,76.1
    .accept 93594 >>Accept Word of the Woods - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93341
step
    >>|cffffd100The Forlorn Gardens|r
    >>Rowdy Roses and Terrible Tulips grow all over the gardens; the Malevolent Marigolds keep to the northern part. Woodwyrd, the treant in the middle of the gardens, has a request of his own that needs water from {area:2100=Maraudon}, a dungeon: this guide leaves it. The Shen'dralar who wander the gardens are neutral, like the temple's guards: leave them be and pull the flowers away from them.
    .goto 2652,64.73,74.47
    .complete -93362,1 >>Kill |cMC_ENEMY_Rowdy Rose|r
    .goto 2652,65.5,73.6,40,0
    .goto 2652,61.9,77.7,40,0
    .goto 2652,68.5,78.1,40,0
    .goto 2652,67.8,69.7,40,0
    .goto 2652,71.3,73.1,40,0
    .goto 2652,66.8,64.3,40,0
    .complete -93362,2 >>Kill |cMC_ENEMY_Terrible Tulip|r
    .goto 2652,66.55,68.17,38,0
    .goto 2652,65.6,60.5,40,0
    .complete -93362,3 >>Kill |cMC_ENEMY_Malevolent Marigold|r
    .goto 2652,69.34,71.6
    .turnin -93594 >>Turn in Word of the Woods - |cMC_FRIENDLY_Woodwyrd|r
step
    >>|cffffd100Mithera|r
    >>Historian Biraxas, inside the temple, has a task for you now that you have met Magister Kirandis: the heart of a Decrepit Pylon Protector (42-43, not elite), a short ride back up the road north.
    .goto 2652,53.49,76.1
    .turnin -93362 >>Turn in What They've Done to My Peonies - |cMC_FRIENDLY_Mithera|r
    .goto 2652,46.07,78.03
    .accept 99257 >>Accept A Heart of Crystal - |cMC_FRIENDLY_Historian Biraxas|r
    .req nivel=35;pre=93394
step
    >>|cffffd100A Heart of Crystal|r
    >>Use the west face of the western pylon, where you repaired it. Approach on the road from the south and pull one Decrepit Pylon Protector back to you. Wait for the elite patrols to pass; do not follow a Protector around the east side.
    .goto 2652,43.97,35.59,8,0
    .goto 2652,43.89,35.64,8,0
    .complete -99257,1 >>Collect |cMC_LOOT_Depleted Crystal Heart|r
step
    >>|cffffd100Historian Biraxas|r
    .goto 2652,46.07,78.03
    .turnin -99257 >>Turn in A Heart of Crystal - |cMC_FRIENDLY_Historian Biraxas|r
step
    .se group
    .se turnedin,99257
    >>|cffffd100Mana Mania|r
    >>Take the Depleted Crystal Heart to an Unstable Mana Rift on the road north of the temple and throw it into the rift. The Nascent Pylon Protector that comes out is an elite (level 43) but it comes alone: most players in our recordings killed it without a group, from level 41 up.
    .goto 2652,46.07,78.03
    .accept 99258 >>Accept Mana Mania - |cMC_FRIENDLY_Historian Biraxas|r
    .req nivel=35;pre=99257
    .goto 2652,53.1,83,40,0
    .goto 2652,58.1,79,40,0
    .goto 2652,63.6,71.4,40,0
    .goto 2652,64.4,56.6,40,0
    .goto 2652,54.2,50.6,40,0
    .goto 2652,45.69,55.69,15,0
    .goto 2652,42.9,45.6,40,0
    .goto 2652,37.92,52.79,15,0
    .complete -99258,1 >>Kill |cMC_ENEMY_Nascent Pylon Protector|r
    .goto 2652,46.07,78.03
    .turnin -99258 >>Turn in Mana Mania - |cMC_FRIENDLY_Historian Biraxas|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>{zone:2652=Shen'dralas} is done. Ride back north through the {area:2657=Valley of Bones} and west along {area:405=Desolace}'s southern edge to {area:2408=Shadowprey Village} and fly to {area:1637=Orgrimmar}: the next guide picks up there, with the {zone:1444=Feralas} guide's hand-ins. Keep your hearthstone (bound at {area:1099=Camp Mojache}): the next guide uses it to get from {area:1637=Orgrimmar} back to {area:1099=Camp Mojache}.
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step << skip
    #completewith next
    >>|cffffd100Back to your route|r
    >>{zone:2652=Shen'dralas} is done. Your {zone:1444=Feralas} guide picks up from here: ride back north through the {area:2657=Valley of Bones}, west along {area:405=Desolace}'s southern edge and south into {zone:1444=Feralas}, to the dock on the {area:1108=Forgotten Coast} where the boat crosses to {area:1116=Feathermoon Stronghold}.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/03-feralas
#levels 47-47
#name 47-47 {zone:1445=Dustwallow Marsh}
#group Magrão Community
#next P:horde/40-50/04-tanaris

step
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>From the flight master: the Cleft of Shadow, then the Drag, then the Valley of Honor.
    .goto 1454,49.46,50.4
    .turnin -3121 >>Turn in A Strange Request - |cMC_FRIENDLY_Neeru Fireblade|r
    .goto 1454,49.61,50.41
    .accept 3122 >>Accept Return to Witch Doctor Uzer'i - |cMC_FRIENDLY_Neeru Fireblade|r
    .req nivel=40;pre=3121
    .goto 1454,56.26,46.8
    .turnin -7732 >>Turn in Zukk'ash Report - |cMC_FRIENDLY_Zilzibin Drumlore|r
    .goto 1454,59.24,36.99
    .accept 649 >>Accept Ripple Recovery - |cMC_FRIENDLY_Dran Droffers|r |cff9a9a9a(Dran Droffers, the Drag)|r
    .req nivel=42
    .goto 1454,59.36,36.84
    .turnin -649 >>Turn in Ripple Recovery
    .goto 1454,59.36,36.84
    .accept 650 >>Accept Ripple Recovery |cff9a9a9a(for the {zone:1425=Hinterlands}, around level 49)|r
    .req nivel=42;pre=649
    .goto 1454,74.9,34.28
    .turnin -2976 >>Turn in A Grim Discovery - |cMC_FRIENDLY_Belgrom Rockmaul|r
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,3002
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,39.1,86.19
    .turnin -3002 >>Turn in The Gordunni Orb - |cMC_FRIENDLY_Uthel'nay|r
step << Paladin/Druid
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    >>Your trainer is in {area:1638=Thunder Bluff}, on the way to {area:1099=Camp Mojache}.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Paladin/Druid
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,76.88,27.24 << Druid
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Train your class spells
step << Paladin/Druid
    .se onquest,3122
    >>|cffffd100Fly to {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Fly to {area:1099=Camp Mojache}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se onquest,3122
    >>|cffffd100Fly to {area:1099=Camp Mojache}|r
    >>Fly to {area:1099=Camp Mojache} (or hearth there, if your hearthstone is ready: it is still bound there from the {zone:1444=Feralas} & {zone:1446=Tanaris} guide).
    .fly Camp Mojache,1099 >>Fly to {area:1099=Camp Mojache}
step
    .se onquest,3122
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.4,43.49
    .turnin -3122 >>Turn in Return to Witch Doctor Uzer'i
    .goto 1444,74.35,43.63
    .accept 3123 >>Accept Testing the Vessel |cff9a9a9a(for the {zone:1425=Hinterlands} owlbeasts, around level 49)|r
    .req nivel=40;pre=3122
    .goto 1444,74.35,43.63
    .accept 3128 >>Accept Natural Materials
    .req nivel=40;pre=3122
step
    .se !zone,357
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Fly to {area:496=Brackenwall Village}|r
    >>No Muisek vessel to bring Uzer'i (you didn't take the {zone:1444=Feralas} & {zone:1446=Tanaris} guide's chain): fly from here straight to {area:496=Brackenwall Village}.
    .fly Brackenwall Village,496 >>Fly to {area:496=Brackenwall Village}
step
    .se zone,357
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Fly to {area:496=Brackenwall Village}|r
    .fly Brackenwall Village,496 >>Fly to {area:496=Brackenwall Village}
step
    #label brackenwall
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Overlord Mok'Morokk, Tharg and Draz'Zilb (below ground) are in the village; their quests are for the {area:511=Wyrmbog} on this trip.
    .goto 1445,36.19,31.49
    .accept 1166 >>Accept Overlord Mok'Morokk's Concern - |cMC_FRIENDLY_Overlord Mok'Morokk|r
    .req nivel=38
    .goto 1445,37.27,31.38
    .accept 1168 >>Accept Army of the Black Dragon - |cMC_FRIENDLY_Tharg|r
    .req nivel=38
    .goto 1445,37.07,32.98
    .accept 1169 >>Accept Identifying the Brood - |cMC_FRIENDLY_Draz'Zilb|r |cff9a9a9a(Draz'Zilb, below ground)|r
    .req nivel=38
step
    .se onquest,625
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,31.1,66.1,20
step
    .se onquest,625
    >>|cffffd100The Musty Scroll|r
    >>Ride south-west to the Musty Scroll.
    .goto 1445,31.05,66.04
    .turnin -625 >>Turn in Cortello's Riddle - |cMC_FRIENDLY_Musty Scroll|r
step
    >>|cffffd100Mudsprocket|r
    >>South-east from the Musty Scroll to Mudsprocket, the goblin camp at the {area:511=Wyrmbog}'s western edge: Drazzit Dripvalve and Gizzix Grimegurgle stand together in the camp. Their whelps, scales and Wyrmtail come on the same {area:511=Wyrmbog} loop as Brackenwall's quests.
    .goto 1445,40.91,75.67
    .accept 98205 >>Accept Whelps are the Worst! - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .req nivel=39
    .goto 1445,40.91,75.67
    .accept 98215 >>Accept Dragon Scales, Post Burnt Tails - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .req nivel=39
    .goto 1445,40.91,75.67
    .accept 98231 >>Accept Active Ingredient - |cMC_FRIENDLY_Gizzix Grimegurgle|r
    .req nivel=39
step
    >>|cffffd100{area:510=The Dragonmurk}: kill these as you meet them|r
    >>East through the {area:511=Wyrmbog}: the Firemane scouts and ash tails roam its northern edge with the Searing hatchlings and whelps; the scalebanes guard the dragon caves further south-east. Mok'Morokk's snuff, grog and strongbox lie in the dragonkin camps. The Wyrmtail grows in the bog just east of Mudsprocket.
    .goto 1445,42.4,75.2,40,0
    .goto 1445,45,75.2,40,0
    .goto 1445,43.2,81.2,40,0
    .goto 1445,48,81.8,40,0
    .goto 1445,51,71.6,40,0
    .goto 1445,49.2,69,40,0
    .goto 1445,45,67.7,40,0
    .goto 1445,44.9,65,40,0
    .complete -1168,2 >>Kill |cMC_ENEMY_Firemane Ash Tail|r
    .goto 1445,37.85,68.23,40,0
    .goto 1445,49.7,75,40,0
    .goto 1445,53.6,72.5,40,0
    .goto 1445,57,77.4,40,0
    .goto 1445,54.4,83,40,0
    .complete -1168,3 >>Kill |cMC_ENEMY_Firemane Scalebane|r
    .goto 1445,37.8,68,40,0
    .goto 1445,39.1,66.2,40,0
    .goto 1445,39.4,64.7,40,0
    .goto 1445,40.6,66,40,0
    .goto 1445,44.1,65.2,40,0
    .goto 1445,45.7,66.1,40,0
    .goto 1445,44.8,67.8,40,0
    .goto 1445,47.8,66.6,40,0
    .complete -1168,1 >>Kill |cMC_ENEMY_Firemane Scout|r |cff9a9a9a(Firemane Scout walks around {area:510=The Dragonmurk}: look inside the circle on the map)|r
    .goto 1445,36.6,69.6
    .complete -1166,3 >>Collect |cMC_LOOT_Mok'Morokk's Strongbox|r (Mok'Morokk's Strongbox) |cff9a9a9a(Below ground)|r
    .goto 1445,37.6,74.1,40,0
    .goto 1445,40.36,70.5,40,0
    .goto 1445,41.3,73.6,40,0
    .goto 1445,41.6,75.2,40,0
    .goto 1445,42.2,76.8,40,0
    .goto 1445,41.8,79.3,40,0
    .goto 1445,42.8,81.3,40,0
    .goto 1445,44.3,81.5,40,0
    .complete -1169,1 >>Collect |cMC_LOOT_Searing Tongue|r (Searing Whelp, Searing Hatchling)
    .goto 1445,37.6,74.1,40,0
    .goto 1445,40.2,70.6,40,0
    .goto 1445,39.8,68.9,40,0
    .goto 1445,42.98,68.96,24,0
    .goto 1445,45,68.7,40,0
    .goto 1445,46.3,67.4,40,0
    .goto 1445,47.7,66.7,40,0
    .goto 1445,49.3,69.4,40,0
    .complete -1169,2 >>Collect |cMC_LOOT_Searing Heart|r (Searing Whelp, Searing Hatchling)
    .goto 1445,38.7,65.6
    .complete -1166,2 >>Collect |cMC_LOOT_Mok'Morokk's Grog|r (Mok'Morokk's Grog)
    .goto 1445,44.5,66
    .complete -1166,1 >>Collect |cMC_LOOT_Mok'Morokk's Snuff|r (Mok'Morokk's Snuff)
    .goto 1445,46,81.35,40,0
    .goto 1445,47.83,78.5,23,0
    .goto 1445,47.83,81.96,33,0
    .goto 1445,44.36,77.82,22,0
    .complete -98231,1 >>Collect |cMC_LOOT_Wyrmtail|r (Wyrmtail)
    .goto 1445,44.6,78.2,40,0
    .goto 1445,42.1,77.4,40,0
    .goto 1445,41.8,79.7,40,0
    .goto 1445,42.7,81.9,40,0
    .goto 1445,46.4,83.4,40,0
    .goto 1445,48.3,81,40,0
    .goto 1445,49.8,72.2,40,0
    .goto 1445,51.7,67.8,40,0
    .complete -98205,1 >>Kill |cMC_ENEMY_Searing Hatchling|r
    .goto 1445,44.9,78.7,40,0
    .goto 1445,46.49,77.3,16,0
    .goto 1445,48.4,78.4,40,0
    .goto 1445,45.96,83.3,38,0
    .goto 1445,42,79.7,40,0
    .goto 1445,41.7,77,40,0
    .goto 1445,42.4,75.2,40,0
    .goto 1445,41.8,70.4,40,0
    .complete -98205,2 >>Kill |cMC_ENEMY_Searing Whelp|r
    .goto 1445,44.83,75.81,35,0
    .goto 1445,42.3,76,40,0
    .goto 1445,41.7,73.6,40,0
    .goto 1445,41.9,79,40,0
    .goto 1445,44.21,80.84,40,0
    .goto 1445,48.4,80.8,40,0
    .goto 1445,49.7,72.2,40,0
    .goto 1445,51.7,67.8,40,0
    .complete -98215,1 >>Collect |cMC_LOOT_Shed Dark Dragonscale|r (Searing Hatchling)
step
    >>|cffffd100Mudsprocket|r
    >>Back to Mudsprocket before you ride north.
    .goto 1445,40.91,75.67
    .turnin -98205 >>Turn in Whelps are the Worst! - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .goto 1445,40.91,75.67
    .turnin -98215 >>Turn in Dragon Scales, Post Burnt Tails - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .goto 1445,40.91,75.67
    .turnin -98231 >>Turn in Active Ingredient - |cMC_FRIENDLY_Gizzix Grimegurgle|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Ride back north to Brackenwall.
    .goto 1445,37.07,32.98
    .turnin -1169 >>Turn in Identifying the Brood - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,37.07,32.98
    .accept 1170 >>Accept The Brood of Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .req nivel=38;pre=1169
    .goto 1445,37.27,31.38
    .turnin -1168 >>Turn in Army of the Black Dragon - |cMC_FRIENDLY_Tharg|r
    .goto 1445,36.19,31.49
    .turnin -1170 >>Turn in The Brood of Onyxia - |cMC_FRIENDLY_Overlord Mok'Morokk|r
    .goto 1445,36.19,31.49
    .accept 1171 >>Accept The Brood of Onyxia - |cMC_FRIENDLY_Overlord Mok'Morokk|r
    .req nivel=38;pre=1170
    .goto 1445,36.19,31.49
    .turnin -1166 >>Turn in Overlord Mok'Morokk's Concern - |cMC_FRIENDLY_Overlord Mok'Morokk|r
    .goto 1445,37.07,32.98
    .turnin -1171 >>Turn in The Brood of Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,37.07,32.98
    .accept 1172 >>Accept The Brood of Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .req nivel=38;pre=1171
step
    >>|cffffd100Onyxia's eggs|r
    >>The Eggs of Onyxia lie in the dragon caves in the {area:511=Wyrmbog}'s south-east, guarded by the scalebanes; smash five.
    .goto 1445,48.38,75.96,8,0
    .goto 1445,48.46,73.62,8,0
    .goto 1445,52.26,83.92,8,0
    .goto 1445,53.56,72.51,8,0
    .goto 1445,56.01,81.9,8,0
    .goto 1445,56.65,75.41,8,0
    .complete -1172,1 >>Use |cMC_PICK_Egg of Onyxia|r
step
    .se onquest,1261
    >>|cffffd100Muckshell crabs|r
    >>On the way back north from the dragon caves, the Muckshell Razorclaws and Pincers (41-44) crowd the shallows just north of the caves; about one in twenty carries the Jeweled Pendant Marg Speaks asks for.
    .goto 1445,54.2,64
    .complete -1261,1 >>Collect |cMC_LOOT_Jeweled Pendant|r (Muckshell Scrabbler, Muckshell Clacker, Muckshell Pincer)
step
    .se !group
    .se level,<,45.37
    >>|cffffd100Level 45.37|r
    >>Overlord Mok'Morokk's challenge, back in Brackenwall, needs a group of three. Alone, grind the Firemane scouts here on the {area:511=Wyrmbog}'s northern edge to level 45.37 before you ride back north, so you don't come back down for it. Or, with a group, run the {area:978=Zul'Farrak} dungeon instead.
    .goto 1445,37.8,68,40,0
    .goto 1445,40.6,66,40,0
    .goto 1445,44.1,65.2,40,0
    .goto 1445,47.8,66.6,40,0
    .goto 1445,50.7,71.8,40,0
    .goto 1445,47,77.8,40,0
    .goto 1445,44.9,75.1,40,0
    .goto 1445,41.6,73.2,40,0
    .xp 45.37 >>Reach level 45 |cff9a9a9a(grind on Firemane Scout)|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Ride back north to Brackenwall.
    .goto 1445,37.07,32.98
    .turnin -1172 >>Turn in The Brood of Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,35.21,30.55
    .turnin -1261 >>Turn in Marg Speaks - |cMC_FRIENDLY_Nazeer Bloodpike|r
    .goto 1445,35.21,30.55
    .accept 1262 >>Accept Report to Zor - |cMC_FRIENDLY_Nazeer Bloodpike|r |cff9a9a9a(for Zor Lonetree in {zone:1454=Orgrimmar}, on the {zone:1447=Azshara} guide's {zone:1454=Orgrimmar} stop)|r
    .req nivel=30;pre=1261
    >>Keep Natural Materials and Improved Quality: {zone:1444=Feralas}' sprites, hippogryphs, Zorbin's coast and the Rage Scar yetis come on your {zone:1444=Feralas} loop at about 51, with the Muisek chain.
step
    .se group
    >>|cffffd100Challenge Overlord Mok'Morokk|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. Challenge Overlord Mok'Morokk needs a group of 3. Skip it if you are alone: the route has you grind the XP back. Overlord Mok'Morokk is elite: grouping up is advised. Beat him down until he gives up, then report to Draz'Zilb.
    .goto 1445,36.19,31.49
    .accept 1173 >>Accept Challenge Overlord Mok'Morokk - |cMC_FRIENDLY_Overlord Mok'Morokk|r
    .req nivel=38;pre=1172
    .complete -1173 >>Complete Challenge Overlord Mok'Morokk
    .goto 1445,37.07,32.98
    .turnin -1173 >>Turn in Challenge Overlord Mok'Morokk - |cMC_FRIENDLY_Draz'Zilb|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/04-tanaris
#levels 47-49
#name 47-49 {zone:1446=Tanaris} & {zone:1427=Searing Gorge}
#group Magrão Community
#next P:horde/40-50/05-the-hinterlands

step
    .se zone,15
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    >>Coming from {zone:1445=Dustwallow Marsh}: {area:496=Brackenwall Village}'s flight master flies you to {area:976=Gadgetzan}.
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step
    .se !zone,15
    .se !zone,440
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>The flight lands beside Tran'rek. Take the town's quests before riding west to {area:979=Sandsorrow Watch}.
    .goto 1446,51.5,26.73
    .accept 3362 >>Accept Thistleshrub Valley - |cMC_FRIENDLY_Tran'rek|r |cff9a9a9a(Tran'rek, beside the wind rider master)|r
    .req nivel=45
    .goto 1446,52.74,27.44
    .accept 5863 >>Accept The Dunemaul Compound - |cMC_FRIENDLY_Andi Lynn|r |cff9a9a9a(Andi Lynn: the {area:983=Dunemaul Compound} is on this guide's western loop)|r
    .req nivel=44
    .goto 1446,52.31,28.36
    .turnin -243 >>Turn in Into the Field - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,52.31,28.36
    .accept 379 >>Accept Slake That Thirst - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .req nivel=38;pre=243
    .goto 1446,52.43,27.92
    .home 976 >>Set your Hearthstone: {area:976=Gadgetzan}
    .goto 1446,51.74,28.61
    .accept 2605 >>Accept The Thirsty Goblin
    .req nivel=44
step
    .se !onquest,992
    .se !turnedin,992
    >>|cffffd100Senior Surveyor Fizzledowser|r
    >>You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
    .goto 1446,50.18,27.49
    .accept 992 >>Accept Gadgetzan Water Survey - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .req nivel=38
step
    >>|cffffd100{zone:1446=Tanaris}|r
    .goto 1446,39,29,20
step
    >>|cffffd100{area:979=Sandsorrow Watch}|r
    >>West of Gadgetzan, use the Untapped Dowsing Widget beside the water hole in the troll camp.
    .goto 1446,39,29.2
    .complete -992,1 >>Use |cMC_LOOT_Untapped Dowsing Widget|r
    .use 8584
    .goto 1446,39,29.2
    .complete -992,1 >>Collect |cMC_LOOT_Tapped Dowsing Widget|r (Sandsorrow Watch Water Hole)
step
    >>|cffffd100Senior Surveyor Fizzledowser|r
    >>Back east to Fizzledowser on the west side of {area:976=Gadgetzan}; Marvon Rivetseeker is south from there.
    .goto 1446,50.18,27.49
    .turnin -992 >>Turn in Gadgetzan Water Survey - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .goto 1446,50.18,27.49
    .accept 82 >>Accept Noxious Lair Investigation - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .req nivel=39;pre=992
step
    >>|cffffd100Marvon Rivetseeker|r
    >>West along the road south; Marvon Rivetseeker camps by the ruins at the {area:1938=Broken Pillar}. Put on his Gahz'ridian Detector: it shows the buried ornaments, here and around the {area:983=Dunemaul Compound}.
    .goto 1446,52.65,45.87
    .accept 3161 >>Accept Gahz'ridian - |cMC_FRIENDLY_Marvon Rivetseeker|r
    .req nivel=43
step
    >>|cffffd100Gahz'ridian ornaments|r
    >>Dig up the Gahz'ridian ornaments around the {area:1938=Broken Pillar} and north of the {area:983=Dunemaul Compound}.
    .goto 1446,52.3,45.3
    .complete -3161,1 >>Collect |cMC_LOOT_Gahz'ridian Ornament|r (Gahz'ridian)
step
    >>|cffffd100{area:982=The Noxious Lair}|r
    >>West, the Centipaar insects swarm around their hives; any of them drops the parts. Careful: Centipaar Swarmers cast Silithid Swarm both in and out of combat, which brings small adds that interrupt you. The Sandreavers are 49-50: take the Workers and Tunnelers.
    .goto 1446,35.2,43.1,40,0
    .goto 1446,35.6,44.8,15,0
    .goto 1446,33.7,42.1,40,0
    .goto 1446,34.6,45.4,19,0
    .goto 1446,36.1,39.5,15,0
    .goto 1446,34.3,40,40,0
    .goto 1446,33.2,45,20,0
    .goto 1446,34,46.6,37,0
    .complete -82,1 >>Collect |cMC_LOOT_Centipaar Insect Parts|r (Centipaar Worker, Centipaar Tunneler, Centipaar Sandreaver)
step
    >>|cffffd100The Dunemaul Compound|r
    >>South of the {area:982=The Noxious Lair}, on the way west to Thistleshrub Valley, the Dunemaul ogres hold their compound: the Brutes (46-48) and Enforcers (45-47) fill it, Gor'marok the Ravager (49) stands at its eastern end.
    .goto 1446,38.8,52.2,40,0
    .goto 1446,40.6,51.4,40,0
    .goto 1446,40.3,54.3,40,0
    .goto 1446,40.7,57.3,40,0
    .goto 1446,42.7,55.4,40,0
    .goto 1446,42.4,53.1,40,0
    .goto 1446,37.9,57.6,40,0
    .goto 1446,41,71.2,40,0
    .complete -5863,1 >>Kill |cMC_ENEMY_Dunemaul Brute|r
    .goto 1446,39.9,51.2,40,0
    .goto 1446,38.6,53,40,0
    .goto 1446,40.3,54.2,40,0
    .goto 1446,42.2,53.3,40,0
    .goto 1446,40.6,57.2,40,0
    .goto 1446,38.2,57.3,40,0
    .goto 1446,38.1,59.4,40,0
    .goto 1446,45.9,65.5,40,0
    .complete -5863,2 >>Kill |cMC_ENEMY_Dunemaul Enforcer|r
    .goto 1446,41.5,57.8
    .complete -5863,3 >>Kill |cMC_ENEMY_Gor'marok the Ravager|r |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Thistleshrub Valley: kill these as you meet them|r
    >>West of the compound the cactus creatures fill the valley; only the Dew Collectors (47-48) carry a dew gland. Most mobs in {zone:1446=Tanaris} can drop OOX-17/TN's distress beacon, rarely: keep it if you see one.
    .goto 1446,29.2,66.1,40,0
    .goto 1446,28.57,64.02,30,0
    .goto 1446,30.7,67.3,15,0
    .goto 1446,27.9,68.5,37,0
    .complete -2605,1 >>Collect |cMC_LOOT_Laden Dew Gland|r (Thistleshrub Dew Collector)
step
    >>|cffffd100Tooga|r
    >>Tooga, a little turtle, wanders the west edge of the Thistleshrub Valley between several spots: the arrow goes from one to the next until you find him. Leave the Thistleshrubs (48-50) alone.
    .goto 1446,28.59,67.38
    .accept 1560 >>Accept Tooga's Quest - |cMC_FRIENDLY_Tooga|r
    .req nivel=40
step
    >>|cffffd100Tooga's escort|r
    >>Walk Tooga all the way to his wife Torta in {area:977=Steamwheedle Port}, north-east across the desert: stay close, slow down for him and fight off what attacks him. Do not mount or hearth out of his reach. Yeh'kinya stands in the port too.
    .goto 1446,66.58,25.67
    .complete -1560 >>Complete Tooga's Quest
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    .goto 1446,66.48,25.73
    .turnin -1560 >>Turn in Tooga's Quest - |cMC_FRIENDLY_Torta|r
step
    .se complete,3520
    >>|cffffd100Yeh'kinya|r
    .goto 1446,66.91,22.36
    .turnin -3520 >>Turn in Screecher Spirits - |cMC_FRIENDLY_Yeh'kinya|r
step
    >>|cffffd100Slake That Thirst|r
    >>Careful: Shadow Mages (level 42-43) call a Voidwalker while out of combat and attack with Immolate and {spell:686=Shadow Bolt}. Thieves can Disarm you, Rogues move around in Sneak, and Assassins use Execute once you are at 20% health or less.
    .goto 1446,60,23.4
    .complete -379,1 >>Collect |cMC_LOOT_Wastewander Water Pouch|r (Wastewander Thief, Wastewander Bandit)
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -379 >>Turn in Slake That Thirst - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    >>Keep the Model 4711-FTZ Power Source Bilgewhizzle gave you: it starts Tanaris Field Sampling, a two-hour timer, so use it on the way back north from Scrimshank's hive.
step
    .se complete,5863
    >>|cffffd100Andi Lynn|r
    >>Andi Lynn stands a few steps from Bilgewhizzle: the {area:983=Dunemaul Compound}.
    .goto 1446,52.74,27.44
    .turnin -5863 >>Turn in The Dunemaul Compound - |cMC_FRIENDLY_Andi Lynn|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,51.74,28.61
    .turnin -2605 >>Turn in The Thirsty Goblin
    .goto 1446,51.74,28.61
    .accept 2606 >>Accept In Good Taste
    .req nivel=44;pre=2605
    >>Keep Tran'rek's Thistleshrub Valley: its Rootshapers (49-50) come at the {area:1938=Broken Pillar}, on the way into Un'Goro at about 51.
    .goto 1446,51.02,26.91
    .turnin -2606 >>Turn in In Good Taste
    .goto 1446,51.02,26.91
    .accept 2641 >>Accept Sprinkle's Secret Ingredient |cff9a9a9a(the Violet Tragan grows in the {zone:1425=Hinterlands}, around level 48)|r
    .req nivel=44;pre=2606
    .goto 1446,50.88,26.96
    .turnin -82 >>Turn in Noxious Lair Investigation - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .goto 1446,50.18,27.49
    .accept 10 >>Accept The Scrimshank Redemption - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .req nivel=39;pre=82
step
    >>|cffffd100Marvon Rivetseeker|r
    .goto 1446,52.65,45.87
    .turnin -3161 >>Turn in Gahz'ridian - |cMC_FRIENDLY_Marvon Rivetseeker|r
step
    >>|cffffd100Scrimshank's gear|r
    >>Further south, Junior Surveyor Scrimshank's gear lies at the mouth of a Centipaar hive. Careful: One bug guards the gear. Many bugs patrol the tunnels, some of them level 50, so fights often pull extra adds.
    .goto 1446,56,71.2
    .complete -10,1 >>Collect |cMC_LOOT_Scrimshank's Surveying Gear|r (Scrimshank's Surveying Gear) |cff9a9a9a(Below ground)|r
step
    >>|cffffd100OOX-17/TN|r
    >>Only with the distress beacon: OOX-17/TN sits south-east of Scrimshank's hive. Escort it north to {area:977=Steamwheedle Port}; its reward waits with Oglethorpe in {area:35=Booty Bay}. Careful: The escort has two ambushes. Three level 47 scorpids attack near the start. Near the end, by the beach, three Wastewander humans attack: one mage and two assassins, around level 44.
    .goto 1446,60.16,64.66
    .turnin -351 >>Turn in Find OOX-17/TN!
    .req pronta=1
step
    >>|cffffd100Tanaris Field Sampling|r
    >>Back north, just south of {area:976=Gadgetzan}, use the Model 4711-FTZ Power Source now: the two-hour timer starts. The Blisterpaw Hyenas, Glasshide Basilisks and Scorpid Hunters share the dunes here. Each can drop an untested sample: use it, and it either passes as an acceptable one or is lost. Keep killing until you have eight of each. No power source in your bags, or its two hours ran out?
    .accept 654 >>Accept Tanaris Field Sampling |cff9a9a9a(Use the Model 4711-FTZ Power Source)|r
    .req nivel=38;pre=379;item=8524
    .goto 1446,52.6,32.2
    .complete -654,2 >>Collect |cMC_LOOT_Acceptable Hyena Sample|r
    .goto 1446,51.73,36.65,40,0
    .goto 1446,53.55,39.9,37,0
    .complete -654,1 >>Collect |cMC_LOOT_Acceptable Basilisk Sample|r
    .goto 1446,49.86,34.47,37,0
    .goto 1446,47.4,40.17,40,0
    .complete -654,3 >>Collect |cMC_LOOT_Acceptable Scorpid Sample|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -654 >>Turn in Tanaris Field Sampling - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r
    .goto 1446,52.31,28.36
    .accept 864 >>Accept Return to Apothecary Zinge - |cMC_FRIENDLY_Chief Engineer Bilgewhizzle|r |cff9a9a9a(for Apothecary Zinge in the {zone:1458=Undercity}, around level 52)|r
    .req nivel=38;pre=654
    .goto 1446,50.18,27.49
    .turnin -10 >>Turn in The Scrimshank Redemption - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .goto 1446,50.18,27.49
    .accept 110 >>Accept Insect Part Analysis - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .req nivel=39;pre=10
    .goto 1446,50.88,26.96
    .turnin -110 >>Turn in Insect Part Analysis - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .accept 113 >>Accept Insect Part Analysis - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .req nivel=39;pre=110
    .goto 1446,50.18,27.49
    .turnin -113 >>Turn in Insect Part Analysis - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r
    .goto 1446,50.18,27.49
    .accept 32 >>Accept Rise of the Silithid - |cMC_FRIENDLY_Senior Surveyor Fizzledowser|r |cff9a9a9a(for Zilzibin Drumlore in {zone:1454=Orgrimmar}, around level 50)|r
    .req nivel=39;pre=113
step
    >>|cffffd100Boat to {area:16727=Powderfuse Port}|r
    .goto 1446,67.6,23.1,20
step
    >>|cffffd100Into {zone:1427=Searing Gorge}|r
    .goto 1427,76.6,56.7,20
step
    >>|cffffd100{zone:1427=Searing Gorge}|r
    .goto 1427,65.6,62.2,20
step
    >>|cffffd100The {area:247=Grimesilt Dig Site}|r
    >>From {area:16727=Powderfuse Port}, ride into the {zone:1427=Searing Gorge} by its eastern pass, then west to the dig site. The Wooden Outhouse stands at its southern end; the Dark Iron Geologists dig just north of it. Bring the 15 Silk Cloth from {area:976=Gadgetzan}'s Auction House: the Geologists drop it only now and then.
    .goto 1427,65.68,62.08
    .accept 4449 >>Accept Caught! - |cMC_FRIENDLY_Wooden Outhouse|r |cff9a9a9a(the Wooden Outhouse)|r
    .req nivel=43
    .goto 1427,62.86,60.81,32,0
    .goto 1427,69.37,34.02,25,0
    .complete -4449,1 >>Kill |cMC_ENEMY_Dark Iron Geologist|r
    .goto 1427,62.54,60.7,27,0
    .goto 1427,64.06,50.91,15,0
    .goto 1427,66,45.1,40,0
    .goto 1427,69.1,33.4,40,0
    .goto 1427,47.2,43.7,40,0
    .goto 1427,40.8,42.7,40,0
    .goto 1427,35.6,42,40,0
    .goto 1427,37,31.6,40,0
    .complete -4449,2 >>Collect |cMC_LOOT_Silk Cloth|r (Dark Iron Geologist, Dark Iron Steelshifter, Dark Iron Watchman)
    .goto 1427,65.4,61.95
    .turnin -4449 >>Turn in Caught! - |cMC_FRIENDLY_Wooden Outhouse|r
step
    >>|cffffd100{zone:1427=Searing Gorge}|r
    .goto 1427,37.7,26.5,20
step
    >>|cffffd100{area:1446=Thorium Point}|r
    >>Ride north-west across the gorge; {area:1446=Thorium Point} is the scaffolded camp in the north-west.
    .goto 1427,34.94,30.53
    .fp Thorium Point,75 >>Learn the flight path: {area:1446=Thorium Point}
    .goto 1427,37.51,26.77
    .accept 7728 >>Accept STOLEN: Smithing Tuyere and Lookout's Spyglass - |cMC_FRIENDLY_Wanted/Missing/Lost & Found|r |cff9a9a9a(The Wanted/Missing/Lost & Found board)|r
    .req nivel=45
    .goto 1427,37.51,26.77
    .accept 7729 >>Accept JOB OPPORTUNITY: Culling the Competition - |cMC_FRIENDLY_Wanted/Missing/Lost & Found|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7723 >>Accept Curse These Fat Fingers
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7724 >>Accept Fiery Menace!
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7727 >>Accept Incendosaurs? Whateverosaur is More Like It
    .req nivel=45
    .goto 1427,38.58,28.26
    .accept 7722 >>Accept What the Flux?
    .req nivel=45
step
    >>|cffffd100{area:246=The Cauldron}'s slavers and golems|r
    >>Ride south from {area:1446=Thorium Point} into the Cauldron: the Dark Iron Taskmasters and Slavers drive the slaves on the paths, and the Heavy War Golems patrol the floor below Velarok Windblade. Careful: the biggest golems are 49: pull them one at a time.
    .goto 1427,38,32,15,0
    .goto 1427,37.5,39.6,15,0
    .goto 1427,43.4,33.4,40,0
    .goto 1427,43.3,28.2,15,0
    .goto 1427,39.8,44.5,30,0
    .goto 1427,44.9,39.7,40,0
    .goto 1427,34.8,45.4,40,0
    .goto 1427,49.2,39.6,15,0
    .complete -7729,1 >>Kill |cMC_ENEMY_Dark Iron Taskmaster|r
    .goto 1427,42.4,31.4,40,0
    .goto 1427,45.3,26.1,40,0
    .goto 1427,39.4,41.2,40,0
    .goto 1427,40.9,52.9,40,0
    .goto 1427,35.3,58.5,40,0
    .goto 1427,47.7,46.9,40,0
    .goto 1427,58.1,42,40,0
    .complete -7729,2 >>Kill |cMC_ENEMY_Dark Iron Slaver|r
    .goto 1427,43.1,42,40,0
    .goto 1427,48.3,38.7,40,0
    .goto 1427,41.78,54.76,24,0
    .goto 1427,35.4,47.8,40,0
    .goto 1427,33.9,43.4,40,0
    .goto 1427,45.9,55.7,15,0
    .goto 1427,51.7,59.3,15,0
    .goto 1427,43.2,63.6,37,0
    .complete -7723,1 >>Kill |cMC_ENEMY_Heavy War Golem|r
step
    >>|cffffd100Velarok Windblade|r
    >>Velarok Windblade stands alone south of {area:1446=Thorium Point}, at the edge of the Cauldron. Listen to his story.
    .goto 1427,39.13,38.99
    .accept 3441 >>Accept Divine Retribution - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40
step
    >>|cffffd100Divine Retribution|r
    .goto 1427,39.1,39
    .complete -3441,1 >>Talk to |cMC_FRIENDLY_Velarok Windblade|r
step
    >>|cffffd100Velarok Windblade|r
    .goto 1427,39.13,38.99
    .turnin -3441 >>Turn in Divine Retribution - |cMC_FRIENDLY_Velarok Windblade|r
    .goto 1427,39.13,38.99
    .accept 3442 >>Accept The Flawless Flame - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40;pre=3441
step
    >>|cffffd100{zone:1427=Searing Gorge}: kill these as you meet them|r
    >>Heavy War Golems patrol the Cauldron below Velarok Windblade and drop the oil; the Magma and Blazing Elementals drifting among them drop the hearts. The Dark Iron Taskmasters and Slavers drive the slaves on the paths; a Slaver may drop the Grimesilt Outhouse Key: keep it. The Searing Lava Spiders roam the plateaus and lava pools in the south-west of the gorge. {area:1443=The Slag Pit} opens in the north of the Cauldron.
    .goto 1427,41.6,37.7,40,0
    .goto 1427,50.6,38,40,0
    .goto 1427,52.6,47.8,40,0
    .goto 1427,54.3,54.4,40,0
    .goto 1427,51.81,63.62,29,0
    .goto 1427,46.2,61.8,40,0
    .goto 1427,40.2,57.09,26,0
    .goto 1427,47.7,49.6,40,0
    .complete -3442,1 >>Collect |cMC_LOOT_Heart of Flame|r (Blazing Elemental, Magma Elemental, Inferno Elemental)
    .goto 1427,44.6,40.3,40,0
    .goto 1427,37.3,42.3,40,0
    .goto 1427,38.3,48,40,0
    .goto 1427,33.8,48.6,40,0
    .goto 1427,32.5,45.9,40,0
    .goto 1427,24.3,53.9,40,0
    .goto 1427,30.3,62.1,40,0
    .goto 1427,36.4,61.1,40,0
    .complete -3442,2 >>Collect |cMC_LOOT_Golem Oil|r (Magma Elemental, Tempered War Golem, Heavy War Golem)
    .goto 1427,37.13,34.78,24,0
    .goto 1427,31.6,40.3,40,0
    .goto 1427,28.5,44,40,0
    .goto 1427,27.1,50,40,0
    .goto 1427,28.9,55.9,40,0
    .goto 1427,30.2,61.9,40,0
    .goto 1427,30.9,69.4,40,0
    .goto 1427,27,68,40,0
    .complete -7724,1 >>Kill |cMC_ENEMY_Searing Lava Spider|r
    .goto 1427,45.4,23.2,40,0
    .goto 1427,49.5,25.3,30,0
    .goto 1427,50.8,31.9,40,0
    .goto 1427,50.8,38.2,24,0
    .complete -7727,1 >>Kill |cMC_ENEMY_Incendosaur|r |cff9a9a9a(Below ground)|r
    .goto 1427,40.45,35.57,8,0
    .goto 1427,40.55,35.91,8,0
    .complete -7722,1 >>Collect |cMC_LOOT_Secret Plans: Fiery Flux|r (Secret Plans: Fiery Flux) |cff9a9a9a(Below ground: the plans, on the {area:1443=The Slag Pit}'s upper ledge)|r
step
    >>|cffffd100Velarok Windblade|r
    .goto 1427,38.93,38.71
    .turnin -3442 >>Turn in The Flawless Flame - |cMC_FRIENDLY_Velarok Windblade|r
    .goto 1427,38.93,38.71
    .accept 3443 >>Accept Forging the Shaft - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40;pre=3442
step
    >>|cffffd100{area:1446=Thorium Point}|r
    >>Ride back north to {area:1446=Thorium Point}, just past Velarok Windblade.
    .goto 1427,38.76,27.65
    .turnin -7729 >>Turn in JOB OPPORTUNITY: Culling the Competition
    .goto 1427,38.8,27.78
    .turnin -7727 >>Turn in Incendosaurs? Whateverosaur is More Like It
    .goto 1427,38.8,27.78
    .turnin -7724 >>Turn in Fiery Menace!
    .goto 1427,38.8,27.78
    .turnin -7723 >>Turn in Curse These Fat Fingers
    .goto 1427,38.58,28.26
    .turnin -7722 >>Turn in What the Flux?
step
    >>|cffffd100The Steamsmiths' furnaces|r
    >>The Dark Iron Steamsmiths work the furnaces in the middle of the Cauldron; half of them carry a Thorium Plated Dagger, one in ten the Smithing Tuyere. Slaves, Slavers and Taskmasters carry daggers too.
    .goto 1427,40.2,23.6,40,0
    .goto 1427,44.8,24.4,40,0
    .goto 1427,45.9,28.8,40,0
    .goto 1427,44.1,38.6,40,0
    .goto 1427,48.4,42.3,40,0
    .goto 1427,40.3,43.6,40,0
    .goto 1427,39,38.1,40,0
    .goto 1427,37.8,31.7,40,0
    .complete -3443,1 >>Collect |cMC_LOOT_Thorium Plated Dagger|r (Slave Worker, Dark Iron Kidnapper, Dark Iron Taskmaster)
    .goto 1427,39.1,49.7,34,0
    .goto 1427,43,51.7,15,0
    .complete -7728,1 >>Collect |cMC_LOOT_Smithing Tuyere|r (Dark Iron Steamsmith)
step
    >>|cffffd100Velarok Windblade|r
    .goto 1427,38.97,39.29
    .turnin -3443 >>Turn in Forging the Shaft - |cMC_FRIENDLY_Velarok Windblade|r
    .goto 1427,38.97,39.29
    .accept 3452 >>Accept The Flame's Casing - |cMC_FRIENDLY_Velarok Windblade|r |cff9a9a9a(Velarok Windblade: The Flame's Casing, for the next guide's crossing of the gorge at about 52 (its Twilight cultists, elites 47-50, are at your level now))|r
    .req nivel=40;pre=3443
    >>His next request needs the Symbol of Ragnaros from elite cultists: leave it.
step
    >>|cffffd100Dark Iron Lookouts|r
    >>The Dark Iron Lookouts stand on the ridges around the sentry towers south of the Cauldron; about one in ten carries the Lookout's Spyglass.
    .goto 1427,32.64,55.09,31,0
    .goto 1427,36.97,61.03,25,0
    .goto 1427,44.16,62.33,33,0
    .goto 1427,52.55,58.39,29,0
    .complete -7728,2 >>Collect |cMC_LOOT_Lookout's Spyglass|r (Dark Iron Lookout)
step
    >>|cffffd100The Key to Freedom|r
    >>Only with the Grimesilt Outhouse Key: back east to the Wooden Outhouse at the dig site.
    .goto 1427,65.29,62.24
    .turnin -4451 >>Turn in The Key to Freedom - |cMC_FRIENDLY_Wooden Outhouse|r
    .req pronta=1
step
    >>|cffffd100{area:1446=Thorium Point}|r
    .goto 1427,38.76,27.65
    .turnin -7728 >>Turn in STOLEN: Smithing Tuyere and Lookout's Spyglass
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/05-the-hinterlands
#levels 49-50
#name 49-50 {zone:1425=The Hinterlands} & {zone:1435=Swamp of Sorrows}
#group Magrão Community
#next P:horde/40-50/06-azshara

step
    >>|cffffd100Fly to {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Fly to {area:272=Tarren Mill}
step
    >>|cffffd100{zone:1425=The Hinterlands}|r
    .goto 1425,26.7,48.6,20
step
    >>|cffffd100Gilveradin Sunchaser's camp|r
    >>Ride north-east from {area:272=Tarren Mill} into the {zone:1425=The Hinterlands} and east along the road; Gilveradin Sunchaser camps on the hill south of the elves' {area:350=Quel'Danil Lodge}.
    .goto 1425,26.63,48.45
    .turnin -650 >>Turn in Ripple Recovery - |cMC_FRIENDLY_Gilveradin Sunchaser|r
    .goto 1425,26.63,48.45
    .accept 77 >>Accept A Sticky Situation - |cMC_FRIENDLY_Gilveradin Sunchaser|r
    .req nivel=42;pre=650
step
    >>|cffffd100Highvale|r
    >>The Highvale elves camp around {area:350=Quel'Danil Lodge}. Burn the report, the notes and the records in their camps. Rin'ji is held inside the lodge: lead him out and fight off the ambush on the way. Careful: Groups of about three elves ambush the escort, usually twice.
    .goto 1425,30.63,47.03
    .accept 2742 >>Accept Rin'ji is Trapped! - |cMC_FRIENDLY_Rin'ji|r
    .req nivel=42
    .complete -2742 >>Complete Rin'ji is Trapped!
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Follow the roads east across the {zone:1425=The Hinterlands} to the troll village on the eastern coast.
    .goto 1425,77.24,79.92
    .accept 7839 >>Accept Vilebranch Hooligans
    .req nivel=44
    .goto 1425,78.01,81.39
    .home 3317 >>Set your Hearthstone: {area:3317=Revantusk Village}
    .goto 1425,78.01,81.39
    .accept 7840 >>Accept Lard Lost His Lunch - |cMC_FRIENDLY_Lard|r
    .req nivel=44
    .goto 1425,81.61,81.89
    .fp Revantusk Village,76 >>Learn the flight path: {area:3317=Revantusk Village}
    .goto 1425,80.44,81.55
    .accept 7815 >>Accept Snapjaws, Mon!
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7830 >>Accept Avenging the Fallen
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7829 >>Accept Hunt the Savages
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7828 >>Accept Stalking the Stalkers
    .req nivel=44
    .goto 1425,79.24,79.12
    .accept 7841 >>Accept Message to the Wildhammer - |cMC_FRIENDLY_Otho Moji'ko|r
    .req nivel=44
    .goto 1425,78.74,78.39
    .accept 7844 >>Accept Cannibalistic Cousins
    .req nivel=44
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,80.26,81.3
    .accept 7816 >>Accept Gammerita, Mon!
    .req nivel=44
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Separation Anxiety, Kidnapped Elder Torntusk! and Dark Vessels are group quests: they send you into {area:354=Jintha'Alor}, whose trolls are elite (46-50). Take them with a group of three or more; skip them if you are alone, the route has you grind the experience back. Primal Torntusk stands up on top of the inn, above Lard: go up, the arrow cannot tell the levels apart.
    .goto 1425,79.06,79.62
    .accept 7849 >>Accept Separation Anxiety
    .req nivel=46
    .goto 1425,78.11,81.21
    .accept 7845 >>Accept Kidnapped Elder Torntusk! - |cMC_FRIENDLY_Primal Torntusk|r
    .req nivel=46
    .goto 1425,78.11,81.21
    .accept 7850 >>Accept Dark Vessels - |cMC_FRIENDLY_Primal Torntusk|r
    .req nivel=46
step
    >>|cffffd100{area:307=The Overlook Cliffs}: kill these as you meet them|r
    >>The big turtles crawl along the beaches north of the village, and Whiskey Slim's bottles of port lie on the same beaches, from the village up to the {area:307=The Overlook Cliffs}: pick them up as you go. A snapjaw can drop OOX-09/HL's distress beacon, rarely: keep it. Careful: the biggest Saltwater Snapjaws are 50: pull them one at a time.
    .goto 1425,76.8,85.2,40,0
    .goto 1425,80.6,77.3,40,0
    .goto 1425,80.7,69.4,40,0
    .goto 1425,79.8,65.8,40,0
    .goto 1425,77.5,64.9,40,0
    .goto 1425,77.8,69.3,40,0
    .goto 1425,75.1,70.1,40,0
    .goto 1425,78.7,60.8,40,0
    .complete -7815,1 >>Kill |cMC_ENEMY_Saltwater Snapjaw|r
step
    .se group
    >>|cffffd100{area:307=The Overlook Cliffs}: kill these as you meet them|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. Gammerita is a level 48 elite: most classes solo it at level 50, but you may need help. Skip it if you are alone: the route has you grind the XP back. Gammerita walks the shore below the {area:307=The Overlook Cliffs}, from the arrow south to about 75,66 and north to about 82,52: if she isn't at the arrow, follow the shore.
    .goto 1425,80.4,58.2
    .complete -7816,1 >>Collect |cMC_LOOT_Katoom's Best Lure|r (Gammerita)
step
    >>|cffffd100Rin'ji's Secret|r
    >>The secret lies on the {area:307=The Overlook Cliffs}, above the beach.
    .goto 1425,86.24,59.1
    .turnin -2742 >>Turn in Rin'ji is Trapped!
    .goto 1425,86.24,59.1
    .accept 2782 >>Accept Rin'ji's Secret |cff9a9a9a(for Oran Snakewrithe in the {zone:1458=Undercity}, around level 50)|r
    .req nivel=42;pre=2742
step
    >>|cffffd100Lard's lunch|r
    >>North along the coast, Lard's picnic basket is on the small island; a Vilebranch Kidnapper guards it.
    .goto 1425,84.5,41.2
    .complete -7840,1 >>Collect |cMC_LOOT_Lard's Lunch|r (Vilebranch Kidnapper)
step
    .se onquest,626
    >>|cffffd100Cortello's Riddle|r
    .goto 1425,80.76,46.76
    .turnin -626 >>Turn in Cortello's Riddle
step
    >>|cffffd100{area:1917=Shaol'watha}: kill these as you meet them|r
    >>West of the island, the Vilebranch scalpers hold the temples of {area:1884=Agol'watha} and {area:1917=Shaol'watha}. Slagtree's tools lie at one of the temples. The Silvermane Stalkers, Savage Owlbeasts and Razorbeak Skylords share the hills between the temples and {area:351=Skulk Rock}. Use the Wildkin Muisek Vessel on the owlbeasts you kill. The Skylords also drop Long Elegant Feathers: keep ten for Otho Moji'ko's second message.
    .goto 1425,78.1,52.2,40,0
    .goto 1425,75.02,53.97,15,0
    .goto 1425,73.1,52,40,0
    .goto 1425,75.6,48.7,40,0
    .goto 1425,73.22,57.16,40,0
    .goto 1425,71.8,57.3,40,0
    .goto 1425,71.7,62.3,40,0
    .goto 1425,67.4,59.6,40,0
    .complete -7828,1 >>Kill |cMC_ENEMY_Silvermane Stalker|r
    .goto 1425,53.28,38.83,8,0
    .goto 1425,57.4,42.46,8,0
    .goto 1425,66.32,44.79,8,0
    .goto 1425,70.99,48.55,8,0
    .goto 1425,72.54,53.01,8,0
    .complete -7839,1 >>Collect |cMC_LOOT_Slagtree's Lost Tools|r (Slagtree's Lost Tools)
    .goto 1425,71.1,47.8,40,0
    .goto 1425,66.3,44.1,40,0
    .goto 1425,52.98,39.77,40,0
    .goto 1425,50.1,64.9,40,0
    .goto 1425,45.7,63.6,40,0
    .goto 1425,44.9,67.6,40,0
    .goto 1425,47,69.8,40,0
    .complete -7844,1 >>Kill |cMC_ENEMY_Vilebranch Scalper|r
    .goto 1425,70.93,48.3,19,0
    .goto 1425,66.04,44.57,17,0
    .goto 1425,53.1,38.9,18,0
    .goto 1425,49.2,63.7,40,0
    .goto 1425,47.5,65.5,40,0
    .goto 1425,47.1,67.6,40,0
    .goto 1425,48.7,68.2,40,0
    .goto 1425,45.3,66.8,40,0
    .complete -7844,2 >>Kill |cMC_ENEMY_Vilebranch Soothsayer|r
    .goto 1425,71.2,49.8,40,0
    .goto 1425,65,44.7,40,0
    .goto 1425,63.9,47.4,40,0
    .goto 1425,61.5,47.4,40,0
    .goto 1425,63.43,51.95,15,0
    .goto 1425,60.5,54.2,40,0
    .goto 1425,66,57.4,40,0
    .goto 1425,66.6,68.4,40,0
    .complete -7830,1 >>Collect |cMC_LOOT_Skylord Plume|r (Razorbeak Skylord)
    .goto 1425,63.3,50.6,40,0
    .goto 1425,63.5,47.1,40,0
    .goto 1425,61.6,46.4,40,0
    .goto 1425,62.1,42.6,40,0
    .goto 1425,58.8,48.9,40,0
    .goto 1425,58.8,53.1,40,0
    .goto 1425,61.6,55.3,40,0
    .goto 1425,64.6,53.9,40,0
    .complete -7829,1 >>Kill |cMC_ENEMY_Savage Owlbeast|r
step
    >>|cffffd100{area:351=Skulk Rock}|r
    >>The crates of Hinterlands Honey Ripple lie around the abandoned Horde camp at {area:351=Skulk Rock}, among the oozes.
    .goto 1425,45.44,41.03,8,0
    .goto 1425,45.61,41.34,8,0
    .goto 1425,45.79,38.48,8,0
    .goto 1425,45.88,38.19,8,0
    .goto 1425,47.04,40.31,8,0
    .goto 1425,47.29,37.75,8,0
    .goto 1425,47.48,37.99,8,0
    .goto 1425,56.43,44.02,8,0
    .complete -77,1 >>Collect |cMC_LOOT_Hinterlands Honey Ripple|r (Horde Supply Crate)
step
    >>|cffffd100Wildkin Muisek|r
    >>Careful: Stealthed wolves and griffons roam the {area:1883=Valorwind Lake} area.
    .goto 1425,62.6,41.8,40,0
    .goto 1425,65.8,50,40,0
    .goto 1425,71.2,49.8,40,0
    .goto 1425,62.1,56.4,40,0
    .goto 1425,54.6,51.6,40,0
    .goto 1425,52.6,40,40,0
    .goto 1425,45.1,51.8,40,0
    .goto 1425,25.8,47.9,40,0
    .collect 4589,10 >>Collect |cMC_LOOT_Long Elegant Feather|r (10)
step
    >>|cffffd100{area:355=The Altar of Zul}: kill these as you meet them|r
    >>South-west of the lake, the Vilebranch soothsayers hold the {area:355=The Altar of Zul}, the troll temple south of the central hills. Qiaga and Morta'gya the Keeper (elite, 50) stand at its top: take the soothsayers on the lower steps. South-west, the Silvermane Howlers roam the hills east of the Witherbark villages.
    .goto 1425,66.3,44.1,40,0
    .goto 1425,71.1,47.8,40,0
    .goto 1425,52.98,39.77,40,0
    .goto 1425,50.1,64.9,40,0
    .goto 1425,45.7,63.6,40,0
    .goto 1425,44.9,67.6,40,0
    .goto 1425,47,69.8,40,0
    .complete -7844,1 >>Kill |cMC_ENEMY_Vilebranch Scalper|r
    .goto 1425,66.04,44.57,17,0
    .goto 1425,70.93,48.3,19,0
    .goto 1425,53.1,38.9,18,0
    .goto 1425,49.2,63.7,40,0
    .goto 1425,47.5,65.5,40,0
    .goto 1425,47.1,67.6,40,0
    .goto 1425,48.7,68.2,40,0
    .goto 1425,45.3,66.8,40,0
    .complete -7844,2 >>Kill |cMC_ENEMY_Vilebranch Soothsayer|r
    .goto 1425,51.1,40.6,40,0
    .goto 1425,46.09,50.44,40,0
    .goto 1425,42.6,47.16,35,0
    .goto 1425,39.9,50.6,40,0
    .goto 1425,42,54.4,40,0
    .goto 1425,43.3,62.3,40,0
    .goto 1425,41.3,67.1,40,0
    .goto 1425,39.1,62.7,40,0
    .complete -7828,2 >>Kill |cMC_ENEMY_Silvermane Howler|r
step
    >>|cffffd100OOX-09/HL|r
    >>Only with the distress beacon: the robot sits at the head of the river west of {area:351=Skulk Rock}. Escort it east to the shore beyond the {area:307=The Overlook Cliffs}; its reward waits with Oglethorpe in {area:35=Booty Bay}. Careful: Two ambushes spawn during the escort: first three wildkin owlbeasts, then three trolls. Before each, the robot halts and announces it senses danger.
    .goto 1425,49.32,37.67
    .turnin -485 >>Turn in Find OOX-09/HL!
    .req pronta=1
step
    >>|cffffd100Gilveradin Sunchaser's camp|r
    .goto 1425,26.63,48.45
    .turnin -77 >>Turn in A Sticky Situation - |cMC_FRIENDLY_Gilveradin Sunchaser|r
    .goto 1425,26.63,48.45
    .accept 81 >>Accept Ripple Delivery - |cMC_FRIENDLY_Gilveradin Sunchaser|r |cff9a9a9a(for Dran Droffers in {zone:1454=Orgrimmar}, around level 50)|r
    .req nivel=42;pre=77
step
    >>|cffffd100Highvale|r
    >>Back west to {area:350=Quel'Danil Lodge}; rangers and marksmen stay near the lodge, scouts and outrunners on the slopes south of it.
    .goto 1425,31.2,49.5,40,0
    .goto 1425,33.2,49.2,26,0
    .goto 1425,33.2,44.7,33,0
    .complete -7841,1 >>Kill |cMC_ENEMY_Highvale Scout|r
    .goto 1425,30,51.4,40,0
    .goto 1425,33.1,51,39,0
    .goto 1425,33.68,54.16,22,0
    .goto 1425,33.7,48.1,25,0
    .goto 1425,33.7,43.3,36,0
    .complete -7841,2 >>Kill |cMC_ENEMY_Highvale Outrunner|r
    .goto 1425,30.9,48,40,0
    .goto 1425,28.6,45.7,15,0
    .goto 1425,30.2,43.4,17,0
    .complete -7841,3 >>Kill |cMC_ENEMY_Highvale Ranger|r
    .goto 1425,29.1,47.9,40,0
    .goto 1425,31.6,47.5,37,0
    .goto 1425,31.9,43.1,21,0
    .complete -7841,4 >>Kill |cMC_ENEMY_Highvale Marksman|r
step
    .se group
    >>|cffffd100{area:354=Jintha'Alor}|r
    >>Huntsman Malkhor's skull lies on a pile below the Vilebranch ruins, his bones on a pile at the foot of {area:354=Jintha'Alor}. The Vessels of Tainted Blood sit on the lower terraces, and Elder Torntusk is held at the top. The trolls inside are elite: stay with your group and keep to the paths.
    .goto 1425,58.6,64.8
    .complete -7849,1 >>Collect |cMC_LOOT_Huntsman Malkhor's Skull|r (Pile of Skulls)
    .goto 1425,59.57,77.82
    .turnin -7845 >>Turn in Kidnapped Elder Torntusk! - |cMC_FRIENDLY_Elder Torntusk|r
    >>His next request, going on to the {area:355=The Altar of Zul}, is for a group.
    .goto 1425,61.96,75.16,8,0
    .goto 1425,62.18,75.57,8,0
    .complete -7849,2 >>Collect |cMC_LOOT_Huntsman Malkhor's Bones|r (Pile of Bones)
    .goto 1425,63.62,73.5,27,0
    .goto 1425,64.9,72.8,40,0
    .goto 1425,62.06,70.25,31,0
    .goto 1425,63.91,78.16,40,0
    .goto 1425,63.3,68.3,40,0
    .goto 1425,66.6,70.3,40,0
    .goto 1425,64.8,66.7,40,0
    .goto 1425,60.6,66.69,40,0
    .complete -7850,1 >>Collect |cMC_LOOT_Vessel of Tainted Blood|r (Vessel of Tainted Blood)
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,77.24,79.92
    .turnin -7839 >>Turn in Vilebranch Hooligans
    .goto 1425,78.01,81.39
    .turnin -7840 >>Turn in Lard Lost His Lunch - |cMC_FRIENDLY_Lard|r
    .goto 1425,80.26,81.3
    .turnin -7815 >>Turn in Snapjaws, Mon!
    .goto 1425,79.06,79.62
    .turnin -7830 >>Turn in Avenging the Fallen
    .goto 1425,79.06,79.62
    .turnin -7829 >>Turn in Hunt the Savages
    .goto 1425,79.06,79.62
    .turnin -7828 >>Turn in Stalking the Stalkers
    .goto 1425,79.24,79.12
    .turnin -7841 >>Turn in Message to the Wildhammer - |cMC_FRIENDLY_Otho Moji'ko|r
    .goto 1425,79.24,79.12
    .accept 7842 >>Accept Another Message to the Wildhammer - |cMC_FRIENDLY_Otho Moji'ko|r
    .req nivel=44;pre=7841
    .goto 1425,78.74,78.39
    .turnin -7844 >>Turn in Cannibalistic Cousins
    .goto 1425,79.24,79.12
    .turnin -7842 >>Turn in Another Message to the Wildhammer - |cMC_FRIENDLY_Otho Moji'ko|r
    .goto 1425,79.24,79.12
    .accept 7843 >>Accept The Final Message to the Wildhammer - |cMC_FRIENDLY_Otho Moji'ko|r
    .req nivel=44;pre=7842
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Primal Torntusk stands up on top of the inn, above Lard: go up, the arrow cannot tell the levels apart.
    .goto 1425,78.11,81.21
    .turnin -7850 >>Turn in Dark Vessels - |cMC_FRIENDLY_Primal Torntusk|r
    .goto 1425,79.06,79.62
    .turnin -7849 >>Turn in Separation Anxiety
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,80.26,81.3
    .turnin -7816 >>Turn in Gammerita, Mon!
step
    .se level,<,49.02
    >>|cffffd100Level 49.02|r
    >>If you skipped Gammerita, Mon! or the {area:354=Jintha'Alor} group quests, grind here to level 49.02 to stay on the route's plan.
    .goto 1425,77.8,69.3,40,0
    .goto 1425,79.8,65.8,40,0
    .goto 1425,78.7,60.8,40,0
    .goto 1425,81.6,60.5,40,0
    .goto 1425,82.2,55,40,0
    .goto 1425,85.1,55,40,0
    .goto 1425,82.8,48.2,40,0
    .goto 1425,85.3,41.9,40,0
    .xp 49.02 >>Reach level 49 |cff9a9a9a(grind on Saltwater Snapjaw)|r
step
    >>|cffffd100The Atal'ai Exile|r
    >>South-west again, the exile hides by the ruins of {area:353=Shadra'Alor}.
    .goto 1425,33.64,75.16
    .turnin -1429 >>Turn in The Atal'ai Exile
    .goto 1425,33.64,75.16
    .accept 1444 >>Accept Return to Fel'Zerul
    .req nivel=38;pre=1429
step
    .se onquest,2932
    >>|cffffd100Grim Message|r
    >>South of the lodge the Witherbark trolls hold their villages. Every one of them carries a skull: with twenty, use Nimboya's Pike to make the Laden Pike, then plant it inside the village.
    .goto 1425,22.8,56.9,40,0
    .goto 1425,24.6,59.1,40,0
    .goto 1425,25.5,66.2,40,0
    .goto 1425,30.4,60.6,40,0
    .goto 1425,29.4,57.7,40,0
    .goto 1425,32.1,58.1,40,0
    .goto 1425,36.1,64.6,40,0
    .goto 1425,40,66.1,40,0
    .collect 9320,20 >>Collect |cMC_LOOT_Witherbark Skull|r (20)
step
    >>|cffffd100{area:348=Aerie Peak}|r
    >>Ride all the way west to the Wildhammer town of {area:348=Aerie Peak} and place the message by the well in its centre. The town is full of Alliance guards: get in, place it and get out.
    .complete -7843 >>Complete The Final Message to the Wildhammer
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,79.24,79.12
    .turnin -7843 >>Turn in The Final Message to the Wildhammer - |cMC_FRIENDLY_Otho Moji'ko|r
step
    .se taxi,56
    >>|cffffd100Fly to {area:75=Stonard}|r
    .fly Stonard,75 >>Fly to {area:75=Stonard}
step
    .se !taxi,56
    >>|cffffd100To {area:75=Stonard}|r
    >>No flight path to {area:75=Stonard} yet: the arrow takes the quickest way there (by the Grom'gol flight and the road through {zone:1431=Duskwood} and {zone:1430=Deadwind Pass}). Learn {area:75=Stonard}'s flight path when you arrive.
    .goto 1435,45.99,54.74
    .fp Stonard,56 >>Learn the flight path: {area:75=Stonard}
step
    >>|cffffd100Fel'zerul|r
    .goto 1435,47.82,54.85
    .turnin -1444 >>Turn in Return to Fel'Zerul - |cMC_FRIENDLY_Fel'zerul|r
step
    >>|cffffd100Fallen Hero of the Horde|r
    >>The ghostly orc stands by the road where the swamp meets the canyon into the {zone:1419=Blasted Lands}. Listen to his story.
    .goto 1435,34.29,65.78
    .accept 2784 >>Accept Fall From Grace - |cMC_FRIENDLY_Fallen Hero of the Horde|r
    .req nivel=45
step
    >>|cffffd100Fall From Grace|r
    .goto 1435,34.3,66.1
    .complete -2784,1 >>Talk to |cMC_FRIENDLY_Fallen Hero of the Horde|r
step
    >>|cffffd100Fallen Hero of the Horde|r
    .goto 1435,34.38,66.08
    .turnin -2784 >>Turn in Fall From Grace - |cMC_FRIENDLY_Fallen Hero of the Horde|r
    .goto 1435,34.38,66.08
    .accept 2621 >>Accept The Disgraced One - |cMC_FRIENDLY_Fallen Hero of the Horde|r |cff9a9a9a(for Dispatch Commander Ruag in {area:75=Stonard}, after the {zone:1419=Blasted Lands})|r
    .req nivel=45;pre=2784
step
    >>|cffffd100The bloodmages|r
    >>Ride west out of {area:75=Stonard} and south through the canyon into the {zone:1419=Blasted Lands}; the two bloodmages stand by the road just inside.
    .goto 1419,50.49,14.23
    .accept 2583 >>Accept A Boar's Vitality
    .req nivel=45
    .goto 1419,50.53,14.37
    .accept 2585 >>Accept The Decisive Striker
    .req nivel=45
    .goto 1419,50.53,14.37
    .accept 2581 >>Accept Snickerfang Jowls
    .req nivel=45
    .goto 1419,50.56,14.24
    .accept 2601 >>Accept The Basilisk's Bite
    .req nivel=45
    .goto 1419,50.56,14.24
    .accept 2603 >>Accept Vulture's Vigor
    .req nivel=45
step
    >>|cffffd100{area:1440=Serpent's Coil}: kill these as you meet them|r
    >>The five quests share the same parts: gather them all in one sweep. West of the road the Black Slayer vultures, Starving Snickerfangs, Scorpok Stingers and Deatheye basilisks share the hills. East of the road the Ashmane boars and Grunters root on the slopes beside the Redstone basilisks. Stay away from the level 52 Helboars further south. Careful: Scorpok Stingers (50-51) use {spell:5416=Venom Sting}; Clack the Reaver adds Knockdown.
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.51,28.83,18,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.1,28.6,40,0
    .goto 1419,59.7,36.2,40,0
    .complete -2581,3 >>Collect |cMC_LOOT_Scorpok Pincer|r (Scorpok Stinger)
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.4,28.5,40,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.25,28.63,31,0
    .goto 1419,59.7,36.2,40,0
    .complete -2583,2 >>Collect |cMC_LOOT_Scorpok Pincer|r (Scorpok Stinger)
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.4,28.5,40,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.62,28.65,30,0
    .goto 1419,59.54,35.15,16,0
    .complete -2585,1 >>Collect |cMC_LOOT_Scorpok Pincer|r (Scorpok Stinger)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,45.22,24.51,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,61.95,26.58,23,0
    .goto 1419,55.68,36.24,21,0
    .goto 1419,55.13,43.88,26,0
    .goto 1419,60.4,42.1,40,0
    .complete -2601,2 >>Collect |cMC_LOOT_Vulture Gizzard|r (Black Slayer)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,61.97,26.47,23,0
    .goto 1419,55.68,36.24,21,0
    .goto 1419,55.11,43.72,26,0
    .goto 1419,60.4,42.1,40,0
    .complete -2585,2 >>Collect |cMC_LOOT_Vulture Gizzard|r (Black Slayer)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,45.06,24.57,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,62.03,26.91,25,0
    .goto 1419,56.18,36.58,38,0
    .goto 1419,55.14,44.03,22,0
    .goto 1419,60.4,42.1,40,0
    .complete -2603,1 >>Collect |cMC_LOOT_Vulture Gizzard|r (Black Slayer)
    .goto 1419,48.3,17.8,40,0
    .goto 1419,45.8,17.5,40,0
    .goto 1419,46.6,20.7,40,0
    .goto 1419,48.2,24,40,0
    .goto 1419,51.46,28.47,26,0
    .goto 1419,49.5,36.6,40,0
    .goto 1419,52,39,40,0
    .goto 1419,54.9,42.6,40,0
    .complete -2581,1 >>Collect |cMC_LOOT_Snickerfang Jowl|r (Starving Snickerfang, Ravage, Snickerfang Hyena)
    .goto 1419,48.3,17.8,40,0
    .goto 1419,45.8,17.5,40,0
    .goto 1419,46.6,20.7,40,0
    .goto 1419,48.2,24,40,0
    .goto 1419,43.9,25.6,40,0
    .goto 1419,46,35.7,40,0
    .goto 1419,49.5,36.6,40,0
    .goto 1419,52,39,40,0
    .complete -2603,2 >>Collect |cMC_LOOT_Snickerfang Jowl|r (Starving Snickerfang, Ravage, Snickerfang Hyena)
    .goto 1419,49.3,20.5,40,0
    .goto 1419,45.8,19.6,40,0
    .goto 1419,44.5,27.1,40,0
    .goto 1419,47.62,36.17,40,0
    .goto 1419,51.7,39.36,40,0
    .goto 1419,55,29.1,40,0
    .goto 1419,61.3,28.1,40,0
    .goto 1419,60.2,37,40,0
    .complete -2601,1 >>Collect |cMC_LOOT_Basilisk Brain|r (Deatheye, Redstone Basilisk, Redstone Crystalhide)
    .goto 1419,49.3,20.5,40,0
    .goto 1419,45.8,19.6,40,0
    .goto 1419,44.5,27.1,40,0
    .goto 1419,56.84,32.05,40,0
    .goto 1419,60.85,29.01,20,0
    .goto 1419,60.2,37,40,0
    .goto 1419,59.6,42.9,40,0
    .goto 1419,64.1,52.5,40,0
    .complete -2583,3 >>Collect |cMC_LOOT_Basilisk Brain|r (Deatheye, Redstone Basilisk, Redstone Crystalhide)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.7,29.5,40,0
    .goto 1419,56.6,33.7,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,62.4,28.3,40,0
    .goto 1419,59.3,27,40,0
    .goto 1419,53.42,38.66,25,0
    .goto 1419,51.3,37.3,40,0
    .complete -2583,1 >>Collect |cMC_LOOT_Blasted Boar Lung|r (Grunter, Ashmane Boar, Helboar)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.31,30.11,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,61.19,27.85,39,0
    .goto 1419,51.3,37.3,40,0
    .goto 1419,48.2,36.8,40,0
    .goto 1419,45.9,39.8,40,0
    .goto 1419,45.2,35.3,40,0
    .complete -2585,3 >>Collect |cMC_LOOT_Blasted Boar Lung|r (Grunter, Ashmane Boar, Helboar)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.7,29.5,40,0
    .goto 1419,56.6,33.7,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,59.3,27,40,0
    .goto 1419,61.78,27.78,30,0
    .goto 1419,51.3,37.3,40,0
    .goto 1419,54.8,43.2,40,0
    .complete -2581,2 >>Collect |cMC_LOOT_Blasted Boar Lung|r (Grunter, Ashmane Boar, Helboar)
step
    >>|cffffd100The bloodmages|r
    >>Ride back north to the bloodmages.
    .goto 1419,50.56,14.24
    .turnin -2601 >>Turn in The Basilisk's Bite
    .goto 1419,50.56,14.24
    .turnin -2603 >>Turn in Vulture's Vigor
    >>Their follow-ups ask for the same parts again for a buff item and pay no experience: leave them.
    .goto 1419,50.53,14.37
    .turnin -2583 >>Turn in A Boar's Vitality
    .goto 1419,50.53,14.37
    .turnin -2585 >>Turn in The Decisive Striker
    .goto 1419,50.53,14.37
    .turnin -2581 >>Turn in Snickerfang Jowls
step
    >>|cffffd100{area:75=Stonard}|r
    >>Ride back north through the canyon to {area:75=Stonard}.
    .goto 1435,47.79,54.98
    .turnin -2621 >>Turn in The Disgraced One - |cMC_FRIENDLY_Dispatch Commander Ruag|r
    .goto 1435,47.79,54.98
    .accept 2622 >>Accept The Missing Orders - |cMC_FRIENDLY_Dispatch Commander Ruag|r
    .req nivel=45;pre=2621
    .goto 1435,44.97,57.19
    .turnin -2622 >>Turn in The Missing Orders - |cMC_FRIENDLY_Bengor|r
    >>Bengor's The Swamp Talker is a level 55 quest: leave it.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/40-50/06-azshara
#levels 50-51
#name 50-51 {zone:1434=Stranglethorn Vale}, {zone:1447=Azshara}, {zone:1444=Feralas} & {zone:1446=Tanaris}
#group Magrão Community
#next P:horde/50-60/01-un-goro-crater

step
    >>|cffffd100{zone:1435=Swamp of Sorrows}|r
    .goto 1435,46.1,54.7,20
step
    >>|cffffd100Fly to {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Fly to {area:35=Booty Bay}
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>The flight from {area:75=Stonard} lands on {area:35=Booty Bay}'s upper deck. Oglethorpe Obnoticus has his workshop on the upper ring of the bay.
    .goto 1434,28.3,76.28
    .turnin -2767 >>Turn in Rescue OOX-22/FE! - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -836 >>Turn in Rescue OOX-09/HL! - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -648 >>Turn in Rescue OOX-17/TN! - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -3721 >>Turn in An OOX of Your Own - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,27.71,77.1
    .turnin -2874 >>Turn in Deliver to MacKinley
    .goto 1434,27.1,76.89
    .accept 608 >>Accept The Bloodsail Buccaneers - |cMC_FRIENDLY_Fleet Master Seahorn|r |cff9a9a9a(Fleet Master Seahorn, on the balcony of the same building)|r
    .req nivel=37;pre=604
step
    .se complete,580
    >>|cffffd100Whiskey Slim|r
    >>Whiskey Slim sits in the {area:35=Booty Bay} inn.
    .goto 1434,27.07,77.36
    .turnin -580 >>Turn in Whiskey Slim's Lost Grog - |cMC_FRIENDLY_Whiskey Slim|r
step
    >>|cffffd100The Bloodsail ships|r
    >>South of Booty Bay, three Bloodsail ships lie off the {area:43=Wild Shore}: Captain Stillwater, Captain Keelhaul and Fleet Master Firallon each stand on a deck with their crews. Swim out and work from ship to ship.
    .goto 1434,32.9,88.2
    .complete -608,1 >>Kill |cMC_ENEMY_Captain Stillwater|r
    .goto 1434,29.3,88.3
    .complete -608,2 >>Kill |cMC_ENEMY_Captain Keelhaul|r
    .goto 1434,30.6,90.6
    .complete -608,3 >>Kill |cMC_ENEMY_Fleet Master Firallon|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,27.1,76.89
    .turnin -608 >>Turn in The Bloodsail Buccaneers - |cMC_FRIENDLY_Fleet Master Seahorn|r
step
    .se group
    >>|cffffd100Monogrammed Sash|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. The Monogrammed Sash needs a group of 2. Skip it if you are alone: the route has you grind the XP back.
    .goto 1434,23.3,72.1
    .collect 3985,1 >>Collect |cMC_LOOT_Monogrammed Sash|r (1)
    .accept 8552 >>Accept The Monogrammed Sash
    .req nivel=40;item=3985
step
    .se group
    >>|cffffd100Captain Hecklebury Smotts|r
    .goto 1434,26.64,73.56
    .turnin -8552 >>Turn in The Monogrammed Sash - |cMC_FRIENDLY_Captain Hecklebury Smotts|r
    .goto 1434,26.64,73.56
    .accept 8553 >>Accept The Captain's Cutlass - |cMC_FRIENDLY_Captain Hecklebury Smotts|r
    .req nivel=40;pre=8552;fechada=615
step
    .se group
    >>|cffffd100Sprogger|r
    .goto 1434,26.68,73.7
    .turnin -8553 >>Turn in The Captain's Cutlass - |cMC_FRIENDLY_Sprogger|r
step
    .se onquest,594
    >>|cffffd100Princess Poobah|r
    .goto 1434,38.48,80.64
    .turnin -594 >>Turn in Message in a Bottle - |cMC_FRIENDLY_Princess Poobah|r
step
    >>|cffffd100Fly to Grom'gol|r
    .fly Grom'gol, >>Fly to Grom'gol
step
    .se complete,2932
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>The flight lands at {area:117=Grom'gol Base Camp}; Nimboya stands by the Bubbling Cauldron.
    .goto 1434,32.1,27.75
    .turnin -2932 >>Turn in Grim Message - |cMC_FRIENDLY_Nimboya|r
step
    .se group
    >>|cffffd100Back to Grom'gol|r
    .goto 1434,32.18,27.72
    .accept 591 >>Accept The Mind's Eye - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=589
step
    .se group
    >>|cffffd100The Mind's Eye|r
    >>These are elite mobs: grouping up is encouraged, look for people to do it with. Mai'Zoth (level 47 elite) needs a group of 2. Skip it if you are alone: the route has you grind the XP back. Careful: Two elite caster guards, around level 45, stand with Mai'Zoth and join the fight together with him.
    .goto 1434,52.9,27.6
    .complete -591,1 >>Collect |cMC_LOOT_Mind's Eye|r (Mai'Zoth) |cff9a9a9a(Below ground)|r
step
    .se group
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -591 >>Turn in The Mind's Eye - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 592 >>Accept Saving Yenniku - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=591
step
    .se group
    >>|cffffd100Saving Yenniku|r
    .goto 1434,39,58.4
    .complete -592,1 >>Use |cMC_LOOT_Soul Gem|r |cff9a9a9a(while he is alive: the gem fills; don't kill him)|r
    .use 3912
step
    .se group
    >>|cffffd100Nimboya|r
    .goto 1434,32.1,27.75
    .turnin -592 >>Turn in Saving Yenniku - |cMC_FRIENDLY_Nimboya|r
step
    >>|cffffd100Zeppelin to {zone:1454=Orgrimmar}|r
    .goto 1434,31.4,29.9,20
step
    .se onquest,32
    >>|cffffd100Zilzibin Drumlore|r
    >>On the way through {zone:1454=Orgrimmar} to the flight master, step into the Drag: Zilzibin Drumlore takes the insect report from {zone:1446=Tanaris}.
    .goto 1454,56.34,46.64
    .turnin -32 >>Turn in Rise of the Silithid - |cMC_FRIENDLY_Zilzibin Drumlore|r
step
    .se level,>=,50
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Drumlore|r
    >>March of the Silithid needs level 50: Zilzibin Drumlore, in the Drag, gives it from then on. Under 50, it waits: if you reach 50 in {zone:1447=Azshara}, this guide brings you back for it from {area:1237=Valormok}; else the {zone:1447=Azshara} guide at 55 offers it again.
    .goto 1454,56.26,46.8
    .accept 4494 >>Accept March of the Silithid - |cMC_FRIENDLY_Zilzibin Drumlore|r
    .req nivel=50;pre=32+7732
step
    .se onquest,81
    >>|cffffd100Dran Droffers|r
    >>The Droffers' shop is a few steps further into the Drag.
    .goto 1454,59.24,36.99
    .turnin -81 >>Turn in Ripple Delivery - |cMC_FRIENDLY_Dran Droffers|r
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Jes'rimon, in The Drag, upstairs in one of its tallest buildings, has Bone-Bladed Weapons for later; then your class trainer before you leave for {zone:1447=Azshara}.
    .goto 1454,55.75,33.96
    .accept 4300 >>Accept Bone-Bladed Weapons - |cMC_FRIENDLY_Jes'rimon|r |cff9a9a9a(Jes'rimon, upstairs in The Drag)|r
    .req nivel=48
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,1262
    >>|cffffd100Zor Lonetree|r
    >>Zor Lonetree stands in the Valley of Wisdom: Nazeer Bloodpike's report from {zone:1445=Dustwallow Marsh}.
    .goto 1454,38.98,38.26
    .turnin -1262 >>Turn in Report to Zor - |cMC_FRIENDLY_Zor Lonetree|r
    .goto 1454,38.98,38.26
    .turnin -7541 >>Turn in Service to the Horde - |cMC_FRIENDLY_Zor Lonetree|r
step
    >>|cffffd100{zone:1447=Azshara}|r
    .goto 1447,11.4,78.2,20
step
    >>|cffffd100Ride into {zone:1447=Azshara}|r
    >>Ride east along the road out of Splintertree. Loh'atu waits at the {area:1235=Shadowsong Shrine} just off the road, a few steps west of the Alliance's {area:3137=Talrendis Point}: come in from the west and keep clear of the Azshara Sentinels and Jarrodenus (elite).
    .goto 1447,11.29,78.07
    .accept 5535 >>Accept Spiritual Unrest - |cMC_FRIENDLY_Loh'atu|r
    .req nivel=45
    .goto 1447,11.29,78.07
    .accept 5536 >>Accept A Land Filled with Hatred - |cMC_FRIENDLY_Loh'atu|r
    .req nivel=45
step
    >>|cffffd100{area:1236=Haldarr Encampment}: kill these as you meet them|r
    >>The Highborne ghosts haunt the ruins just north of the shrine; the Haldarr satyrs camp a little further north.
    .goto 1447,14,72.9,31,0
    .goto 1447,16.7,71.2,16,0
    .goto 1447,17.9,70,15,0
    .goto 1447,17.2,67.5,37,0
    .complete -5535,2 >>Kill |cMC_ENEMY_Highborne Lichling|r |cff9a9a9a(Highborne Lichling walks around {area:1235=Shadowsong Shrine}: look inside the circle on the map)|r
    .goto 1447,14.4,72.5,37,0
    .goto 1447,16.2,73.2,24,0
    .goto 1447,17,69.4,40,0
    .goto 1447,17.5,66.8,38,0
    .complete -5535,1 >>Kill |cMC_ENEMY_Highborne Apparition|r
    .goto 1447,19.1,64,15,0
    .goto 1447,20,60.9,39,0
    .complete -5536,3 >>Kill |cMC_ENEMY_Haldarr Felsworn|r
    .goto 1447,19.7,63.8,15,0
    .goto 1447,19.8,62,26,0
    .goto 1447,20.9,59.9,15,0
    .complete -5536,2 >>Kill |cMC_ENEMY_Haldarr Trickster|r
    .goto 1447,20.4,63.7,15,0
    .goto 1447,19.6,61.9,37,0
    .goto 1447,21,61,27,0
    .complete -5536,1 >>Kill |cMC_ENEMY_Haldarr Satyr|r
step
    >>|cffffd100Loh'atu|r
    >>Back to Loh'atu at the shrine; stay west of the {area:3137=Talrendis Point} guards.
    .goto 1447,11.29,78.07
    .turnin -5535 >>Turn in Spiritual Unrest - |cMC_FRIENDLY_Loh'atu|r
    .goto 1447,11.29,78.07
    .turnin -5536 >>Turn in A Land Filled with Hatred - |cMC_FRIENDLY_Loh'atu|r
step
    >>|cffffd100{area:1237=Valormok}|r
    >>Follow the road north to {area:1237=Valormok}, the Horde camp.
    .goto 1447,21.91,49.67
    .fp Valormok,44 >>Learn the flight path: {area:1237=Valormok}
step
    .se available,4494,50,32+7732,,
    .se level,>=,50
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    >>You reached 50 in {zone:1447=Azshara}: fly back to {area:1637=Orgrimmar} for March of the Silithid and your level 50 training, then on to {zone:1456=Thunder Bluff}.
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    .se zone,1637
    .se level,>=,50
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Drumlore|r
    >>Zilzibin Drumlore is in the Drag; your class trainer next.
    .goto 1454,56.34,46.64
    .accept 4494 >>Accept March of the Silithid - |cMC_FRIENDLY_Zilzibin Drumlore|r
    .req nivel=50;pre=32+7732
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se zone,1637
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step
    .se zone,16
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Fly to {zone:1456=Thunder Bluff}; it is on the way to {area:1099=Camp Mojache}. No flight path there yet? Fly to {area:378=Camp Taurajo} and ride west through {zone:1412=Mulgore}. Hamuul and Magatha are on the {area:1639=Elder Rise}; Druids and Paladins train here (Turak Runetotem, Alodan the Hopeful).
    .goto 1456,45.73,64.43
    .accept 3762 >>Accept Assisting Arch Druid Runetotem - |cMC_FRIENDLY_Innkeeper Pala|r |cff9a9a9a(Innkeeper Pala, at the inn: for Hamuul)|r
    .req nivel=47;fechada=3761+936+3784
    .goto 1456,78.08,29.02
    .turnin -3762 >>Turn in Assisting Arch Druid Runetotem - |cMC_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .goto 1456,78.08,29.02
    .accept 3761 >>Accept Un'Goro Soil - |cMC_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .req nivel=47
step
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,76.89,29.93 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Train your class spells << Paladin/Druid
    >>Un'Goro Soil is gathered in the next guide.
step
    >>|cffffd100Fly to {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Fly to {area:1099=Camp Mojache}
step
    .se complete,3123
    >>|cffffd100Witch Doctor Uzer'i|r
    .goto 1444,74.4,43.49
    .turnin -3123 >>Turn in Testing the Vessel - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.73,45.26
    .home 1099 >>Set your Hearthstone: {area:1099=Camp Mojache}
    .goto 1444,74.35,43.63
    .accept 3124 >>Accept Hippogryph Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .req nivel=40;pre=3123
    .goto 1444,74.35,43.63
    .accept 3128 >>Accept Natural Materials - |cMC_FRIENDLY_Witch Doctor Uzer'i|r |cff9a9a9a(Witch Doctor Uzer'i, if you don't carry it yet: the materials come on this loop)|r
    .req nivel=40;pre=3122
    .goto 1444,74.35,43.63
    .accept 3380 >>Accept The Sunken Temple - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .req nivel=46
    .goto 1444,76.11,43.7
    .accept 4120 >>Accept The Strength of Corruption - |cMC_FRIENDLY_Talo Thornhoof|r |cff9a9a9a(Talo Thornhoof: the bears are in {zone:1448=Felwood})|r
    .req nivel=47
    .goto 1444,76.11,43.7
    .accept 3063 >>Accept Vengeance on the Northspring - |cMC_FRIENDLY_Talo Thornhoof|r |cff9a9a9a(Talo Thornhoof: the Northspring harpies, at the far end of this loop)|r
    .req nivel=45
step
    .se group
    >>|cffffd100Talo Thornhoof|r
    >>Dark Heart: Edana Hatetalon (level 50, elite) roosts above the Northspring harpies this loop ends at. Grouping up is advised: skip it if you are alone.
    .goto 1444,76.11,43.7
    .accept 3062 >>Accept Dark Heart - |cMC_FRIENDLY_Talo Thornhoof|r
    .req nivel=45
step
    >>|cffffd100Frayfeather Hippogryphs|r
    >>The hippogryphs nest on the hills south-west of the camp. Kill one, then use the Muisek Vessel on its body. Nearly every one also drops the sinew and metallic fragments for Natural Materials.
    .goto 1444,58,62.8,40,0
    .goto 1444,56.7,62.2,40,0
    .goto 1444,55.7,63.5,40,0
    .goto 1444,55.5,65.4,40,0
    .goto 1444,54.1,65.2,40,0
    .goto 1444,54,67.9,40,0
    .goto 1444,55.5,69.1,40,0
    .goto 1444,55.4,71.6,40,0
    .complete -3124,1 >>Collect |cMC_LOOT_Hippogryph Muisek|r (Frayfeather Hippogryph, Frayfeather Stagwing, Frayfeather Skystormer)
    .goto 1444,58,62.8
    .complete -3124,1 >>Use |cMC_LOOT_Hippogryph Muisek Vessel|r
    .use 9619
    .goto 1444,57.64,62.66,34,0
    .goto 1444,56.7,62.2,40,0
    .goto 1444,56.9,64,40,0
    .goto 1444,57,65.8,40,0
    .goto 1444,55.5,65.4,40,0
    .goto 1444,55.5,66.8,40,0
    .goto 1444,55.36,67.59,37,0
    .goto 1444,54,67.9,40,0
    .complete -3128,3 >>Collect |cMC_LOOT_Resilient Sinew|r (Frayfeather Hippogryph, Frayfeather Stagwing, Frayfeather Skystormer)
    .goto 1444,57.79,62.51,26,0
    .goto 1444,56.2,63.6,40,0
    .goto 1444,55.5,61.8,40,0
    .goto 1444,54.9,65.4,40,0
    .goto 1444,56.5,65.9,40,0
    .goto 1444,55.6,68.3,40,0
    .goto 1444,53.9,67.9,40,0
    .goto 1444,53.9,71,40,0
    .complete -3128,4 >>Collect |cMC_LOOT_Metallic Fragments|r (Frayfeather Hippogryph, Frayfeather Stagwing, Frayfeather Patriarch)
step
    .se available,2741,42,,,
    >>|cffffd100Hippogryph nests|r
    >>The hippogryph nests are on the hills to the south, around the {area:2522=Ruins of Isildien}; each holds an egg for the Egg-O-Matic.
    .goto 1444,53.64,74.33,8,0
    .goto 1444,55.91,76.03,8,0
    .goto 1444,56.61,75.94,8,0
    .goto 1444,56.7,76.65,8,0
    .goto 1444,57.01,78.22,8,0
    .goto 1444,57.31,77.35,8,0
    .goto 1444,57.98,76.3,8,0
    .goto 1444,58.27,76.71,8,0
    .collect 8564,1 >>Collect |cMC_LOOT_Hippogryph Egg|r (1)
step
    >>|cffffd100Witch Doctor Uzer'i|r
    .goto 1444,74.35,43.63
    .turnin -3124 >>Turn in Hippogryph Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3125 >>Accept Faerie Dragon Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .req nivel=40;pre=3124
step
    >>|cffffd100Sprite Darters|r
    >>The faerie dragons flit around the woods just west of the camp. Use the vessel on each one you kill; they carry the Encrusted Minerals too.
    .goto 1444,69.7,46.8,40,0
    .goto 1444,69.5,45,40,0
    .goto 1444,68.9,48.7,40,0
    .goto 1444,68.4,44.5,40,0
    .goto 1444,67.7,47.8,40,0
    .goto 1444,66,47.7,40,0
    .goto 1444,64.7,48.4,40,0
    .complete -3125,1 >>Collect |cMC_LOOT_Faerie Dragon Muisek|r (Sprite Darter, Sprite Dragon)
    .goto 1444,70.2,46.6
    .complete -3125,1 >>Use |cMC_LOOT_Faerie Dragon Muisek Vessel|r
    .use 9620
    .goto 1444,69.7,46.8,40,0
    .goto 1444,68.5,48.4,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,64.7,48.4,40,0
    .goto 1444,68.9,44.7,40,0
    .goto 1444,50.7,33.8,40,0
    .goto 1444,43.8,22.4,40,0
    .goto 1444,39.9,22.2,40,0
    .complete -3128,2 >>Collect |cMC_LOOT_Encrusted Minerals|r (Sprite Darter, Sprite Dragon, Captured Sprite Darter)
step
    >>|cffffd100Witch Doctor Uzer'i|r
    .goto 1444,74.35,43.63
    .turnin -3125 >>Turn in Faerie Dragon Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3126 >>Accept Treant Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .req nivel=40;pre=3125
step
    >>|cffffd100Wandering Forest Walkers|r
    >>The treants wander the forest roads between the camp and the middle of {zone:1444=Feralas}; there are only a few, so look along the paths. They carry the Splintered Logs too. Careful: a Vale Screamer (level 60) flies over the forest west of the camp: keep clear of it.
    .goto 1444,73.9,38.8,15,0
    .goto 1444,73.5,54.6,15,0
    .goto 1444,54,47.2,15,0
    .goto 1444,57.4,73.3,15,0
    .goto 1444,44,23,15,0
    .complete -3126,1 >>Collect |cMC_LOOT_Treant Muisek|r (Wandering Forest Walker)
    .goto 1444,73.9,38.8
    .complete -3126,1 >>Use |cMC_LOOT_Treant Muisek Vessel|r
    .use 9606
    .goto 1444,73.9,38.8,15,0
    .goto 1444,73.5,54.6,15,0
    .goto 1444,54,47.2,15,0
    .goto 1444,57.4,73.3,15,0
    .goto 1444,44,23,15,0
    .complete -3128,1 >>Collect |cMC_LOOT_Splintered Log|r (Wandering Forest Walker)
step
    >>|cffffd100Witch Doctor Uzer'i|r
    .goto 1444,74.44,43.34
    .turnin -3126 >>Turn in Treant Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .goto 1444,74.44,43.34
    .accept 3127 >>Accept Mountain Giant Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .req nivel=40;pre=3126
    .goto 1444,74.44,43.34
    .turnin -3128 >>Turn in Natural Materials - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
step
    >>|cffffd100Zorbin Fandazzle|r
    >>Ride north-west to the {area:1108=Forgotten Coast}; Zorbin Fandazzle waits on the dock.
    .goto 1444,44.74,43.38
    .accept 7003 >>Accept Zapped Giants - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .req nivel=45
    .goto 1444,44.74,43.38
    .accept 7721 >>Accept Fuel for the Zapping - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .req nivel=45
step
    >>|cffffd100{area:1108=Forgotten Coast}: the water and the shore|r
    >>The Sea Sprays (46-48) wash along the shore just south of the dock and drop the Water Elemental Cores, as the Sea Elementals (47-49) do. The Wave and Deep Striders (47-49) wade in the water off the same beach: zap them with Zorbin's Ultra-Shrinker first, and shrunken they lose their elite strength. The Ultra-Shrinker lasts two hours: Zorbin Fandazzle has a second round once these are done.
    .goto 1444,44.94,48.6,40,0
    .goto 1444,44.95,47.23,40,0
    .goto 1444,44.37,50.38,24,0
    .goto 1444,45.4,52,40,0
    .goto 1444,48.2,50,40,0
    .goto 1444,47.1,53.1,40,0
    .goto 1444,49.2,52.4,40,0
    .goto 1444,46.5,56.2,40,0
    .complete -7721,1 >>Collect |cMC_LOOT_Water Elemental Core|r (Sea Spray, Sea Elemental) |cff9a9a9a(Water Elemental Core, from the Sea Sprays)|r
    .goto 1444,44.12,49.08
    .complete -7003,1 >>Use |cMC_LOOT_Zorbin's Ultra-Shrinker|r |cff9a9a9a(Zorbin's Ultra-Shrinker, on the Wave and Deep Striders in the water)|r
    .use 18904
    .goto 1444,44.1,49.6,40,0
    .goto 1444,44.63,46.75,39,0
    .goto 1444,42.42,46.86,18,0
    .goto 1444,43.1,53,40,0
    .goto 1444,45.2,52.9,40,0
    .goto 1444,46.3,57.9,40,0
    .goto 1444,46.5,59.6,40,0
    .goto 1444,46.8,62.2,40,0
    .complete -7003,1 >>Collect |cMC_LOOT_Miniaturization Residue|r (Zapped Deep Strider, Zapped Shore Strider, Zapped Land Walker)
step
    >>|cffffd100Zorbin Fandazzle|r
    .goto 1444,44.74,43.38
    .turnin -7003 >>Turn in Zapped Giants - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .goto 1444,44.74,43.38
    .turnin -7721 >>Turn in Fuel for the Zapping - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .goto 1444,44.74,43.38
    .accept 7725 >>Accept Again With the Zapped Giants - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .req nivel=45;pre=7003
    .goto 1444,44.74,43.38
    .accept 7726 >>Accept Refuel for the Zapping - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .req nivel=45;pre=7721
step
    >>|cffffd100{area:1108=Forgotten Coast}: the giants' hills|r
    >>The Land Walkers and Cliff Giants roam the hills north of the dock. Zap each one with Zorbin's Ultra-Shrinker first: shrunken, they are no longer elite. Every zapped giant drops residue; use the Muisek Vessel on its body too. The Sea Elementals and Sea Sprays along the shore have the last cores.
    .goto 1444,39.9,22.2
    .complete -3127,1 >>Collect |cMC_LOOT_Mountain Giant Muisek|r (Zapped Land Walker, Zapped Cliff Giant)
    .goto 1444,39.9,22.2
    .complete -3127,1 >>Use |cMC_LOOT_Mountain Giant Muisek Vessel|r
    .use 9621
    .goto 1444,37.7,33.3,40,0
    .goto 1444,34.6,34.6,40,0
    .goto 1444,40.4,37.5,40,0
    .goto 1444,44.2,39.1,40,0
    .goto 1444,44.6,49.1,40,0
    .goto 1444,47.1,53.1,40,0
    .goto 1444,49.2,52.4,40,0
    .goto 1444,46.5,56.2,40,0
    .complete -7726,1 >>Collect |cMC_LOOT_Water Elemental Core|r (Sea Spray, Sea Elemental)
    .goto 1444,38,34.7,40,0
    .goto 1444,36.4,36.1,40,0
    .goto 1444,34.5,34,40,0
    .goto 1444,40.2,38.7,40,0
    .goto 1444,42.5,46.9,40,0
    .goto 1444,44.3,46.6,40,0
    .goto 1444,44.1,49.6,40,0
    .goto 1444,45.2,52.9,40,0
    .complete -7725,1 >>Collect |cMC_LOOT_Miniaturization Residue|r (Zapped Wave Strider, Zapped Shore Strider, Zapped Land Walker)
    .goto 1444,44.3,46.6
    .complete -7725,1 >>Use |cMC_LOOT_Zorbin's Ultra-Shrinker|r
    .use 18904
step
    >>|cffffd100Zorbin Fandazzle|r
    .goto 1444,44.74,43.38
    .turnin -7725 >>Turn in Again With the Zapped Giants - |cMC_FRIENDLY_Zorbin Fandazzle|r
    .goto 1444,44.74,43.38
    .turnin -7726 >>Turn in Refuel for the Zapping - |cMC_FRIENDLY_Zorbin Fandazzle|r
step
    >>|cffffd100Northspring harpies|r
    >>The Northspring harpies nest on the ridges in the far north-west, past the giants' hills. The Windcallers heal, so kill them first and pull one at a time.
    .goto 1444,39.17,15.28,40,0
    .goto 1444,40.06,13.14,28,0
    .goto 1444,38.57,11.66,40,0
    .complete -3063,1 >>Kill |cMC_ENEMY_Northspring Harpy|r
    .goto 1444,37.44,15.62,8,0
    .goto 1444,38.18,12.08,8,0
    .goto 1444,38.57,16.13,8,0
    .goto 1444,39.74,10.42,8,0
    .goto 1444,41.55,14.39,8,0
    .goto 1444,42.07,12.53,8,0
    .complete -3063,2 >>Kill |cMC_ENEMY_Northspring Roguefeather|r
    .goto 1444,39.04,13.83,40,0
    .goto 1444,39.64,10.47,22,0
    .complete -3063,3 >>Kill |cMC_ENEMY_Northspring Slayer|r
    .goto 1444,38.6,13.5,40,0
    .goto 1444,39.7,14.2,21,0
    .goto 1444,39.2,15.5,15,0
    .goto 1444,39.4,11.6,27,0
    .complete -3063,4 >>Kill |cMC_ENEMY_Northspring Windcaller|r
step
    .se group
    >>|cffffd100Edana Hatetalon|r
    >>Edana Hatetalon (level 50, elite) roosts on the cliff just north of the harpies' nests. Clear the harpies around her first.
    .goto 1444,40.5,8.6
    .complete -3062,1 >>Collect |cMC_LOOT_Edana's Dark Heart|r (Edana Hatetalon)
step
    >>|cffffd100Rage Scar yetis|r
    >>On the way back south-east towards the camp, the Rage Scar yetis live around the caves in the hills by the road. Any of them can also drop a Perfect Yeti Hide, which starts a quest of its own.
    .goto 1444,52.4,30.3,40,0
    .goto 1444,52.9,31.9,27,0
    .goto 1444,54.74,32.54,40,0
    .complete -7734,1 >>Collect |cMC_LOOT_Rage Scar Yeti Hide|r (Rage Scar Yeti, Lurking Feral Scar, Ferocious Rage Scar)
step
    >>|cffffd100Back to {area:1099=Camp Mojache}|r
    .goto 1444,74.35,43.63
    .turnin -3127 >>Turn in Mountain Giant Muisek - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3129 >>Accept Weapons of Spirit - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .req nivel=40;todas=3127+3128
    .goto 1444,74.35,43.63
    .turnin -3129 >>Turn in Weapons of Spirit - |cMC_FRIENDLY_Witch Doctor Uzer'i|r
    .goto 1444,74.39,42.92
    .turnin -7734 >>Turn in Improved Quality - |cMC_FRIENDLY_Jangdor Swiftstrider|r
    .goto 1444,74.39,42.92
    .turnin -7738 >>Turn in Perfect Yeti Hide - |cMC_FRIENDLY_Jangdor Swiftstrider|r
    .req pronta=1
    .goto 1444,76.11,43.7
    .turnin -3063 >>Turn in Vengeance on the Northspring - |cMC_FRIENDLY_Talo Thornhoof|r
step
    .se onquest,3062
    >>|cffffd100Talo Thornhoof|r
    .goto 1444,76.11,43.7
    .turnin -3062 >>Turn in Dark Heart - |cMC_FRIENDLY_Talo Thornhoof|r
step
    >>|cffffd100Fly to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step
    .se onquest,4494
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,50.88,26.96
    .turnin -4494 >>Turn in March of the Silithid - |cMC_FRIENDLY_Alchemist Pestlezugg|r
step
    .se available,4496,50,4493+4494,,
    >>|cffffd100Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Accept Bungle in the Jungle - |cMC_FRIENDLY_Alchemist Pestlezugg|r |cff9a9a9a(Alchemist Pestlezugg, inside)|r
    .req nivel=50;pre=4493+4494
step
    .se complete,2641
    >>|cffffd100Sprinkle|r
    .goto 1446,51.02,26.91
    .turnin -2641 >>Turn in Sprinkle's Secret Ingredient - |cMC_FRIENDLY_Sprinkle|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>{area:976=Gadgetzan}'s Auction House is the last one before Un'Goro. There, A-Me 01 (Chasing A-Me 01) asks for a Mithril Casing, an Engineering item, before her escort: buy one here if you want that chain.
    .goto 1446,51.02,26.91
    .accept 2661 >>Accept Delivery for Marin - |cMC_FRIENDLY_Sprinkle|r
    .req nivel=44;pre=2641
    .goto 1446,51.5,26.73
    .accept 4504 >>Accept Super Sticky - |cMC_FRIENDLY_Tran'rek|r |cff9a9a9a(Tran'rek, beside the wind rider master)|r
    .req nivel=48
    .goto 1446,52.43,27.92
    .home 976 >>Set your Hearthstone: {area:976=Gadgetzan}
step
    .se has,8564,1
    >>|cffffd100The Egg-O-Matic|r
    .goto 1446,52.34,26.97
    .turnin -2741 >>Turn in The Super Egg-O-Matic - |cMC_FRIENDLY_Egg-O-Matic|r
step
    >>|cffffd100Marin Noggenfogger|r
    .goto 1446,51.74,28.61
    .turnin -2661 >>Turn in Delivery for Marin - |cMC_FRIENDLY_Marin Noggenfogger|r
    .goto 1446,51.74,28.61
    .accept 2662 >>Accept Noggenfogger Elixir - |cMC_FRIENDLY_Marin Noggenfogger|r
    .req nivel=44;pre=2661
    .goto 1446,51.74,28.61
    .turnin -2662 >>Turn in Noggenfogger Elixir - |cMC_FRIENDLY_Marin Noggenfogger|r
    >>Pestlezugg's samples come from {zone:1449=Un'Goro Crater}.
step
    >>|cffffd100Marvon Rivetseeker|r
    >>Ride south along the road to the {area:1938=Broken Pillar}; Marvon Rivetseeker camps beside it. From here the road west leads down into {zone:1449=Un'Goro Crater}, where the next guide starts.
    .goto 1446,52.65,45.87
    .turnin -3380 >>Turn in The Sunken Temple - |cMC_FRIENDLY_Marvon Rivetseeker|r
    .goto 1446,52.65,45.87
    .accept 3444 >>Accept The Stone Circle - |cMC_FRIENDLY_Marvon Rivetseeker|r
    .req nivel=46;pre=3380+3445
    >>Keep The Stone Circle: Marvon Rivetseeker's chest is opened on a later visit.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/01-un-goro-crater
#levels 51-53
#name 51-53 {zone:1449=Un'Goro Crater}, {zone:1418=Badlands}, {zone:1427=Searing Gorge} & {zone:1428=Burning Steppes}
#group Magrão Community
#next P:horde/50-60/02-felwood

step
    >>|cffffd100{zone:1449=Un'Goro Crater}|r
    .goto 1449,41.9,2.7,20
step
    >>|cffffd100Into {zone:1449=Un'Goro Crater}|r
    >>From the {area:1938=Broken Pillar} ride west to the long ramp that winds down into {zone:1449=Un'Goro Crater}, then follow the crater's north wall to {area:541=Marshal's Refuge}, a camp in the cliff caves. Everyone here is neutral.
    .goto 1449,45.13,5.89
    .fp Marshal's Refuge,79 >>Learn the flight path: {area:541=Marshal's Refuge}
    .goto 1449,41.83,2.57
    .accept 4284 >>Accept Crystals of Power - |cMC_FRIENDLY_J.D. Collie|r |cff9a9a9a(J.D. Collie, at the back of the cave; below ground)|r
    .req nivel=47
    .goto 1449,43.43,7.54
    .accept 3882 >>Accept Roll the Bones
    .req nivel=49
    .goto 1449,43.78,7.35
    .accept 3883 >>Accept Alien Ecology
    .req nivel=48
    .goto 1449,43.82,7.24
    .accept 3881 >>Accept Expedition Salvation
    .req nivel=48
    .goto 1449,45.54,8.56
    .accept 4145 >>Accept Larion and Muigin - |cMC_FRIENDLY_Larion|r
    .req nivel=47
    .goto 1449,43.54,8.28
    .accept 4501 >>Accept Beware of Pterrordax |cff9a9a9a(the wooden sign beside Spraggle Frock, by the flight master: the Frenzied Pterrordax (51-54) come on the pylon loop)|r
    .req nivel=49
step
    >>|cffffd100Out of the refuge|r
    .goto 1449,44.2,11.39
    .accept 4503 >>Accept Shizzle's Flyer - |cMC_FRIENDLY_Shizzle|r |cff9a9a9a(Shizzle, at the refuge entrance)|r
    .req nivel=49
    .goto 1449,46.23,13.44
    .accept 4243 >>Accept Chasing A-Me 01 - |cMC_FRIENDLY_Karna Remtravel|r |cff9a9a9a(Karna Remtravel, just outside)|r
    .req nivel=48
    >>From here on pick up every Power Crystal (blue, green, red, yellow) and every Un'Goro Soil pile you pass: 20 for Hamuul, and 5 more for Pestlezugg if you carry Bungle in the Jungle.
step
    >>|cffffd100{area:538=Lakkari Tar Pits}|r
    >>The tar pits lie just south of the refuge. Tar Beasts, Lurkers and Creepers drop the Super Sticky Tar. Careful: the Lurkers reach 54 and the Tar Lords stand among them: take the Tar Beasts (50-51) and Creepers (51-52).
    .goto 1449,46.7,16.4,40,0
    .goto 1449,44.2,17.8,40,0
    .goto 1449,42.8,20.9,40,0
    .goto 1449,47.9,20.7,40,0
    .goto 1449,49.3,18.3,40,0
    .goto 1449,50.5,24.5,40,0
    .goto 1449,53.13,26.1,40,0
    .goto 1449,54.6,23.7,40,0
    .complete -4504,1 >>Collect |cMC_LOOT_Super Sticky Tar|r (Tar Lord, Tar Beast, Tar Lurker)
step
    >>|cffffd100Pterrordax|r
    >>Pterrordax (50-52) fly over the east of the crater, from the slopes below the refuge southward; their webbed scales are for Shizzle, and Spraggle Frock's sign wants ten of them. Leave the Frenzied Pterrordax over the west for the pylon loop.
    .goto 1449,50.56,10.59,15,0
    .goto 1449,56.8,11.7,40,0
    .goto 1449,57.2,8.5,40,0
    .goto 1449,66.37,29.23,40,0
    .goto 1449,67.94,33.74,40,0
    .goto 1449,72.64,31.7,34,0
    .goto 1449,70.82,27.12,30,0
    .goto 1449,79.12,40.3,40,0
    .complete -4503,2 >>Collect |cMC_LOOT_Webbed Pterrordax Scale|r (Pterrordax, Fledgling Pterrordax, Frenzied Pterrordax)
    .goto 1449,50.51,11.09,23,0
    .goto 1449,56.8,11.7,40,0
    .goto 1449,57.2,8.5,40,0
    .goto 1449,57.3,87.4,40,0
    .goto 1449,56.9,90.7,40,0
    .goto 1449,50.5,88.69,20,0
    .goto 1449,43.6,87.1,40,0
    .goto 1449,43.6,91.3,40,0
    .complete -4501,1 >>Kill |cMC_ENEMY_Pterrordax|r
step
    >>|cffffd100Power Crystals and soil|r
    >>The crystal clusters stand all over the crater, many around {area:537=Fire Plume Ridge}. Take a few extra of each colour for the pylons.
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,62.1,40.4,40,0
    .goto 1449,74.7,29.7,40,0
    .goto 1449,80.7,61.2,40,0
    .goto 1449,69.5,69.5,40,0
    .goto 1449,62,85.2,40,0
    .goto 1449,45.7,92.5,40,0
    .complete -4284,1 >>Collect |cMC_LOOT_Red Power Crystal|r (Red Power Crystal)
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.5,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .goto 1449,62.1,40.5,40,0
    .goto 1449,74.7,29.6,40,0
    .complete -4284,2 >>Collect |cMC_LOOT_Yellow Power Crystal|r (Yellow Power Crystal)
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .goto 1449,62.05,40.53,15,0
    .goto 1449,74.8,29.6,40,0
    .complete -4284,3 >>Collect |cMC_LOOT_Green Power Crystal|r (Green Power Crystal)
    .goto 1449,54.14,18.22,15,0
    .goto 1449,56.05,18.56,15,0
    .goto 1449,51.58,13.63,15,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .complete -4284,4 >>Collect |cMC_LOOT_Blue Power Crystal|r (Blue Power Crystal)
step
    >>|cffffd100{area:538=Lakkari Tar Pits}: kill these as you meet them|r
    >>Ride south-west to {area:537=Fire Plume Ridge}, the volcano in the middle of the crater. Bloodpetal Flayers grow around its foot. South of the hot springs, Dinosaur Bones lie on the ground among the Stegodons and drop from the Diemetradons nearby, which also carry the scales Shizzle wants. Careful: the Stegodons are elites (52-53): pick the bones up around them, don't pull them; the Elder Diemetradons are 53-55, take the smaller ones.
    .goto 1449,53.03,14.43,40,0
    .goto 1449,56.16,16.35,32,0
    .goto 1449,57.93,20.36,40,0
    .goto 1449,51.93,20.63,28,0
    .goto 1449,46.5,21.35,38,0
    .goto 1449,53.36,30.44,21,0
    .goto 1449,56.51,30.32,40,0
    .goto 1449,50.8,34.5,40,0
    .complete -4145,3 >>Kill |cMC_ENEMY_Bloodpetal Flayer|r
    .goto 1449,36.26,65.16
    .complete -3882,1 >>Collect |cMC_LOOT_Dinosaur Bone|r (Dinosaur Bone)
    .goto 1449,34.9,62.8,40,0
    .goto 1449,43.93,61.75,15,0
    .goto 1449,46.75,63.81,17,0
    .goto 1449,50.87,62.59,34,0
    .goto 1449,50.3,71.27,23,0
    .goto 1449,56.48,71.7,40,0
    .goto 1449,57.2,80.4,40,0
    .goto 1449,60.1,62.1,40,0
    .complete -4503,1 >>Collect |cMC_LOOT_Webbed Diemetradon Scale|r (Elder Diemetradon, Young Diemetradon, Diemetradon)
    .goto 1449,36.1,66.9,40,0
    .goto 1449,33.8,76.1,40,0
    .goto 1449,39.4,80.2,40,0
    .goto 1449,40.2,52.1,40,0
    .goto 1449,41.91,42.85,23,0
    .goto 1449,40.91,38.4,40,0
    .goto 1449,40.05,30.62,40,0
    .goto 1449,39.9,25.14,40,0
    .complete -4145,2 >>Kill |cMC_ENEMY_Bloodpetal Trapper|r
step
    >>|cffffd100Research Equipment|r
    >>The expedition's lost equipment lies in the south-west jungle.
    .goto 1449,38.34,65.87,8,0
    .goto 1449,38.47,66.31,8,0
    .complete -3881,2 >>Collect |cMC_LOOT_Research Equipment|r (Research Equipment)
step
    .se onquest,4496
    >>|cffffd100{area:540=The Slithering Scar}|r
    >>Careful: Gorishi Workers that drop below 45% health have a 50% chance to call for help from allies within 25 yd. The Hive Guards (54) and the Queen stand inside the hive: work the Workers and Wasps outside it.
    .goto 1449,46.4,73.4,40,0
    .goto 1449,44.4,76.7,40,0
    .goto 1449,47.7,76.5,40,0
    .goto 1449,44,80.8,40,0
    .goto 1449,51.6,73.1,26,0
    .goto 1449,50.9,76.9,40,0
    .complete -4496,1 >>Collect |cMC_LOOT_Gorishi Scent Gland|r (Gorishi Reaver, Gorishi Wasp, Gorishi Stinger)
step
    >>|cffffd100{area:540=The Slithering Scar}|r
    .goto 1449,48.7,85.3
    .complete -3883,1 >>Use |cMC_LOOT_Unused Scraping Vial|r
    .use 11132
    .goto 1449,48.7,85.3
    .complete -3883,1 >>Collect |cMC_LOOT_Hive Wall Sample|r (Gorishi Hive Hatchery)
step
    >>|cffffd100Torwa Pathfinder|r
    >>Torwa Pathfinder camps in the south-east corner of the crater.
    .goto 1449,71.51,76.01
    .accept 4290 >>Accept The Fare of Lar'korwi - |cMC_FRIENDLY_Torwa Pathfinder|r
    .req nivel=48
    .goto 1449,71.51,76.01
    .accept 87492 >>Accept Uncanny Crystal - |cMC_FRIENDLY_Torwa Pathfinder|r |cff9a9a9a(Torwa Pathfinder: Uncanny Crystal, a short ride west of his camp)|r
    .req nivel=50
    .goto 1449,71.51,76.01
    .accept 4289 >>Accept The Apes of Un'Goro - |cMC_FRIENDLY_Torwa Pathfinder|r |cff9a9a9a(Torwa Pathfinder: The Apes of Un'Goro, the gorillas of the north-east plateau on the pylon loop)|r
    .req nivel=47
step
    .se onquest,87494
    >>|cffffd100Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -87494 >>Turn in Microcrystal Contamination - |cMC_FRIENDLY_Torwa Pathfinder|r
step
    >>|cffffd100Fresh Threshadon Carcass|r
    >>North of Torwa, a dead Threshadon lies by the water. The Damaged Blue Crystal lies on the ground a short ride west of Torwa Pathfinder's camp.
    .goto 1449,68.39,56.87,8,0
    .goto 1449,68.43,57.59,8,0
    .goto 1449,68.54,57.18,8,0
    .goto 1449,68.63,56.44,8,0
    .goto 1449,68.83,57.07,8,0
    .goto 1449,68.87,57.64,8,0
    .goto 1449,69.12,57.16,8,0
    .complete -4290,1 >>Collect |cMC_LOOT_Piece of Threshadon Carcass|r (Fresh Threshadon Carcass)
    .goto 1449,66.3,75.2
    .complete -87492,1 >>Collect |cMC_LOOT_Damaged Blue Crystal|r (Damaged Blue Crystal)
step
    >>|cffffd100Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -4290 >>Turn in The Fare of Lar'korwi - |cMC_FRIENDLY_Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -87492 >>Turn in Uncanny Crystal - |cMC_FRIENDLY_Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .accept 4291 >>Accept The Scent of Lar'korwi - |cMC_FRIENDLY_Torwa Pathfinder|r
    .req nivel=48;pre=4290
step
    >>|cffffd100Lar'korwi Mates|r
    >>The Lar'korwi Mates prowl the jungle north-west of Torwa Pathfinder.
    .goto 1449,67,73,40,0
    .goto 1449,61.72,71.35,22,0
    .goto 1449,62.42,65.91,20,0
    .goto 1449,67.3,60.61,40,0
    .goto 1449,62.5,78.5,40,0
    .goto 1449,58.38,77.8,15,0
    .complete -4291,1 >>Collect |cMC_LOOT_Ravasaur Pheromone Gland|r (Lar'korwi Mate)
step
    >>|cffffd100A Wrecked Raft|r
    >>The raft lies on the shore of the south-eastern lake; the small pack sits in the water beside it.
    .goto 1449,63.22,68.8
    .accept 3844 >>Accept It's a Secret to Everybody - |cMC_FRIENDLY_A Wrecked Raft|r
    .req nivel=47
    .goto 1449,63,69.04
    .turnin -3844 >>Turn in It's a Secret to Everybody
    .goto 1449,63,69.04
    .accept 3845 >>Accept It's a Secret to Everybody
    .req nivel=47;pre=3844
    .goto 1449,63.1,69.1
    .complete -3845,1 >>Collect |cMC_LOOT_Large Compass|r
    .goto 1449,63.1,69.1
    .complete -3845,2 >>Collect |cMC_LOOT_Curled Map Parchment|r
    .goto 1449,63.1,69.1
    .complete -3845,3 >>Collect |cMC_LOOT_Lion-headed Key|r
step
    >>|cffffd100Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -4291 >>Turn in The Scent of Lar'korwi - |cMC_FRIENDLY_Torwa Pathfinder|r
step
    >>|cffffd100Lashers and Threshers|r
    >>Ride north along the east side. Bloodpetal Lashers and Threshers fill the jungle.
    .goto 1449,75.1,48.6,40,0
    .goto 1449,72.3,39.2,40,0
    .goto 1449,67.78,33.35,40,0
    .goto 1449,65.35,35.65,40,0
    .goto 1449,65.82,29.31,40,0
    .goto 1449,61.1,27.6,40,0
    .goto 1449,57.77,36.44,40,0
    .goto 1449,60.4,40.1,40,0
    .complete -4145,4 >>Kill |cMC_ENEMY_Bloodpetal Thresher|r
step
    >>|cffffd100{zone:1449=Un'Goro Crater}: kill these as you meet them|r
    >>The expedition's crate sits at an abandoned camp in the eastern jungle.
    .goto 1449,74.5,44.1,40,0
    .goto 1449,74.3,37.5,40,0
    .goto 1449,68.8,33.85,40,0
    .goto 1449,64.68,30.64,40,0
    .goto 1449,67.43,25.35,32,0
    .goto 1449,69.42,22.64,40,0
    .goto 1449,61.1,38.8,40,0
    .goto 1449,56.5,35.67,40,0
    .complete -4145,1 >>Kill |cMC_ENEMY_Bloodpetal Lasher|r
    .goto 1449,68.5,36.5
    .complete -3881,1 >>Collect |cMC_LOOT_Crate of Foodstuffs|r (Crate of Foodstuffs)
step
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,44.12,11.68
    .turnin -4503 >>Turn in Shizzle's Flyer - |cMC_FRIENDLY_Shizzle|r
    .goto 1449,45.48,8.88
    .turnin -4145 >>Turn in Larion and Muigin - |cMC_FRIENDLY_Larion|r
    .goto 1449,45.48,8.88
    .accept 4147 >>Accept Marvon's Workshop - |cMC_FRIENDLY_Larion|r
    .req nivel=47;pre=4145
    .goto 1449,44.77,8.02
    .turnin -3845 >>Turn in It's a Secret to Everybody - |cMC_FRIENDLY_Linken|r
    .goto 1449,44.77,8.02
    .accept 3908 >>Accept It's a Secret to Everybody - |cMC_FRIENDLY_Linken|r
    .req nivel=47;pre=3845
    .goto 1449,43.82,7.24
    .turnin -3881 >>Turn in Expedition Salvation
    .goto 1449,43.82,7.24
    .turnin -3884 >>Turn in Williden's Journal
    .req pronta=1
    .goto 1449,43.78,7.35
    .turnin -3883 >>Turn in Alien Ecology
    .goto 1449,43.43,7.54
    .turnin -3882 >>Turn in Roll the Bones
    .goto 1449,41.83,2.57
    .turnin -4284 >>Turn in Crystals of Power - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .accept 4285 >>Accept The Northern Pylon - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=4284
    .goto 1449,41.83,2.57
    .accept 4287 >>Accept The Eastern Pylon - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=4284
    .goto 1449,41.83,2.57
    .accept 4288 >>Accept The Western Pylon - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=4284
    .goto 1449,43.57,8.33
    .accept 4492 >>Accept Lost! - |cMC_FRIENDLY_Spraggle Frock|r |cff9a9a9a(Spraggle Frock, beside the flight master: Ringo is found at the end of this loop)|r
    .req nivel=50
    >>Keep Larion's Marvon's Workshop and Linken's letter for later guides.
step
    >>|cffffd100Northern Pylon|r
    >>The pylon stands on the slope east of the refuge.
    .goto 1449,56.52,12.54
    .complete -4285,1 >>Use |cMC_PICK_Northern Crystal Pylon|r
step
    >>|cffffd100Gorillas|r
    >>The gorillas live on the north-east plateau: Torwa Pathfinder wants two pelts of each kind, and the Thunderers (52-53) are the biggest. Stay out of the deepest cave: U'cha lives there.
    .goto 1449,67.52,16.75
    .turnin -4243 >>Turn in Chasing A-Me 01 - |cMC_FRIENDLY_A-Me 01|r
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.6,19.7,15,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,1 >>Collect |cMC_LOOT_Un'Goro Gorilla Pelt|r (Un'Goro Gorilla)
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,2 >>Collect |cMC_LOOT_Un'Goro Stomper Pelt|r (Un'Goro Stomper)
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,3 >>Collect |cMC_LOOT_Un'Goro Thunderer Pelt|r (Un'Goro Thunderer)
    >>A-Me 01 then wants a Mithril Casing, an Engineering item. Skip it unless you have one.
step
    >>|cffffd100{zone:1449=Un'Goro Crater}: kill these as you meet them|r
    >>Careful: Gorishi Workers may call for help within 25 yd when below 45% health; silithids cast {spell:8137=Silithid Pox} and Tunnelers and the Hive Guard use {spell:14120=Tunneler Acid}.
    .goto 1449,69.4,21.8,40,0
    .goto 1449,59.7,34.7,40,0
    .goto 1449,57.4,36.6,40,0
    .goto 1449,50.3,47.7,40,0
    .goto 1449,39.9,38.1,40,0
    .goto 1449,33.1,22.4,40,0
    .goto 1449,49.7,15.9,40,0
    .goto 1449,40.8,59.7,40,0
    .complete -4496,2 >>Collect |cMC_LOOT_Un'Goro Soil|r (Bloodpetal Thresher, Gorishi Hive Guard, Gorishi Worker)
step
    >>|cffffd100Eastern Pylon|r
    >>Ride down the east side of the crater to the pylon on the eastern cliffs.
    .goto 1449,77.16,49.98
    .complete -4287,1 >>Use |cMC_PICK_Eastern Crystal Pylon|r
step
    >>|cffffd100Torwa Pathfinder|r
    >>Torwa Pathfinder's camp is in the south-east corner, a short ride from the {area:1942=The Marshlands}.
    .goto 1449,71.51,76.01
    .turnin -4289 >>Turn in The Apes of Un'Goro - |cMC_FRIENDLY_Torwa Pathfinder|r
step
    .se onquest,87494
    >>|cffffd100Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -87494 >>Turn in Microcrystal Contamination - |cMC_FRIENDLY_Torwa Pathfinder|r
step
    >>|cffffd100Western Pylon|r
    >>Cross the south of the crater to the pylon on the western cliffs.
    .goto 1449,23.86,59.19
    .complete -4288,1 >>Use |cMC_PICK_Western Crystal Pylon|r
step
    >>|cffffd100Frenzied Pterrordax: kill these as you meet them|r
    >>The Frenzied Pterrordax fly over the western cliffs around the pylon. Careful: the biggest are 54: pull them one at a time.
    .goto 1449,21.3,60,40,0
    .goto 1449,23.8,59.8,40,0
    .goto 1449,27.7,55,40,0
    .goto 1449,28.5,46.9,40,0
    .goto 1449,32.5,42.7,40,0
    .goto 1449,34.4,44.9,40,0
    .goto 1449,34.6,39.7,40,0
    .goto 1449,32.6,37.2,40,0
    .complete -4501,2 >>Kill |cMC_ENEMY_Frenzied Pterrordax|r
step
    >>|cffffd100Krakle|r
    >>Krakle the goblin sits at {area:543=Golakka Hot Springs}, just east of the pylon.
    .goto 1449,30.83,50.54
    .accept 974 >>Accept Finding the Source - |cMC_FRIENDLY_Krakle|r
    .req nivel=51
step
    >>|cffffd100Krakle's Thermometer|r
    >>Ride east to {area:537=Fire Plume Ridge}, climb it and use Krakle's Thermometer at the lava vent near the top, then ride back west to Krakle. Careful: Living Blazes (54-55) and Scorching Elementals (53-54) burn on the slopes: ride up the path and pull only what stands on it.
    .goto 1449,49.7,45.6
    .complete -974 >>Complete Finding the Source
step
    >>|cffffd100Krakle|r
    .goto 1449,30.94,50.25
    .turnin -974 >>Turn in Finding the Source - |cMC_FRIENDLY_Krakle|r
    .goto 1449,30.94,50.25
    .accept 980 >>Accept The New Springs - |cMC_FRIENDLY_Krakle|r
    .req nivel=51;pre=974
    >>Krakle sends you to Donova Snowden in {zone:1452=Winterspring}: keep it.
step
    >>|cffffd100Ringo|r
    >>Ride east again to the foot of {area:537=Fire Plume Ridge}: Ringo sits on its eastern slope, lost and exhausted.
    .goto 1449,51.84,49.92
    .turnin -4492 >>Turn in Lost! - |cMC_FRIENDLY_Ringo|r
    .goto 1449,51.84,49.92
    .accept 4491 >>Accept A Little Help From My Friends - |cMC_FRIENDLY_Ringo|r
    .req nivel=50;pre=4492
step
    >>|cffffd100Escort Ringo|r
    >>Lead Ringo north to {area:541=Marshal's Refuge}. When he faints, use Spraggle's Canteen on him to wake him.
    .complete -4491 >>Complete A Little Help From My Friends
step
    >>|cffffd100J.D. Collie|r
    >>{area:541=Marshal's Refuge}: Spraggle Frock beside the flight master, J.D. Collie below ground.
    .goto 1449,43.57,8.33
    .turnin -4491 >>Turn in A Little Help From My Friends - |cMC_FRIENDLY_Spraggle Frock|r
    .goto 1449,43.57,8.33
    .turnin -4501 >>Turn in Beware of Pterrordax - |cMC_FRIENDLY_Spraggle Frock|r
    .goto 1449,41.83,2.57
    .turnin -4285 >>Turn in The Northern Pylon - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .turnin -4287 >>Turn in The Eastern Pylon - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .turnin -4288 >>Turn in The Western Pylon - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .accept 4321 >>Accept Making Sense of It - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;todas=4285+4287+4288
    .goto 1449,41.83,2.57
    .turnin -4321 >>Turn in Making Sense of It - |cMC_FRIENDLY_J.D. Collie|r
step
    >>|cffffd100To {area:976=Gadgetzan}|r
    .goto 1446,52.5,27.9,20
step
    .se complete,5863
    >>|cffffd100Andi Lynn|r
    >>The hearth lands in {area:976=Gadgetzan}: Andi Lynn takes the {area:983=Dunemaul Compound}.
    .goto 1446,52.74,27.44
    .turnin -5863 >>Turn in The Dunemaul Compound - |cMC_FRIENDLY_Andi Lynn|r
step
    .se complete,3362
    >>|cffffd100Tran'rek|r
    >>Tran'rek stands beside the wind rider master.
    .goto 1446,51.5,26.73
    .turnin -3362 >>Turn in Thistleshrub Valley - |cMC_FRIENDLY_Tran'rek|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,51.5,26.73
    .turnin -4504 >>Turn in Super Sticky - |cMC_FRIENDLY_Tran'rek|r
step
    .se onquest,4496
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,50.88,26.96
    .turnin -4496 >>Turn in Bungle in the Jungle - |cMC_FRIENDLY_Alchemist Pestlezugg|r
step << Hunter/Shaman
    >>|cffffd100{area:1637=Orgrimmar}|r
    >>Fly to {area:1637=Orgrimmar} and train before the boat to {area:16727=Powderfuse Port}: the {zone:1458=Undercity} stop later in this guide has no Hunter or Shaman trainer.
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
    .goto 1454,38.68,36.64 << Shaman
    .goto 1454,66.91,19.95 << Hunter
    .trainer >>Train your class spells
step << Hunter/Shaman
    >>|cffffd100Back to {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step
    >>|cffffd100Boat to {area:16727=Powderfuse Port}|r
    .goto 1446,67,23.91
    .accept 4324 >>Accept Yuka Screwspigot - |cMC_FRIENDLY_Yorba Screwspigot|r |cff9a9a9a(Yorba Screwspigot, by the dock: for Yuka Screwspigot at {area:251=Flame Crest}, later in this guide)|r
    .req nivel=48;fechada=4136
step
    >>|cffffd100{zone:1418=Badlands}|r
    >>Leave {zone:2548=Riverglades} on foot to the north-west, north of {area:16685=Twilight's Shroud}, into the {zone:1418=Badlands}.
    .goto 1418,3.4,48.1,20
step
    >>|cffffd100{area:340=Kargath}|r
    >>{area:340=Kargath} is built into the cliffs on the {zone:1418=Badlands}' west edge.
    .goto 1418,3.5,48
    .accept 3821 >>Accept Dreadmaul Rock - |cMC_FRIENDLY_Thal'trak Proudtusk|r
    .req nivel=48
step
    .se group
    >>|cffffd100Thunderheart|r
    >>Thunderheart stands in {area:340=Kargath} beside the Hierophant. His Disharmony of Flame is Overmaster Pyron (52, elite), at the {area:1584=Blackrock Depths} portal inside {area:254=Blackrock Mountain}, on the way through the mountain: a fight for a group.
    .goto 1418,3.25,48.23
    .accept 3906 >>Accept Disharmony of Flame - |cMC_FRIENDLY_Thunderheart|r
    .req nivel=48
step
    .se turnedin,3443
    .se level,>=,52
    >>|cffffd100Into the {zone:1427=Searing Gorge}|r
    >>Take the pass out of {area:340=Kargath}'s west side into the {zone:1427=Searing Gorge} and ride west to Velarok Windblade, on the rim of the Cauldron south of {area:1446=Thorium Point}.
    .goto 1427,39.1,39,20
step
    .se level,>=,52
    >>|cffffd100Velarok Windblade|r
    .goto 1427,39.13,38.99
    .accept 3452 >>Accept The Flame's Casing - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40;pre=3443
step
    .se onquest,3452
    .se level,>=,52
    >>|cffffd100The Flame's Casing|r
    >>The Twilight's Hammer cultists camp in the hills west of Velarok Windblade. The Symbol of Ragnaros drops from their Dark Shamans (47-48), Fire Guards (48-49) and Geomancers (49-50): elites, but two to five levels under you now, so one at a time is fine. The Idolaters (49-51) at the altar further north drop it too, more rarely: leave them alone.
    .goto 1427,23.5,36.5
    .complete -3452,1 >>Collect |cMC_LOOT_Symbol of Ragnaros|r (Twilight Dark Shaman, Twilight Fire Guard)
step
    >>|cffffd100Velarok Windblade|r
    .goto 1427,38.82,39.03
    .turnin -3452 >>Turn in The Flame's Casing - |cMC_FRIENDLY_Velarok Windblade|r
    .goto 1427,38.82,39.03
    .accept 3453 >>Accept The Torch of Retribution - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40;pre=3452
step
    .se onquest,3453
    >>|cffffd100The Torch of Retribution|r
    >>Listen to Velarok Windblade's story once more.
    .goto 1427,39.1,39
    .complete -3453,1 >>Talk to |cMC_FRIENDLY_Velarok Windblade|r
step
    >>|cffffd100Velarok Windblade|r
    >>The Torch of Retribution lies on the ground at Velarok Windblade's feet; Squire Maltrake stands beside him.
    .goto 1427,39.13,38.99
    .turnin -3453 >>Turn in The Torch of Retribution - |cMC_FRIENDLY_Velarok Windblade|r
    .goto 1427,39.13,38.99
    .accept 3454 >>Accept The Torch of Retribution - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40;pre=3453
    .goto 1427,39.02,39.21
    .turnin -3454 >>Turn in The Torch of Retribution - |cMC_FRIENDLY_Torch of Retribution|r
    .goto 1427,38.97,39.29
    .accept 3462 >>Accept Squire Maltrake - |cMC_FRIENDLY_Velarok Windblade|r
    .req nivel=40;pre=3454
    .goto 1427,39.09,39.26
    .turnin -3462 >>Turn in Squire Maltrake - |cMC_FRIENDLY_Squire Maltrake|r
    .goto 1427,39.09,39.26
    .accept 3463 >>Accept Set Them Ablaze! - |cMC_FRIENDLY_Squire Maltrake|r
    .req nivel=40;pre=3462
step
    >>|cffffd100Sentry Braziers|r
    >>Carry the Torch of Retribution south along the rim of the Cauldron and light the four Sentry Braziers, from the south-west round to the east.
    .goto 1427,33.3,54.5
    .complete -3463,4 >>Use |cMC_PICK_Sentry Brazier|r
    .goto 1427,35.7,60.7
    .complete -3463,1 >>Use |cMC_PICK_Sentry Brazier|r
    .goto 1427,44,60.9
    .complete -3463,2 >>Use |cMC_PICK_Sentry Brazier|r
    .goto 1427,50.1,54.8
    .complete -3463,3 >>Use |cMC_PICK_Sentry Brazier|r
step
    >>|cffffd100Squire Maltrake|r
    >>Back north to Squire Maltrake beside Velarok Windblade.
    .goto 1427,39.4,38.95
    .turnin -3463 >>Turn in Set Them Ablaze! - |cMC_FRIENDLY_Squire Maltrake|r
    .goto 1427,39.02,38.68
    .accept 3481 >>Accept Trinkets... - |cMC_FRIENDLY_Hoard of the Black Dragonflight|r
    .req nivel=40;pre=3463
    .goto 1427,39.02,38.68
    .turnin -3481 >>Turn in Trinkets... - |cMC_FRIENDLY_Hoard of the Black Dragonflight|r
step
    .se !taxi,70
    >>|cffffd100Into {area:254=Blackrock Mountain}|r
    >>Ride south across the gorge to the long bridge into {area:254=Blackrock Mountain}. Inside, follow the chain walkways down and leave through the southern exit; stay off the paths to the dungeon portals.
    .goto 1427,34.8,83,20
step
    .se onquest,3906
    >>|cffffd100Overmaster Pyron|r
    >>With your group: Overmaster Pyron (52, elite) guards the way to the {area:1584=Blackrock Depths} portal, down the walkways inside the mountain.
    .goto 1427,25.4,80.1
    .complete -3906,1 >>Kill |cMC_ENEMY_Overmaster Pyron|r
step
    >>|cffffd100{area:251=Flame Crest}|r
    >>The mountain lets you out beside {area:252=Blackrock Stronghold}, full of 55-57 orcs. Follow the road east along the northern cliffs to the Horde camp at {area:251=Flame Crest}.
    .goto 1428,65.56,24.21
    .fp Flame Crest,70 >>Learn the flight path: {area:251=Flame Crest}
    .goto 1428,65.22,24.05
    .accept 4296 >>Accept Tablet of the Seven
    .req nivel=50
    .goto 1428,65.17,23.97
    .accept 4726 >>Accept Broodling Essence - |cMC_FRIENDLY_Tinkee Steamboil|r
    .req nivel=50
    .goto 1428,65.92,22.02
    .turnin -4324 >>Turn in Yuka Screwspigot
step
    >>|cffffd100Sha'ni Proudtusk|r
    >>Follow the cliffs south to Dreadmaul Rock, the Firegut ogres' hill. Sha'ni Proudtusk's remains lie at its foot.
    .goto 1428,79.91,45.38
    .turnin -3821 >>Turn in Dreadmaul Rock - |cMC_FRIENDLY_Sha'ni Proudtusk|r
step
    .se level,>=,53
    >>|cffffd100Sha'ni Proudtusk|r
    >>Only from level 53: her next errand is Krom'Grul (54), who walks the caves of Dreadmaul Rock among ogres of 50-53.
    .goto 1428,79.91,45.38
    .accept 3822 >>Accept Krom'Grul - |cMC_FRIENDLY_Sha'ni Proudtusk|r
    .req nivel=48;pre=3821
step
    .se onquest,3822
    >>|cffffd100Krom'Grul|r
    >>Krom'Grul walks the caves and mine tunnels of Dreadmaul Rock; if he isn't home, clear the ogres around the entrances until he comes back.
    .goto 1428,79.66,47.43
    .complete -3822,1 >>Collect |cMC_LOOT_Sha'ni's Nose-Ring|r (Krom'Grul) |cff9a9a9a(Below ground)|r
step
    .se turnedin,3481
    >>|cffffd100Cyrus Therepentous|r
    >>Ride north-east from Dreadmaul Rock to the small cave in the far east of the {zone:1428=Burning Steppes}. Open the Hoard of the Black Dragonflight from the {zone:1427=Searing Gorge} for its Black Dragonflight Molt, then tell Cyrus Therepentous you bring proof of your deeds: no drake to fight. Careful: Volchan (60, a rare fire elemental) roams the hills around Cyrus Therepentous's cave: if he is about, wait for him to pass.
    .goto 1428,94.89,31.6
    .accept 4022 >>Accept A Taste of Flame - |cMC_FRIENDLY_Cyrus Therepentous|r |cff9a9a9a(Below ground)|r
    .req nivel=52;pre=3481;fechada=4023
    .goto 1428,94.4,31.8
    .complete -4022,1 >>Collect |cMC_LOOT_Black Dragonflight Molt|r (Frenzied Black Drake) |cff9a9a9a(Black Dragonflight Molt, from the hoard)|r
    .goto 1428,95.1,31.6
    .complete -4022,2 >>Talk to |cMC_FRIENDLY_Cyrus Therepentous|r
    .goto 1428,95.22,31.64
    .turnin -4022 >>Turn in A Taste of Flame - |cMC_FRIENDLY_Cyrus Therepentous|r
    >>Cyrus Therepentous' next errand is in {area:1584=Blackrock Depths}: leave it.
step
    >>|cffffd100{area:250=Ruins of Thaurissan}: kill these as you meet them|r
    >>Ride west to the dig site. The Tablet of the Seven stands in its middle among the Thaurissan dwarves. Copy it. Black Broodlings nest in the hills just east of {area:251=Flame Crest}. Use Tinkee Steamboil's Draco-Incarcinatrix 900 on a broodling when it is almost dead to capture its essence.
    .goto 1428,80.23,28.97,40,0
    .goto 1428,85.6,32.2,40,0
    .goto 1428,89.3,32.1,40,0
    .goto 1428,91.8,31.9,40,0
    .goto 1428,91.9,36.9,40,0
    .complete -4726,1 >>Collect |cMC_LOOT_Broodling Essence|r (Broodling Essence)
    .goto 1428,81,28
    .complete -4726,1 >>Use |cMC_LOOT_Draco-Incarcinatrix 900|r
    .use 12284
    .goto 1428,54.1,40.8
    .complete -4296,1 >>Collect |cMC_LOOT_Tablet Transcript|r (Tablet of the Seven)
step
    >>|cffffd100{area:251=Flame Crest}|r
    >>Back north-east to {area:251=Flame Crest}.
    .goto 1428,65.22,24.05
    .turnin -4296 >>Turn in Tablet of the Seven
    .goto 1428,65.17,23.97
    .turnin -4726 >>Turn in Broodling Essence - |cMC_FRIENDLY_Tinkee Steamboil|r
    .goto 1428,65.17,23.97
    .accept 4808 >>Accept Felnok Steelspring - |cMC_FRIENDLY_Tinkee Steamboil|r
    .req nivel=50;pre=4726
    >>Keep Tinkee Steamboil's letter: Felnok Steelspring is in {area:2255=Everlook}, {zone:1452=Winterspring}.
step
    >>|cffffd100{area:340=Kargath}|r
    .fly Kargath,340 >>Fly to {area:340=Kargath}
step
    .se onquest,3822
    >>|cffffd100Thal'trak Proudtusk|r
    .goto 1418,3.37,48.08
    .turnin -3822 >>Turn in Krom'Grul - |cMC_FRIENDLY_Thal'trak Proudtusk|r
step
    .se complete,3906
    >>|cffffd100Thunderheart|r
    .goto 1418,3.25,48.23
    .turnin -3906 >>Turn in Disharmony of Flame - |cMC_FRIENDLY_Thunderheart|r
step
    >>|cffffd100Fly to {area:1497=Undercity}|r
    .fly Undercity,1497 >>Fly to {area:1497=Undercity}
step
    >>|cffffd100Harbinger Balthazad|r
    .goto 1458,67.01,42.74
    .accept 5094 >>Accept A Call to Arms: The Plaguelands! - |cMC_FRIENDLY_Harbinger Balthazad|r |cff9a9a9a(Harbinger Balthazad, the Trade Quarter, beside the bat master)|r
    .req nivel=50;fechada=5096+5093+5095
step
    >>|cffffd100Oran Snakewrithe|r
    >>Oran Snakewrithe stands in the Magic Quarter.
    .goto 1458,73.09,33.29
    .turnin -2782 >>Turn in Rin'ji's Secret - |cMC_FRIENDLY_Oran Snakewrithe|r
    .goto 1458,73.09,33.29
    .turnin -8273 >>Turn in Oran's Gratitude - |cMC_FRIENDLY_Oran Snakewrithe|r
step
    .se complete,2995
    >>|cffffd100Oran Snakewrithe|r
    >>Oran Snakewrithe stands in the Magic Quarter.
    .goto 1458,73.09,33.29
    .turnin -2995 >>Turn in Lines of Communication - |cMC_FRIENDLY_Oran Snakewrithe|r
step
    >>|cffffd100{zone:1458=Undercity}|r
    .goto 1458,48.89,70.94
    .accept 3568 >>Accept Seeping Corruption - |cMC_FRIENDLY_Chemist Cuely|r
    .req nivel=45
    .goto 1458,49.8,68.65
    .turnin -864 >>Turn in Return to Apothecary Zinge - |cMC_FRIENDLY_Apothecary Zinge|r
    .goto 1458,47.49,19.26 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.08,17.04 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83.3,72.3,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Leave the {zone:1458=Undercity} and ride east along the road through {zone:1420=Tirisfal Glades} to the {area:152=The Bulwark}, the Forsaken fort on the border.
    >>Equip the Argent Dawn Commission: Scourgestones only drop while you wear it.
    .goto 1420,83.04,68.88
    .turnin -5094 >>Turn in A Call to Arms: The Plaguelands!
    .goto 1420,83.04,68.88
    .accept 5096 >>Accept Scarlet Diversions
    .req nivel=50
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Collect |cMC_LOOT_Flame in a Bottle|r (1) |cff9a9a9a(Flame in a Bottle, from the Box of Incendiaries next to Derrington: Scarlet Diversions, done on the way back)|r
    .goto 1420,83.11,68.58
    .turnin -5405 >>Turn in Argent Dawn Commission
step
    >>|cffffd100Janice Felstone|r
    >>Back a few steps west to Felstone Farm, the first farm along the road; Janice Felstone waits in the house.
    .goto 1422,38.31,54.07
    .accept 5021 >>Accept Better Late Than Never - |cMC_FRIENDLY_Janice Felstone|r |cff9a9a9a(Upstairs)|r
    .req nivel=50
    .goto 1422,38.69,55.33
    .turnin -5021 >>Turn in Better Late Than Never - |cMC_FRIENDLY_Janice's Parcel|r
    .goto 1422,38.69,55.33
    .accept 5023 >>Accept Better Late Than Never - |cMC_FRIENDLY_Janice's Parcel|r
    .req nivel=50;pre=5021
    >>Keep the parcel: Royal Overseer Bauhaus is in the {zone:1458=Undercity}. The next guide starts with Mulgris Deepriver by the {area:202=Writhing Haunt}, south-east of here.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/02-felwood
#levels 53-54
#name 53-54 {zone:1447=Azshara} & {zone:1448=Felwood}
#group Magrão Community
#next P:horde/50-60/03-winterspring

step
    >>|cffffd100Mulgris Deepriver|r
    >>He camps by the {area:202=Writhing Haunt}, south-east of {area:200=Dalson's Tears}.
    .goto 1422,53.58,64.66
    .accept 4984 >>Accept The Wildlife Suffers Too - |cMC_FRIENDLY_Mulgris Deepriver|r |cff9a9a9a(Inside)|r
    .req nivel=51
step
    >>|cffffd100Diseased Wolves|r
    >>The wolves roam the fields between Andorhal, {area:200=Dalson's Tears} and the {area:202=Writhing Haunt}. Finish them on the ride back east. Careful: the biggest are 54: pull them one at a time.
    .goto 1422,50.7,63.9,40,0
    .goto 1422,51.7,60.8,40,0
    .goto 1422,51.3,57.97,26,0
    .goto 1422,46.02,59.04,37,0
    .goto 1422,42.91,56.77,23,0
    .goto 1422,45.3,48.9,40,0
    .goto 1422,44.6,46.1,40,0
    .goto 1422,47.3,47.2,40,0
    .complete -4984,1 >>Kill |cMC_ENEMY_Diseased Wolf|r
step
    >>|cffffd100{area:200=Dalson's Tears} farmhouse|r
    >>The diary lies in the farmhouse, the cabinet stands inside and the outhouse is behind it. A Wandering Skeleton carries the outhouse key; Farmer Dalson comes out when you open the outhouse and carries the cabinet key.
    .goto 1422,47.74,50.73
    .turnin -5058 >>Turn in Mrs. Dalson's Diary
    .goto 1422,47.7,49.9
    .collect 12738,1 >>Collect |cMC_LOOT_Dalson Outhouse Key|r (1)
    .goto 1422,48.1,49.7
    .collect 12739,1 >>Collect |cMC_LOOT_Dalson Cabinet Key|r (1)
    .goto 1422,47.98,49.61
    .turnin -5059 >>Turn in Locked Away
    .goto 1422,47.34,49.69
    .turnin -5060 >>Turn in Locked Away
step
    >>|cffffd100Mulgris Deepriver|r
    .goto 1422,53.56,64.51
    .turnin -4984 >>Turn in The Wildlife Suffers Too - |cMC_FRIENDLY_Mulgris Deepriver|r
    >>His next hunt, the Diseased Grizzlies (55-56), waits for the Plaguelands guide's sweep at about 55.
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83.2,68.5,20
step
    .se !onquest,5096
    .se !turnedin,5096
    >>|cffffd100High Executor Derrington|r
    >>You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
    .goto 1420,83.04,68.88
    .accept 5096 >>Accept Scarlet Diversions - |cMC_FRIENDLY_High Executor Derrington|r
    .req nivel=50
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Collect |cMC_LOOT_Flame in a Bottle|r (1) |cff9a9a9a(Flame in a Bottle, from the Box of Incendiaries next to Derrington)|r
step
    .se onquest,5096
    .se !has,12814,1
    .se !complete,5096
    >>|cffffd100Box of Incendiaries|r
    >>Scarlet Diversions needs a Flame in a Bottle to torch the command tent: take one from the Box of Incendiaries next to High Executor Derrington.
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Collect |cMC_LOOT_Flame in a Bottle|r (1) |cff9a9a9a(Flame in a Bottle, from the Box of Incendiaries)|r
step
    .se !turnedin,5096
    >>|cffffd100Scarlet forward camp|r
    >>From the {area:152=Bulwark}, follow the road east into the {zone:1422=Western Plaguelands}. The Scarlet Crusade's tents stand just past Felstone Farm, between {area:199=Felstone Field} and {area:200=Dalson's Tears}. Torch the command tent with the Flame in a Bottle and plant the Scourge banner. Careful: the Scarlets around the tents reach 54 and the Invokers cast: come in from the side nearest the command tent and leave the others be.
    .complete -5096 >>Complete Scarlet Diversions
step
    >>|cffffd100{area:152=Bulwark}|r
    >>Ride south-west past Felstone Farm and follow the road west back to the {area:152=Bulwark}.
    .goto 1420,83.11,68.58
    .turnin -5407 >>Turn in Invader's Scourgestones
    .req pronta=1
    .goto 1420,83.11,68.58
    .turnin -5408 >>Turn in Minion's Scourgestones
    .req pronta=1
    .goto 1420,83.04,68.88
    .turnin -5096 >>Turn in Scarlet Diversions - |cMC_FRIENDLY_High Executor Derrington|r
    .goto 1420,83.04,68.88
    .accept 5098 >>Accept All Along the Watchtowers - |cMC_FRIENDLY_High Executor Derrington|r
    .req nivel=50;pre=5096
    .goto 1420,83.04,68.88
    .accept 5228 >>Accept The Scourge Cauldrons - |cMC_FRIENDLY_High Executor Derrington|r
    .req nivel=50;pre=5096
    .goto 1420,82.95,71.84
    .turnin -5228 >>Turn in The Scourge Cauldrons
    .goto 1420,82.95,71.84
    .accept 5229 >>Accept Target: Felstone Field
    .req nivel=50;pre=5228
    >>Derrington's watchtowers and Vandis' cauldron are done on a later visit: keep them.
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,61.8,59.2,20
step << Paladin
    .se level,>=,54
    >>|cffffd100Paladin trainer|r
    .goto 1420,60.15,52.6 << Paladin
    .trainer >>Train your class spells |cff9a9a9a(Shari Stilwell in {zone:1420=Tirisfal Glades}; {zone:1454=Orgrimmar} has no paladin trainer)|r << Paladin
step
    >>|cffffd100Zeppelin to {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,51.5,45.6,20
step
    .se complete,4300
    >>|cffffd100Jes'rimon|r
    >>Jes'rimon takes the ravasaur claws from Un'Goro; he is in The Drag, upstairs in one of its tallest buildings.
    .goto 1454,55.49,34.12
    .turnin -4300 >>Turn in Bone-Bladed Weapons - |cMC_FRIENDLY_Jes'rimon|r
step
    >>|cffffd100Fly to {area:1237=Valormok}|r
    >>{zone:1447=Azshara} is a short flight from {zone:1454=Orgrimmar}: its quests are 51-55, at your level now.
    .fly Valormok,1237 >>Fly to {area:1237=Valormok}
step
    >>|cffffd100{area:1237=Valormok}|r
    .goto 1447,22.43,51.46
    .accept 3517 >>Accept Stealing Knowledge - |cMC_FRIENDLY_Jediga|r
    .req nivel=45
    .goto 1447,22.27,51.55
    .accept 3505 >>Accept Betrayed - |cMC_FRIENDLY_Ag'tor Bloodfist|r
    .req nivel=44
    .goto 1447,22.4,51.88
    .accept 91568 >>Accept Long Walks on the Beach - |cMC_FRIENDLY_Izvi Gildfizz|r
    .req nivel=45
    .goto 1447,22.4,51.88
    .accept 91569 >>Accept Blue Gold - |cMC_FRIENDLY_Izvi Gildfizz|r |cff9a9a9a(Izvi Gildfizz: Blue Gold, a wand from the blood elves' arcanists)|r
    .req nivel=45
step
    >>|cffffd100{area:1221=Ruins of Eldarath}: kill these as you meet them|r
    >>Ride east to the ruins on the coast. The four tablets lie among the ruins, guarded by Spitelash naga (52-55): pull them one at a time.
    .goto 1447,34.2,57.8,8,0
    .goto 1447,34.65,55.61,8,0
    .goto 1447,34.78,51.35,8,0
    .goto 1447,35.7,56.51,8,0
    .goto 1447,35.9,59,8,0
    .goto 1447,36.11,59.86,8,0
    .goto 1447,36.2,52.6,8,0
    .goto 1447,36.4,53.94,8,0
    .complete -3517,3 >>Collect |cMC_LOOT_Tablet of Markri|r (Tablet of Markri)
    .goto 1447,34.1,50.5,8,0
    .goto 1447,34.3,55.2,8,0
    .goto 1447,35.15,55.98,8,0
    .goto 1447,35.19,58.02,8,0
    .goto 1447,35.79,56.43,8,0
    .goto 1447,35.9,59,8,0
    .goto 1447,35.93,53.58,8,0
    .goto 1447,36,57.6,8,0
    .complete -3517,1 >>Collect |cMC_LOOT_Tablet of Beth'Amara|r (Tablet of Beth'Amara)
    .goto 1447,34.59,55.64,8,0
    .goto 1447,34.62,57.08,8,0
    .goto 1447,35.6,55.9,8,0
    .goto 1447,35.9,53.5,8,0
    .goto 1447,36.1,59.9,8,0
    .goto 1447,36.44,53.91,8,0
    .goto 1447,36.74,56.33,8,0
    .goto 1447,36.9,49.6,8,0
    .complete -3517,4 >>Collect |cMC_LOOT_Tablet of Sael'hai|r (Tablet of Sael'hai)
    .goto 1447,34,59.9,8,0
    .goto 1447,34.8,53.3,8,0
    .goto 1447,35.4,58.5,8,0
    .goto 1447,35.5,52.3,8,0
    .goto 1447,35.6,49.6,8,0
    .goto 1447,35.79,55.27,8,0
    .goto 1447,35.9,51.2,8,0
    .goto 1447,36,56.9,8,0
    .complete -3517,2 >>Collect |cMC_LOOT_Tablet of Jin'yael|r (Tablet of Jin'yael)
step
    >>|cffffd100Makrinni Burrowers|r
    >>Izvi Gildfizz's Treasure Trowel 3000, in your bags, digs up the Highborne Treasure Fragments: use it on the sands just east of the ruins, where the Makrinni Burrowers (50-51) dig, on the way north-east. The Burrowers and the buried caches there give fragments too.
    .goto 1447,44.08,56.25,8,0
    .goto 1447,44.2,58.01,8,0
    .goto 1447,44.25,52.88,8,0
    .goto 1447,44.69,48.85,8,0
    .goto 1447,44.78,61.9,8,0
    .goto 1447,44.87,47.33,8,0
    .goto 1447,45.47,54.03,8,0
    .goto 1447,45.55,45.45,8,0
    .complete -91568,1 >>Collect |cMC_LOOT_Highborne Treasure Fragment|r (Loose Sand)
step
    >>|cffffd100Ekkal|r
    >>On north-east across the middle of {zone:1447=Azshara}: Ekkal camps by the road.
    .goto 1447,41.9,38.87
    .accept 86746 >>Accept The Legashi Threat - |cMC_FRIENDLY_Ekkal|r |cff9a9a9a(Ekkal: The Legashi Threat, the satyrs north of the blood elves' camp)|r
step
    >>|cffffd100Kim'jael|r
    >>Ride north-east to the goblin's camp on the cliffs above the {area:1227=Bay of Storms}, just north of the blood elves.
    .goto 1447,53.37,21.8
    .accept 3601 >>Accept Kim'jael Indeed! - |cMC_FRIENDLY_Kim'jael|r
    .req nivel=47
step
    >>|cffffd100{area:1220=Thalassian Base Camp}|r
    >>The blood elves camp on the cliffs in the north-east, by the {area:1227=Bay of Storms}. Kim'jael's four pieces of equipment lie in the crates around the camp; the Blood Elf Arcanists carry Izvi Gildfizz's wand. Careful: a Blackmaw Thrall, a level 55-57 elite, stands at the west edge of the camp: work the blood elves from its east side.
    .goto 1447,55.9,27.3,40,0
    .goto 1447,57,25.9,25,0
    .goto 1447,56.3,29.8,38,0
    .goto 1447,58.3,28,25,0
    .goto 1447,58.8,29.3,40,0
    .complete -3505,1 >>Kill |cMC_ENEMY_Blood Elf Reclaimer|r
    .goto 1447,56.2,29.9
    .complete -3505,2 >>Kill |cMC_ENEMY_Blood Elf Surveyor|r
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,1 >>Collect |cMC_LOOT_Kim'Jael's Compass|r (Kim'jael's Equipment)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,2 >>Collect |cMC_LOOT_Kim'Jael's Scope|r (Kim'jael's Equipment)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,4 >>Collect |cMC_LOOT_Kim'Jael's Wizzlegoober|r (Kim'jael's Equipment)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,3 >>Collect |cMC_LOOT_Kim'Jael's Stuffed Chicken|r (Kim'jael's Equipment)
    .goto 1447,65.9,26.1,40,0
    .goto 1447,67.3,28.7,40,0
    .goto 1447,68.2,27,40,0
    .goto 1447,70,28.4,40,0
    .goto 1447,69.7,30.5,40,0
    .goto 1447,71.2,30.7,40,0
    .complete -91569,1 >>Collect |cMC_LOOT_Mana-Siphoning Wand|r (Blood Elf Arcanist) |cff9a9a9a(Mana-Siphoning Wand, from the Blood Elf Arcanists)|r
step
    >>|cffffd100Magus Rimtori's camp|r
    >>Rimtori's camp is at the east end of the base camp. Read the Kaldorei Tome of Summoning there: on Forever the Sin'dorei Tome beside it then asks for the seals of the camp's three officers.
    .goto 1447,59.53,31.47
    .complete -3505 >>Complete Betrayed
    .goto 1447,59.51,31.3
    .turnin -3505 >>Turn in Betrayed - |cMC_FRIENDLY_Kaldorei Tome of Summoning|r
    .goto 1447,59.44,31.36
    .accept 91497 >>Accept Seals of the Sin'dorei - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(Sin'dorei Tome of Summoning: Seals of the Sin'dorei)|r
    .req nivel=44;pre=3505
step
    >>|cffffd100Seals of the Sin'dorei|r
    >>Each of the camp's three officers (53) carries a seal: Lieutenant Suncrest in the middle of the camp, Ranger Lydrea at its eastern end, and Magister Hawkhelm, who walks its western half: take him on the east side of his walk, where the arrow points. Careful: the Blackmaw Thrall, a level 55-57 elite, stands at the camp's western edge, close to the far end of Hawkhelm's walk: wait for Hawkhelm to come back east.
    .goto 1447,65.1,26.7,40,0
    .goto 1447,67.01,29.42,20,0
    .complete -91497,1 >>Collect |cMC_LOOT_Seal of the Warden|r (Lieutenant Suncrest) |cff9a9a9a(Seal of the Warden, from Lieutenant Suncrest)|r
    .goto 1447,57.9,29.4,16,0
    .goto 1447,56.75,27.29,20,0
    .complete -91497,2 >>Collect |cMC_LOOT_Seal of the Warrior|r (Magister Hawkhelm) |cff9a9a9a(Seal of the Warrior, from Magister Hawkhelm)|r
    .goto 1447,69.4,30,40,0
    .goto 1447,69.7,28.2,38,0
    .goto 1447,70.8,31.1,40,0
    .goto 1447,71.4,29.4,40,0
    .complete -91497,3 >>Collect |cMC_LOOT_Seal of the Ranger|r (Ranger Lydrea) |cff9a9a9a(Seal of the Ranger, from Ranger Lydrea)|r
step
    >>|cffffd100Magus Rimtori|r
    >>Back to the Sin'dorei Tome: hand in the seals and take An Explosive Gambit, which gives you the Seals of the Sin'dorei. Rimtori does not come from the Tome: stand beside one of the camp's tall crystals and use the Seals of the Sin'dorei from your bags; its crystal explodes and draws her. Which crystal is linked to her is random: each of the other two summons a hostile infernal instead. She is level 55: start at full health.
    .goto 1447,59.44,31.36
    .turnin -91497 >>Turn in Seals of the Sin'dorei - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r
    .goto 1447,59.44,31.36
    .accept 91500 >>Accept An Explosive Gambit - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(An Explosive Gambit)|r
    .req nivel=44;pre=91497
    .goto 1447,59.51,31.37
    .complete -91500,1 >>Collect |cMC_LOOT_Head of Magus Rimtori|r (Magus Rimtori) |cff9a9a9a(Use the Seals of the Sin'dorei from your bags beside a crystal: Magus Rimtori (55) comes to the explosion and drops her head)|r
    .goto 1447,59.44,31.36
    .accept 91538 >>Accept Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(Sin'dorei Tome of Summoning: for Jediga in {area:1237=Valormok})|r
    .req nivel=44;pre=91497
step
    >>|cffffd100The Legashi satyrs|r
    >>The Legashi satyrs (51-52) hold the hills north of the blood elves' camp: Ekkal wants five of each kind. Careful: Prince Halanox (55, elite) stands among the satyrs at the north-east end of their hills, around 67,19: take the satyrs nearer the camp and leave him be.
    .goto 1447,57.69,21.6
    .complete -86746,1 >>Kill |cMC_ENEMY_Legashi Satyr|r
    .goto 1447,57.68,21.15
    .complete -86746,2 >>Kill |cMC_ENEMY_Legashi Rogue|r
    .goto 1447,57.71,21
    .complete -86746,3 >>Kill |cMC_ENEMY_Legashi Hellcaller|r
step
    >>|cffffd100Kim'jael|r
    >>Back north-west to Kim'jael.
    .goto 1447,53.37,21.8
    .turnin -3601 >>Turn in Kim'jael Indeed! - |cMC_FRIENDLY_Kim'jael|r
    .goto 1447,53.37,21.8
    .accept 5534 >>Accept Kim'jael's "Missing" Equipment - |cMC_FRIENDLY_Kim'jael|r
    .req nivel=47;pre=3601
step
    >>|cffffd100{area:1221=Ruins of Eldarath}: Some Rune|r
    >>Ride south to the northern edge of the {area:1221=Ruins of Eldarath}. The Spitelash Sirens and Myrmidons (50-52) there carry Kim'jael's rune; it doesn't drop often, so work your way along the edge until it does.
    .goto 1447,47.5,44.5
    .complete -5534,1 >>Collect |cMC_LOOT_Some Rune|r (Spitelash Siren, Spitelash Myrmidon)
step
    >>|cffffd100Kim'jael|r
    >>Back north to Kim'jael with the rune, then south-west along the road.
    .goto 1447,53.37,21.8
    .turnin -5534 >>Turn in Kim'jael's "Missing" Equipment - |cMC_FRIENDLY_Kim'jael|r
step
    >>|cffffd100Ekkal|r
    >>South-west along the road: Ekkal takes the satyrs.
    .goto 1447,41.9,38.87
    .turnin -86746 >>Turn in The Legashi Threat - |cMC_FRIENDLY_Ekkal|r
step
    >>|cffffd100Ag'tor Bloodfist|r
    >>Ride back west to {area:1237=Valormok}.
    .goto 1447,22.27,51.55
    .turnin -91500 >>Turn in An Explosive Gambit - |cMC_FRIENDLY_Ag'tor Bloodfist|r
    .goto 1447,22.27,51.55
    .accept 91531 >>Accept Revenge Exacted - |cMC_FRIENDLY_Ag'tor Bloodfist|r |cff9a9a9a(Ag'tor Bloodfist: Revenge Exacted, for Belgrom Rockmaul in {zone:1454=Orgrimmar})|r
    .req nivel=44;pre=91500
    .goto 1447,22.43,51.46
    .turnin -3517 >>Turn in Stealing Knowledge - |cMC_FRIENDLY_Jediga|r
    .goto 1447,22.43,51.46
    .turnin -91538 >>Turn in Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Jediga|r
    .goto 1447,22.43,51.46
    .accept 91547 >>Accept Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Jediga|r |cff9a9a9a(Jediga: the tome goes to Zevrost in {zone:1454=Orgrimmar})|r
    .req nivel=44;pre=91538
    .goto 1447,22.4,51.88
    .turnin -91568 >>Turn in Long Walks on the Beach - |cMC_FRIENDLY_Izvi Gildfizz|r
    .goto 1447,22.4,51.88
    .turnin -91569 >>Turn in Blue Gold - |cMC_FRIENDLY_Izvi Gildfizz|r
    .goto 1447,22.43,51.46
    .accept 3541 >>Accept Delivery to Jes'rimon - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3542 >>Accept Delivery to Andron Gant - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3561 >>Accept Delivery to Archmage Xylem - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3518 >>Accept Delivery to Magatha Grimtotem - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    >>Keep the deliveries: Jes'rimon, Belgrom Rockmaul and Zevrost are in {zone:1454=Orgrimmar} next, Magatha in {zone:1456=Thunder Bluff} and Andron Gant in the {zone:1458=Undercity} on the next guides.
step
    >>|cffffd100Sanath Lim-yo|r
    >>Ride east from {area:1237=Valormok} to Sanath's camp at the foot of the cliff and get off your mount: he teleports you up to Archmage Xylem's tower.
    .goto 1447,28.1,50.1,20
step
    >>|cffffd100Archmage Xylem|r
    >>The apprentice at the top of the tower sends you back down.
    .goto 1447,29.27,40.26
    .turnin -3561 >>Turn in Delivery to Archmage Xylem - |cMC_FRIENDLY_Archmage Xylem|r
    .goto 1447,29.27,40.26
    .accept 3565 >>Accept Xylem's Payment to Jediga - |cMC_FRIENDLY_Archmage Xylem|r
    .req nivel=45;pre=3561
step
    >>|cffffd100Jediga|r
    .goto 1447,22.43,51.46
    .turnin -3565 >>Turn in Xylem's Payment to Jediga - |cMC_FRIENDLY_Jediga|r
step
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    >>|cffffd100Belgrom Rockmaul|r
    >>Belgrom Rockmaul is in the Valley of Honor, Zevrost in the Cleft of Shadow, and Jes'rimon in The Drag, upstairs in one of its tallest buildings.
    .goto 1454,75.11,34.13
    .turnin -91531 >>Turn in Revenge Exacted - |cMC_FRIENDLY_Belgrom Rockmaul|r
    .goto 1454,48.35,45.64
    .turnin -91547 >>Turn in Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Zevrost|r
    .goto 1454,55.49,34.12
    .turnin -3541 >>Turn in Delivery to Jes'rimon - |cMC_FRIENDLY_Jes'rimon|r
    .goto 1454,55.49,34.12
    .accept 3563 >>Accept Jes'rimon's Payment to Jediga - |cMC_FRIENDLY_Jes'rimon|r |cff9a9a9a(Jes'rimon: his payment goes back to Jediga, on the flight out)|r
    .req nivel=45;pre=3541
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,54
    >>|cffffd100Class trainer|r
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Druid
    .se level,>=,54
    >>|cffffd100Druid trainer|r
    .goto 1456,76.88,27.24 << Druid
    .trainer >>Train your class spells |cff9a9a9a(Sheal Runetotem in {zone:1412=Mulgore}; {zone:1454=Orgrimmar} has no druid trainer)|r << Druid
step
    >>|cffffd100Fly to {area:1237=Valormok}|r
    >>{zone:1448=Felwood} is next: fly by way of {area:1237=Valormok}, where Jediga takes Jes'rimon's payment, then on to {area:431=Splintertree Post}.
    .fly Valormok,1237 >>Fly to {area:1237=Valormok}
step
    >>|cffffd100Jediga|r
    .goto 1447,22.43,51.46
    .turnin -3563 >>Turn in Jes'rimon's Payment to Jediga - |cMC_FRIENDLY_Jediga|r
step
    >>|cffffd100Fly to {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Fly to {area:431=Splintertree Post}
step
    >>|cffffd100{zone:1448=Felwood}|r
    .goto 1448,50.9,81.6,20
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    >>The druids' camp is just past the border.
    .goto 1448,50.87,81.6
    .accept 5156 >>Accept Verifying the Corruption - |cMC_FRIENDLY_Taronn Redfeather|r
    .req nivel=48
    .goto 1448,51.07,81.81
    .accept 86577 >>Accept A Sampling of Putrescence - |cMC_FRIENDLY_Kelek Skykeeper|r |cff9a9a9a(Kelek Skykeeper, beside Taronn Redfeather: A Sampling of Putrescence, the organs of {zone:1448=Felwood}'s bears and wolves)|r
    .req nivel=48
    .goto 1448,51.03,82.18
    .accept 5155 >>Accept Forces of Jaedenar
    .req nivel=48
    .goto 1448,50.88,84.83
    .accept 8460 >>Accept Timbermaw Ally - |cMC_FRIENDLY_Grazle|r |cff9a9a9a(Grazle, at the south edge of the camp)|r
    .req nivel=45
    .goto 1448,46.73,83.18
    .accept 4102 >>Accept Cleansing Felwood - |cMC_FRIENDLY_Maybess Riverbreeze|r |cff9a9a9a(Maybess Riverbreeze, on the west side of the camp)|r
    .req nivel=48
step
    >>|cffffd100{area:1761=Deadwood Village}|r
    >>The Deadwood furbolg village lies just south of the Sanctuary. Every Deadwood kill also raises your {area:1769=Timbermaw Hold} reputation; keep the headdress feathers.
    .goto 1448,48.7,91,40,0
    .goto 1448,49.2,88.6,35,0
    .goto 1448,48.3,93.5,40,0
    .complete -8460,1 >>Kill |cMC_ENEMY_Deadwood Warrior|r
    .goto 1448,46.4,89.6,40,0
    .goto 1448,48.3,89.2,40,0
    .goto 1448,48.5,92,40,0
    .complete -8460,3 >>Kill |cMC_ENEMY_Deadwood Gardener|r
    .goto 1448,46.3,89.4,21,0
    .goto 1448,48.3,89.5,15,0
    .goto 1448,47.4,93.4,15,0
    .goto 1448,49.2,91.7,15,0
    .complete -8460,2 >>Kill |cMC_ENEMY_Deadwood Pathfinder|r
step
    >>|cffffd100Southern {area:1763=Jaedenar}|r
    >>Follow the road north-west. The south of {area:1763=Jaedenar}, around its corrupted moonwell, is held by Shadow Council cultists, adepts, guardsmen and their hounds. Careful: the Spirit of Trey Lightforge (53, elite) haunts the west end of {area:1763=Jaedenar}, around 35,60: pull the cultists and hounds away from him.
    .goto 1448,38.7,60.8,40,0
    .goto 1448,36.5,61.9,15,0
    .goto 1448,35.1,60.3,40,0
    .complete -5155,1 >>Kill |cMC_ENEMY_Jaedenar Hound|r
    .goto 1448,38.5,60.4,40,0
    .goto 1448,36.7,61.8,40,0
    .goto 1448,38.5,57.7,15,0
    .goto 1448,35.5,59.7,40,0
    .complete -5155,2 >>Kill |cMC_ENEMY_Jaedenar Guardian|r
    .goto 1448,38.2,61.2,40,0
    .goto 1448,35.9,61.4,30,0
    .complete -5155,3 >>Kill |cMC_ENEMY_Jaedenar Adept|r
    .goto 1448,38.3,61.7,40,0
    .goto 1448,35.6,60.9,40,0
    .complete -5155,4 >>Kill |cMC_ENEMY_Jaedenar Cultist|r
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    .goto 1448,51.03,82.18
    .turnin -5155 >>Turn in Forces of Jaedenar
    .goto 1448,51.03,82.18
    .accept 5157 >>Accept Collection of the Corrupt Water
    .req nivel=48;pre=5155
    .goto 1448,50.88,84.83
    .turnin -8460 >>Turn in Timbermaw Ally - |cMC_FRIENDLY_Grazle|r
    .goto 1448,50.88,84.83
    .accept 8462 >>Accept Speak to Nafien - |cMC_FRIENDLY_Grazle|r
    .req nivel=45;pre=8460
    .goto 1448,50.88,84.83
    .turnin -8466 >>Turn in Feathers for Grazle - |cMC_FRIENDLY_Grazle|r
    .req pronta=1
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>The Horde camp just north of {area:1763=Jaedenar}.
    .goto 1448,34.4,53.92
    .fp Bloodvenom Post,48 >>Learn the flight path: Bloodvenom Post
    .goto 1448,34.71,52.72
    .accept 6162 >>Accept A Husband's Last Battle
    .req nivel=46
    .goto 1448,34.68,52.76
    .accept 4521 >>Accept Wild Guardians - |cMC_FRIENDLY_Trull Failbane|r |cff9a9a9a(Trull Failbane: the owlbeasts are in {zone:1452=Winterspring})|r
    .req nivel=52
    .goto 1448,34.22,52.29
    .accept 4505 >>Accept Well of Corruption - |cMC_FRIENDLY_Winna Hazzard|r
    .req nivel=49
step
    >>|cffffd100Statue of Malorne|r
    >>The Statue of Malorne stands just south of the vale, by the road north: its bauble starts a quest for Winna Hazzard at {area:1997=Bloodvenom Post}.
    .goto 1448,42,47.3
    .accept 86612 >>Accept Stag Lord's Bauble - |cMC_FRIENDLY_Statue of Malorne|r
    .req nivel=48
step
    >>|cffffd100Nafien|r
    >>The road ends at Nafien, outside the {area:1769=Timbermaw Hold} tunnel in the far north-east.
    .goto 1448,64.7,8.12
    .turnin -8462 >>Turn in Speak to Nafien - |cMC_FRIENDLY_Nafien|r
    .goto 1448,64.7,8.12
    .accept 8461 >>Accept Deadwood of the North - |cMC_FRIENDLY_Nafien|r
    .req nivel=45
step
    >>|cffffd100{area:1762=Felpaw Village}|r
    >>Careful: Den Watchers are level 53-54 and the Deadwood Avengers 54-55; they call nearby allies within 25 yd once below 50% health and run off for help below 15%. If one drops a Deadwood Ritual Totem (about one kill in thirty), right-click it; don't stay to farm one.
    .goto 1448,63.7,6.1,15,0
    .goto 1448,61.1,6.8,40,0
    .goto 1448,62.4,9.6,40,0
    .complete -8461,1 >>Kill |cMC_ENEMY_Deadwood Den Watcher|r
    .goto 1448,63.1,8.2,35,0
    .goto 1448,61.1,8.4,26,0
    .goto 1448,63.1,10.8,37,0
    .goto 1448,60.3,5.91,21,0
    .complete -8461,2 >>Kill |cMC_ENEMY_Deadwood Avenger|r
    .goto 1448,63,6.7,40,0
    .goto 1448,63.6,9.1,15,0
    .goto 1448,60.3,7.4,40,0
    .goto 1448,62.2,10.8,40,0
    .goto 1448,63,12.5,39,0
    .complete -8461,3 >>Kill |cMC_ENEMY_Deadwood Shaman|r
step
    >>|cffffd100Nafien|r
    .goto 1448,64.7,8.12
    .turnin -8461 >>Turn in Deadwood of the North - |cMC_FRIENDLY_Nafien|r
    .goto 1448,64.7,8.12
    .accept 8465 >>Accept Speak to Salfa - |cMC_FRIENDLY_Nafien|r
    .req nivel=45;pre=8461
    .goto 1448,64.7,8.12
    .turnin -8467 >>Turn in Feathers for Nafien - |cMC_FRIENDLY_Nafien|r
    .req pronta=1
    >>Keep Speak to Salfa for {zone:1452=Winterspring}.
step
    .se onquest,8470
    .se rep,576,4
    >>|cffffd100{area:1769=Timbermaw Hold}|r
    >>Step into the cave: Kernda stands just inside. She speaks to you only from Neutral with the Timbermaw.
    .goto 1448,65.41,2.76
    .turnin -8470 >>Turn in Deadwood Ritual Totem - |cMC_FRIENDLY_Kernda|r
    .req pronta=1
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/03-winterspring
#levels 53-54
#name 53-54 {zone:1452=Winterspring} & {zone:1448=Felwood}
#group Magrão Community
#next P:horde/50-60/04-azshara

step
    >>|cffffd100Into {zone:1452=Winterspring}|r
    .goto 1452,28,34.6,20
step
    >>|cffffd100Salfa|r
    >>Salfa stands right at the {zone:1452=Winterspring} exit of {area:1769=Timbermaw Hold}'s tunnel, where you come out.
    .goto 1452,27.71,34.48
    .turnin -8465 >>Turn in Speak to Salfa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Donova Snowden|r
    >>Ride south from the tunnel: Donova Snowden camps among the steaming pools of {area:2246=Frostfire Hot Springs}, in the west of the valley.
    .goto 1452,31.2,45.13
    .turnin -3908 >>Turn in It's a Secret to Everybody - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .accept 3909 >>Accept The Videre Elixir - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=47;pre=3908
    .goto 1452,31.2,45.13
    .accept 5082 >>Accept Threat of the Winterfall - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=52
    .goto 1452,31.2,45.13
    .turnin -980 >>Turn in The New Springs - |cMC_FRIENDLY_Donova Snowden|r
    >>The Videre Elixir comes from Gregan Brewspewer in {zone:1444=Feralas}, later in this guide. Donova Snowden's next errand, Strange Sources, is at the mouth of {area:2256=Darkwhisper Gorge} among level 59-60 elites: it waits for the last guide's {zone:1452=Winterspring} loop.
step
    >>|cffffd100{zone:1452=Winterspring}|r
    >>Ride east along the road past {area:2251=Lake Kel'Theril} to {area:2255=Everlook} first: its yeti and chimaera errands bring you about a quarter of a level, which the Frostfire furbolg camps want; Donova Snowden's camps come on the ride back west.
    .goto 1452,60.7,38.2,20
step
    >>|cffffd100{area:2255=Everlook}|r
    >>{area:2255=Everlook} is the goblin town on the east side of the valley, past the owlbeast hills.
    .goto 1452,60.43,36.31
    .fp Everlook,53 >>Learn the flight path: {area:2255=Everlook}
    >>Gregor's quests lead to other zones: keep them.
    .goto 1452,60.88,37.69
    .accept 3783 >>Accept Are We There, Yeti?
    .req nivel=52
    .goto 1452,61.3,38.9
    .accept 6029 >>Accept The Everlook Report - |cMC_FRIENDLY_Gregor Greystone|r |cff9a9a9a(Gregor Greystone, inside)|r
    .req nivel=50
    .goto 1452,61.3,38.9
    .accept 6030 >>Accept Duke Nicholas Zverenhoff - |cMC_FRIENDLY_Gregor Greystone|r
    .req nivel=50
    .goto 1452,61.56,38.57
    .turnin -4808 >>Turn in Felnok Steelspring
    .goto 1452,61.56,38.57
    .accept 4809 >>Accept Chillwind Horns
    .req nivel=50;pre=4808
step
    >>|cffffd100Ice Thistle yetis|r
    >>The yeti hills start just south-east of {area:2255=Everlook}. Every yeti drops fur. Careful: the Ice Thistle Yetis are 55-56: take the 55s one at a time, and leave the Matriarchs and Patriarchs (56-58), whose horns come on a later visit.
    .goto 1452,64.9,40.2,40,0
    .goto 1452,67.7,46.3,40,0
    .goto 1452,71.5,40.2,40,0
    .goto 1452,57.8,29,40,0
    .goto 1452,55.67,30.04,40,0
    .goto 1452,53.39,35.89,15,0
    .goto 1452,52.05,37.39,28,0
    .goto 1452,50.8,40.1,40,0
    .complete -3783,1 >>Collect |cMC_LOOT_Thick Yeti Fur|r (Ice Thistle Yeti, Rogue Ice Thistle, Ice Thistle Matriarch)
step
    >>|cffffd100Chillwind chimaeras|r
    >>The chimaeras roam the snowfields south and west of {area:2255=Everlook}. Careful: Chillwind Chimaeras are 55-57: take only the 55s, and the Fledgling Chillwinds (53-55) by {area:2251=Lake Kel'Theril}, which carry the horns too. Stay clear of {area:2245=Mazthoril}'s cave: its blue dragonkin are elite.
    .goto 1452,60.4,41.8,40,0
    .goto 1452,57.36,39.99,22,0
    .goto 1452,55.84,37.31,17,0
    .goto 1452,55.6,47.3,40,0
    .goto 1452,48.5,42.9,40,0
    .goto 1452,46.35,38.54,18,0
    .goto 1452,44.89,41.95,15,0
    .goto 1452,43.9,35.6,40,0
    .complete -4809,1 >>Collect |cMC_LOOT_Uncracked Chillwind Horn|r (Chillwind Chimaera, Fledgling Chillwind)
step
    >>|cffffd100{area:2255=Everlook}|r
    .goto 1452,60.88,37.69
    .turnin -3783 >>Turn in Are We There, Yeti?
    .goto 1452,60.88,37.69
    .accept 977 >>Accept Are We There, Yeti? |cff9a9a9a(Umi: keep it, the Pristine Yeti Horns come on the {zone:1423=Eastern Plaguelands} guide's {area:2255=Everlook} stop at about 56)|r
    .req nivel=52;pre=3783
    .goto 1452,61.56,38.57
    .turnin -4809 >>Turn in Chillwind Horns
    >>The Matriarchs and Patriarchs that carry Umi's horns are 56-58: leave them for that later stop.
step
    >>|cffffd100Raging Owlbeasts|r
    >>Ride back west: Raging Owlbeasts roam the hills north of {area:2251=Lake Kel'Theril}, by the road between {area:2255=Everlook} and {area:2246=Frostfire Hot Springs}. Careful: the biggest are level 56: pull them one at a time.
    .goto 1452,59.7,36.8,40,0
    .goto 1452,58.4,34.5,40,0
    .goto 1452,58.17,32.76,28,0
    .goto 1452,60.2,33,40,0
    .goto 1452,62.2,31.8,40,0
    .goto 1452,60.9,29.9,40,0
    .goto 1452,59.1,28,40,0
    .goto 1452,56.27,29.81,40,0
    .complete -4521,1 >>Kill |cMC_ENEMY_Raging Owlbeast|r
step
    >>|cffffd100{area:2246=Frostfire Hot Springs}: kill these as you meet them|r
    >>Pathfinders, Den Watchers and Totemics share the furbolg camps around the hot springs; Ragged Owlbeasts roam the slopes between them. Kill Totemics first. Save every Runecloth you loot for Meilosh. Careful: the Den Watchers are 55-56: pull the 55s, one at a time, and keep clear of the camps' totems.
    .goto 1452,42.4,42.8,40,0
    .goto 1452,42.2,44.4,40,0
    .goto 1452,40.8,43.1,40,0
    .goto 1452,39.23,43.13,23,0
    .goto 1452,34.7,37,40,0
    .goto 1452,33.3,37,40,0
    .goto 1452,30.9,35.7,40,0
    .complete -5082,1 >>Kill |cMC_ENEMY_Winterfall Pathfinder|r
    .goto 1452,41.4,42.7,40,0
    .goto 1452,39.9,43,40,0
    .goto 1452,39.6,44.3,40,0
    .goto 1452,32.84,36.99,40,0
    .goto 1452,30.1,36.4,40,0
    .complete -5082,3 >>Kill |cMC_ENEMY_Winterfall Totemic|r
    .goto 1452,41.6,42.6,40,0
    .goto 1452,40,43.23,40,0
    .goto 1452,32.87,36.99,40,0
    .goto 1452,30.5,36.3,40,0
    .goto 1452,66.5,34.9,40,0
    .goto 1452,67.6,35.9,40,0
    .goto 1452,68.3,34.7,40,0
    .complete -5082,2 >>Kill |cMC_ENEMY_Winterfall Den Watcher|r
    .goto 1452,44.76,42.61,40,0
    .goto 1452,45.78,46.31,18,0
    .goto 1452,48.2,46.4,40,0
    .goto 1452,49.77,40.57,32,0
    .goto 1452,51.4,38.45,16,0
    .goto 1452,54.55,37.2,18,0
    .goto 1452,47.87,35.58,39,0
    .goto 1452,45.15,38.22,40,0
    .complete -4521,2 >>Kill |cMC_ENEMY_Ragged Owlbeast|r
    .goto 1452,42.4,42.8,40,0
    .goto 1452,39.6,43.5,40,0
    .goto 1452,34.7,37,40,0
    .goto 1452,32.8,37.3,40,0
    .goto 1452,31.4,36.3,40,0
    .goto 1452,27.9,34.5,40,0
    .goto 1452,65.5,37.8,40,0
    .goto 1452,67.3,39.5,40,0
    .collect 12771,1 >>Collect |cMC_LOOT_Empty Firewater Flask|r (1) |cff9a9a9a(Empty Firewater Flask: about one Winterfall furbolg in ten carries one; keep killing them until it drops)|r
    .accept 5083 >>Accept Winterfall Firewater
    .req nivel=52;item=12771
step
    >>|cffffd100Donova Snowden|r
    .goto 1452,31.2,45.13
    .turnin -5082 >>Turn in Threat of the Winterfall - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .turnin -5083 >>Turn in Winterfall Firewater - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .accept 5084 >>Accept Falling to Corruption - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=52;pre=5083
    >>Falling to Corruption is turned in at the Deadwood Cauldron in {zone:1448=Felwood}, on a later trip.
step
    >>|cffffd100Fly to {area:431=Splintertree Post}|r
    >>{zone:1448=Felwood}'s southern hand-ins are next: ride back east to {area:2255=Everlook}'s flight master, fly to {area:431=Splintertree Post} (by way of {area:1237=Valormok}) and ride north into {zone:1448=Felwood}, so the forest is ridden once, south to north.
    .fly Splintertree Post,431 >>Fly to {area:431=Splintertree Post}
step
    >>|cffffd100Overlord Ror|r
    >>Ride north-west along the road into {zone:1448=Felwood}. Ror stands at the far south end of {area:1761=Deadwood Village}, just inside the border.
    .goto 1448,48.2,94.3
    .complete -6162,1 >>Collect |cMC_LOOT_Overlord Ror's Claw|r (Overlord Ror)
step
    .se complete,5156
    >>|cffffd100Taronn Redfeather|r
    >>North to the druids' camp.
    .goto 1448,50.87,81.6
    .turnin -5156 >>Turn in Verifying the Corruption - |cMC_FRIENDLY_Taronn Redfeather|r
step
    .se complete,5157
    >>|cffffd100Greta Mosshoof|r
    .goto 1448,51.03,82.18
    .turnin -5157 >>Turn in Collection of the Corrupt Water - |cMC_FRIENDLY_Greta Mosshoof|r
step
    .se complete,4102
    >>|cffffd100Maybess Riverbreeze|r
    .goto 1448,46.73,83.18
    .turnin -4102 >>Turn in Cleansing Felwood - |cMC_FRIENDLY_Maybess Riverbreeze|r
step
    .se complete,86577
    >>|cffffd100Kelek Skykeeper|r
    .goto 1448,51.07,81.81
    .turnin -86577 >>Turn in A Sampling of Putrescence - |cMC_FRIENDLY_Kelek Skykeeper|r
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    >>North to the druids' camp.
    .goto 1448,51.03,82.18
    .accept 5158 >>Accept Seeking Spiritual Aid - |cMC_FRIENDLY_Greta Mosshoof|r
    .req nivel=48;pre=5157
    >>Keep Seeking Spiritual Aid: Islen Waterseer is by {area:392=Ratchet}, on the next guide.
step
    >>|cffffd100The Jadefire moonwell|r
    >>Ride north-west past {area:1763=Jaedenar} to the corrupted moonwell of the Jadefire satyrs and fill Winna Hazzard's flasket there.
    .goto 1448,32.3,66.6
    .complete -4505,1 >>Use |cMC_LOOT_Hardened Flasket|r
    .use 12566
    .goto 1448,32.3,66.6
    .complete -4505,1 >>Collect |cMC_LOOT_Filled Flasket|r (Moonwell)
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>North up the road to {area:1997=Bloodvenom Post}.
    .goto 1448,34.71,52.72
    .turnin -6162 >>Turn in A Husband's Last Battle
    .goto 1448,34.22,52.29
    .turnin -4505 >>Turn in Well of Corruption - |cMC_FRIENDLY_Winna Hazzard|r
    .goto 1448,34.22,52.29
    .turnin -86612 >>Turn in Stag Lord's Bauble - |cMC_FRIENDLY_Winna Hazzard|r
    .goto 1448,34.22,52.29
    .accept 4506 >>Accept Corrupted Sabers - |cMC_FRIENDLY_Winna Hazzard|r
    .req nivel=49;pre=4505
    .goto 1448,34.68,52.76
    .turnin -4521 >>Turn in Wild Guardians - |cMC_FRIENDLY_Trull Failbane|r
    .goto 1448,34.68,52.76
    .accept 4741 >>Accept Wild Guardians - |cMC_FRIENDLY_Trull Failbane|r
    .req nivel=52;pre=4521
    >>Trull Failbane's Moontouched Owlbeasts are 57-58, in {zone:1452=Winterspring}: keep it for the {zone:1423=Eastern Plaguelands} guide's {zone:1452=Winterspring} stop.
step
    >>|cffffd100Winna Hazzard's kitten|r
    >>Take the kitten back to the Jadefire moonwell and release it there with Winna's Kitten Carrier; once it has turned into a Corrupted Saber, bring it back to Winna Hazzard and click on it to hand it over.
    .goto 1448,32.3,66.6
    .complete -4506,1 >>Use |cMC_LOOT_Winna's Kitten Carrier|r |cff9a9a9a(Winna's Kitten Carrier, at the Jadefire moonwell)|r
    .use 12565
    .goto 1448,34.26,52.32
    .complete -4506 >>Complete Corrupted Sabers |cff9a9a9a(Bring the Corrupted Saber to Winna Hazzard at {area:1997=Bloodvenom Post} and click on it to hand it over.)|r
step
    >>|cffffd100Winna Hazzard|r
    .goto 1448,34.22,52.29
    .turnin -4506 >>Turn in Corrupted Sabers - |cMC_FRIENDLY_Winna Hazzard|r
step
    >>|cffffd100Fly to {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Fly to {area:1099=Camp Mojache}
step
    .se complete,4120
    >>|cffffd100Talo Thornhoof|r
    .goto 1444,76.11,43.7
    .turnin -4120 >>Turn in The Strength of Corruption - |cMC_FRIENDLY_Talo Thornhoof|r
step
    .se onquest,3909
    >>|cffffd100Evoroot|r
    >>The Evoroot grows inside a ruined building north of Gregan Brewspewer's camp, east of the harpies' {area:1114=Ruins of Ravenwind}: climb in through the broken part of its wall. Or the front door: Miblon Snarltooth guards it, and the Bait Gregan sells draws him off when you use it beside him. Half the players in our recordings went in that way, half through the wall.
    .goto 1444,44.5,10.2
    .collect 11242,1 >>Collect |cMC_LOOT_Evoroot|r (1)
step
    .se has,11242,1
    >>|cffffd100The Videre Elixir|r
    >>Back south to Gregan Brewspewer. Keep the elixir and don't drink it yet: it kills you, and that is how you meet Gaeriyan by {area:976=Gadgetzan} later.
    .goto 1444,45.06,25.51
    .turnin -4041 >>Turn in The Videre Elixir - |cMC_FRIENDLY_Gregan Brewspewer|r
step
    >>|cffffd100{zone:1443=Desolace}|r
    .goto 1443,21.6,74,20
step
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step
    >>|cffffd100Bluff Runner Windstrider|r
    >>Bluff Runner Windstrider and Rumstag Proudstrider stand on the central rise, not on {area:1641=Hunter Rise}. Each of Rumstag's donations takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest.
    .goto 1456,45.95,56.39
    .accept 1000 >>Accept The New Frontier - |cMC_FRIENDLY_Bluff Runner Windstrider|r
    .req nivel=54;fechada=1004+1018
    .goto 1456,43.23,43.24
    .turnin -7820 >>Turn in A Donation of Wool - |cMC_FRIENDLY_Rumstag Proudstrider|r
    .req pronta=1
    .goto 1456,43.23,43.24
    .turnin -7821 >>Turn in A Donation of Silk - |cMC_FRIENDLY_Rumstag Proudstrider|r
    .req pronta=1
    .goto 1456,43.23,43.24
    .turnin -7822 >>Turn in A Donation of Mageweave - |cMC_FRIENDLY_Rumstag Proudstrider|r
    .req pronta=1
step
    .se complete,3761
    >>|cffffd100Ghede|r
    >>Ghede stands on {area:1639=Elder Rise}.
    .goto 1456,77.13,22.4
    .turnin -3761 >>Turn in Un'Goro Soil - |cMC_FRIENDLY_Ghede|r
step
    >>|cffffd100{area:1639=Elder Rise}|r
    .goto 1456,78.46,28.19
    .accept 3782 >>Accept Morrowgrain Research
    .req nivel=47;pre=3761
    .goto 1456,78.46,28.19
    .turnin -1000 >>Turn in The New Frontier
    .goto 1456,78.46,28.19
    .accept 1123 >>Accept Rabine Saturna
    .req nivel=54;pre=1000+1004+1018
    .goto 1456,76.88,27.24 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Train your class spells |cff9a9a9a(Turak Runetotem on {area:1639=Elder Rise}; Alodan the Hopeful)|r << Paladin/Druid
    >>Rabine Saturna waits in {zone:1450=Moonglade}: keep it for later.
step
    >>|cffffd100Bashana Runetotem|r
    >>Hand Bashana Runetotem the Seed Voucher for her packets of Tharlendris Seeds. Morrowgrain Research gives you the Evergreen Pouch: use it with a seed packet and two Un'Goro Soil in your bags to grow a random herb, sometimes Morrowgrain, once every ten minutes. She wants ten, so the quest is optional: take it if you have spare Un'Goro Soil and want to keep growing it over the next guides.
    .goto 1456,71.09,33.82
    .turnin -3782 >>Turn in Morrowgrain Research - |cMC_FRIENDLY_Bashana Runetotem|r
    .goto 1456,71.09,33.82
    .turnin -3786 >>Turn in Morrowgrain Research - |cMC_FRIENDLY_Bashana Runetotem|r
    .req pronta=1
step
    .se has,11040,10
    >>|cffffd100Bashana Runetotem|r
    .goto 1456,71.09,33.82
    .turnin -3804 >>Turn in Morrowgrain to Thunder Bluff - |cMC_FRIENDLY_Bashana Runetotem|r
step
    .se onquest,3518
    >>|cffffd100Magatha Grimtotem|r
    >>Magatha Grimtotem stands on {area:1639=Elder Rise}.
    .goto 1456,70.19,31.09
    .turnin -3518 >>Turn in Delivery to Magatha Grimtotem - |cMC_FRIENDLY_Magatha Grimtotem|r
    >>Magatha Grimtotem's payment goes back to Jediga in {zone:1447=Azshara}, which the route doesn't pass again: leave it.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/04-azshara
#levels 54-55
#name 54-55 {zone:1413=The Barrens} & {zone:1422=Western Plaguelands}
#group Magrão Community
#next P:horde/50-60/05-eastern-plaguelands

step
    >>|cffffd100Fly to {area:392=Ratchet}|r
    .fly Ratchet,392 >>Fly to {area:392=Ratchet}
step
    >>|cffffd100Liv Rizzlefix|r
    >>Liv's workshop is at the north end of {area:392=Ratchet}'s docks; Marvon's Chest stands inside it.
    .goto 1413,62.44,38.74
    .turnin -4147 >>Turn in Marvon's Workshop - |cMC_FRIENDLY_Liv Rizzlefix|r
step
    >>|cffffd100Islen Waterseer|r
    >>Islen Waterseer camps on the shore just south of {area:392=Ratchet}, at the water's edge.
    .goto 1413,65.77,43.76
    .turnin -5158 >>Turn in Seeking Spiritual Aid - |cMC_FRIENDLY_Islen Waterseer|r
    .goto 1413,65.77,43.76
    .accept 5159 >>Accept Cleansed Water Returns to Felwood - |cMC_FRIENDLY_Islen Waterseer|r
    .req nivel=48;pre=5158
    >>Cleansed Water goes to the {area:2479=Emerald Sanctuary} in {zone:1448=Felwood}: keep it for later.
step
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step
    .se complete,4300
    >>|cffffd100Jes'rimon|r
    .goto 1454,55.52,33.98
    .turnin -4300 >>Turn in Bone-Bladed Weapons - |cMC_FRIENDLY_Jes'rimon|r
step
    >>|cffffd100{area:1637=Orgrimmar}|r
    .goto 1454,54.06,68.16
    .home 1637 >>Set your Hearthstone: {area:1637=Orgrimmar}
    .goto 1454,47.77,65.91
    .accept 8276 >>Accept Taking Back Silithus - |cMC_FRIENDLY_Cenarion Emissary Blackhoof|r |cff9a9a9a(Cenarion Emissary Blackhoof, Valley of Strength: keep it for {zone:1451=Silithus})|r
    .req nivel=54;fechada=8280+8275
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,32
    >>|cffffd100Zilzibin Drumlore|r
    >>Zilzibin Drumlore works in the Drag.
    .goto 1454,56.26,46.8
    .turnin -32 >>Turn in Rise of the Silithid - |cMC_FRIENDLY_Zilzibin Drumlore|r
step
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Drumlore|r
    >>Only if March of the Silithid isn't done yet: Zilzibin Drumlore works in the Drag. Pestlezugg takes it in {area:976=Gadgetzan} on the {zone:1451=Silithus} guide's first stop, after {zone:2482=Mount Hyjal}.
    .goto 1454,56.26,46.8
    .accept 4494 >>Accept March of the Silithid - |cMC_FRIENDLY_Zilzibin Drumlore|r
    .req nivel=50;pre=32+7732
step
    >>|cffffd100Vehena|r
    >>In the Valley of Spirits. Each donation takes sixty Wool, Silk or Mageweave from your bags: hand in what you carry, skip the rest.
    .goto 1454,37.93,87.43
    .turnin -7833 >>Turn in A Donation of Wool - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
    .goto 1454,37.93,87.43
    .turnin -7834 >>Turn in A Donation of Silk - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
    .goto 1454,37.93,87.43
    .turnin -7835 >>Turn in A Donation of Mageweave - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
step
    >>|cffffd100Rashona Straglash|r
    >>In the Valley of Honor.
    .goto 1454,63.29,51.12
    .turnin -7826 >>Turn in A Donation of Wool - |cMC_FRIENDLY_Rashona Straglash|r
    .req pronta=1
    .goto 1454,63.29,51.12
    .turnin -7827 >>Turn in A Donation of Silk - |cMC_FRIENDLY_Rashona Straglash|r
    .req pronta=1
    .goto 1454,63.29,51.12
    .turnin -7831 >>Turn in A Donation of Mageweave - |cMC_FRIENDLY_Rashona Straglash|r
    .req pronta=1
    >>Both Runecloth donations are handed in later in the route: save sixty Runecloth for each if you want them.
step << Paladin
    .se level,>=,56
    >>|cffffd100Paladin trainer|r
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Train your class spells |cff9a9a9a(Alodan the Hopeful in {zone:1456=Thunder Bluff}; {zone:1454=Orgrimmar} has no paladin trainer)|r << Paladin
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,56
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Fly to {zone:1454=Orgrimmar} and train.
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    >>|cffffd100Into {zone:1411=Durotar}|r
    .goto 1411,45.5,12.3,20
step
    >>|cffffd100Zeppelin to {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step
    .se complete,3568
    >>|cffffd100Chemist Cuely|r
    >>Chemist Cuely works in the Apothecarium.
    .goto 1458,48.68,71.45
    .turnin -3568 >>Turn in Seeping Corruption - |cMC_FRIENDLY_Chemist Cuely|r
step
    >>|cffffd100Chemist Cuely|r
    >>Chemist Cuely and Thersa Windsong work in the Apothecarium.
    .goto 1458,48.6,71.38
    .accept 3569 >>Accept Seeping Corruption - |cMC_FRIENDLY_Chemist Cuely|r
    .req nivel=45;pre=3568
    .goto 1458,49.04,70.8
    .turnin -3569 >>Turn in Seeping Corruption - |cMC_FRIENDLY_Thersa Windsong|r
    .goto 1458,48.89,70.94
    .turnin -3570 >>Turn in Seeping Corruption - |cMC_FRIENDLY_Chemist Cuely|r
step
    >>|cffffd100Andron Gant|r
    >>Andron Gant stands just outside the Apothecarium, on the way to the Royal Quarter.
    .goto 1458,54.6,75.73
    .turnin -3542 >>Turn in Delivery to Andron Gant - |cMC_FRIENDLY_Andron Gant|r
step
    >>|cffffd100The Undercity|r
    >>Lady Sylvanas holds the Royal Quarter.
    .goto 1458,58.05,91.79
    .accept 5961 >>Accept The Champion of the Banshee Queen
    .req nivel=54
step
    >>|cffffd100Royal Quarter|r
    >>Royal Overseer Bauhaus keeps the census in the Trade Quarter, beside the guild and tabard registrars near the bank.
    .goto 1458,69.49,43.78
    .turnin -5023 >>Turn in Better Late Than Never - |cMC_FRIENDLY_Royal Overseer Bauhaus|r
step
    .se available,5049,50,5023,,
    >>|cffffd100Royal Overseer Bauhaus|r
    .goto 1458,69.49,43.78
    .accept 5049 >>Accept The Jeremiah Blues - |cMC_FRIENDLY_Royal Overseer Bauhaus|r
    .req nivel=50;pre=5023
step
    .se onquest,5049
    >>|cffffd100Jeremiah Payson|r
    .goto 1458,67.65,43.66
    .turnin -5049 >>Turn in The Jeremiah Blues - |cMC_FRIENDLY_Jeremiah Payson|r
step
    .se available,5050,50,5048+5049,,
    >>|cffffd100Jeremiah Payson|r
    .goto 1458,67.65,43.66
    .accept 5050 >>Accept Good Luck Charm - |cMC_FRIENDLY_Jeremiah Payson|r
    .req nivel=50;pre=5048+5049
    >>Good Luck Charm goes back to Janice Felstone in the {zone:1422=Western Plaguelands}: keep it.
step
    >>|cffffd100Royal Quarter|r
    .goto 1458,73.04,33.32
    .turnin -79095 >>Turn in The Apothecary's Metaphysical Primer
    .req pronta=1
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Ride east out of the {zone:1458=Undercity} along the road; the {area:152=The Bulwark} guards the way into the {zone:1422=Western Plaguelands}.
    .goto 1420,83.11,68.58
    .turnin -6029 >>Turn in The Everlook Report
    .goto 1420,83.18,72.33
    .accept 5901 >>Accept A Plague Upon Thee - |cMC_FRIENDLY_Mickey Levine|r |cff9a9a9a(Mickey Levine: the termites are in {area:2627=Terrordale}, on the next guide)|r
    .req nivel=48
step
    >>|cffffd100{zone:1422=Western Plaguelands}|r
    .goto 1422,36.9,57.4,20
step
    >>|cffffd100{area:199=Felstone Field}|r
    >>Janice Felstone's farm is the first one east of the {area:152=The Bulwark}. Cauldron Lord Bilemaw guards the cauldron in the field. Careful: one or two undead usually fight alongside him, and more cauldron lords can attack after you use the cauldron.
    .goto 1422,36.9,57.4
    .complete -5229,1 >>Collect |cMC_LOOT_Felstone Field Cauldron Key|r (Cauldron Lord Bilemaw)
    .goto 1422,37.3,57.22
    .turnin -5229 >>Turn in Target: Felstone Field
    .goto 1422,37.3,57.22
    .accept 5230 >>Accept Return to the Bulwark
    .req nivel=50;pre=5229
step
    .se onquest,5050
    >>|cffffd100Janice Felstone|r
    .goto 1422,38.31,54.07
    .turnin -5050 >>Turn in Good Luck Charm - |cMC_FRIENDLY_Janice Felstone|r
step
    .se available,5051,50,5050,,
    >>|cffffd100Janice Felstone|r
    .goto 1422,38.31,54.07
    .accept 5051 >>Accept Two Halves Become One - |cMC_FRIENDLY_Janice Felstone|r |cff9a9a9a(Upstairs)|r
    .req nivel=50;pre=5050
step
    .se onquest,5051
    >>|cffffd100Good Luck Other-Half-Charm|r
    >>Jabbering Ghouls on Felstone Farm carry the Good Luck Other-Half-Charm: kill them until one drops it, then right-click the halves in your bags to join them into the Good Luck Charm, and take it to Janice Felstone upstairs.
    .goto 1422,38.4,55.4
    .collect 12722,1 >>Collect |cMC_LOOT_Good Luck Other-Half-Charm|r (1)
    .complete -5051 >>Complete Two Halves Become One
    .goto 1422,38.31,54.07
    .turnin -5051 >>Turn in Two Halves Become One - |cMC_FRIENDLY_Janice Felstone|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/05-eastern-plaguelands
#levels 55-56
#name 55-56 Western & {zone:1423=Eastern Plaguelands} & {zone:1448=Felwood}
#group Magrão Community
#next P:50-60/mount-hyjal

step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Back west along the road from {area:199=Felstone Field} to the {area:152=The Bulwark}: Shadow Priestess Vandis takes the cauldron's report.
    .goto 1420,82.95,71.84
    .turnin -5230 >>Turn in Return to the Bulwark - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .goto 1420,82.95,71.84
    .accept 5231 >>Accept Target: Dalson's Tears - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .req nivel=50;pre=5230
    .goto 1420,83.18,72.33
    .accept 5901 >>Accept A Plague Upon Thee - |cMC_FRIENDLY_Mickey Levine|r |cff9a9a9a(Mickey Levine: his termites are in {area:2627=Terrordale}, later in this guide)|r
    .req nivel=48
step
    >>|cffffd100{area:200=Dalson's Tears}|r
    >>East along the road past {area:199=Felstone Field}, Cauldron Lord Malvinious guards the cauldron at {area:200=Dalson's Tears}: kill him for the key, then use the cauldron.
    .goto 1422,46.11,52.61
    .complete -5231,1 >>Collect |cMC_LOOT_Dalson's Tears Cauldron Key|r (Cauldron Lord Malvinious)
    .goto 1422,46.02,51.95
    .turnin -5231 >>Turn in Target: Dalson's Tears
step
    >>|cffffd100Return to the Bulwark|r
    .goto 1422,46.02,51.95
    .accept 5232 >>Accept Return to the Bulwark
    .req nivel=50;pre=5231
step
    >>|cffffd100Andorhal watchtowers and silos|r
    >>Ride south-west into Andorhal. Chromie waits in the ruined inn on the west side of town. Stand in the doorway of each of the four towers with the Beacon Torch to mark it; keep to the edges of town. Use the Temporal Displacer by each grain silo on the north side of town, one silo after another, to bring out Temporal Parasites (55-57): fight them one at a time and let the biggest go.
    .goto 1422,39.42,66.82
    .accept 4971 >>Accept A Matter of Time - |cMC_FRIENDLY_Chromie|r |cff9a9a9a(Chromie, upstairs)|r
    .req nivel=53
    .goto 1422,42.3,66.2
    .complete -5098,2 >>Use |cMC_LOOT_Beacon Torch|r
    .use 12815
    .goto 1422,42.33,66.24
    .complete -5098,2 >>Kill |cMC_ENEMY_Andorhal Tower Two|r
    .goto 1422,45.15,62.28,8,0
    .goto 1422,46.38,62.33,8,0
    .goto 1422,47.83,63.45,8,0
    .goto 1422,48.45,62.81,8,0
    .complete -4971,1 >>Use |cMC_LOOT_Temporal Displacer|r
    .use 12627
    .goto 1422,45.15,62.28,8,0
    .goto 1422,46.38,62.33,8,0
    .goto 1422,47.83,63.45,8,0
    .goto 1422,48.45,62.81,8,0
    .complete -4971,1 >>Kill |cMC_ENEMY_Temporal Parasite|r
    .goto 1422,44.3,63.25
    .complete -5098,3 >>Kill |cMC_ENEMY_Andorhal Tower Three|r
    .goto 1422,46.62,71.05
    .complete -5098,4 >>Kill |cMC_ENEMY_Andorhal Tower Four|r
    .goto 1422,40.05,71.6
    .complete -5098,1 >>Kill |cMC_ENEMY_Andorhal Tower One|r
step
    >>|cffffd100Chromie|r
    .goto 1422,39.42,66.82
    .turnin -4971 >>Turn in A Matter of Time - |cMC_FRIENDLY_Chromie|r
    .goto 1422,39.42,66.82
    .accept 4972 >>Accept Counting Out Time - |cMC_FRIENDLY_Chromie|r
    .req nivel=53;pre=4971
step
    >>|cffffd100Counting Out Time|r
    >>The lockboxes sit in Andorhal's ruined houses around Chromie's inn. Careful: Ghouls and skeletons usually stand next to the boxes and attack when you come close. Searing ghouls also hurt anyone nearby and will break stealth. A Flesh Golem, a level 56-57 elite, stands among the houses just east of the inn: take the boxes on the west side first and keep clear of it.
    .goto 1422,38.27,69.63,8,0
    .goto 1422,38.82,68.1,8,0
    .goto 1422,40.2,68.05,8,0
    .goto 1422,40.23,66.56,8,0
    .goto 1422,40.75,67.12,8,0
    .goto 1422,41.27,69.78,8,0
    .goto 1422,41.75,73.39,8,0
    .goto 1422,41.88,72.3,8,0
    .complete -4972,1 >>Collect |cMC_LOOT_Andorhal Watch|r (Small Lockbox)
step
    >>|cffffd100Chromie|r
    .goto 1422,39.42,66.82
    .turnin -4972 >>Turn in Counting Out Time - |cMC_FRIENDLY_Chromie|r
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>West to the {area:152=The Bulwark}.
    .goto 1420,82.95,71.84
    .turnin -5232 >>Turn in Return to the Bulwark - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .goto 1420,82.95,71.84
    .accept 5233 >>Accept Target: Writhing Haunt - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .req nivel=50;pre=5232
    .goto 1420,83.04,68.88
    .turnin -5098 >>Turn in All Along the Watchtowers - |cMC_FRIENDLY_High Executor Derrington|r
step
    .se level,>=,55
    >>|cffffd100Apothecary Dithers|r
    >>Derrington's Scholomance is offered from level 55: still under 55 here, the next {area:152=The Bulwark} stop offers it again.
    .goto 1420,83.04,68.88
    .accept 838 >>Accept Scholomance - |cMC_FRIENDLY_High Executor Derrington|r
    .req nivel=55;pre=5098
    .goto 1420,83.18,69.27
    .turnin -838 >>Turn in Scholomance - |cMC_FRIENDLY_Apothecary Dithers|r
    .goto 1420,83.18,69.27
    .accept 964 >>Accept Skeletal Fragments - |cMC_FRIENDLY_Apothecary Dithers|r
    .req nivel=55;pre=838
step
    .se onquest,964
    >>|cffffd100Skeletal Fragments|r
    >>The skeletons on the fields east of the {area:152=The Bulwark} drop the fragments: take them on the ride east.
    .goto 1422,37.4,55.1
    .complete -964,1 >>Collect |cMC_LOOT_Skeletal Fragments|r
step
    >>|cffffd100Target: Writhing Haunt|r
    >>East past {area:200=Dalson's Tears} to the {area:202=Writhing Haunt}: Cauldron Lord Razarch guards its cauldron.
    .goto 1422,52.9,66.1
    .complete -5233,1 >>Collect |cMC_LOOT_Writhing Haunt Cauldron Key|r (Cauldron Lord Razarch)
    .goto 1422,52.84,65.83
    .turnin -5233 >>Turn in Target: Writhing Haunt
    .goto 1422,52.84,65.83
    .accept 5234 >>Accept Return to the Bulwark |cff9a9a9a(from the cauldron, for Shadow Priestess Vandis at the {area:152=The Bulwark}: on the way back west, after the {zone:1423=Eastern Plaguelands})|r
    .req nivel=50;pre=5233
step
    .se !onquest,4984
    .se !turnedin,4984
    >>|cffffd100Mulgris Deepriver|r
    >>You missed this on the route's earlier visit here: it comes first now. It is quick and opens the quests after it.
    .goto 1422,53.6,64.81
    .accept 4984 >>Accept The Wildlife Suffers Too - |cMC_FRIENDLY_Mulgris Deepriver|r |cff9a9a9a(Inside)|r
    .req nivel=51
step
    .se !turnedin,4984
    >>|cffffd100{area:202=Writhing Haunt}|r
    .goto 1422,50.7,63.9,40,0
    .goto 1422,51.7,60.8,40,0
    .goto 1422,51.3,57.97,26,0
    .goto 1422,46.02,59.04,37,0
    .goto 1422,42.91,56.77,23,0
    .goto 1422,45.3,48.9,40,0
    .goto 1422,44.6,46.1,40,0
    .goto 1422,47.3,47.2,40,0
    .complete -4984,1 >>Kill |cMC_ENEMY_Diseased Wolf|r
step
    .se !turnedin,4984
    >>|cffffd100Mulgris Deepriver|r
    .goto 1422,53.56,64.51
    .turnin -4984 >>Turn in The Wildlife Suffers Too - |cMC_FRIENDLY_Mulgris Deepriver|r
step
    >>|cffffd100Mulgris Deepriver|r
    >>Mulgris Deepriver waits inside the farmhouse at the {area:202=Writhing Haunt}, by the cauldron; his bears roam the hills north and east of it, towards the {zone:1423=Eastern Plaguelands}.
    .goto 1422,53.56,64.51
    .accept 4985 >>Accept The Wildlife Suffers Too - |cMC_FRIENDLY_Mulgris Deepriver|r |cff9a9a9a(Inside)|r
    .req nivel=51;pre=4984
step
    >>|cffffd100Diseased Grizzlies|r
    >>Careful: the grizzlies are 55-56: pull them one at a time.
    .goto 1422,55.5,64.1,40,0
    .goto 1422,54.2,61.8,40,0
    .goto 1422,53,59.2,40,0
    .goto 1422,52.2,54.3,40,0
    .goto 1422,53.5,50.2,40,0
    .goto 1422,55.9,50.6,40,0
    .goto 1422,56.5,53,40,0
    .goto 1422,60,53.9,40,0
    .complete -4985,1 >>Kill |cMC_ENEMY_Diseased Grizzly|r
step
    >>|cffffd100Mulgris Deepriver|r
    .goto 1422,53.6,64.81
    .turnin -4985 >>Turn in The Wildlife Suffers Too - |cMC_FRIENDLY_Mulgris Deepriver|r
step
    >>|cffffd100Into {zone:1423=Eastern Plaguelands}|r
    .goto 1423,8.8,66.2,20
step
    >>|cffffd100Tirion Fordring|r
    >>Ride east along the road into the {zone:1423=Eastern Plaguelands}. Tirion Fordring lives in a small house by the {area:2619=Thondroril River}, just north of the road at the border; his three hunts are on this guide's ground.
    .goto 1423,5.04,35.71
    .accept 5542 >>Accept Demon Dogs - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52
    .goto 1423,5.04,35.71
    .accept 5543 >>Accept Blood Tinged Skies - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52
    .goto 1423,5.04,35.71
    .accept 5544 >>Accept Carrion Grubbage - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}|r
    .goto 1423,71,52,20
step
    >>|cffffd100{area:2268=Light's Hope Chapel}|r
    >>Follow the road east from the {zone:1422=Western Plaguelands}, over the river and across the whole {zone:1423=Eastern Plaguelands}, to the Argent Dawn's chapel in the far east.
    .goto 1423,70.46,47.63
    .fp Light's Hope Chapel,68 >>Learn the flight path: {area:2268=Light's Hope Chapel}
    .goto 1423,71.8,48.52 << Mage
    .home 2268 >>Set your Hearthstone: {area:2268=Light's Hope Chapel} << Mage
    .goto 1423,69.94,53.52
    .accept 6021 >>Accept Zaeldarr the Outcast - |cMC_FRIENDLY_Caretaker Alen|r
    .req nivel=50
    .goto 1423,71.54,49.96
    .turnin -6030 >>Turn in Duke Nicholas Zverenhoff
step
    >>|cffffd100Pamela Redpath|r
    >>Pamela Redpath's ghost stands in the ruins of {area:2262=Darrowshire}, in the south-west.
    .goto 1423,31.09,77.99
    .accept 5149 >>Accept Pamela's Doll - |cMC_FRIENDLY_Pamela Redpath|r
    .req nivel=50
step
    >>|cffffd100Pamela's Doll|r
    >>The doll's head and its two sides lie in the houses around Pamela Redpath; join them from your bags.
    .goto 1423,32.58,79.56,8,0
    .goto 1423,33.95,77.35,8,0
    .goto 1423,33.96,79.47,8,0
    .collect 12886,1 >>Collect |cMC_LOOT_Pamela's Doll's Head|r (1) |cff9a9a9a(Inside)|r
    .goto 1423,32.72,79.12,8,0
    .goto 1423,33.89,79.61,8,0
    .goto 1423,33.95,77.35,8,0
    .collect 12887,1 >>Collect |cMC_LOOT_Pamela's Doll's Left Side|r (1)
    .goto 1423,32.62,79.57,8,0
    .goto 1423,33.05,79.65,8,0
    .goto 1423,33.88,77.39,8,0
    .goto 1423,33.89,79.51,8,0
    .collect 12888,1 >>Collect |cMC_LOOT_Pamela's Doll's Right Side|r (1) |cff9a9a9a(Inside)|r
    .goto 1423,38.5,91.4
    .complete -5149,1 >>Collect |cMC_LOOT_Pamela's Doll|r
step
    >>|cffffd100Pamela Redpath|r
    .goto 1423,31.09,77.99
    .turnin -5149 >>Turn in Pamela's Doll - |cMC_FRIENDLY_Pamela Redpath|r
    .goto 1423,31.09,77.99
    .accept 5152 >>Accept Auntie Marlene - |cMC_FRIENDLY_Pamela Redpath|r
    .req nivel=50;pre=5149
    .goto 1423,31.09,77.99
    .accept 5241 >>Accept Uncle Carlin - |cMC_FRIENDLY_Pamela Redpath|r |cff9a9a9a(a message for Carlin Redpath at {area:2268=Light's Hope Chapel})|r
    .req nivel=50;pre=5149;fechada=5211
    >>Keep Auntie Marlene: Marlene Redpath lives at {area:197=Sorrow Hill} in the {zone:1422=Western Plaguelands}.
step
    >>|cffffd100Zaeldarr the Outcast|r
    >>Zaeldarr lurks just west of {area:2262=Darrowshire}.
    .goto 1423,23.07,72.63
    .complete -6021,1 >>Collect |cMC_LOOT_Zaeldarr's Head|r (Zaeldarr the Outcast) |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Back to {area:2268=Light's Hope Chapel}|r
    .goto 1423,69.73,53.79
    .turnin -6021 >>Turn in Zaeldarr the Outcast - |cMC_FRIENDLY_Caretaker Alen|r
    .goto 1423,71.6,49.95
    .turnin -5241 >>Turn in Uncle Carlin - |cMC_FRIENDLY_Carlin Redpath|r
    .goto 1423,71.6,49.95
    .accept 5211 >>Accept Defenders of Darrowshire - |cMC_FRIENDLY_Carlin Redpath|r
    .req nivel=50
    >>Defenders of Darrowshire's spirits come with the {area:2264=Corin's Crossing} stop later in this guide: keep it.
    .goto 1423,71.54,49.96
    .turnin -5510 >>Turn in Minion's Scourgestones
    .req pronta=1
step
    .se level,>=,55
    >>|cffffd100Caretaker Alen|r
    >>Caretaker Alen offers The Restless Souls from level 55; under it, the next {spell:437801=Light's Hope} stop offers it again.
    .goto 1423,69.94,53.52
    .accept 5281 >>Accept The Restless Souls - |cMC_FRIENDLY_Caretaker Alen|r |cff9a9a9a(Caretaker Alen: for Egan in {area:2627=Terrordale} later in this guide)|r
    .req nivel=55
step
    >>|cffffd100Fly to {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Fly to {area:272=Tarren Mill}
step
    >>|cffffd100To {area:197=Sorrow Hill}|r
    .goto 1422,49.2,78.6,20
step
    >>|cffffd100{area:197=Sorrow Hill}|r
    >>Ride north up the road from {area:272=Tarren Mill}. Marlene Redpath's house stands by the road at {area:197=Sorrow Hill}, and Joseph Redpath's monument is in the graveyard behind it.
    .goto 1422,49.22,78.53
    .turnin -5152 >>Turn in Auntie Marlene - |cMC_FRIENDLY_Marlene Redpath|r
    .goto 1422,49.22,78.53
    .accept 5153 >>Accept A Strange Historian - |cMC_FRIENDLY_Marlene Redpath|r
    .req nivel=50;pre=5152
    .goto 1422,49.7,76.8
    .complete -5153,1 >>Collect |cMC_LOOT_Joseph's Wedding Ring|r (Joseph Redpath's Monument)
step
    >>|cffffd100Chromie|r
    >>Ride north-west into Andorhal. Chromie waits in the ruined inn on the west side of town; the skeletons inside are 54-57, so keep to the edges.
    .goto 1422,39.42,66.82
    .turnin -5153 >>Turn in A Strange Historian - |cMC_FRIENDLY_Chromie|r
    .goto 1422,39.42,66.82
    .accept 5154 >>Accept The Annals of Darrowshire - |cMC_FRIENDLY_Chromie|r
    .req nivel=50;pre=5153
step
    >>|cffffd100The Annals of Darrowshire|r
    >>The Annals lie among the Musty Tomes in Andorhal's town hall; open them until you find the right one. Careful: a Fallen Hero, a level 58-59 elite, can stand in Andorhal, as at many other spots of the {zone:1422=Western Plaguelands}: give it room.
    .goto 1422,43.37,69.51,8,0
    .goto 1422,43.38,69.97,8,0
    .goto 1422,43.41,68.85,8,0
    .complete -5154,1 >>Collect |cMC_LOOT_Annals of Darrowshire|r (Musty Tome)
step
    >>|cffffd100Chromie|r
    .goto 1422,39.42,66.82
    .turnin -5154 >>Turn in The Annals of Darrowshire - |cMC_FRIENDLY_Chromie|r
    .goto 1422,39.42,66.82
    .accept 5210 >>Accept Brother Carlin - |cMC_FRIENDLY_Chromie|r
    .req nivel=50;pre=5154
step
    >>|cffffd100Fly to {area:2268=Light's Hope Chapel}|r
    >>Ride back south to {area:272=Tarren Mill} and fly to {area:2268=Light's Hope Chapel}.
    .fly Light's Hope Chapel,2268 >>Fly to {area:2268=Light's Hope Chapel}
step
    >>|cffffd100{area:2268=Light's Hope Chapel}|r
    .goto 1423,71.6,49.95
    .turnin -5210 >>Turn in Brother Carlin - |cMC_FRIENDLY_Carlin Redpath|r
    .goto 1423,71.6,49.95
    .accept 5181 >>Accept Villains of Darrowshire - |cMC_FRIENDLY_Carlin Redpath|r
    .req nivel=50;pre=5210
    .goto 1423,69.94,53.52
    .accept 5281 >>Accept The Restless Souls - |cMC_FRIENDLY_Caretaker Alen|r |cff9a9a9a(Caretaker Alen, if you didn't take The Restless Souls on the last stop)|r
    .req nivel=55
    >>Carlin Redpath's Heroes of Darrowshire needs a group in {area:190=Hearthglen} and a ride back here at the end: leave it.
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: kill these as you meet them|r
    >>Plaguehounds and their runts roam the shores of the lake south-west of the chapel; Plaguebats and Carrion Grubs share the ground. The Shattered Sword of Marduk lies at the bottom of the gorge west of {area:2264=Corin's Crossing}. Careful: the biggest Plaguehounds are 56, pull them one at a time.
    .goto 1423,67.3,54.2,40,0
    .goto 1423,66.3,59.5,40,0
    .goto 1423,70.3,60.4,40,0
    .goto 1423,61.8,61.6,40,0
    .goto 1423,58.23,57.66,39,0
    .goto 1423,62.3,51.3,40,0
    .goto 1423,64.3,45,40,0
    .goto 1423,56.8,48,40,0
    .complete -5542,2 >>Kill |cMC_ENEMY_Plaguehound|r
    .goto 1423,61.4,69.4,40,0
    .goto 1423,55.2,62.8,40,0
    .goto 1423,42.73,65.41,40,0
    .goto 1423,38.79,64,36,0
    .goto 1423,36.7,55.2,40,0
    .goto 1423,28.27,58.98,40,0
    .goto 1423,28.58,63.65,40,0
    .goto 1423,26.8,71.2,40,0
    .complete -5542,1 >>Kill |cMC_ENEMY_Plaguehound Runt|r
    .goto 1423,46.77,55.45
    .complete -5181,2 >>Collect |cMC_LOOT_Shattered Sword of Marduk|r (Shattered Sword of Marduk) |cff9a9a9a(At the bottom of the gorge west of {area:2264=Corin's Crossing})|r
    .goto 1423,46.72,65.8,40,0
    .goto 1423,40.58,59.48,36,0
    .goto 1423,38.26,66.03,26,0
    .goto 1423,35.77,70.82,40,0
    .goto 1423,38.5,76.3,40,0
    .goto 1423,28.2,71.7,40,0
    .goto 1423,29.86,62.57,40,0
    .goto 1423,30.7,59.3,40,0
    .complete -5543,1 >>Kill |cMC_ENEMY_Plaguebat|r
    .goto 1423,48.3,67.6,40,0
    .goto 1423,62.82,63.74,29,0
    .goto 1423,67.3,51.4,40,0
    .goto 1423,65.9,26.1,40,0
    .goto 1423,53,18.7,40,0
    .goto 1423,49.4,40.4,40,0
    .goto 1423,30.6,31.9,40,0
    .goto 1423,14.9,21.6,40,0
    .complete -5544,1 >>Collect |cMC_LOOT_Slab of Carrion Worm Meat|r (Carrion Grub, Carrion Devourer)
step
    >>|cffffd100Nathanos Blightcaller|r
    >>The Banshee Queen's champion holds the {area:2260=Marris Stead} farmhouse, north of the {area:2261=Undercroft}. His Ranger hunt (Rangers 59-60, in the north) is above you on this trip: leave it.
    .goto 1423,22.23,63.51
    .accept 6022 >>Accept To Kill With Purpose - |cMC_FRIENDLY_Nathanos Blightcaller|r
    .req nivel=54
    .goto 1423,22.23,63.51
    .accept 6042 >>Accept Un-Life's Little Annoyances - |cMC_FRIENDLY_Nathanos Blightcaller|r
    .req nivel=54
    .goto 1423,22.23,63.51
    .turnin -5961 >>Turn in The Champion of the Banshee Queen - |cMC_FRIENDLY_Nathanos Blightcaller|r
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: kill these as you meet them|r
    >>Plaguehound Runts and Plaguebats roam the hills north of the {area:2260=Marris Stead}, Carrion Grubs crawl among them; work north toward {area:2627=Terrordale}.
    .goto 1423,20.9,60.08,27,0
    .goto 1423,18.81,63.08,32,0
    .goto 1423,16.6,59.5,40,0
    .goto 1423,18.24,55.53,40,0
    .goto 1423,13.1,54,40,0
    .goto 1423,8.21,49.14,40,0
    .goto 1423,5.79,45.79,17,0
    .goto 1423,3.9,35.2,40,0
    .complete -5542,1 >>Kill |cMC_ENEMY_Plaguehound Runt|r
    .goto 1423,17.82,62.19,40,0
    .goto 1423,24.69,58.9,25,0
    .goto 1423,35.7,70.7,40,0
    .goto 1423,39.46,67.57,36,0
    .goto 1423,41.1,56.74,40,0
    .goto 1423,44.03,43.94,29,0
    .goto 1423,48.29,47.37,40,0
    .goto 1423,52.1,46.1,40,0
    .complete -5544,1 >>Collect |cMC_LOOT_Slab of Carrion Worm Meat|r (Carrion Grub, Carrion Devourer)
    .goto 1423,18.4,56.2,40,0
    .goto 1423,15,58.8,40,0
    .goto 1423,13.5,55.1,40,0
    .goto 1423,14.7,63.8,40,0
    .goto 1423,12.6,66.8,40,0
    .goto 1423,15.8,68.3,40,0
    .goto 1423,18.6,63.24,15,0
    .goto 1423,24.23,59.35,40,0
    .complete -5543,1 >>Kill |cMC_ENEMY_Plaguebat|r
step
    >>|cffffd100Egan|r
    >>Egan the ghost stands by a hut in {area:2627=Terrordale}, in the north-west corner; Augustus the Touched sits inside the hut. Careful: Terrordale Spirits (59-60) drift through the north-west corner just north of Egan's hut, and Crypt Horrors (57-58) and Crypt Walkers (55-56) stand around it; some of them root you. Walk in slowly and pull one at a time.
    .goto 1423,11.37,26.52
    .turnin -5281 >>Turn in The Restless Souls - |cMC_FRIENDLY_Egan|r
    .goto 1423,11.33,26.46
    .accept 6164 >>Accept Augustus' Receipt Book - |cMC_FRIENDLY_Augustus the Touched|r |cff9a9a9a(Augustus the Touched, inside)|r
    .req nivel=50
step
    >>|cffffd100{area:2627=Terrordale}: kill these as you meet them|r
    >>The book lies in the ruined inn of {area:2627=Terrordale}; the undead in the town are 54-56, so pull them one at a time. The Large Termite Mounds stand all over the hills east of {area:2627=Terrordale}. Use the Empty Termite Jar on each mound you pass. Careful: Ziggurat Protectors (58, elite) stand by the ziggurats east and north-east of the town: take the mounds nearer the town and stay clear of them.
    .goto 1423,17.4,31.1
    .complete -6164,1 >>Collect |cMC_LOOT_Augustus' Receipt Book|r (Augustus' Receipt Book) |cff9a9a9a(Upstairs)|r
    .goto 1423,15.9,26.8,40,0
    .goto 1423,20.9,23.1,40,0
    .goto 1423,22.2,17.6,40,0
    .goto 1423,17.8,16.1,40,0
    .goto 1423,28,19.1,40,0
    .goto 1423,34.6,18.1,40,0
    .goto 1423,38.5,19.2,40,0
    .goto 1423,42.2,24,40,0
    .complete -5901,1 >>Collect |cMC_LOOT_Plagueland Termites|r (Large Termite Mound)
step
    >>|cffffd100Augustus the Touched|r
    .goto 1423,11.33,26.46
    .turnin -6164 >>Turn in Augustus' Receipt Book - |cMC_FRIENDLY_Augustus the Touched|r
    >>Keep the termites: Mickey Levine at the {area:152=The Bulwark} takes them on this guide's ride back west.
step
    >>|cffffd100{area:2277=Plaguewood}: kill these as you meet them|r
    >>Frenzied Plaguehounds share the fields around {area:2272=Northdale} and {area:2271=Eastwall Tower}, south of {area:2273=Zul'Mashar}; Noxious Plaguebats fly over the fields of the north, and Monstrous Plaguebats around {area:2272=Northdale} and {area:2271=Eastwall Tower}. Careful: the hounds are 57-58 and the Monstrous Plaguebats up to 58: take the 57s one at a time and leave the 58s.
    .goto 1423,16.5,18.9,40,0
    .goto 1423,19.5,28.2,40,0
    .goto 1423,26.9,33.4,40,0
    .goto 1423,40,30.5,40,0
    .goto 1423,45.5,24.5,40,0
    .goto 1423,50.5,14.9,40,0
    .goto 1423,59.3,19.9,40,0
    .goto 1423,55.1,29.3,40,0
    .complete -5542,3 >>Kill |cMC_ENEMY_Frenzied Plaguehound|r
    .goto 1423,43.4,45.1,40,0
    .goto 1423,47.1,42.6,40,0
    .goto 1423,52.8,46.6,40,0
    .goto 1423,49,52.2,40,0
    .goto 1423,43.1,51.2,40,0
    .goto 1423,39.6,54.9,40,0
    .goto 1423,56.9,58.4,40,0
    .goto 1423,61,52.8,40,0
    .complete -6042,1 >>Kill |cMC_ENEMY_Noxious Plaguebat|r
    .goto 1423,45.1,33.8,40,0
    .goto 1423,48.4,25.8,40,0
    .goto 1423,54.4,30.6,40,0
    .goto 1423,56.7,21.4,40,0
    .goto 1423,49.2,15,40,0
    .goto 1423,38.5,33.5,40,0
    .goto 1423,27,33,40,0
    .goto 1423,17,29.4,40,0
    .complete -6042,2 >>Kill |cMC_ENEMY_Monstrous Plaguebat|r
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: kill these as you meet them|r
    >>The skull sits in the {area:2622=Pestilent Scar}, among Blighted Horrors and Plague Monstrosities.
    .goto 1423,44.26,41.11
    .complete -5181,1 >>Collect |cMC_LOOT_Skull of Horgus|r (Horgus' Skull) |cff9a9a9a(Underwater)|r
step
    >>|cffffd100{area:2264=Corin's Crossing}|r
    >>Ride south to {area:2264=Corin's Crossing}, on the road. Living Rot spoils within ten minutes: kill the town's Scourge quickly and grind the seven pieces with the Mortar and Pestle at once. Careful: Unseen Servants call for help within 25 yd once they drop to 40% health. Out of combat they also turn invisible with {spell:10228=Greater Invisibility}. If a call for help happens inside the town, a large number of mobs can join the fight.
    .goto 1423,57.27,33.65
    .complete -5211,1 >>Talk to |cMC_FRIENDLY_Darrowshire Spirit|r
    .goto 1423,52.1,55.3,40,0
    .goto 1423,52.1,61.7,40,0
    .goto 1423,38,25.7,40,0
    .goto 1423,31.5,24.4,40,0
    .goto 1423,26.8,23.8,40,0
    .goto 1423,25,19.5,40,0
    .goto 1423,27.9,17.1,40,0
    .goto 1423,21.4,21,40,0
    .collect 15447,7 >>Collect |cMC_LOOT_Living Rot|r (7)
    .complete -6022 >>Complete To Kill With Purpose
step
    >>|cffffd100Carlin Redpath|r
    >>Ride east along the road to {area:2268=Light's Hope Chapel}.
    .goto 1423,71.6,49.95
    .turnin -5181 >>Turn in Villains of Darrowshire - |cMC_FRIENDLY_Carlin Redpath|r
    .goto 1423,71.6,49.95
    .turnin -5211 >>Turn in Defenders of Darrowshire - |cMC_FRIENDLY_Carlin Redpath|r
step
    >>|cffffd100Nathanos Blightcaller|r
    >>Ride back west along the road to the {area:2260=Marris Stead}.
    .goto 1423,22.23,63.51
    .turnin -6022 >>Turn in To Kill With Purpose - |cMC_FRIENDLY_Nathanos Blightcaller|r
    .goto 1423,22.23,63.51
    .turnin -6042 >>Turn in Un-Life's Little Annoyances - |cMC_FRIENDLY_Nathanos Blightcaller|r
step
    >>|cffffd100Tirion Fordring|r
    >>Ride north-west to Tirion Fordring's hut by the {area:2619=Thondroril River} and hear him out.
    .goto 1423,5.04,35.71
    .turnin -5543 >>Turn in Blood Tinged Skies - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5544 >>Turn in Carrion Grubbage - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5542 >>Turn in Demon Dogs - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .accept 5742 >>Accept Redemption - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52;todas=5542+5543+5544
    .goto 1423,5.04,35.71
    .complete -5742,1 >>Talk to |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .turnin -5742 >>Turn in Redemption - |cMC_FRIENDLY_Tirion Fordring|r
    .goto 1423,5.04,35.71
    .accept 5781 >>Accept Of Forgotten Memories - |cMC_FRIENDLY_Tirion Fordring|r
    .req nivel=52;pre=5742
step
    >>|cffffd100{area:2261=Undercroft}|r
    >>Mercutio Filthgorger lurks in the {area:2261=Undercroft}, the crypt just south of the {area:2260=Marris Stead}. Careful: about four non-elite adds come with Mercutio. They walk to the grave instead of appearing on the spot.
    .goto 1423,23.85,74.22
    .complete -5781,1 >>Collect |cMC_LOOT_Taelan's Hammer|r (Mercutio Filthgorger)
step
    >>|cffffd100Tirion Fordring|r
    >>Back north-west to Tirion Fordring's hut.
    .goto 1423,5.04,35.71
    .turnin -5781 >>Turn in Of Forgotten Memories - |cMC_FRIENDLY_Tirion Fordring|r
    >>Tirion Fordring's next errand, Of Lost Honor, leads into the Mossflayer trolls (57-59) of the far north-east: leave it.
step
    >>|cffffd100Kirsta Deepshadow|r
    >>Ride west from Tirion Fordring's hut into the {zone:1422=Western Plaguelands}: Kirsta Deepshadow hides on the hill north-east of the {area:192=Northridge Lumber Camp}, on the way to the {area:152=The Bulwark}.
    .goto 1422,51.83,28.1
    .accept 6004 >>Accept Unfinished Business - |cMC_FRIENDLY_Kirsta Deepshadow|r
    .req nivel=50
    >>Her Scarlets wait until Mickey Levine has given you the termite barrel at the {area:152=The Bulwark}: the barrel goes down in the same lumber mill.
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>On west to the {area:152=The Bulwark}.
    .goto 1420,82.95,71.84
    .turnin -5234 >>Turn in Return to the Bulwark - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .goto 1420,82.95,71.84
    .accept 5235 >>Accept Target: Gahrron's Withering - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .req nivel=50;pre=5234
    .goto 1420,83.18,72.33
    .turnin -5901 >>Turn in A Plague Upon Thee - |cMC_FRIENDLY_Mickey Levine|r
    .goto 1420,83.18,72.33
    .accept 5902 >>Accept A Plague Upon Thee - |cMC_FRIENDLY_Mickey Levine|r
    .req nivel=48;pre=5901
step
    .se complete,964
    >>|cffffd100Apothecary Dithers|r
    .goto 1420,83.18,69.27
    .turnin -964 >>Turn in Skeletal Fragments - |cMC_FRIENDLY_Apothecary Dithers|r
step
    .se available,838,55,5098,,
    >>|cffffd100High Executor Derrington|r
    >>Under 55 on the first {area:152=The Bulwark} stop? Derrington's Scholomance is offered now: Dithers' Skeletal Fragments come from the skeletons on the ride back west from {area:201=Gahrron's Withering}.
    .goto 1420,83.04,68.88
    .accept 838 >>Accept Scholomance - |cMC_FRIENDLY_High Executor Derrington|r
    .req nivel=55;pre=5098
step
    .se onquest,838
    >>|cffffd100Apothecary Dithers|r
    .goto 1420,83.18,69.27
    .turnin -838 >>Turn in Scholomance - |cMC_FRIENDLY_Apothecary Dithers|r
    .goto 1420,83.18,69.27
    .accept 964 >>Accept Skeletal Fragments - |cMC_FRIENDLY_Apothecary Dithers|r
    .req nivel=55;pre=838
step
    >>|cffffd100Scarlet Crusade|r
    >>Back north-east to the {area:192=Northridge Lumber Camp}: knights and magi work the camp, the medics and hunters camp south of it. In the middle of the lumber mill, stand by the crate and use Mickey Levine's Barrel of Plagueland Termites from your bags to set it on top; then click the Termite Barrel that appears: it finishes A Plague Upon Thee and gives the next part for Mickey Levine.
    .goto 1422,50.4,41.2,31,0
    .goto 1422,53.2,36.9,18,0
    .goto 1422,49.2,33.8,27,0
    .goto 1422,46.4,34.4,28,0
    .complete -6004,4 >>Kill |cMC_ENEMY_Scarlet Knight|r
    .goto 1422,51.9,44.3,40,0
    .goto 1422,47.3,51.4,40,0
    .goto 1422,40.8,52.4,40,0
    .goto 1422,38.6,56,40,0
    .complete -6004,2 >>Kill |cMC_ENEMY_Scarlet Hunter|r
    .goto 1422,51.2,40.3,15,0
    .goto 1422,49.86,41.47,33,0
    .goto 1422,53.1,37.3,24,0
    .goto 1422,57.5,35.9,15,0
    .complete -6004,3 >>Kill |cMC_ENEMY_Scarlet Mage|r
    .goto 1422,51.37,43.54,40,0
    .goto 1422,47.3,51.3,40,0
    .goto 1422,40.1,52.9,40,0
    .complete -6004,1 >>Kill |cMC_ENEMY_Scarlet Medic|r
    .goto 1422,48.31,31.91
    .turnin -5902 >>Turn in A Plague Upon Thee - |cMC_FRIENDLY_Termite Barrel|r
    .goto 1422,48.31,31.91
    .accept 6390 >>Accept A Plague Upon Thee - |cMC_FRIENDLY_Termite Barrel|r
    .req nivel=48;pre=5902
step
    >>|cffffd100Kirsta Deepshadow|r
    .goto 1422,51.83,28.1
    .turnin -6004 >>Turn in Unfinished Business - |cMC_FRIENDLY_Kirsta Deepshadow|r
    .goto 1422,51.83,28.1
    .accept 6023 >>Accept Unfinished Business - |cMC_FRIENDLY_Kirsta Deepshadow|r
    .req nivel=50;pre=6004
step
    >>|cffffd100Radley and Durgen|r
    >>Huntsman Radley stands east of the lumber camp; Cavalier Durgen guards the road north-east of Kirsta Deepshadow, toward {area:190=Hearthglen}. Careful: Guards stand at the tower's base and one more circles it on patrol. Clear them before you engage Durgen so they don't join the fight.
    .goto 1422,57.83,36.1
    .complete -6023,1 >>Kill |cMC_ENEMY_Huntsman Radley|r
    .goto 1422,55.15,23.62
    .complete -6023,2 >>Kill |cMC_ENEMY_Cavalier Durgen|r
step
    >>|cffffd100Kirsta Deepshadow|r
    .goto 1422,51.83,28.1
    .turnin -6023 >>Turn in Unfinished Business - |cMC_FRIENDLY_Kirsta Deepshadow|r
    >>Kirsta Deepshadow's last errand looks over {area:190=Hearthglen}, among Scarlets of 58-60: leave it.
step
    >>|cffffd100Target: Gahrron's Withering|r
    >>Ride south-east to {area:201=Gahrron's Withering}, the farm under the eastern hills: Cauldron Lord Soulwrath (58) guards its cauldron. Kill him for the key, then use the cauldron. Careful: Soulwrath is about two levels over you here: clear the ghouls around the cauldron first, start at full health and use your cooldowns on him.
    .goto 1422,62.2,59.1
    .complete -5235,1 >>Collect |cMC_LOOT_Gahrron's Withering Cauldron Key|r (Cauldron Lord Soulwrath)
    .goto 1422,62.37,58.56
    .turnin -5235 >>Turn in Target: Gahrron's Withering
    .goto 1422,62.37,58.56
    .accept 5236 >>Accept Return to the Bulwark
    .req nivel=50;pre=5235
step
    .se onquest,964
    >>|cffffd100Skeletal Fragments|r
    >>On the ride back west, the skeletons on the fields around {area:200=Dalson's Tears} and {area:199=Felstone Field} (50-53) drop the fragments.
    .goto 1422,37.4,55.1
    .complete -964,1 >>Collect |cMC_LOOT_Skeletal Fragments|r
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>West to the {area:152=The Bulwark} one last time.
    .goto 1420,82.95,71.84
    .turnin -5236 >>Turn in Return to the Bulwark - |cMC_FRIENDLY_Shadow Priestess Vandis|r
    .goto 1420,83.04,68.88
    .turnin -5238 >>Turn in Mission Accomplished! - |cMC_FRIENDLY_High Executor Derrington|r
    .goto 1420,83.18,72.33
    .turnin -6390 >>Turn in A Plague Upon Thee - |cMC_FRIENDLY_Mickey Levine|r
step
    .se onquest,964
    >>|cffffd100Apothecary Dithers|r
    .goto 1420,83.18,69.27
    .turnin -964 >>Turn in Skeletal Fragments - |cMC_FRIENDLY_Apothecary Dithers|r
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,56
    >>|cffffd100Class trainer|r
    >>Hearth to {zone:1454=Orgrimmar} from the {area:152=The Bulwark}: the Hearthstone is still bound there from the previous guide's {zone:1454=Orgrimmar} stop (Mages teleport). Train before the flight.
    .goto 1454,47.91,46.15 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.25,18.6 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.3,85.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se available,1000,54,,,1004+1018
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    >>Only if {area:1638=Thunder Bluff}'s The New Frontier is still open for you (the {zone:1452=Winterspring} guide's stop offers it from level 54): it opens Rabine Saturna in {zone:1450=Moonglade} and her {zone:1451=Silithus} chain, so fly there first.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se zone,1637
    >>|cffffd100Fly to {area:431=Splintertree Post}|r
    >>Hearth to {zone:1454=Orgrimmar} from the {area:152=The Bulwark}: the Hearthstone is still bound there from the previous guide's {zone:1454=Orgrimmar} stop (Mages teleport). Then the flight master.
    .fly Splintertree Post,431 >>Fly to {area:431=Splintertree Post}
step << Paladin/Druid
    >>|cffffd100Fly to {area:1638=Thunder Bluff}|r
    >>Hearth to {zone:1454=Orgrimmar} from the {area:152=The Bulwark}: the Hearthstone is still bound there from the previous guide's {zone:1454=Orgrimmar} stop. Then the flight master.
    .fly Thunder Bluff,1638 >>Fly to {area:1638=Thunder Bluff}
step << Paladin/Druid
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Turak Runetotem (Druids) trains on {area:1639=Elder Rise}, Alodan the Hopeful (Paladins) in the city too.
    .goto 1456,76.88,27.24 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Train your class spells |cff9a9a9a(Turak Runetotem on {area:1639=Elder Rise}; Alodan the Hopeful)|r << Paladin/Druid
step
    .se available,1000,54,,,1004+1018
    >>|cffffd100Bluff Runner Windstrider|r
    >>Bluff Runner Windstrider stands on {area:1641=Hunter Rise}.
    .goto 1456,45.95,56.39
    .accept 1000 >>Accept The New Frontier - |cMC_FRIENDLY_Bluff Runner Windstrider|r
    .req nivel=54;fechada=1004+1018
step
    .se onquest,1000
    >>|cffffd100Arch Druid Hamuul Runetotem|r
    >>Hamuul is on {area:1639=Elder Rise}.
    .goto 1456,78.08,29.02
    .turnin -1000 >>Turn in The New Frontier - |cMC_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .goto 1456,78.08,29.02
    .accept 1123 >>Accept Rabine Saturna - |cMC_FRIENDLY_Arch Druid Hamuul Runetotem|r
    .req nivel=54;pre=1000+1004+1018
    >>Rabine Saturna is in {zone:1450=Moonglade}, later in this guide.
step
    .se zone,1638
    >>|cffffd100Fly to {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Fly to {area:431=Splintertree Post}
step
    >>|cffffd100The {area:2479=Emerald Sanctuary}|r
    >>Ride north-west along the road out of {zone:1440=Ashenvale} into {zone:1448=Felwood}. The {area:2479=Emerald Sanctuary} is the druids' camp just past the border.
    .goto 1448,51.03,82.18
    .turnin -5159 >>Turn in Cleansed Water Returns to Felwood - |cMC_FRIENDLY_Greta Mosshoof|r
    .goto 1448,51.03,82.18
    .accept 5165 >>Accept Dousing the Flames of Protection - |cMC_FRIENDLY_Greta Mosshoof|r
    .req nivel=48;pre=5159
step
    >>|cffffd100Dousing the Flames of Protection|r
    >>Ride north-west to {area:1763=Jaedenar} and go down into {area:1770=Shadow Hold}, the cave in its north: the four braziers stand inside. Use Greta's Purified Moonwell Water from your bags on each one. Careful: Shadow Council mobs of level 53-55 fill the cave and often come in linked groups, many with stuns: pull them one group at a time.
    .goto 1448,37.68,52.69
    .complete -5165,2 >>Use |cMC_PICK_Brazier of Malice|r |cff9a9a9a(Below ground)|r
    .goto 1448,36.73,53.27
    .complete -5165,3 >>Use |cMC_PICK_Brazier of Suffering|r |cff9a9a9a(Below ground)|r
    .goto 1448,36.27,56.3
    .complete -5165,1 >>Use |cMC_PICK_Brazier of Pain|r |cff9a9a9a(Below ground)|r
    .goto 1448,36.48,55.19
    .complete -5165,4 >>Use |cMC_PICK_Brazier of Hatred|r |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Greta Mosshoof|r
    >>Back south to the Sanctuary, a short ride.
    .goto 1448,51.03,82.18
    .turnin -5165 >>Turn in Dousing the Flames of Protection - |cMC_FRIENDLY_Greta Mosshoof|r
    .goto 1448,51.03,82.18
    .accept 5242 >>Accept A Final Blow - |cMC_FRIENDLY_Greta Mosshoof|r
    .req nivel=48;pre=5165
step
    >>|cffffd100A Final Blow|r
    >>Moora, Salia and Shadow Lord Fel'dan (57) wait at the back of {area:1770=Shadow Hold}, the cave in {area:1763=Jaedenar}'s north. Clear the tunnel as you go. Careful: the three bosses fight as a group: kill the nearby mobs first so you don't pull extra enemies.
    .goto 1448,38.81,46.87
    .complete -5242,1 >>Kill |cMC_ENEMY_Moora|r |cff9a9a9a(Below ground)|r
    .goto 1448,38.79,46.7
    .complete -5242,2 >>Kill |cMC_ENEMY_Salia|r |cff9a9a9a(Below ground)|r
    .goto 1448,38.82,46.78
    .complete -5242,3 >>Collect |cMC_LOOT_Shadow Lord Fel'dan's Head|r (Shadow Lord Fel'dan) |cff9a9a9a(Below ground)|r
step
    .se onquest,5202
    >>|cffffd100Captured Arko'narin|r
    .goto 1448,36.16,55.52
    .turnin -5202 >>Turn in A Strange Red Key - |cMC_FRIENDLY_Captured Arko'narin|r
    .goto 1448,36.16,55.52
    .accept 5203 >>Accept Rescue From Jaedenar - |cMC_FRIENDLY_Captured Arko'narin|r |cff9a9a9a(Captured Arko'narin: lead her out of {area:1770=Shadow Hold})|r
    .req nivel=49;pre=5202
step
    .se onquest,5203
    >>|cffffd100Rescue From Jaedenar|r
    >>Escort Arko'narin: she first goes to where Lightforge and her gear are held, then out through the cave. Keep her alive: she fights beside you, and the cultists you didn't clear on the way in come at you both. Jessir Moonbow takes her report at the {area:2479=Emerald Sanctuary}, next.
    .goto 1448,35.5,59.1
    .complete -5203 >>Complete Rescue From Jaedenar |cff9a9a9a(out of {area:1770=Shadow Hold}, at its mouth)|r
step
    .se available,5887,48,4102,,
    .se has,11515,6
    >>|cffffd100Maybess Riverbreeze|r
    >>Back south to the Sanctuary: Maybess Riverbreeze takes the shards on the west side of the camp.
    .goto 1448,46.73,83.18
    .turnin -5887 >>Turn in Salve via Hunting - |cMC_FRIENDLY_Maybess Riverbreeze|r
step
    >>|cffffd100Greta Mosshoof|r
    .goto 1448,51.03,82.18
    .turnin -5242 >>Turn in A Final Blow - |cMC_FRIENDLY_Greta Mosshoof|r
step
    .se onquest,5203
    >>|cffffd100Jessir Moonbow|r
    >>Jessir Moonbow, at the Sanctuary's east side, takes Arko'narin's report.
    .goto 1448,51.28,82.06
    .turnin -5203 >>Turn in Rescue From Jaedenar - |cMC_FRIENDLY_Jessir Moonbow|r
    .goto 1448,51.28,82.06
    .accept 5204 >>Accept Retribution of the Light - |cMC_FRIENDLY_Jessir Moonbow|r |cff9a9a9a(Jessir Moonbow: Rakaiah, in {area:1763=Jaedenar}, on the last guide's ride north through {zone:1448=Felwood})|r
    .req nivel=49;pre=5203
step
    >>|cffffd100Deadwood Cauldron|r
    >>Ride north up the whole {zone:1448=Felwood} road, past {area:1997=Bloodvenom Post}. The cauldron stands in {area:1762=Felpaw Village}, just south-west of {area:1769=Timbermaw Hold}; the Deadwood furbolgs there are hostile.
    .goto 1448,60.14,5.84
    .turnin -5084 >>Turn in Falling to Corruption - |cMC_FRIENDLY_Deadwood Cauldron|r
    .goto 1448,60.14,5.84
    .accept 5085 >>Accept Mystery Goo - |cMC_FRIENDLY_Deadwood Cauldron|r
    .req nivel=52;pre=5084
step
    .se onquest,8471
    .se rep,576,4
    >>|cffffd100Kernda|r
    >>Only if a Winterfall Ritual Totem dropped for you and you are Neutral with the Timbermaw (the {area:1769=Timbermaw Hold} reputation guide gets you there): Kernda waits at the {zone:1448=Felwood} entrance of {area:1769=Timbermaw Hold}.
    .goto 1448,65.41,2.76
    .turnin -8471 >>Turn in Winterfall Ritual Totem - |cMC_FRIENDLY_Kernda|r
    .req pronta=1
step
    >>|cffffd100{zone:1450=Moonglade}|r
    .goto 1450,51.7,45.1,20
step
    >>|cffffd100Rabine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -1123 >>Turn in Rabine Saturna - |cMC_FRIENDLY_Rabine Saturna|r
    .goto 1450,51.64,44.99
    .accept 1124 >>Accept Wasteland - |cMC_FRIENDLY_Rabine Saturna|r
    .req nivel=54;pre=1123+6762
    >>Both quests lead to {zone:1451=Silithus}: keep them.
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,31.3,45.2,20
step
    .se complete,3909
    >>|cffffd100Donova Snowden|r
    >>From the tunnel's {zone:1452=Winterspring} exit, ride south to {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -3909 >>Turn in The Videre Elixir - |cMC_FRIENDLY_Donova Snowden|r
step
    >>|cffffd100Donova Snowden|r
    >>From the tunnel's {zone:1452=Winterspring} exit, ride south to {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -5085 >>Turn in Mystery Goo - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .accept 5086 >>Accept Toxic Horrors - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=52;pre=5085
    .goto 1452,31.2,45.13
    .accept 3912 >>Accept Meet at the Grave - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=47;pre=3909
    >>Toxic Horrors are in {zone:1448=Felwood}, on a later trip: keep it.
step
    >>|cffffd100Pristine Yeti Horns|r
    >>Umi's horns, carried from your last {area:2255=Everlook} stop: the yeti hills start just south-east of {area:2255=Everlook}. Only Matriarchs and Patriarchs drop horns, and the Patriarchs reach 58: pull them one at a time.
    .goto 1452,70.7,37.6,40,0
    .goto 1452,70.4,38.9,40,0
    .goto 1452,71.4,39.1,40,0
    .goto 1452,71.3,40.6,40,0
    .goto 1452,70,41.5,40,0
    .goto 1452,68.7,41.2,40,0
    .goto 1452,66.8,41.4,40,0
    .goto 1452,64.8,40.5,40,0
    .complete -977,1 >>Collect |cMC_LOOT_Pristine Yeti Horn|r (Ice Thistle Patriarch, Ice Thistle Matriarch) |cff9a9a9a(Below ground)|r
step
    >>|cffffd100Umi Rumplesnicker|r
    .goto 1452,60.88,37.69
    .turnin -977 >>Turn in Are We There, Yeti? - |cMC_FRIENDLY_Umi Rumplesnicker|r
    .goto 1452,60.88,37.69
    .accept 5163 >>Accept Are We There, Yeti? - |cMC_FRIENDLY_Umi Rumplesnicker|r
    .req nivel=52;pre=977
    >>Umi's third prank targets goblins in {area:976=Gadgetzan}, Un'Goro and {area:2255=Everlook}: keep it. {zone:2482=Mount Hyjal} is next: its way in starts here in {area:2255=Everlook}; {area:976=Gadgetzan}, Linken's sword and {zone:1451=Silithus} follow it.
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:50-60/mount-hyjal
#levels 56-58
#name 56-58 {area:616=Mount Hyjal}
#group Magrão Community
#next P:horde/50-60/06-silithus

step
    .se !zone,616
    >>|cffffd100Into {area:616=Mount Hyjal}|r
    >>New in Forever: this guide follows what players did on {area:616=Mount Hyjal}. {area:616=Mount Hyjal} lies south of {zone:1452=Winterspring}.
    .fly Everlook,2255 >>Fly to {area:2255=Everlook}
    .goto 1452,61.31,38.87
    .home 2255 >>Set your Hearthstone: {area:2255=Everlook}
    .goto 2482,85.5,73.2
step
    >>|cffffd100The road in|r
    >>Quintus Wainworth (Alliance) and Thark Gorax (Horde) wait together by the road a little inside the zone.
    .goto 2482,79.95,70.81
    .accept 96830 >>Accept Farsight Guided - |cMC_FRIENDLY_Thark Gorax|r |cff9a9a9a(Farsight Guided: for Ortak Lomgok in {area:16848=Elderwild}, later in this guide; keep it)|r
step
    >>|cffffd100Loose Cog|r
    >>The cog lies by the path south-west of the camp, on your way to Ketharas.
    .goto 2482,75.21,77.3
    .accept 94479 >>Accept One Person's Trash - |cMC_FRIENDLY_Loose Cog|r |cff9a9a9a(One Person's Trash)|r
step
    >>|cffffd100Ketharas|r
    >>Ketharas, the hermit, lives at the Hermit's Abode a little further south-west. He takes the cog too.
    .goto 2482,73.26,81.71
    .turnin -94479 >>Turn in One Person's Trash - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 95568 >>Accept Seeds for a New Season - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Seeds for a New Season)|r
    .goto 2482,73.26,81.71
    .accept 95569 >>Accept Hope for Hatchlings - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Hope for Hatchlings)|r
    .goto 2482,73.26,81.71
    .accept 96796 >>Accept Woods Workshop - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Woods Workshop: for Kaylaena Springwhisper, on the way)|r
    .req pre=94479
step
    >>|cffffd100Seeds and owl eggs|r
    >>The seeds and the owl eggs lie on the slopes between the Hermit's Abode and the road you came in on: search north-east up towards Quintus Wainworth and Thark Gorax.
    .goto 2482,74,79,30,0
    .goto 2482,77.5,75.5,30,0
    .goto 2482,79,70.5,30,0
    .goto 2482,81.5,68,30,0
    .complete -95568,1 >>Collect |cMC_LOOT_Untainted Seed|r (Untainted Seed)
    .goto 2482,74,79,30,0
    .goto 2482,77.5,75.5,30,0
    .goto 2482,79,70.5,30,0
    .goto 2482,81.5,68,30,0
    .complete -95569,1 >>Collect |cMC_LOOT_Hyjal Owl Egg|r (Hyjal Owl Egg)
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95568 >>Turn in Seeds for a New Season - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95569 >>Turn in Hope for Hatchlings - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 93747 >>Accept Violence Into Verdure - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Violence Into Verdure)|r
    .req nivel=54;pre=95568
    .goto 2482,73.26,81.71
    .accept 93759 >>Accept The Bounty of Nature - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(The Bounty of Nature)|r
    .req nivel=54;todas=94479+95568+95569
step
    >>|cffffd100Kaylaena Springwhisper's workshop|r
    >>North-west over the shrub field to Kaylaena Springwhisper's workshop on the slope above it. Celastrus the Bitter, an elite (level 57), patrols the field, and Sunderbark, an elite ancient (level 56), stands in its middle: give both room. Ghansurok, an elite chimaera (level 61), prowls around the workshop itself: see where he is before you ride up to Kaylaena Springwhisper.
    .goto 2482,60.15,62.08
    .turnin -96796 >>Turn in Woods Workshop - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.15,62.08
    .accept 92594 >>Accept Kindling, Kinda - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Kindling, Kinda)|r
    .goto 2482,60.15,62.08
    .accept 92008 >>Accept Premiere Parts - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Premiere Parts: for Nami in {area:2255=Everlook}; you go there from {area:493=Moonglade} at the end of this guide)|r
step
    >>|cffffd100The ancients' outpost|r
    >>South down the west side of the shrub field to the ancients' outpost. Leave the Tainted Shrubbery for now: their Verdant Leaves drop only once Hyacinth's Leaves to Ligatures is in your log, and the guide brings you back to the shrub field for the leaves and Kaylaena Springwhisper's kills together. Bluebell, the flight mistress, waits by the outpost; Hyacinth and Thylaen stand with the ancient Fraxinus.
    .goto 2482,54.95,82.8
    .fp Tainted Foothills,3242 >>Learn the flight path: {area:16853=Tainted Foothills} - |cMC_FRIENDLY_Bluebell|r
    .goto 2482,54.08,84.17
    .accept 91754 >>Accept Rub Some Dirt In It - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Hyacinth: Rub Some Dirt In It)|r
    .goto 2482,54.08,84.17
    .accept 91755 >>Accept Leaves to Ligatures - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Leaves to Ligatures)|r
    .req nivel=54
step
    .se group
    >>|cffffd100Celastrus the Bitter|r
    >>Celastrus the Bitter is elite (level 57) and patrols the shrub field: grouping up is advised.
    .goto 2482,54.73,84.6
    .accept 91923 >>Accept Celastrus the Bitter - |cMC_FRIENDLY_Thylaen|r
    .req nivel=54
step
    >>|cffffd100Soil and venison|r
    >>The untainted soil lies in the fields south and east of the outpost; Hyjal Stags graze there too, and their venison is for Ketharas's stew. Careful: Sunderbark (56), an elite treant, walks the fields to the south-east around 60,78: give him room.
    .goto 2482,56.5,83.5,30,0
    .goto 2482,57.2,89.5,30,0
    .goto 2482,61.6,83.3,30,0
    .goto 2482,64.2,83.3,30,0
    .complete -91754,1 >>Collect |cMC_LOOT_Untainted Soil|r (Untainted Soil)
    .goto 2482,56.5,83.5,30,0
    .goto 2482,57.2,89.5,30,0
    .goto 2482,61.6,83.3,30,0
    .goto 2482,64.2,83.3,30,0
    .complete -93759,1 >>Collect |cMC_LOOT_Hyjal Venison Cut|r (Hyjal Stag)
step
    >>|cffffd100The three wrecks|r
    >>The three wrecks Ketharas named lie at the east end of the fields: use the Bag of Enchanted Seeds beside each, the catapult and the flying machine first, then the ballista a little north of them.
    .goto 2482,62.9,82.9
    .complete -93747,2 >>Use |cMC_LOOT_Bag of Enchanted Seeds|r |cff9a9a9a(Bag of Enchanted Seeds: the Ruined Catapult)|r
    .use 269944
    .goto 2482,66.1,83.5
    .complete -93747,3 >>Use |cMC_LOOT_Bag of Enchanted Seeds|r |cff9a9a9a(Bag of Enchanted Seeds: the Ruined Flying Machine)|r
    .use 269944
    .goto 2482,66.3,79.2
    .complete -93747,1 >>Use |cMC_LOOT_Bag of Enchanted Seeds|r |cff9a9a9a(Bag of Enchanted Seeds: the Ruined Ballista)|r
    .use 269944
step
    >>|cffffd100The shrub field|r
    >>North into the shrub field: the Tainted Shrubbery drop the leaves, and the Scarlet Dart Tubers grow in the open ground, most of them in the field's western half. Keep clear of Celastrus the Bitter and Sunderbark, the field's elites.
    .goto 2482,65.6,73.4,40,0
    .goto 2482,66.4,70.2,40,0
    .goto 2482,69.2,69.5,40,0
    .goto 2482,71.7,72.6,40,0
    .goto 2482,72.6,78.1,40,0
    .goto 2482,76.6,76.1,40,0
    .goto 2482,64.8,66.4,40,0
    .goto 2482,63.7,68.7,40,0
    .complete -92594,1 >>Kill |cMC_ENEMY_Tainted Shrubbery|r
    .goto 2482,65.6,73.4,40,0
    .goto 2482,66.4,70.2,40,0
    .goto 2482,69.2,69.5,40,0
    .goto 2482,71.7,72.6,40,0
    .goto 2482,72.6,78.1,40,0
    .goto 2482,76.6,76.1,40,0
    .goto 2482,64.8,66.4,40,0
    .goto 2482,63.7,68.7,40,0
    .complete -91755,1 >>Collect |cMC_LOOT_Verdant Leaves|r (Tainted Shrubbery)
    .goto 2482,57.03,74.82,8,0
    .goto 2482,58.22,78.53,8,0
    .goto 2482,59.38,69.97,8,0
    .goto 2482,59.91,73.26,8,0
    .goto 2482,63.89,70.39,8,0
    .goto 2482,74.39,76.45,8,0
    .complete -93759,2 >>Collect |cMC_LOOT_Scarlet Dart Tuber|r (Scarlet Dart Tuber)
step
    .se group
    >>|cffffd100Celastrus the Bitter|r
    >>Celastrus the Bitter is elite: grouping up is advised. He walks the shrub field.
    .goto 2482,60.9,71,40,0
    .goto 2482,63.9,69,40,0
    .goto 2482,65.56,74.15,15,0
    .goto 2482,63.8,79.3,40,0
    .goto 2482,66.6,77.2,40,0
    .complete -91923,1 >>Collect |cMC_LOOT_Broken Frond of Celastrus|r (Celastrus the Bitter)
step
    >>|cffffd100Ketharas|r
    >>South-east back to the Hermit's Abode.
    .goto 2482,73.26,81.71
    .turnin -93747 >>Turn in Violence Into Verdure - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -93759 >>Turn in The Bounty of Nature - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 95611 >>Accept Rites of Respect - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Rites of Respect)|r
    .req nivel=54;pre=93759
step
    >>|cffffd100Ketharas's shrine|r
    >>The shrine is a pair of standing stones west of the Hermit's Abode, on the way back to the outpost: bury the remains there.
    .goto 2482,66.7,84.3
    .complete -95611 >>Complete Rites of Respect
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95611 >>Turn in Rites of Respect - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 90487 >>Accept Ancient Allies - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Ancient Allies)|r
    .req todas=93747+95611
step
    >>|cffffd100The ancients' outpost|r
    >>West to the outpost.
    .goto 2482,53.59,84.35
    .turnin -90487 >>Turn in Ancient Allies - |cMC_FRIENDLY_Fraxinus|r
    .goto 2482,53.9,84.43
    .turnin -91754 >>Turn in Rub Some Dirt In It - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,53.9,84.43
    .turnin -91755 >>Turn in Leaves to Ligatures - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,53.9,84.43
    .accept 91770 >>Accept Bark Bite - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Bark Bite)|r
    .req todas=91754+91755
    .goto 2482,53.4,84.3
    .complete -91770 >>Complete Bark Bite |cff9a9a9a(put the poultice on Fraxinus)|r
    .goto 2482,53.59,84.35
    .turnin -91770 >>Turn in Bark Bite - |cMC_FRIENDLY_Fraxinus|r
step
    .se onquest,91923
    >>|cffffd100Thylaen|r
    .goto 2482,54.73,84.6
    .turnin -91923 >>Turn in Celastrus the Bitter - |cMC_FRIENDLY_Thylaen|r
step
    .se turnedin,91923
    >>|cffffd100Fine Feathered Friend|r
    >>With Celastrus the Bitter handed in, Fraxinus offers Fine Feathered Friend: the Curious Crow at {area:17050=Felblood Scar} takes it later in this guide.
    .goto 2482,53.59,84.35
    .accept 95766 >>Accept Fine Feathered Friend - |cMC_FRIENDLY_Fraxinus|r |cff9a9a9a(Fine Feathered Friend)|r
    .req todas=91770+91923
step
    .se group
    >>|cffffd100The Dying Ancients|r
    >>Sunderbark is an elite corrupted ancient (level 56) in the middle of the shrub field, back east: grouping up is advised.
    .goto 2482,53.59,84.35
    .accept 92959 >>Accept The Dying Ancients - |cMC_FRIENDLY_Fraxinus|r
    .req nivel=55;pre=91770
step
    .se group
    >>|cffffd100Sunderbark|r
    >>Sunderbark is elite: grouping up is advised.
    .goto 2482,63.1,73.8
    .complete -92959 >>Complete The Dying Ancients |cff9a9a9a(plant the seed in his remains)|r
step
    .se onquest,92959
    >>|cffffd100Fraxinus|r
    .goto 2482,53.59,84.35
    .turnin -92959 >>Turn in The Dying Ancients - |cMC_FRIENDLY_Fraxinus|r
step
    >>|cffffd100The Curious Crow|r
    >>West of the outpost to {area:17050=Felblood Scar}: the Curious Crow perches at its southern end.
    .goto 2482,48.3,86.07
    .turnin -95766 >>Turn in Fine Feathered Friend - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.3,86.07
    .accept 95317 >>Accept Notation, Notation, Notation - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Notation, Notation, Notation)|r
    .req nivel=54
    .goto 2482,48.3,86.07
    .accept 95320 >>Accept A Curious Question - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(A Curious Question)|r
step
    >>|cffffd100Felflick|r
    >>North to Felflick, a demon caged in the middle of the scar. He stood at the spot marked here every time he was met in the recording, south of where the quest data puts him.
    .goto 2482,49.3,77.1
    .turnin -95320 >>Turn in A Curious Question - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95318 >>Accept Taste of Ash - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(Taste of Ash)|r
    .req pre=95320
step
    >>|cffffd100The Ashen camp|r
    >>The Ashen Acolytes hold the camp at the north of the scar. Not every Acolyte carries notes: keep killing them after the twelve kills until you have all twelve notes. Careful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: pull the Acolytes away from them.
    .goto 2482,49.32,69.52
    .complete -95318,1 >>Kill |cMC_ENEMY_Ashen Acolyte|r
    .goto 2482,49.32,69.52
    .complete -95317,1 >>Collect |cMC_LOOT_Fel Ash Experimentation Notes|r (Ashen Acolyte)
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95318 >>Turn in Taste of Ash - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95319 >>Accept Crystalline Collection - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(Crystalline Collection)|r
    .req nivel=54;pre=95318
step
    >>|cffffd100Fel-slime crystals|r
    >>The crystals grow in the scar west and south of Felflick. The pristine one turned up at the scar's southern end, close to the Curious Crow, at the spot marked.
    .goto 2482,42.91,74.91,8,0
    .goto 2482,46.3,74.18,8,0
    .goto 2482,47.13,74.11,8,0
    .goto 2482,47.72,75.3,8,0
    .goto 2482,48.09,82.72,8,0
    .complete -95319,1 >>Collect |cMC_LOOT_Fel-Slime Crystal|r (Fel-Slime Crystal)
    .goto 2482,48.1,82.7
    .complete -95319,2 >>Collect |cMC_LOOT_Pristine Fel-Slime Crystal|r (Pristine Fel-Slime Crystal)
step
    >>|cffffd100The Curious Crow|r
    >>The Crow is just south of the pristine crystal.
    .goto 2482,48.24,85.6
    .turnin -95317 >>Turn in Notation, Notation, Notation - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.24,85.6
    .accept 95380 >>Accept A Prolific Source - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(A Prolific Source)|r
    .req nivel=54;pre=95317
    .goto 2482,48.24,85.6
    .accept 96262 >>Accept Prickly Pinecones - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Prickly Pinecones)|r
    .req nivel=54;pre=95317
step
    #completewith crow-ooze
    >>|cffffd100Slime ooze as you go|r
    >>The Noxious Slimes crawl all over the scar's southern half, and not every one leaves ooze: kill the ones you pass from here on. Careful: Awakened Fel Ash Slimes (elites, 58) ooze among the slimes: leave them be.
    .goto 2482,46.14,81.24,40,0
    .goto 2482,40.16,80.24,15,0
    .complete -95380,1 >>Collect |cMC_LOOT_Fel-Slime Ooze|r (Noxious Slime)
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95319 >>Turn in Crystalline Collection - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95378 >>Accept The Hydra's Head - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(The Hydra's Head)|r
    .req pre=95319
    .goto 2482,49.3,77.1
    .accept 95379 >>Accept A Revenge So Sweet - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Revenge So Sweet)|r
    .req nivel=54;pre=95319
step
    >>|cffffd100The warlocks|r
    >>The three warlocks and Brashann Grimdark are in and around the Ashen camp at the north of the scar. Careful: Awakened Fel Ash Slimes (58, elite) ooze about the scar: keep clear of them.
    .goto 2482,48.1,69.2,33,0
    .goto 2482,46.22,67.62,15,0
    .complete -95378,1 >>Collect |cMC_LOOT_Bones of Tyaeha Darkoath|r (Tyaeha Darkoath)
    .goto 2482,46.6,70.6,30,0
    .goto 2482,44.69,68.24,26,0
    .complete -95378,2 >>Collect |cMC_LOOT_Bones of Dazka Shadowsleep|r (Dazka Shadowsleep)
    .goto 2482,42.47,72.63
    .complete -95378,3 >>Collect |cMC_LOOT_Bones of Frezzlie Popwhiz|r (Frezzlie Popwhiz)
    .goto 2482,49.49,69.6,23,0
    .goto 2482,49.6,73.5,40,0
    .complete -95379,1 >>Kill |cMC_ENEMY_Brashann Grimdark|r
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95378 >>Turn in The Hydra's Head - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95379 >>Turn in A Revenge So Sweet - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 96435 >>Accept A Fitting End - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Fitting End)|r
    .req nivel=54;pre=95378
step
    >>|cffffd100The bone pile|r
    >>West to the bone pile by the slime pools: throw the warlocks' bones on it, then hand the quest in at the pile itself. Handing it in wakes the Awakened Fel Ash Slime, an elite (level 58) that hits hard: unless you are grouped for it, hand in and ride clear at once.
    .goto 2482,40.8,80.3
    .complete -96435 >>Complete A Fitting End
    .goto 2482,40.63,80.27
    .turnin -96435 >>Turn in A Fitting End
step
    .se group
    >>|cffffd100Amalgamated Marrow|r
    >>The bone pile wakes the Awakened Fel Ash Slime, an elite (level 58) that hits hard: grouping up is advised.
    .goto 2482,40.63,80.27
    .accept 96255 >>Accept Amalgamated Marrow
    .req nivel=54;pre=96435
    .goto 2482,40.71,80.36
    .complete -96255,1 >>Kill |cMC_ENEMY_Awakened Fel Ash Slime|r
step
    >>|cffffd100Prickly pinecones|r
    >>The pinecones lie under the healthy trees just south of the bone pile, on the scar's south-western rim, and a few east of the Crow.
    .goto 2482,39.9,83.49,8,0
    .goto 2482,39.96,83.03,8,0
    .goto 2482,39.99,84.66,8,0
    .goto 2482,41.65,86.66,8,0
    .goto 2482,42.73,87.87,8,0
    .goto 2482,51.07,86.72,8,0
    .complete -96262,1 >>Collect |cMC_LOOT_Prickly Pinecone|r (Prickly Pinecone)
step
    .se onquest,96255
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -96255 >>Turn in Amalgamated Marrow - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 96322 >>Accept A Revenge Now Bitter - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Revenge Now Bitter)|r
    .req nivel=54;pre=96255
    .goto 2482,49.3,77.2
    .complete -96322 >>Complete A Revenge Now Bitter |cff9a9a9a(Felflick: decide his fate)|r
step
    .se !has,273008,8
    >>|cffffd100Finish the slime ooze|r
    >>The slimes are thickest in the scar's south-western corner.
    .goto 2482,46.14,81.24,40,0
    .goto 2482,40.16,80.24,15,0
    .complete -95380,1 >>Collect |cMC_LOOT_Fel-Slime Ooze|r
step
    #label crow-ooze
    >>|cffffd100The Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -95380 >>Turn in A Prolific Source - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96262 >>Turn in Prickly Pinecones - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .accept 95316 >>Accept The Experimental Method - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(The Experimental Method)|r
    .req nivel=54;todas=95380+96262
step
    .se onquest,96322
    >>|cffffd100The Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96322 >>Turn in A Revenge Now Bitter - |cMC_FRIENDLY_Curious Crow|r
step
    >>|cffffd100The Ashen workstations|r
    >>Four workstations stand in the Ashen camp: throw a pinecone at each, from the south up.
    .complete -95316 >>Complete The Experimental Method
step
    >>|cffffd100The Curious Crow|r
    .goto 2482,48.24,85.6
    .turnin -95316 >>Turn in The Experimental Method - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.24,85.6
    .accept 94782 >>Accept The Western Post - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(The Western Post: for Zet'gan in {area:16848=Elderwild}, later in this guide; keep it)|r
    .req nivel=54;pre=95316
step
    >>|cffffd100Velician|r
    >>West across the slope from the scar: Velician waits alone.
    .goto 2482,36.63,78.29
    .accept 96321 >>Accept The Dying God - |cMC_FRIENDLY_Velician|r |cff9a9a9a(The Dying God)|r
step
    >>|cffffd100The Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96321 >>Turn in The Dying God - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .accept 96131 >>Accept An Oldstone But An Old Friend - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(An Oldstone But An Old Friend)|r
    .req pre=96321
step
    >>|cffffd100Ketharas|r
    >>East across the foothills to the Hermit's Abode.
    .goto 2482,73.26,81.71
    .turnin -96131 >>Turn in An Oldstone But An Old Friend - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 92612 >>Accept Aid from Moonglade - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Aid from Moonglade)|r
    .req pre=96131
step
    .se zone,616
    >>|cffffd100Fly to {area:493=Moonglade}|r
    >>Back west to Bluebell at the ancients' outpost and fly to {area:493=Moonglade}. Druids: {spell:18960=Teleport: Moonglade} is quicker. (No flight path to {area:493=Moonglade} yet? The road in is {area:1769=Timbermaw Hold}'s tunnel, from {zone:1452=Winterspring} or {zone:1448=Felwood}.)
    .fly Moonglade,493 >>Fly to {area:493=Moonglade}
step
    .se zone,618
    >>|cffffd100Fly to {area:493=Moonglade}|r
    >>Fly to {area:493=Moonglade} from {area:2255=Everlook}'s flight master. No flight path to {area:493=Moonglade} yet? The way in is the tunnel through {area:1769=Timbermaw Hold}, at the western end of {zone:1452=Winterspring}.
    .fly Moonglade,493 >>Fly to {area:493=Moonglade}
step
    >>|cffffd100Dendrite Starblaze|r
    >>North into {area:2361=Nighthaven}: Dendrite Starblaze stands in the north-east of the village, upstairs in his building: go up inside, the arrow cannot tell the floors apart.
    .goto 1450,56.11,30.53
    .turnin -92612 >>Turn in Aid from Moonglade - |cMC_FRIENDLY_Dendrite Starblaze|r
    .goto 1450,56.15,30.67
    .accept 96209 >>Accept The Ancient, Orokai - |cMC_FRIENDLY_Dendrite Starblaze|r |cff9a9a9a(The Ancient, Orokai)|r
    .req pre=92612
step
    >>|cffffd100Orokai|r
    >>South-west to Orokai, the ancient. Talk to him again when you are ready and watch what he shows you.
    .goto 1450,41.77,43.66
    .turnin -96209 >>Turn in The Ancient, Orokai - |cMC_FRIENDLY_Orokai|r
    .goto 1450,41.77,43.66
    .accept 95006 >>Accept Stolen Power - |cMC_FRIENDLY_Orokai|r |cff9a9a9a(Stolen Power)|r
    .req pre=96209
    .complete -95006 >>Complete Stolen Power |cff9a9a9a(Orokai: ready to watch)|r
step
    >>|cffffd100Dendrite Starblaze|r
    >>Dendrite Starblaze stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
    .goto 1450,56.15,30.67
    .turnin -95006 >>Turn in Stolen Power - |cMC_FRIENDLY_Dendrite Starblaze|r
    .goto 1450,56.15,30.67
    .accept 93773 >>Accept The Pact - |cMC_FRIENDLY_Dendrite Starblaze|r |cff9a9a9a(The Pact: for Ketharas)|r
    .req pre=95006
step << skip
    .se onquest,6762
    >>|cffffd100Rabine Saturna|r
    >>Rabine Saturna's house stands in {area:2361=Nighthaven}, a short walk from Dendrite Starblaze: hand her the letter from {zone:1457=Darnassus} on the way to the flight master.
    .goto 1450,51.64,44.99
    .turnin -6762 >>Turn in Rabine Saturna
    .goto 1450,51.64,44.99
    .accept 1124 >>Accept Wasteland |cff9a9a9a(For Layo Starstrike in {zone:1451=Silithus}, on the next guide: keep it)|r
    .req nivel=54;pre=1123+6762
step << skip
    .se turnedin,6762
    .se available,1124,54,1123+6762,,
    >>|cffffd100Rabine Saturna|r
    >>The letter from {zone:1457=Darnassus} is already with Rabine Saturna: take Wasteland from her, in her house in {area:2361=Nighthaven}.
    .goto 1450,51.64,44.99
    .accept 1124 >>Accept Wasteland |cff9a9a9a(For Layo Starstrike in {zone:1451=Silithus}, on the next guide: keep it)|r
    .req nivel=54;pre=1123+6762
step
    >>|cffffd100Fly to {area:2255=Everlook}|r
    >>South to {area:493=Moonglade}'s flight master (the Alliance's at the southern end of the valley, the Horde's at its south-western end) and fly to {area:2255=Everlook} for Kaylaena Springwhisper's parts order.
    .goto 1450,32.31,66.57
    .fp Moonglade,69 >>Learn the flight path: {area:493=Moonglade}
    .fly Everlook,2255 >>Fly to {area:2255=Everlook}
step
    >>|cffffd100Nami|r
    >>Nami stands between {area:2255=Everlook}'s two flight masters. Her crate holds fragile cells that fizzle out in time and when knocked about: fly straight back to the {area:16853=Tainted Foothills} and take it to Kaylaena Springwhisper without detours or fights (about four minutes in the recording). If it fizzles out anyway, Nami fills it again.
    .goto 1452,61.3,36.93
    .turnin -92008 >>Turn in Premiere Parts - |cMC_FRIENDLY_Nami|r
    .goto 1452,61.3,36.93
    .accept 92009 >>Accept Crate Expectations - |cMC_FRIENDLY_Nami|r |cff9a9a9a(Crate Expectations)|r
    .req nivel=54;pre=92008
step
    >>|cffffd100Fly to the {area:16853=Tainted Foothills}|r
    .fly Tainted Foothills,16853 >>Fly to {area:16853=Tainted Foothills}
step
    >>|cffffd100Kaylaena Springwhisper's workshop|r
    >>North from Bluebell to the workshop, crate first. Watch for Ghansurok, the elite chimaera (level 61) that prowls around the workshop.
    .goto 2482,60.08,61.72
    .complete -92009 >>Talk to |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(deliver the crate before it fizzles)|r
    .goto 2482,60.01,61.36
    .turnin -92009 >>Turn in Crate Expectations - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .turnin -92594 >>Turn in Kindling, Kinda - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .accept 92011 >>Accept Rubble Rummage - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Rubble Rummage: in {area:16866=Dae'gun}, later in this guide; keep it)|r
    .req pre=92009
step
    >>|cffffd100Ketharas|r
    >>South-east to the Hermit's Abode.
    .goto 2482,73.26,81.71
    .turnin -93773 >>Turn in The Pact - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 96930 >>Accept The Capricious Corvid - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(The Capricious Corvid: for the Curious Crow, later in this guide)|r
    .req pre=93773
    .goto 2482,73.26,81.71
    .accept 92171 >>Accept Taking to New Heights - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Taking to New Heights: for Skylord Omnuron, later in this guide)|r
    .req nivel=54;pre=93773
step
    .se onquest,96930
    >>|cffffd100The Curious Crow|r
    >>West across the foothills, past the ancients' outpost, to the Curious Crow at the southern end of {area:17050=Felblood Scar}.
    .goto 2482,48.3,86.07
    .turnin -96930 >>Turn in The Capricious Corvid - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.3,86.07
    .accept 96931 >>Accept Heading Up the Mountain - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Heading Up the Mountain: for the {area:17145=Cradle of Tranquility}, later in this guide)|r
    .req nivel=54;pre=96930
step << skip
    >>|cffffd100{area:17144=Malorne's Retreat}|r
    >>West along the southern slopes to {area:17144=Malorne's Retreat}: Fenwick Togglespring, a gnome test pilot, hangs tangled up in a tree. A sturdy branch lies just south of him.
    .goto 2482,25.27,76.04
    .accept 92702 >>Accept Branch Out - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Branch Out)|r
    .req nivel=54
    .goto 2482,24.9,77.5
    .complete -92702,1 >>Collect |cMC_LOOT_Sturdy Tree Branch|r (Sturdy Tree Branch)
    .goto 2482,25.15,76.34
    .turnin -92702 >>Turn in Branch Out - |cMC_FRIENDLY_Fenwick Togglespring|r
    .goto 2482,25.15,76.34
    .accept 92064 >>Accept Tree Free - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Tree Free)|r
    .req nivel=54;pre=92702
    .goto 2482,25.27,76.34
    .complete -92064,1 >>Kill |cMC_ENEMY_Tree Branch|r |cff9a9a9a(Tree Branch, above Fenwick's head)|r
    .goto 2482,25.15,76.34
    .turnin -92064 >>Turn in Tree Free - |cMC_FRIENDLY_Fenwick Togglespring|r
    .goto 2482,25.15,76.34
    .accept 96559 >>Accept Supply Drop - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Supply Drop)|r
    .req nivel=54;pre=92064
step << skip
    >>|cffffd100Fenwick's survival pack|r
    >>His pack fell just north of the tree. Open it, then wait half a minute while its safety lock discharges before you open it again.
    .goto 2482,25.4,74.49
    .turnin -96559 >>Turn in Supply Drop
    .goto 2482,25.4,74.49
    .accept 93383 >>Accept Contents Under Pressure |cff9a9a9a(Contents Under Pressure)|r
    .req nivel=54;pre=96559
    .goto 2482,25.4,74.49
    .turnin -93383 >>Turn in Contents Under Pressure
step
    >>|cffffd100Brerufa|r
    >>North-west to Barkskin Burrow, the furbolgs' den in the hillside: Brerufa waits just north of its mouth. The Barkskin furbolgs show as hostile until your standing with them improves, but none of them attacked in the recording: the Deadwood furbolgs in the camps around are the ones to fight. Brerufa offers more only once this first quest is handed in.
    .goto 2482,20.55,71.74
    .accept 93952 >>Accept Balance Through Strength - |cMC_FRIENDLY_Brerufa|r |cff9a9a9a(Balance Through Strength)|r
    .req nivel=54
step
    >>|cffffd100Deadwood Den Guardians|r
    >>The Deadwood furbolgs camp on the slopes north and east of Brerufa: kill their Den Guardians.
    .goto 2482,23,69.5,30,0
    .goto 2482,22.3,66,30,0
    .goto 2482,23.8,64,30,0
    .goto 2482,25.8,74,30,0
    .complete -93952,1 >>Kill |cMC_ENEMY_Deadwood Den Guardian|r
step
    >>|cffffd100Brerufa|r
    .goto 2482,20.55,71.74
    .turnin -93952 >>Turn in Balance Through Strength - |cMC_FRIENDLY_Brerufa|r
    .goto 2482,20.55,71.74
    .accept 92111 >>Accept Of Friend and Fur - |cMC_FRIENDLY_Brerufa|r |cff9a9a9a(Of Friend and Fur)|r
    .req pre=93952
step
    >>|cffffd100Osi Mistpaw|r
    >>Inside the burrow: Osi Mistpaw at the far end.
    .goto 2482,21.04,80.1
    .turnin -92111 >>Turn in Of Friend and Fur - |cMC_FRIENDLY_Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .accept 93831 >>Accept Sweetpaw Jam - |cMC_FRIENDLY_Osi Mistpaw|r |cff9a9a9a(Sweetpaw Jam)|r
    .req pre=92111
step
    >>|cffffd100Bear berries|r
    >>The bear berries grow on the slopes around the burrow: a few on the hill north of Brerufa, most of them east of the burrow. Careful: Grimroot, an elite treant (level 60), walks the slopes west of the burrow, around 16-20,58-66: give him room.
    .goto 2482,19.4,66.5,30,0
    .goto 2482,20.3,71.2,30,0
    .goto 2482,23.5,75.5,30,0
    .goto 2482,27.5,77,30,0
    .goto 2482,31,78.9,30,0
    .goto 2482,33.4,76.7,30,0
    .goto 2482,24.8,77.5,30,0
    .complete -93831,1 >>Collect |cMC_LOOT_Bear Berries|r (Bear Berries)
step
    >>|cffffd100Barkskin Burrow|r
    >>Back to Osi, then the two elders at the back of the burrow. Suma Mossmane stands beside Osi, Thobon Sapclaw a little north-west of them, where the recording met him. Suma Mossmane's moss grows around {area:16848=Elderwild}, later in this guide; Thobon Sapclaw's amulets come from the harpies at the {area:16867=Shrine of Aviana}, also later in this guide, and you bring both back here then.
    .goto 2482,21.04,80.1
    .turnin -93831 >>Turn in Sweetpaw Jam - |cMC_FRIENDLY_Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .accept 91697 >>Accept Meet the Elders - |cMC_FRIENDLY_Osi Mistpaw|r |cff9a9a9a(Meet the Elders)|r
    .req nivel=54;pre=93831
    .goto 2482,21.63,79.32
    .complete -91697,1 >>Talk to Elder Pinespeaker
    .goto 2482,21.57,78.95
    .complete -91697,2 >>Talk to Elder Mistpaw
    .goto 2482,21.57,78.95
    .turnin -91697 >>Turn in Meet the Elders
    .goto 2482,21.57,78.95
    .accept 93826 >>Accept Deal Dread to Deadwood |cff9a9a9a(Deal Dread to Deadwood: on your way back here later; keep it)|r
    .req pre=91697
    .goto 2482,20.84,79.81
    .accept 93825 >>Accept Barkbound Blessings - |cMC_FRIENDLY_Suma Mossmane|r |cff9a9a9a(Suma Mossmane: Barkbound Blessings)|r
    .req nivel=54;pre=91697
    .goto 2482,20.6,78.8
    .accept 93827 >>Accept Windswept Wards - |cMC_FRIENDLY_Thobon Sapclaw|r |cff9a9a9a(Thobon Sapclaw: Windswept Wards)|r
    .req pre=91697
step << skip
    .se onquest,91881
    >>|cffffd100The Western Post|r
    >>North up the valley to {area:16848=Elderwild}, where the Alliance outpost (Sefira Everbright, Hnaz Blunderflame) and the Horde's (Zet'gan, Ortak Lomgok) stand next to each other.
    .goto 2482,15.55,54.66
    .turnin -91881 >>Turn in The Western Post - |cMC_FRIENDLY_Sefira Everbright|r
step
    .se onquest,94782
    >>|cffffd100The Western Post|r
    >>North up the valley to {area:16848=Elderwild}, where the Horde outpost (Zet'gan, Ortak Lomgok, Kal'tinzan) and the Alliance's stand next to each other.
    .goto 2482,13.89,54.87
    .turnin -94782 >>Turn in The Western Post - |cMC_FRIENDLY_Zet'gan|r
step
    .se onquest,96830
    >>|cffffd100Ortak Lomgok|r
    .goto 2482,12.9,52.72
    .turnin -96830 >>Turn in Farsight Guided - |cMC_FRIENDLY_Ortak Lomgok|r
step
    >>|cffffd100{area:16848=Elderwild}|r
    >>The two outposts of {area:16848=Elderwild}.
    .goto 2482,13.82,54.57
    .accept 95026 >>Accept Blight No More - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Blight No More)|r
    .req nivel=54
    .goto 2482,13.82,54.57
    .accept 92609 >>Accept Feathers in Flight - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Feathers in Flight)|r
    .req nivel=54
    .goto 2482,12.9,52.72
    .accept 96616 >>Accept Herbs for the Bruised and Weary - |cMC_FRIENDLY_Ortak Lomgok|r |cff9a9a9a(Ortak Lomgok: Herbs for the Bruised and Weary, on the way back from {area:16868=Mourning's Rest})|r
    .req nivel=54
step << skip
    .se level,>=,57.6
    >>|cffffd100Final Death|r
    >>Final Death's Scourge Reanimator is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868=Mourning's Rest}.
    .goto 2482,15.55,54.66
    .accept 92591 >>Accept Final Death - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=57
step
    .se level,>=,57.85
    >>|cffffd100Final Death|r
    >>Final Death's Scourge Reanimator is level 59-60: this guide burns its bone pile once you are 58, on one of its two passes through {area:16868=Mourning's Rest}.
    .goto 2482,13.89,54.87
    .accept 92592 >>Accept Final Death - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=57
step << skip
    .se level,<,57.6
    .se group
    >>|cffffd100Final Death|r
    >>A group choice at your level: the Scourge Reanimator that answers Final Death's bone pile is level 59-60.
    .goto 2482,15.55,54.66
    .accept 92591 >>Accept Final Death - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=57
step
    .se level,<,57.85
    .se group
    >>|cffffd100Final Death|r
    >>A group choice at your level: the Scourge Reanimator that answers Final Death's bone pile is level 59-60.
    .goto 2482,13.89,54.87
    .accept 92592 >>Accept Final Death - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=57
step
    >>|cffffd100Moonveil Moss|r
    >>The moss for Suma Mossmane grows around {area:16848=Elderwild}: by the outposts and on the slopes north of them.
    .goto 2482,16,51.9,30,0
    .goto 2482,14.4,46.4,30,0
    .goto 2482,13.3,54.8,30,0
    .complete -93825,1 >>Collect |cMC_LOOT_Moonveil Moss|r (Moonveil Moss)
step
    >>|cffffd100Eluneth|r
    >>South-east to Eluneth on the slope above {area:16868=Mourning's Rest}.
    .goto 2482,18.65,61.98
    .accept 90865 >>Accept Eyes of the Watchers - |cMC_FRIENDLY_Eluneth|r |cff9a9a9a(Eluneth: Eyes of the Watchers)|r
    .req nivel=54;todas=94782
step
    >>|cffffd100Owl feathers|r
    >>The Hyjal Owls roost on the slopes between Eluneth and Barkskin Burrow: their feathers are for {area:16848=Elderwild}. Careful: Death Wailers (61, rare elites) drift over the western slopes: give them a wide berth. Careful: Grimroot, an elite treant (level 60), walks the slopes beside Eluneth. He leaves you alone unless you hit him: don't, and pull the owls away from his path.
    .goto 2482,28.91,80.98,8,0
    .goto 2482,30.63,78.88,8,0
    .goto 2482,31.61,82.92,8,0
    .goto 2482,32.8,81.1,8,0
    .goto 2482,33.24,70.51,8,0
    .goto 2482,33.78,80.03,8,0
    .goto 2482,33.85,77.87,8,0
    .goto 2482,34.14,77.79,8,0
    .complete -92609,1 >>Collect |cMC_LOOT_Hyjal Owl Feather|r (Hyjal Owl Nest)
step << skip
    >>|cffffd100Unmarked Grave|r
    >>At the northern end of {area:16868=Mourning's Rest}: something has dug up the grave. The Fleshflay Raveners around it carry what was taken.
    .goto 2482,22.45,48.74
    .accept 90702 >>Accept Disturbed Grave - |cMC_FRIENDLY_Unmarked Grave|r |cff9a9a9a(Disturbed Grave)|r
    .req nivel=54
step
    >>|cffffd100{area:16868=Mourning's Rest}|r
    >>The Scourge hold the ruins of {area:16868=Mourning's Rest}, east of {area:16848=Elderwild}: Fleshflay Raveners and Forgotten Soldiers everywhere, Eternal Sentries among them. Careful: Death Wailers (61, rare elites) drift over {area:16868=Mourning's Rest}: keep out of their way. Careful: Grimroot, the elite treant (level 60), walks the slopes on the way in. He leaves you alone unless you hit him: give him room.
    .goto 2482,21.19,58.28
    .complete -95026,1 >>Kill |cMC_ENEMY_Forgotten Soldier|r
    .goto 2482,20.99,60.14,28,0
    .goto 2482,22.7,56.9,40,0
    .goto 2482,22.8,54.4,36,0
    .goto 2482,22.6,51.6,40,0
    .goto 2482,25.6,54.3,40,0
    .goto 2482,26.5,60.5,40,0
    .complete -95026,2 >>Kill |cMC_ENEMY_Fleshflay Ravener|r
    .goto 2482,22.92,46.31,20,0
    .goto 2482,25.33,52.38,40,0
    .complete -90865,1 >>Collect |cMC_LOOT_Watcher's Eye|r (Eternal Sentry)
step << skip
    .se onquest,92591
    .se level,>=,58
    >>|cffffd100Final Death|r
    >>Burn the bone pile at the south-eastern end of {area:16868=Mourning's Rest} with the Survivor's Torch: the Scourge Reanimator that answers carries the amulet. Careful: the Scourge Reanimator is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared.
    .goto 2482,28,57.7
    .complete -92591,1 >>Collect |cMC_LOOT_Reanimator's Amulet|r (Scourge Reanimator)
step << skip
    .se onquest,92591
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    >>A group choice below level 58: the Scourge Reanimator that answers the burnt bone pile is level 59-60. Grouping up is advised; alone, this guide comes back past the pile later.
    .goto 2482,28,57.7
    .complete -92591,1 >>Collect |cMC_LOOT_Reanimator's Amulet|r (Scourge Reanimator)
step
    >>|cffffd100Eluneth and the veteran|r
    >>Back to Eluneth, then the ghostly Veteran of the Third War on your way west. He doesn't keep to one spot: players have met him anywhere in {area:16868=Mourning's Rest} from its western edge (20,60) north-east to about 25,51, so if he isn't at the arrow, look along that line.
    .goto 2482,18.65,61.98
    .turnin -90865 >>Turn in Eyes of the Watchers - |cMC_FRIENDLY_Eluneth|r
    .goto 2482,21.6,57.5
    .accept 92100 >>Accept Anywhere But Here - |cMC_FRIENDLY_Veteran of the Third War|r |cff9a9a9a(Veteran of the Third War: Anywhere But Here)|r
    .req nivel=54
step
    .se onquest,96616
    >>|cffffd100Hyjal Silphium|r
    >>North-east up the slope from the veteran, north of {area:16868=Mourning's Rest}: Ortak Lomgok's silphium grows in the meadows there, where the Horde players in our recordings picked it. Then ride west to {area:16848=Elderwild}. Careful: Death Wailers (61, rare elites) drift over these slopes: keep out of their way.
    .goto 2482,27.4,43.8,30,0
    .goto 2482,29.6,43,30,0
    .goto 2482,30,42.5,30,0
    .goto 2482,29.7,43.8,30,0
    .complete -96616,1 >>Collect |cMC_LOOT_Hyjal Silphium|r (Hyjal Silphium)
step << skip
    >>|cffffd100{area:16848=Elderwild}|r
    >>West to the Alliance outpost.
    .goto 2482,15.59,50.2
    .turnin -95027 >>Turn in Feathers in Flight - |cMC_FRIENDLY_Hnaz Blunderflame|r
    .goto 2482,15.55,54.66
    .turnin -92449 >>Turn in Blight No More - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .turnin -90702 >>Turn in Disturbed Grave - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .accept 90750 >>Accept More Work? - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(Sefira Everbright: More Work?)|r
    .req pre=92449+95026
step << skip
    .se complete,92591
    >>|cffffd100Final Death|r
    .goto 2482,15.55,54.66
    .turnin -92591 >>Turn in Final Death - |cMC_FRIENDLY_Sefira Everbright|r
step << skip
    .se turnedin,92591
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,15.55,54.66
    .accept 91688 >>Accept To the Summit of Eternity - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(To the Summit of Eternity: for Thisalee Crow, later in this guide; keep it)|r
    .req nivel=54;todas=92449+92591
step << skip
    >>|cffffd100Daythor Brellan and Sefira Everbright|r
    >>The worker Sefira Everbright means is a peasant just north of her; Daythor Brellan stands between them.
    .goto 2482,15.1,51.5
    .complete -90750,1 >>Talk to Peasant
    .goto 2482,15.43,52.05
    .turnin -90750 >>Turn in More Work? - |cMC_FRIENDLY_Daythor Brellan|r
    .goto 2482,15.43,52.05
    .accept 95218 >>Accept More of the Same - |cMC_FRIENDLY_Daythor Brellan|r |cff9a9a9a(More of the Same)|r
    .req nivel=54;pre=90750
    .goto 2482,15.55,54.66
    .turnin -95218 >>Turn in More of the Same - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .accept 94832 >>Accept Belle's Ring - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(Belle's Ring)|r
    .req nivel=54;todas=95218+90702+90750
    .goto 2482,15.43,52.05
    .turnin -94832 >>Turn in Belle's Ring - |cMC_FRIENDLY_Daythor Brellan|r
step
    >>|cffffd100{area:16848=Elderwild}|r
    >>West to the Horde outpost: Zet'gan, then Ortak Lomgok and Kal'tinzan beside him.
    .goto 2482,13.82,54.57
    .turnin -95026 >>Turn in Blight No More - |cMC_FRIENDLY_Zet'gan|r
    .goto 2482,13.82,54.57
    .turnin -92609 >>Turn in Feathers in Flight - |cMC_FRIENDLY_Zet'gan|r
    .goto 2482,13.65,53.11
    .accept 91794 >>Accept Flags of Our Forebears - |cMC_FRIENDLY_Kal'tinzan|r |cff9a9a9a(Kal'tinzan: Flags of Our Forebears: the flag and the heraldry are in {area:16866=Dae'gun}, later in this guide; keep it)|r
    .req nivel=54
    .goto 2482,12.9,52.72
    .turnin -96616 >>Turn in Herbs for the Bruised and Weary - |cMC_FRIENDLY_Ortak Lomgok|r
    .goto 2482,12.9,52.72
    .accept 96622 >>Accept A Rest Without Pain - |cMC_FRIENDLY_Ortak Lomgok|r |cff9a9a9a(A Rest Without Pain)|r
    .req nivel=54;pre=96616
step
    .se onquest,96622
    >>|cffffd100Maruke and Enho Runehoof|r
    >>Ortak Lomgok's poultice is for two of the outpost's wounded: Maruke lies at the north end of {area:16848=Elderwild}, Enho Runehoof just south of Ortak Lomgok.
    .goto 2482,11.9,48.6
    .complete -96622,2 >>Talk to |cMC_FRIENDLY_Maruke|r
    .goto 2482,12.9,53.7
    .complete -96622,1 >>Talk to |cMC_FRIENDLY_Enho Runehoof|r
    .goto 2482,12.9,52.9
    .turnin -96622 >>Turn in A Rest Without Pain - |cMC_FRIENDLY_Ortak Lomgok|r
step
    .se group
    >>|cffffd100Head Scratcher|r
    >>Head Scratcher is elite (level 60 in our data): grouping up is advised. Zet'gan's rabbit carcass lures him out in the woods by the Deadwood camps south-east of here, on part 3's way back to Barkskin Burrow; his claws come back here at the end of this guide.
    .goto 2482,13.82,54.57
    .accept 92446 >>Accept Head Scratcher - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=54;pre=92609
step
    >>|cffffd100The overlook|r
    >>West to the overlook above the valley: the veteran's old scabbard lies there. Hand his quest in at the scabbard and take the next from it, then use the scabbard in your bags to call his spirit and listen to his story.
    .goto 2482,8.75,46.48
    .turnin -92100 >>Turn in Anywhere But Here
    .goto 2482,8.75,46.48
    .accept 96550 >>Accept Battle Recall |cff9a9a9a(Battle Recall)|r
    .req nivel=54;pre=92100
    .goto 2482,8.76,46.5
    .turnin -96550 >>Turn in Battle Recall
step
    >>|cffffd100Shalla'kal and Galvinquam Leafsyre|r
    >>East past {area:16868=Mourning's Rest} into the {area:17145=Cradle of Tranquility}: Shalla'kal, the great cat, waits by the path, and Galvinquam Leafsyre rests in the ruins just south of her.
    .goto 2482,31.27,50.19
    .accept 93615 >>Accept Kits and Cats - |cMC_FRIENDLY_Shalla'kal|r |cff9a9a9a(Shalla'kal: Kits and Cats)|r
    .req nivel=54
    .goto 2482,32.86,54.34
    .accept 96979 >>Accept Sacred Refreshment - |cMC_FRIENDLY_Galvinquam Leafsyre|r |cff9a9a9a(Galvinquam Leafsyre: Sacred Refreshment)|r
    .req nivel=56
step
    >>|cffffd100Lisbael Highfeather|r
    >>East across the Cradle to Lisbael Highfeather.
    .goto 2482,41.96,52.11
    .accept 96145 >>Accept Past Wing and Claw - |cMC_FRIENDLY_Lisbael Highfeather|r |cff9a9a9a(Past Wing and Claw: for Phoebe Highfeather, later in this guide; keep it)|r
step
    .se onquest,96931
    >>|cffffd100Jereman|r
    >>North to the old bridge over the Cradle: touch the crow effigy on it and Jereman, the crow wild god, appears.
    .goto 2482,41.65,45.92
    .turnin -96931 >>Turn in Heading Up the Mountain - |cMC_FRIENDLY_Jereman|r
    .goto 2482,41.65,45.92
    .accept 96939 >>Accept The Balance of Life and Death - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(The Balance of Life and Death)|r
    .req pre=96931
    .goto 2482,41.65,45.92
    .accept 96978 >>Accept Violent Venison - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(Violent Venison)|r
    .req pre=96931
step
    >>|cffffd100The falls and the first kitten|r
    >>Fill Galvinquam Leafsyre's gourd at the falls beside the bridge. Solstice, one of Shalla'kal's kittens, plays just west of the falls: walk up to her.
    .goto 2482,41.6,44.6
    .complete -96979 >>Complete Sacred Refreshment |cff9a9a9a(fill the gourd)|r
    .goto 2482,38.5,47.3
    .complete -93615,1 >>Talk to |cMC_FRIENDLY_Solstice|r
step << skip
    >>|cffffd100Johun "Punchy" Dillas's camp|r
    >>North to Johun "Punchy" Dillas and his crates. Drive the skunks out from behind the crates without attacking them.
    .goto 2482,43.93,38.21
    .accept 92015 >>Accept Area Denial Skunks - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Area Denial Skunks)|r
    .req nivel=54
    .goto 2482,43.4,36.6
    .complete -92015 >>Complete Area Denial Skunks
    .goto 2482,43.65,36.27
    .turnin -92015 >>Turn in Area Denial Skunks - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .accept 92014 >>Accept Fox Hole - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Fox Hole)|r
    .req nivel=54;pre=92015
step
    >>|cffffd100Brie|r
    >>Brie, the second kitten, plays just west of Johun "Punchy" Dillas's camp.
    .goto 2482,41.4,36.4
    .complete -93615,3 >>Talk to |cMC_FRIENDLY_Brie|r
step << skip
    >>|cffffd100Foxes|r
    >>The Rustleaf Foxes are thick in the woods around Johun "Punchy" Dillas's camp. Careful: Jezerelle the Swaying (61, rare) walks the woods north of the camp, and a Bannerwing Survivor (60, rare) can turn up there too: leave them be.
    .goto 2482,42.5,35
    .complete -92014,1 >>Collect |cMC_LOOT_Rustleaf Fox Tail|r (Rustleaf Fox)
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .turnin -92014 >>Turn in Fox Hole - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .accept 96992 >>Accept Resupply - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Resupply)|r
    .req nivel=54;pre=92014
step
    .se onquest,96978
    >>|cffffd100Kala'th|r
    >>West across the Cradle to Kala'th, another of the wild gods.
    .goto 2482,28.59,43.12
    .turnin -96978 >>Turn in Violent Venison - |cMC_FRIENDLY_Kala'th|r
    .goto 2482,28.59,43.12
    .accept 93617 >>Accept Prey and Predator - |cMC_FRIENDLY_Kala'th|r |cff9a9a9a(Prey and Predator)|r
    .req pre=96978
step << skip
    >>|cffffd100The burnt buildings|r
    >>The burnt buildings stand in the meadows east of Kala'th: the nails and brackets lie among the rubble.
    .goto 2482,31.38,44.31,8,0
    .goto 2482,31.39,44.66,8,0
    .goto 2482,31.9,44.79,8,0
    .goto 2482,33.9,48.24,8,0
    .goto 2482,34.08,47.83,8,0
    .complete -96992,1 >>Collect |cMC_LOOT_Nail|r (Nail)
    .goto 2482,31.38,44.31,8,0
    .goto 2482,31.39,44.66,8,0
    .goto 2482,33.18,42.27,8,0
    .goto 2482,33.49,41.06,8,0
    .goto 2482,33.99,48.35,8,0
    .complete -96992,2 >>Collect |cMC_LOOT_Metal Bracket|r (Metal Bracket)
step
    .se onquest,93617
    >>|cffffd100Predatory stags|r
    >>The Predatory Hyjal Stags roam the same meadows, east of Kala'th. Careful: Spectral Frostwyrms (61, elites) circle over the western meadows: keep out from under them.
    .goto 2482,35.16,41.81
    .complete -93617,1 >>Kill |cMC_ENEMY_Predatory Hyjal Stag|r
step
    .se onquest,93617
    >>|cffffd100Kala'th|r
    .goto 2482,28.59,43.12
    .turnin -93617 >>Turn in Prey and Predator - |cMC_FRIENDLY_Kala'th|r
step
    .se onquest,96939
    >>|cffffd100Marrosis|r
    >>South to Marrosis, another wild god, at {area:16868=Mourning's Rest}'s eastern edge.
    .goto 2482,26.99,50.17
    .turnin -96939 >>Turn in The Balance of Life and Death - |cMC_FRIENDLY_Marrosis|r
    .goto 2482,26.99,50.17
    .accept 92317 >>Accept Stolen Life - |cMC_FRIENDLY_Marrosis|r |cff9a9a9a(Stolen Life: for Ketharas, later in this guide; keep it)|r
    .req pre=96939
    .goto 2482,26.99,50.17
    .accept 96957 >>Accept Bone Sweet Bone - |cMC_FRIENDLY_Marrosis|r |cff9a9a9a(Bone Sweet Bone)|r
    .req pre=96939
step
    .se onquest,96957
    >>|cffffd100Bones and stolen life|r
    >>The sun-bleached bones lie all over {area:16868=Mourning's Rest}; the Fleshflay Raveners there carry the drop of stolen life. Careful: Death Wailers (61, rare elites) drift over {area:16868=Mourning's Rest}: keep out of their way. Spectral Frostwyrms (61, elites) circle over the meadows around it: keep out from under them.
    .goto 2482,22.9,54.65,8,0
    .goto 2482,23.27,54.93,8,0
    .goto 2482,23.67,53.94,8,0
    .goto 2482,24.36,56.81,8,0
    .goto 2482,24.57,50.7,8,0
    .goto 2482,24.72,49.86,8,0
    .goto 2482,25.09,56.88,8,0
    .goto 2482,25.18,50.09,8,0
    .complete -96957,1 >>Collect |cMC_LOOT_Sun-Bleached Bone|r (Sun-Bleached Bone)
    .goto 2482,26.2,52.71,40,0
    .goto 2482,22.8,54.4,36,0
    .goto 2482,23.3,47.8,40,0
    .complete -92317,1 >>Collect |cMC_LOOT_Drop of Stolen Life|r (Fleshflay Ravener, Forgotten Soldier)
step
    .se onquest,92591+92592
    .se level,>=,58
    >>|cffffd100Final Death|r
    >>Burn the bone pile at the south-eastern end of {area:16868=Mourning's Rest} with the Survivor's Torch: the Scourge Reanimator that answers carries the amulet. The hand-in waits for the ride back to {area:16848=Elderwild} at the end of this guide. Careful: the Scourge Reanimator is level 59-60: burn the bone pile last, at full health, with the ruins around it cleared.
    .goto 2482,28,57.7
    .complete -92592,1 >>Collect |cMC_LOOT_Reanimator's Amulet|r (Scourge Reanimator)
step << skip
    .se onquest,92591
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    >>A group choice below level 58: the Scourge Reanimator that answers the burnt bone pile is level 59-60. Grouping up is advised. The hand-in waits for the ride back to {area:16848=Elderwild} at the end of this guide.
    .goto 2482,28,57.7
    .complete -92591,1 >>Collect |cMC_LOOT_Reanimator's Amulet|r (Scourge Reanimator)
step
    .se onquest,92592
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    >>A group choice below level 58: the Scourge Reanimator that answers the burnt bone pile is level 59-60. Grouping up is advised. Zet'gan takes the amulet on the ride back to {area:16848=Elderwild} at the end of this guide.
    .goto 2482,28,57.7
    .complete -92592,1 >>Collect |cMC_LOOT_Reanimator's Amulet|r (Scourge Reanimator)
step
    .se onquest,96957
    >>|cffffd100Marrosis|r
    .goto 2482,26.99,50.17
    .turnin -96957 >>Turn in Bone Sweet Bone - |cMC_FRIENDLY_Marrosis|r
step
    >>|cffffd100Whisperfur|r
    >>The last kitten, Whisperfur, plays at the southern end of {area:16868=Mourning's Rest}.
    .goto 2482,27,61.9
    .complete -93615,2 >>Talk to |cMC_FRIENDLY_Whisperfur|r
step
    >>|cffffd100Shalla'kal and Galvinquam Leafsyre|r
    >>North to Shalla'kal, then Galvinquam Leafsyre in the ruins south of her.
    .goto 2482,31.35,50.48
    .turnin -93615 >>Turn in Kits and Cats - |cMC_FRIENDLY_Shalla'kal|r
    .goto 2482,32.86,54.34
    .turnin -96979 >>Turn in Sacred Refreshment - |cMC_FRIENDLY_Galvinquam Leafsyre|r
step
    >>|cffffd100Corrupted Growth|r
    >>East from the Cradle towards the {area:16867=Shrine of Aviana}, where the Wormwing harpies nest: a corrupted growth on the shrine's western slope starts a quest for Phoebe Highfeather.
    .goto 2482,48.38,56.37
    .accept 96296 >>Accept Fetid Corruption - |cMC_FRIENDLY_Corrupted Growth|r |cff9a9a9a(Fetid Corruption)|r
    .goto 2482,52.6,60.3
    .complete -96296 >>Complete Fetid Corruption |cff9a9a9a(remove the corrupted knots on the trees just north-west of the shrine, on your way)|r
step
    .se onquest,92171
    >>|cffffd100Skylord Omnuron|r
    >>Skylord Omnuron and Phoebe Highfeather stand together at the {area:16867=Shrine of Aviana}.
    .goto 2482,54.23,63.78
    .turnin -92171 >>Turn in Taking to New Heights - |cMC_FRIENDLY_Skylord Omnuron|r
    .goto 2482,54.23,63.78
    .accept 92500 >>Accept A Bit of the Sky - |cMC_FRIENDLY_Skylord Omnuron|r |cff9a9a9a(A Bit of the Sky: for Ketharas, later in this guide)|r
    .req pre=92171
step
    .se onquest,96145
    >>|cffffd100Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .turnin -96145 >>Turn in Past Wing and Claw - |cMC_FRIENDLY_Phoebe Highfeather|r
step
    >>|cffffd100The {area:16867=Shrine of Aviana}|r
    .goto 2482,54.35,63.82
    .turnin -96296 >>Turn in Fetid Corruption - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.23,63.78
    .accept 91883 >>Accept Spear of the Skylord - |cMC_FRIENDLY_Skylord Omnuron|r |cff9a9a9a(Skylord Omnuron: Spear of the Skylord)|r
    .req nivel=55
    .goto 2482,54.35,63.82
    .accept 92147 >>Accept Highfeather Helper - |cMC_FRIENDLY_Phoebe Highfeather|r |cff9a9a9a(Phoebe Highfeather: Highfeather Helper)|r
    .goto 2482,54.35,63.82
    .accept 96252 >>Accept Tarnished Treasures - |cMC_FRIENDLY_Phoebe Highfeather|r |cff9a9a9a(Tarnished Treasures)|r
    .req nivel=55
step
    >>|cffffd100The harpy grounds|r
    >>The Wormwing harpies nest on the slopes north-west of the shrine. They drop the pinfeathers and Thobon Sapclaw's amulets; the bangles lie in their nests, the Jewel of the Horizon in a nest on the western slope, and Zarrat Wormwing, who has Omnuron's spear, is among them. The corrupted knots grow on the trees just north-west of the shrine.
    .goto 2482,54.3,61.5,40,0
    .goto 2482,55.8,59.1,40,0
    .goto 2482,52.2,58.9,40,0
    .goto 2482,54.4,57.9,40,0
    .goto 2482,50.1,57,40,0
    .goto 2482,46.23,59.14,29,0
    .complete -92147,1 >>Collect |cMC_LOOT_Wormwing Pinfeather|r (Wormwing Ambusher, Zarrat Wormwing, Wormwing Harpy)
    .goto 2482,54.4,61.3,40,0
    .goto 2482,54.8,58.1,40,0
    .goto 2482,52.1,58.7,40,0
    .goto 2482,49.8,57,40,0
    .goto 2482,46.25,59.25,40,0
    .complete -93827,1 >>Collect |cMC_LOOT_Enchanted Harpy Amulet|r (Wormwing Ambusher, Zarrat Wormwing, Wormwing Windwitch)
    .goto 2482,47.72,59.49,8,0
    .goto 2482,48.67,57.04,8,0
    .goto 2482,50.03,59.67,8,0
    .goto 2482,52.55,59.79,8,0
    .goto 2482,52.71,60.67,8,0
    .goto 2482,53.27,60.51,8,0
    .complete -96252,1 >>Collect |cMC_LOOT_Tarnished Highfeather Bangle|r (Tarnished Highfeather Bangle)
    .goto 2482,47.7,59.4
    .complete -92500,1 >>Collect |cMC_LOOT_The Jewel of the Horizon|r (Jewel of the Horizon)
    .goto 2482,48.52,57.03,40,0
    .goto 2482,52.29,57.04,39,0
    .goto 2482,54.3,61.4,40,0
    .goto 2482,54.5,58.1,38,0
    .complete -91883,1 >>Collect |cMC_LOOT_Omnuron's Spear|r (Zarrat Wormwing)
step
    >>|cffffd100The {area:16867=Shrine of Aviana}|r
    .goto 2482,54.23,63.78
    .turnin -91883 >>Turn in Spear of the Skylord - |cMC_FRIENDLY_Skylord Omnuron|r
    .goto 2482,54.35,63.82
    .turnin -92147 >>Turn in Highfeather Helper - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .turnin -96252 >>Turn in Tarnished Treasures - |cMC_FRIENDLY_Phoebe Highfeather|r
step
    .se !zone,17144
    >>|cffffd100The way into the Deadwood camps|r
    >>The Deadwood camps fill {area:17144=Malorne's Retreat}, a sunken valley whose northern end runs in under the cliffs: there is no way down into it from {area:16868=Mourning's Rest}. Go round to the valley's mouth in the south-east and follow it west, then north up into the camps, as players do.
    .goto 2482,36.1,75.4,20
    .goto 2482,23.9,66.5,20
step
    >>|cffffd100The Deadwood camps|r
    >>South-west back towards Barkskin Burrow: the Deadwood camps on the slopes east of the burrow hold the Totemics and Fel-Tenders. An elite named Head Scratcher (level 60) may roam the camps' eastern end.
    .goto 2482,36.3,71.91,40,0
    .goto 2482,38.68,67.25,40,0
    .goto 2482,30.11,74.56,40,0
    .goto 2482,31.24,82.24,40,0
    .goto 2482,23.62,65.49,40,0
    .goto 2482,28.14,59.95,40,0
    .complete -93826,1 >>Kill |cMC_ENEMY_Deadwood Totemic|r
    .goto 2482,36.7,69.01,40,0
    .goto 2482,36.04,74.52,36,0
    .goto 2482,31.75,74.24,40,0
    .goto 2482,30.93,81.84,25,0
    .goto 2482,26.16,74.1,29,0
    .goto 2482,23.9,68.49,40,0
    .goto 2482,28.63,59.71,40,0
    .complete -93826,2 >>Kill |cMC_ENEMY_Deadwood Fel-Tender|r
step
    .se group
    .se onquest,92446
    >>|cffffd100Head Scratcher|r
    >>Head Scratcher is elite (level 60 in our data): grouping up is advised. Put Zet'gan's rabbit carcass down in the woods at the camps' eastern end, where the Horde players in our recordings fought him, and take his claws.
    .goto 2482,35.4,71.3
    .complete -92446,1 >>Collect |cMC_LOOT_Head Scratcher's Scratchers|r (Head Scratcher)
step
    >>|cffffd100Barkskin Burrow|r
    >>Into the burrow for the elders, Suma Mossmane and Thobon Sapclaw.
    .goto 2482,21.63,79.32
    .turnin -93826 >>Turn in Deal Dread to Deadwood
    .goto 2482,20.84,79.81
    .turnin -93825 >>Turn in Barkbound Blessings - |cMC_FRIENDLY_Suma Mossmane|r
    .goto 2482,20.6,78.8
    .turnin -93827 >>Turn in Windswept Wards - |cMC_FRIENDLY_Thobon Sapclaw|r
step
    >>|cffffd100Galvinquam Leafsyre|r
    >>North-east into the {area:17145=Cradle of Tranquility}: Galvinquam Leafsyre rests in the ruins south of Shalla'kal, on your way.
    .goto 2482,32.86,54.34
    .accept 96991 >>Accept Trail Assist - |cMC_FRIENDLY_Galvinquam Leafsyre|r |cff9a9a9a(Trail Assist: for Marn Euhorn at the {area:16849=Summit of Eternity}, later in this guide)|r
    .req pre=96979
step
    >>|cffffd100Jereman|r
    >>On to the old bridge over the Cradle: touch the crow effigy on it and Jereman appears again.
    .goto 2482,41.65,45.92
    .accept 96964 >>Accept A Clever Creature - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(A Clever Creature: for Renalard in {area:16866=Dae'gun}, just ahead)|r
    .req pre=96931
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    >>North-east across the Cradle to Johun "Punchy" Dillas's camp at the edge of {area:16866=Dae'gun}.
    .goto 2482,43.93,38.21
    .turnin -96992 >>Turn in Resupply - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.93,38.21
    .accept 92593 >>Accept Avalanche of Corruption - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Avalanche of Corruption)|r
    .req nivel=54;pre=96992
step
    >>|cffffd100Elaena Moonwhisper, Witherbeard and Yashiro|r
    >>Into {area:16866=Dae'gun}, north of the Cradle: the ruins of a Horde base, now held by demons. Elaena Moonwhisper and Witherbeard camp at its western edge; Yashiro, a blademaster, waits a little east of them. Doomguards (elites, levels 58-59) walk among the demons: pull carefully.
    .goto 2482,43.64,32.31
    .accept 92960 >>Accept Siphoned Ephemeral Essence - |cMC_FRIENDLY_Elaena Moonwhisper|r |cff9a9a9a(Elaena Moonwhisper: Siphoned Ephemeral Essence)|r
    .goto 2482,43.61,32.16
    .accept 95793 >>Accept Stemming the Demon Tide - |cMC_FRIENDLY_Witherbeard|r |cff9a9a9a(Witherbeard: Stemming the Demon Tide)|r
    .goto 2482,49.19,32.67
    .accept 96959 >>Accept Blademaster's Bonfires - |cMC_FRIENDLY_Yashiro|r |cff9a9a9a(Yashiro: Blademaster's Bonfires)|r
step
    >>|cffffd100Maerion Thaelemaches|r
    >>North-east to Maerion Thaelemaches at the northern ruins of {area:16866=Dae'gun}: take Maerion's Misery so the Defiling Hounds drop their spikes while you work the other errands here. Careful: Legion Hulks (60, rare elites) stomp through {area:16866=Dae'gun}'s camps, and Doomguard Xarkul, an elite (level 61), walks this corner: give them room.
    .goto 2482,63.2,25.8
    .accept 97009 >>Accept Maerion's Misery - |cMC_FRIENDLY_Maerion Thaelemaches|r |cff9a9a9a(Maerion Thaelemaches: Maerion's Misery)|r
step
    .se onquest,96964
    >>|cffffd100Renalard|r
    >>South-east across {area:16866=Dae'gun} to Renalard, the wild god, indoors at its south-eastern edge.
    .goto 2482,59.93,49.31
    .turnin -96964 >>Turn in A Clever Creature - |cMC_FRIENDLY_Renalard|r
    .goto 2482,59.93,49.31
    .accept 92335 >>Accept Ashes of the Legion Ascent - |cMC_FRIENDLY_Renalard|r |cff9a9a9a(Ashes of the Legion Ascent: for Ketharas, later in this guide)|r
    .req pre=96964
    .goto 2482,59.93,49.31
    .accept 96971 >>Accept To Outfox a Demon - |cMC_FRIENDLY_Renalard|r |cff9a9a9a(To Outfox a Demon)|r
    .req pre=96964
step
    >>|cffffd100{area:16866=Dae'gun}|r
    >>Work west back through {area:16866=Dae'gun}: the Felguard Sentinels and Defiling Hounds are everywhere, the hounds carry the essence, and the Horde base's rubble (wire, scrap and dung) lies all over it.
    .goto 2482,50.86,36.41
    .complete -95793,1 >>Kill |cMC_ENEMY_Felguard Sentinel|r
    .goto 2482,61.75,31.79,40,0
    .goto 2482,59.3,35.76,40,0
    .goto 2482,56.44,41.38,17,0
    .goto 2482,51.59,37.23,40,0
    .complete -92960,1 >>Collect |cMC_LOOT_Ephemeral Essence|r (Defiling Hound)
    .goto 2482,50.11,37.25,8,0
    .goto 2482,51.47,37.99,8,0
    .goto 2482,53.25,34.08,8,0
    .goto 2482,56.8,44.23,8,0
    .goto 2482,61.85,41.12,8,0
    .complete -92011,1 >>Collect |cMC_LOOT_Frayed Wire|r (Frayed Wire)
    .goto 2482,56.47,46.25,8,0
    .goto 2482,60.12,46.59,8,0
    .goto 2482,61.98,40.34,8,0
    .goto 2482,63.81,40.3,8,0
    .complete -92011,2 >>Collect |cMC_LOOT_Calcified Excrement|r (Calcified Excrement)
    .goto 2482,55.18,41.22,8,0
    .goto 2482,55.52,41.75,8,0
    .goto 2482,57.31,40.66,8,0
    .goto 2482,58.78,28.27,8,0
    .goto 2482,59,37.84,8,0
    .complete -92011,3 >>Collect |cMC_LOOT_Warped Metal Scrap|r (Warped Metal Scrap)
    .goto 2482,54.8,40
    .complete -96959,2 >>Use |cMC_PICK_Southeast Bonfire|r |cff9a9a9a(light it)|r
    .goto 2482,49.1,36
    .complete -96959,1 >>Use |cMC_PICK_South Bonfire|r |cff9a9a9a(light it)|r
    .goto 2482,49.25,36.02,8,0
    .goto 2482,49.62,37.09,8,0
    .goto 2482,50.11,37.25,8,0
    .goto 2482,50.63,36.67,8,0
    .goto 2482,51.47,37.99,8,0
    .goto 2482,56.1,43.48,8,0
    .goto 2482,56.76,43.84,8,0
    .goto 2482,56.8,44.23,8,0
    .complete -96971,1 >>Collect |cMC_LOOT_Abandoned Supplies|r (Abandoned Supplies)
    .goto 2482,49.5,34.6
    .complete -92335,1 >>Collect |cMC_LOOT_Azgalor's Ashes|r (Azgalor's Ashes)
    .goto 2482,50.86,36.41
    .complete -91794,2 >>Collect |cMC_LOOT_Scrap of Horde Heraldry|r (Felguard Sentinel)
    .goto 2482,49.65,37.12,8,0
    .goto 2482,49.7,31.78,8,0
    .goto 2482,53.07,33.84,8,0
    .goto 2482,59.37,40.97,8,0
    .complete -91794,1 >>Collect |cMC_LOOT_Horde Flag|r (Horde Flag)
    .goto 2482,61.6,41.5
    .accept 96998 >>Accept Tribal Colors - |cMC_FRIENDLY_Troll Remains|r |cff9a9a9a(Troll Remains: Tribal Colors, for Zet'gan in {area:16848=Elderwild}; keep it)|r
    .req nivel=54
step
    >>|cffffd100Elaena Moonwhisper, Witherbeard and Yashiro|r
    .goto 2482,43.64,32.31
    .turnin -92960 >>Turn in Siphoned Ephemeral Essence - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.61,32.16
    .turnin -95793 >>Turn in Stemming the Demon Tide - |cMC_FRIENDLY_Witherbeard|r
    .goto 2482,49.2,32.7
    .turnin -96959 >>Turn in Blademaster's Bonfires - |cMC_FRIENDLY_Yashiro|r
step
    >>|cffffd100Drawing Down the Malevolent|r
    >>Bethra'zel the Feeble and Mazzogore are level 60 elites until Elaena Moonwhisper's eye drains them: drain each one first, then fight it. Drained, they are no longer elite and you can take them alone; players in our recordings killed both once drained.
    .goto 2482,43.64,32.31
    .accept 96003 >>Accept Drawing Down the Malevolent - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .req nivel=54;pre=92960
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .turnin -92593 >>Turn in Avalanche of Corruption - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
step
    .se onquest,96003
    >>|cffffd100Bethra'zel the Feeble|r
    >>North-east to Bethra'zel the Feeble. Drain him first: use Elaena Moonwhisper's eye on him, and only then fight him. Undrained, he and Mazzogore are level 60 elites. Doomguard Xarkul, an elite (level 61), walks this corner of {area:16866=Dae'gun}: keep out of his way. Careful: Legion Hulks (60, rare elites) stomp through {area:16866=Dae'gun}'s camps: give them room.
    .goto 2482,58.6,32.3
    .complete -96003,1 >>Kill |cMC_ENEMY_Bethra'zel the Feeble|r |cff9a9a9a(Bethra'zel the Feeble)|r
step
    .se onquest,97009
    >>|cffffd100Maerion Thaelemaches|r
    >>North-east back to Maerion Thaelemaches, in the corner of {area:16866=Dae'gun} where Bethra'zel the Feeble stands: the Defiling Hounds around him drop any spikes you still need. Careful: Legion Hulks (60, rare elites) stomp through {area:16866=Dae'gun}'s camps, and Doomguard Xarkul, an elite (level 61), walks this corner: give them room.
    .goto 2482,63.5,31.61,25,0
    .goto 2482,60.43,31.14,40,0
    .goto 2482,56.64,41.89,29,0
    .goto 2482,53.23,41.3,37,0
    .goto 2482,49.79,43.24,30,0
    .goto 2482,51.46,35.4,40,0
    .goto 2482,51.86,31.58,19,0
    .complete -97009,1 >>Collect |cMC_LOOT_Felhound Spike|r (Defiling Hound)
    .goto 2482,63.21,25.9
    .turnin -97009 >>Turn in Maerion's Misery - |cMC_FRIENDLY_Maerion Thaelemaches|r
step
    .se onquest,96003
    >>|cffffd100Mazzogore|r
    >>South-west to Mazzogore the Weak, in the middle of {area:16866=Dae'gun}: drain him with the eye first, as Bethra'zel the Feeble, then kill him. Undrained, he is a level 60 elite. Careful: Doomguards (elites, 58-59) stand around him: pull him out to you.
    .goto 2482,51.85,37.92
    .complete -96003,2 >>Kill |cMC_ENEMY_Mazzogore|r |cff9a9a9a(Mazzogore the Weak)|r
step
    .se complete,96003
    >>|cffffd100Elaena Moonwhisper|r
    .goto 2482,43.64,32.31
    .turnin -96003 >>Turn in Drawing Down the Malevolent - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.64,32.31
    .accept 96025 >>Accept As the Crow Flies - |cMC_FRIENDLY_Elaena Moonwhisper|r |cff9a9a9a(As the Crow Flies: for Thisalee Crow at the Summit)|r
    .req pre=96003
step
    .se onquest,96971
    >>|cffffd100Renalard|r
    >>South-east to Renalard.
    .goto 2482,59.93,49.31
    .turnin -96971 >>Turn in To Outfox a Demon - |cMC_FRIENDLY_Renalard|r
step
    >>|cffffd100The {area:16849=Summit of Eternity}|r
    >>East up to the {area:16849=Summit of Eternity}, the druids' camp. Fayran Elthas, the flight master, stands at its north end; Marn Euhorn, Toron Rockhoof and Thisalee Crow along the path south; Tiala Whitemane indoors next to Thisalee; Sebelia, the innkeeper, at the south-east end.
    .goto 2482,68.7,44.1
    .fp Summit of Eternity,559 >>Learn the flight path: {area:16849=Summit of Eternity} - |cMC_FRIENDLY_Fayran Elthas|r
    .goto 2482,68.28,46.7
    .turnin -96991 >>Turn in Trail Assist - |cMC_FRIENDLY_Marn Euhorn|r
    .goto 2482,70.85,51.38
    .accept 93197 >>Accept Mending Communications - |cMC_FRIENDLY_Sebelia|r |cff9a9a9a(Sebelia: Mending Communications: for Innkeeper Vizzie in {area:2255=Everlook}, at the end)|r
    .goto 2482,70.85,51.38
    .home 16849 >>Set your Hearthstone: {area:16849=Summit of Eternity}
step << skip
    .se onquest,91688
    >>|cffffd100Thisalee Crow|r
    .goto 2482,68.91,50.03
    .turnin -91688 >>Turn in To the Summit of Eternity - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se onquest,96025
    >>|cffffd100As the Crow Flies|r
    >>Thisalee Crow, at the Summit, for Elaena Moonwhisper's message.
    .goto 2482,68.91,50.03
    .turnin -96025 >>Turn in As the Crow Flies - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se group
    >>|cffffd100The Summit's Blackthorne quests|r
    >>A group stop: the Blackthorne camps north-east of the Summit hold elite Outrunners, Priests and a Courier (60) as often as the Cultists and Adepts, with Ve'han Talongrasp (60, elite) in the middle and Ghansurok (61, elite) on the ridge. Grouping up is encouraged, look for people to do it with. Skip these if you are alone.
    .goto 2482,68.28,46.7
    .accept 92017 >>Accept Cleansing Winds - |cMC_FRIENDLY_Marn Euhorn|r |cff9a9a9a(Marn Euhorn: Cleansing Winds)|r
    .req nivel=56
    .goto 2482,68.83,47.43
    .accept 92533 >>Accept Twisted Tools - |cMC_FRIENDLY_Toron Rockhoof|r |cff9a9a9a(Toron Rockhoof: Twisted Tools)|r
    .req nivel=56
    .goto 2482,68.91,50.03
    .accept 93584 >>Accept Cult Closure - |cMC_FRIENDLY_Thisalee Crow|r |cff9a9a9a(Thisalee Crow: Cult Closure)|r
    .goto 2482,68.79,50.56
    .accept 93407 >>Accept A Thorn in the Paw - |cMC_FRIENDLY_Tiala Whitemane|r |cff9a9a9a(Tiala Whitemane: A Thorn in the Paw)|r
step
    >>|cffffd100Fly to the {area:16853=Tainted Foothills}|r
    >>Fly down to Bluebell for Kaylaena Springwhisper and Ketharas.
    .fly Tainted Foothills,16853 >>Fly to {area:16853=Tainted Foothills}
step
    >>|cffffd100Kaylaena Springwhisper's workshop|r
    >>North to the workshop. Turn the two gears and connect the two battery terminals on both sides of her glaive thrower. Ghansurok, the elite chimaera (level 61), prowls around the workshop: watch for him while you work.
    .goto 2482,60.01,61.36
    .turnin -92011 >>Turn in Rubble Rummage - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .accept 92328 >>Accept Siegecraft - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Siegecraft)|r
    .req nivel=54;pre=92011
    .goto 2482,60.6,61.2
    .complete -92328 >>Complete Siegecraft
    .goto 2482,60.01,61.36
    .turnin -92328 >>Turn in Siegecraft - |cMC_FRIENDLY_Kaylaena Springwhisper|r
step
    .se onquest,92317
    >>|cffffd100Ketharas|r
    >>South-east to the Hermit's Abode with what the wild gods and Omnuron gave you.
    .goto 2482,73.26,81.71
    .turnin -92317 >>Turn in Stolen Life - |cMC_FRIENDLY_Ketharas|r
step
    .se onquest,92335
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92335 >>Turn in Ashes of the Legion Ascent - |cMC_FRIENDLY_Ketharas|r
step
    .se onquest,92500
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92500 >>Turn in A Bit of the Sky - |cMC_FRIENDLY_Ketharas|r
step
    .se turnedin,92317
    .se turnedin,92335
    .se turnedin,92500
    >>|cffffd100The Staff of the Mountain|r
    .goto 2482,73.26,81.71
    .accept 90647 >>Accept The Staff of the Mountain - |cMC_FRIENDLY_Ketharas|r
    .req nivel=54;todas=92317+92335+92500
step
    .se onquest,91794+96998+92592
    >>|cffffd100Back to {area:16848=Elderwild}|r
    >>Horde: ride west across the foothills and north up the valley to {area:16848=Elderwild}, about four minutes, for Kal'tinzan's flags, Zet'gan's amulet and his war paint wrap, then back up to the Summit.
    .goto 2482,13.7,53.1
    .turnin -91794 >>Turn in Flags of Our Forebears - |cMC_FRIENDLY_Kal'tinzan|r
    .goto 2482,13.82,54.57
    .turnin -96998 >>Turn in Tribal Colors - |cMC_FRIENDLY_Zet'gan|r
step << skip
    .se complete,92591
    >>|cffffd100Back to {area:16848=Elderwild}|r
    >>Alliance: the amulet from the second pass goes to Sefira Everbright: ride west across the foothills and north up the valley to {area:16848=Elderwild}, about four minutes, then back up to the Summit.
    .goto 2482,15.55,54.66
    .turnin -92591 >>Turn in Final Death - |cMC_FRIENDLY_Sefira Everbright|r
step
    .se complete,92592
    >>|cffffd100Zet'gan|r
    .goto 2482,13.89,54.87
    .turnin -92592 >>Turn in Final Death - |cMC_FRIENDLY_Zet'gan|r
step << skip
    .se turnedin,92591
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,15.55,54.66
    .accept 91688 >>Accept To the Summit of Eternity - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(Sefira Everbright: for Thisalee Crow at the Summit, next)|r
    .req nivel=54;todas=92449+92591
step
    .se turnedin,92592
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,13.89,54.87
    .accept 95248 >>Accept To the Summit of Eternity - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Zet'gan: for Thisalee Crow at the Summit, next)|r
    .req nivel=54;todas=92592+94782+95026
step
    .se onquest,92446
    >>|cffffd100Zet'gan|r
    .goto 2482,13.89,54.87
    .turnin -92446 >>Turn in Head Scratcher - |cMC_FRIENDLY_Zet'gan|r
step
    >>|cffffd100Up to the {area:16849=Summit of Eternity}|r
    >>Back up to the {area:16849=Summit of Eternity}: Bluebell, at the ancients' outpost, flies there, and your Hearthstone is bound there.
    .fly Summit of Eternity,16849 >>Fly to {area:16849=Summit of Eternity}
step
    .se onquest,90647
    >>|cffffd100Tiala Whitemane|r
    >>Indoors at the Summit, next to Thisalee Crow.
    .goto 2482,68.79,50.56
    .turnin -90647 >>Turn in The Staff of the Mountain - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .se onquest,91688+95248
    >>|cffffd100Thisalee Crow|r
    >>Thisalee Crow, next to Tiala Whitemane at the Summit.
    .goto 2482,68.91,50.03
    .turnin -95248 >>Turn in To the Summit of Eternity - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se group
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .accept 92169 >>Accept Paying Back the Pact - |cMC_FRIENDLY_Tiala Whitemane|r |cff9a9a9a(Paying Back the Pact)|r
    .req nivel=54;pre=90647
step
    .se group
    .se onquest,92169
    >>|cffffd100The Blackthorne camps|r
    >>The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). Ve'han Talongrasp, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.
    .goto 2482,75.9,35.4
    .complete -92169 >>Complete Paying Back the Pact |cff9a9a9a(Paying Back the Pact)|r
    .goto 2482,72.35,40.4
    .complete -93584,1 >>Kill |cMC_ENEMY_Blackthorne Cultist|r
    .goto 2482,71.49,37.81
    .complete -93584,2 >>Kill |cMC_ENEMY_Blackthorne Adept|r
    .goto 2482,72.35,40.4
    .complete -92533,1 >>Collect |cMC_LOOT_Wicked Ritualist's Kris|r (Blackthorne Cultist)
    .goto 2482,71.49,37.81
    .complete -92533,2 >>Collect |cMC_LOOT_Recoiling Gnarlybark Staff|r (Blackthorne Adept)
    .goto 2482,71.84,38.8,8,0
    .goto 2482,71.92,37.4,8,0
    .goto 2482,71.98,42.17,8,0
    .goto 2482,72.27,43.93,8,0
    .goto 2482,72.57,44.68,8,0
    .goto 2482,72.61,41.05,8,0
    .goto 2482,72.81,37.28,8,0
    .goto 2482,72.89,44.49,8,0
    .complete -93407,1 >>Collect |cMC_LOOT_Thorn Seed|r (Thorn Bush)
    .goto 2482,70.23,47.21,19,0
    .goto 2482,76.63,46.59,28,0
    .goto 2482,80.54,45.47,30,0
    .goto 2482,82.59,41.62,34,0
    .complete -92017,1 >>Collect |cMC_LOOT_Grand Hippogryph Feather|r (Mountain Squallclimber)
    .goto 2482,71,50,40,0
    .goto 2482,80.3,44,40,0
    .goto 2482,83.3,27.8,40,0
    .goto 2482,71,22.5,40,0
    .goto 2482,58.5,25.8,40,0
    .goto 2482,58.2,47.8,40,0
    .goto 2482,44,53.1,40,0
    .goto 2482,39.7,38.3,40,0
    .complete -92017,2 >>Collect |cMC_LOOT_Oily Chimaera Hair|r (Wildbreath Chimaerok)
step
    .se group
    .se !onquest,92169
    >>|cffffd100The Blackthorne camps|r
    >>The Blackthorne cultists camp on the slopes north-east of the Summit (level 60, with elite Outrunners, Priests and a Courier among them: pull carefully). Ve'han Talongrasp, an elite (level 60) who leads them, stands among them: leave him be. Ghansurok, an elite chimaera (level 61), also roams the ridge north of the camps.
    .goto 2482,72.35,40.4
    .complete -93584,1 >>Kill |cMC_ENEMY_Blackthorne Cultist|r
    .goto 2482,71.49,37.81
    .complete -93584,2 >>Kill |cMC_ENEMY_Blackthorne Adept|r
    .goto 2482,72.35,40.4
    .complete -92533,1 >>Collect |cMC_LOOT_Wicked Ritualist's Kris|r (Blackthorne Cultist)
    .goto 2482,71.49,37.81
    .complete -92533,2 >>Collect |cMC_LOOT_Recoiling Gnarlybark Staff|r (Blackthorne Adept)
    .goto 2482,71.84,38.8,8,0
    .goto 2482,71.92,37.4,8,0
    .goto 2482,71.98,42.17,8,0
    .goto 2482,72.27,43.93,8,0
    .goto 2482,72.57,44.68,8,0
    .goto 2482,72.61,41.05,8,0
    .goto 2482,72.81,37.28,8,0
    .goto 2482,72.89,44.49,8,0
    .complete -93407,1 >>Collect |cMC_LOOT_Thorn Seed|r (Thorn Bush)
    .goto 2482,70.23,47.21,19,0
    .goto 2482,76.63,46.59,28,0
    .goto 2482,80.54,45.47,30,0
    .goto 2482,82.59,41.62,34,0
    .complete -92017,1 >>Collect |cMC_LOOT_Grand Hippogryph Feather|r (Mountain Squallclimber)
    .goto 2482,71,50,40,0
    .goto 2482,80.3,44,40,0
    .goto 2482,83.3,27.8,40,0
    .goto 2482,71,22.5,40,0
    .goto 2482,58.5,25.8,40,0
    .goto 2482,58.2,47.8,40,0
    .goto 2482,44,53.1,40,0
    .goto 2482,39.7,38.3,40,0
    .complete -92017,2 >>Collect |cMC_LOOT_Oily Chimaera Hair|r (Wildbreath Chimaerok)
step
    .se group
    .se onquest,92169
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .turnin -92169 >>Turn in Paying Back the Pact - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .se group
    >>|cffffd100The {area:16849=Summit of Eternity}|r
    .goto 2482,68.91,50.03
    .turnin -93584 >>Turn in Cult Closure - |cMC_FRIENDLY_Thisalee Crow|r
    .goto 2482,68.83,47.43
    .turnin -92533 >>Turn in Twisted Tools - |cMC_FRIENDLY_Toron Rockhoof|r
    .goto 2482,68.79,50.56
    .turnin -93407 >>Turn in A Thorn in the Paw - |cMC_FRIENDLY_Tiala Whitemane|r
    .goto 2482,68.28,46.7
    .turnin -92017 >>Turn in Cleansing Winds - |cMC_FRIENDLY_Marn Euhorn|r
step
    >>|cffffd100Fly to {area:2255=Everlook}|r
    >>Fayran Elthas flies you to {area:2255=Everlook}.
    .fly Everlook,2255 >>Fly to {area:2255=Everlook}
step
    >>|cffffd100Innkeeper Vizzie|r
    >>Innkeeper Vizzie is in {area:2255=Everlook}'s inn. She has more mail for you in {zone:1452=Winterspring}, outside this guide.
    .goto 1452,61.31,38.87
    .turnin -93197 >>Turn in Mending Communications - |cMC_FRIENDLY_Innkeeper Vizzie|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/06-silithus
#levels 58-59
#name 58-59 {zone:1446=Tanaris}, {zone:1449=Un'Goro Crater} & {zone:1451=Silithus}
#group Magrão Community
#next P:horde/50-60/07-felwood

step
    .se zone,618
    .se turnedin,93197
    >>|cffffd100Innkeeper Vizzie|r
    >>Innkeeper Vizzie, in {area:2255=Everlook}'s inn, has more mail for you: the Ice Thistle Yetis in the hills south-east of town carry it. Keep it for the last guide, whose ride back north from {area:2249=Frostwhisper Gorge} crosses those hills.
    .goto 1452,61.31,38.87
    .accept 93406 >>Accept Unfrozen Deliveries - |cMC_FRIENDLY_Innkeeper Vizzie|r |cff9a9a9a(Innkeeper Vizzie: Unfrozen Deliveries)|r
    .req nivel=56;pre=93197
step
    .se zone,618
    .se taxi,40
    >>|cffffd100Back from {zone:2482=Mount Hyjal}|r
    >>Back from {zone:2482=Mount Hyjal}: fly from {area:2255=Everlook} to {area:976=Gadgetzan} for Gaeriyan, Sprinkle and Pestlezugg, then on to {area:541=Marshal's Refuge} and {zone:1451=Silithus}.
    .fly Gadgetzan,976 >>Fly to {area:976=Gadgetzan}
step
    .se onquest,3912
    >>|cffffd100Gaeriyan|r
    >>Drink the Videre Elixir at the graveyard just east of {area:976=Gadgetzan}: it kills you, and only as a ghost can you see Gaeriyan, in a rocky crevice in the hills due north of it. Talk to him there, then run back to your body and resurrect: the Conspicuous Gravestone he sends you to stands in that graveyard.
    .goto 1446,53.96,23.34
    .turnin -3912 >>Turn in Meet at the Grave - |cMC_FRIENDLY_Gaeriyan|r
    .goto 1446,53.96,23.34
    .accept 3913 >>Accept A Grave Situation - |cMC_FRIENDLY_Gaeriyan|r
    .req nivel=47;pre=3912
step
    .se turnedin,3912
    .se available,3913,47,3912,,
    >>|cffffd100Gaeriyan|r
    >>Gaeriyan has already met you: drink the Videre Elixir at the graveyard just east of {area:976=Gadgetzan} and find him, as a ghost, in the rocky crevice due north of it.
    .goto 1446,53.96,23.34
    .accept 3913 >>Accept A Grave Situation - |cMC_FRIENDLY_Gaeriyan|r
    .req nivel=47;pre=3912
step
    .se onquest,4494
    >>|cffffd100Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .turnin -4494 >>Turn in March of the Silithid - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Accept Bungle in the Jungle - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .req nivel=50;pre=4493+4494
step
    .se turnedin,4494
    .se available,4496,50,4493+4494,,
    >>|cffffd100Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Accept Bungle in the Jungle - |cMC_FRIENDLY_Alchemist Pestlezugg|r |cff9a9a9a(Inside)|r
    .req nivel=50;pre=4493+4494
step
    .se available,4507,50,4496,,
    >>|cffffd100Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .accept 4507 >>Accept Pawn Captures Queen - |cMC_FRIENDLY_Alchemist Pestlezugg|r |cff9a9a9a(Inside)|r
    .req nivel=50;pre=4496
step
    >>|cffffd100Gaeriyan|r
    >>Alive again, go to A Conspicuous Gravestone in the graveyard just east of {area:976=Gadgetzan} and use it: it takes the quest. Linken's sword goes back to Linken in Un'Goro: keep it.
    .goto 1446,53.84,28.99
    .turnin -3913 >>Turn in A Grave Situation - |cMC_FRIENDLY_A Conspicuous Gravestone|r
    .goto 1446,53.84,28.99
    .accept 3914 >>Accept Linken's Sword - |cMC_FRIENDLY_A Conspicuous Gravestone|r
    .req nivel=47;pre=3913
    >>Linken's Sword goes back to Linken in Un'Goro: keep it.
step
    .se complete,3444
    >>|cffffd100Marvon Rivetseeker|r
    >>Marvon Rivetseeker camps by the {area:1336=Lost Rigger Cove} road, south of {area:976=Gadgetzan}.
    .goto 1446,52.65,45.87
    .turnin -3444 >>Turn in The Stone Circle - |cMC_FRIENDLY_Marvon Rivetseeker|r
step
    >>|cffffd100Fly to {area:541=Marshal's Refuge}|r
    .fly Marshal's Refuge,541 >>Fly to {area:541=Marshal's Refuge}
step
    >>|cffffd100{area:541=Marshal's Refuge}|r
    >>The flight lands at {area:541=Marshal's Refuge}: Linken stands by the cave a few steps from the flight master, J.D. Collie inside it.
    .goto 1449,44.69,8.15
    .turnin -3914 >>Turn in Linken's Sword - |cMC_FRIENDLY_Linken|r
    .goto 1449,44.77,8.02
    .accept 3941 >>Accept A Gnome's Assistance - |cMC_FRIENDLY_Linken|r
    .req nivel=47;pre=3914
    .goto 1449,41.83,2.57
    .turnin -3941 >>Turn in A Gnome's Assistance - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .accept 3942 >>Accept Linken's Memory - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=3941
    >>Keep Linken's Memory: Eridan Bluewind is at the {area:2479=Emerald Sanctuary}, on the last guide's way through {zone:1448=Felwood}.
step
    >>|cffffd100Layo Starstrike|r
    >>The pass from Un'Goro comes out at {area:3077=Valor's Rest}, the graveyard in north-east {zone:1451=Silithus}. Layo Starstrike stands among the graves.
    .goto 1451,81.76,18.92
    .turnin -1124 >>Turn in Wasteland - |cMC_FRIENDLY_Layo Starstrike|r
    .goto 1451,81.76,18.92
    .accept 1125 >>Accept The Spirits of Southwind - |cMC_FRIENDLY_Layo Starstrike|r
    .req nivel=54;pre=1124
step
    >>|cffffd100The Spirits of Southwind|r
    >>Ride south-west to the ruins of {area:2738=Southwind Village}. The Dusty Reliquary for Rabine Saturna sits inside one of the ruined houses.
    .goto 1451,64.1,47.6,31,0
    .goto 1451,61.9,50.2,40,0
    .goto 1451,62.6,53.8,36,0
    .goto 1451,59.8,53.7,40,0
    .goto 1451,63.3,58.4,24,0
    .goto 1451,60.4,57.5,28,0
    .complete -1125,1 >>Kill |cMC_ENEMY_Tortured Druid|r
    .goto 1451,65.9,49.2,17,0
    .goto 1451,62.7,49.5,40,0
    .goto 1451,63.5,53.1,40,0
    .goto 1451,62.6,56.2,40,0
    .goto 1451,60,55,40,0
    .complete -1125,2 >>Kill |cMC_ENEMY_Tortured Sentinel|r
step
    >>|cffffd100Layo Starstrike|r
    .goto 1451,81.76,18.92
    .turnin -1125 >>Turn in The Spirits of Southwind - |cMC_FRIENDLY_Layo Starstrike|r
    .goto 1451,81.76,18.92
    .accept 1126 >>Accept Hive in the Tower - |cMC_FRIENDLY_Layo Starstrike|r
    .req nivel=54;pre=1125
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Ride west from {area:3077=Valor's Rest} to the walled hold in the middle of the desert. Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
    .goto 1451,51.89,39.16
    .home 3425 >>Set your Hearthstone: {area:3425=Cenarion Hold}
    .goto 1451,51.66,38.65
    .accept 8277 >>Accept Deadly Desert Venom - |cMC_FRIENDLY_Beetix Ficklespragg|r
    .req nivel=54
    .goto 1451,51.08,38.06
    .turnin -8276 >>Turn in Taking Back Silithus
    .goto 1451,51.08,38.06
    .accept 8280 >>Accept Securing the Supply Lines
    .req nivel=54
    .goto 1451,49.57,37.34
    .accept 8284 >>Accept The Twilight Mystery
    .req nivel=54
    .goto 1451,48.72,36.73
    .fp Cenarion Hold,72 >>Learn the flight path: {area:3425=Cenarion Hold}
step
    .se skill,185,285,Cooking
    >>|cffffd100Calandrath|r
    >>Cooks with 285 Cooking or more: Calandrath, the innkeeper you just bound with, wants word of the Twilight's Hammer's sandworm recipe; the cookbook lies in the outpost west of the Hold, where this guide goes later.
    .goto 1451,51.89,39.16
    .accept 8307 >>Accept Desert Recipe - |cMC_FRIENDLY_Calandrath|r |cff9a9a9a(Calandrath: Desert Recipe)|r
    .req nivel=54;prof=185:285:Cooking
step
    >>|cffffd100{zone:1451=Silithus}: kill these as you meet them|r
    >>Dredge Strikers, Stonelash Scorpids and Sand Skitterers share the sands just north of the hold.
    .goto 1451,53.9,32.1,40,0
    .goto 1451,54.9,28.4,40,0
    .goto 1451,57.2,23.6,40,0
    .goto 1451,63.3,22.1,40,0
    .goto 1451,67.5,31.1,40,0
    .goto 1451,72.4,37.5,40,0
    .goto 1451,67.5,47.1,40,0
    .goto 1451,60.2,41.7,40,0
    .complete -8280,1 >>Kill |cMC_ENEMY_Dredge Striker|r
    .goto 1451,52.8,29.7,40,0
    .goto 1451,52.9,24.4,40,0
    .goto 1451,57.4,22.5,40,0
    .goto 1451,63.9,28.1,40,0
    .goto 1451,62.5,44.3,40,0
    .goto 1451,73.1,39,40,0
    .goto 1451,76.6,29.4,40,0
    .goto 1451,57.4,11,40,0
    .complete -8277,2 >>Collect |cMC_LOOT_Sand Skitterer Fang|r (Sand Skitterer)
    .goto 1451,56.5,32.2,40,0
    .goto 1451,55.3,23.4,40,0
    .goto 1451,57.9,12.3,40,0
    .goto 1451,63.9,15.6,40,0
    .goto 1451,66.5,30.9,40,0
    .goto 1451,61.1,39.8,40,0
    .goto 1451,68.1,45.2,40,0
    .goto 1451,76.2,31.8,40,0
    .complete -8277,1 >>Collect |cMC_LOOT_Stonelash Scorpid Stinger|r (Stonelash Scorpid)
step
    >>|cffffd100{area:2739=Twilight Base Camp}|r
    >>The glowing tablet fragments lie on the ground around the Twilight camp in the far north-west: pick them up. The Dust Stormers and Desert Rumblers there may carry them too. Careful: the biggest Rumblers and the Whirling Invaders are 58: pull them one at a time.
    .goto 1451,19.72,22.1,8,0
    .goto 1451,19.8,9.68,8,0
    .goto 1451,20.6,7.85,8,0
    .goto 1451,20.72,10.25,8,0
    .goto 1451,21,18.08,8,0
    .goto 1451,21.46,10.81,8,0
    .goto 1451,21.48,7.57,8,0
    .goto 1451,21.78,10.33,8,0
    .complete -8284,1 >>Collect |cMC_LOOT_Twilight Tablet Fragment|r (Twilight Tablet Fragment)
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Beetix Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
    .goto 1451,49.57,37.34
    .turnin -8284 >>Turn in The Twilight Mystery
    .goto 1451,49.57,37.34
    .accept 8285 >>Accept The Deserter
    .req nivel=54;pre=8284
    .goto 1451,51.08,38.06
    .turnin -8280 >>Turn in Securing the Supply Lines
    .goto 1451,51.08,38.06
    .accept 8281 >>Accept Stepping Up Security
    .req nivel=54;pre=8280
    .goto 1451,51.66,38.65
    .turnin -8277 >>Turn in Deadly Desert Venom - |cMC_FRIENDLY_Beetix Ficklespragg|r
    .goto 1451,51.66,38.65
    .accept 8278 >>Accept Noggle's Last Hope - |cMC_FRIENDLY_Beetix Ficklespragg|r
    .req nivel=54;pre=8277
step
    >>|cffffd100Hive in the Tower|r
    >>Back to Southwind and climb the tower. Stirring the hive at the top brings out Hive'Ashi Ambushers; one carries the Encrusted Silithid Object.
    .goto 1451,60.2,52.4
    .complete -1126,1 >>Collect |cMC_LOOT_Encrusted Silithid Object|r (Hive'Ashi Ambusher)
step
    >>|cffffd100Hermit Ortell|r
    >>Ride south-east to {area:3447=Ortell's Hideout} under the Un'Goro cliffs.
    .goto 1451,67.19,69.76
    .turnin -8285 >>Turn in The Deserter - |cMC_FRIENDLY_Hermit Ortell|r
    .goto 1451,67.19,69.76
    .accept 8279 >>Accept The Twilight Lexicon - |cMC_FRIENDLY_Hermit Ortell|r
    .req nivel=54;pre=8285
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Collect |cMC_LOOT_Rock Stalker Fang|r (Rock Stalker) |cff9a9a9a(Rock Stalker Fang from Rock Stalker, 130 yd south-west)|r
step
    >>|cffffd100Dredge Crushers and Pincers|r
    >>Head north along the western dunes; Dredge Crushers and Stonelash Pincers range from here back toward the hold.
    .goto 1451,63.3,62.5,40,0
    .goto 1451,57.8,59,40,0
    .goto 1451,52.8,65,40,0
    .goto 1451,49.4,56.7,40,0
    .goto 1451,40.1,50.8,40,0
    .goto 1451,34.8,53.9,40,0
    .goto 1451,37.8,62.6,40,0
    .goto 1451,35.1,39.1,40,0
    .complete -8281,1 >>Kill |cMC_ENEMY_Dredge Crusher|r |cff9a9a9a(Dredge Crusher walks around {area:2738=Southwind Village}: look inside the circle on the map)|r
    .goto 1451,63.4,68.5,40,0
    .goto 1451,67.4,79.2,40,0
    .goto 1451,48.5,68.7,40,0
    .goto 1451,43.1,73.9,40,0
    .goto 1451,41.3,81.1,40,0
    .goto 1451,37.3,87.1,40,0
    .goto 1451,44.8,91.5,40,0
    .goto 1451,35.4,74.6,40,0
    .complete -8278,1 >>Collect |cMC_LOOT_Stonelash Flayer Stinger|r (Stonelash Flayer)
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Collect |cMC_LOOT_Rock Stalker Fang|r (Rock Stalker)
step
    >>|cffffd100Flayers and Rock Stalkers|r
    >>Stonelash Flayers and Rock Stalkers roam the dunes north of {area:2744=Hive'Regal}, in the south-east of {zone:1451=Silithus}.
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Collect |cMC_LOOT_Rock Stalker Fang|r (Rock Stalker)
    .goto 1451,67.4,79.2,40,0
    .goto 1451,63.4,68.5,40,0
    .goto 1451,48.5,68.7,40,0
    .goto 1451,43.1,73.9,40,0
    .goto 1451,41.3,81.1,40,0
    .goto 1451,37.3,87.1,40,0
    .goto 1451,44.8,91.5,40,0
    .goto 1451,35.4,74.6,40,0
    .complete -8278,1 >>Collect |cMC_LOOT_Stonelash Flayer Stinger|r (Stonelash Flayer)
step
    >>|cffffd100Twilight Vanguard|r
    >>Twilight Keeper Exeter walks the Vanguard camp in the far south-west. Keep every Encrypted Twilight Text the cultists drop: Bor Wildmane and Ortell want ten each later.
    .goto 1451,16.09,86.37
    .complete -8279,2 >>Collect |cMC_LOOT_Twilight Lexicon - Chapter 2|r (Twilight Keeper Exeter)
step
    >>|cffffd100Stonelash Pincer Stinger|r
    .goto 1451,34.1,66.8,40,0
    .goto 1451,40.3,66.7,40,0
    .goto 1451,42.7,58,40,0
    .goto 1451,49.6,64.2,40,0
    .goto 1451,56.5,56.1,40,0
    .goto 1451,58.8,64.5,40,0
    .goto 1451,64.8,61.4,40,0
    .goto 1451,43.4,45.1,40,0
    .complete -8278,2 >>Collect |cMC_LOOT_Stonelash Pincer Stinger|r (Stonelash Pincer)
step
    >>|cffffd100{area:3098=Twilight Post}|r
    >>Twilight Keeper Mayna holds the camp in the west.
    .goto 1451,26.35,36.62
    .complete -8279,1 >>Collect |cMC_LOOT_Twilight Lexicon - Chapter 1|r (Twilight Keeper Mayna)
step
    >>|cffffd100{area:3099=Twilight Outpost}|r
    >>Twilight Keeper Havunth stands in the outpost west of {area:3425=Cenarion Hold}. Keep any Encrypted Twilight Texts that drop here too.
    .goto 1451,40.86,42.22
    .complete -8279,3 >>Collect |cMC_LOOT_Twilight Lexicon - Chapter 3|r (Twilight Keeper Havunth)
step
    .se onquest,8307
    >>|cffffd100Sandy Cookbook|r
    >>The Sandy Cookbook lies in the outpost: read it and take its torn page back to Calandrath.
    .goto 1451,37.9,45.3
    .turnin -8307 >>Turn in Desert Recipe - |cMC_FRIENDLY_Sandy Cookbook|r
    .req prof=185:285:Cooking
    .goto 1451,37.94,45.31
    .accept 8313 >>Accept Sharing the Knowledge - |cMC_FRIENDLY_Sandy Cookbook|r
    .req nivel=54;pre=8307;prof=185:285:Cooking
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Beetix Ficklespragg and Noggle Ficklespragg stand upstairs in their building: go up inside, the arrow cannot tell the floors apart.
    .goto 1451,48.57,37.78
    .accept 8318 >>Accept Secret Communication - |cMC_FRIENDLY_Bor Wildmane|r |cff9a9a9a(Bor Wildmane, on the west side of the Hold)|r
    .req nivel=57
    .goto 1451,49.2,34.18
    .accept 8304 >>Accept Dearest Natalia
    .req nivel=58
    .goto 1451,51.08,38.06
    .turnin -8281 >>Turn in Stepping Up Security
    .goto 1451,51.66,38.65
    .turnin -8278 >>Turn in Noggle's Last Hope - |cMC_FRIENDLY_Beetix Ficklespragg|r
    .goto 1451,51.63,38.5
    .accept 8282 >>Accept Noggle's Lost Satchel - |cMC_FRIENDLY_Noggle Ficklespragg|r
    .req nivel=54;pre=8278
step
    .se onquest,8313
    >>|cffffd100Calandrath|r
    >>Calandrath, the innkeeper, takes the Sandy Cookbook's torn page.
    .goto 1451,51.89,39.16
    .turnin -8313 >>Turn in Sharing the Knowledge - |cMC_FRIENDLY_Calandrath|r
    .req prof=185:285:Cooking
step
    .se group
    >>|cffffd100Wanted: Deathclasp|r
    >>Deathclasp, Terror of the Sands, is a level 59 elite scorpid patrolling the mountains by Noggle Ficklespragg's satchel, at your level: a group choice. The wanted poster stands in the middle of the Hold; Vish Kozus pays out.
    .goto 1451,51.35,38.27
    .accept 8283 >>Accept WANTED: Deathclasp, Terror of the Sands
    .req nivel=54
step
    >>|cffffd100Hermit Ortell|r
    >>Ride south-east to {area:3447=Ortell's Hideout}, in the mountains south of {area:2738=Southwind Village}.
    .goto 1451,67.19,69.76
    .turnin -8279 >>Turn in The Twilight Lexicon - |cMC_FRIENDLY_Hermit Ortell|r
    .goto 1451,67.19,69.76
    .accept 8287 >>Accept A Terrible Purpose - |cMC_FRIENDLY_Hermit Ortell|r
    .req nivel=54;pre=8279
    .goto 1451,67.19,69.76
    .accept 8323 >>Accept True Believers - |cMC_FRIENDLY_Hermit Ortell|r
    .req nivel=54;pre=8279
step
    >>|cffffd100Noggle's Lost Satchel|r
    >>The satchel lies in the mountains of the far south, past Bronzebeard's Encampment. Deathclasp, an elite scorpid, patrols near it: grab it while he is away.
    .goto 1451,44.56,91.38
    .complete -8282,1 >>Collect |cMC_LOOT_Noggle's Satchel|r (Noggle's Satchel)
step
    .se onquest,8283
    .se group
    >>|cffffd100Deathclasp|r
    >>With your group: Deathclasp walks the mountains around the satchel. Pull him away from the other scorpids.
    .goto 1451,45.1,92.3
    .complete -8283,1 >>Collect |cMC_LOOT_Deathclasp's Pincer|r (Deathclasp)
step
    >>|cffffd100Dearest Natalia|r
    >>Frankal Stonebridge and Rutgar Glyphshaper camp at Bronzebeard's Encampment, just north of the satchel's mountains. Question them: go through each one's whole conversation; there is no need to fight them.
    .goto 1451,40.8,88.9
    .complete -8304,1 >>Talk to |cMC_FRIENDLY_Frankal Stonebridge|r
    .goto 1451,41.3,88.5
    .complete -8304,2 >>Talk to |cMC_FRIENDLY_Rutgar Glyphshaper|r
    .goto 1451,41.28,88.45
    .turnin -8308 >>Turn in Brann Bronzebeard's Lost Letter - |cMC_FRIENDLY_Rutgar Glyphshaper|r
step
    .se onquest,8318
    >>|cffffd100{area:2739=Twilight Base Camp}|r
    >>Collect twenty Encrypted Twilight Texts, ten for Bor Wildmane and ten for Ortell. The {area:2739=Twilight Base Camp} holds only elementals: the texts drop from the Twilight's Hammer cultists of the Vanguard in the far south-west, the Post in the west and the Outpost west of {area:3425=Cenarion Hold}. Take them from the Twilight Avengers and Geolords; leave the Flamereavers and Stonecallers (59-60).
    .goto 1451,20.6,84.5,40,0
    .goto 1451,18.4,81.7,40,0
    .goto 1451,22.8,68.7,40,0
    .goto 1451,24.9,36.7,40,0
    .goto 1451,27.5,32.8,40,0
    .goto 1451,18,31.2,40,0
    .goto 1451,39,41.7,40,0
    .goto 1451,40.9,44.7,40,0
    .complete -8318,1 >>Collect |cMC_LOOT_Encrypted Twilight Text|r (Twilight Geolord, Twilight Overlord, Twilight Stonecaller)
    .goto 1451,20.6,84.5,40,0
    .goto 1451,18.4,81.7,40,0
    .goto 1451,22.8,68.7,40,0
    .goto 1451,24.9,36.7,40,0
    .goto 1451,27.5,32.8,40,0
    .goto 1451,18,31.2,40,0
    .goto 1451,39,41.7,40,0
    .goto 1451,40.9,44.7,40,0
    .collect 20404,20 >>Collect |cMC_LOOT_Encrypted Twilight Text|r (20) |cff9a9a9a(ten for each quest: Bor Wildmane takes his ten before Ortell)|r
step
    >>|cffffd100{area:2739=Twilight Base Camp}|r
    .goto 1451,20.6,84.5,40,0
    .goto 1451,18.4,81.7,40,0
    .goto 1451,22.8,68.7,40,0
    .goto 1451,24.9,36.7,40,0
    .goto 1451,27.5,32.8,40,0
    .goto 1451,18,31.2,40,0
    .goto 1451,39,41.7,40,0
    .goto 1451,40.9,44.7,40,0
    .complete -8323,1 >>Collect |cMC_LOOT_Encrypted Twilight Text|r (Twilight Geolord, Twilight Overlord, Twilight Stonecaller) |cff9a9a9a(The spare texts from the cultists)|r
step
    >>|cffffd100Back to {area:3425=Cenarion Hold}|r
    >>Noggle Ficklespragg stands upstairs in his building: go up inside, the arrow cannot tell the floors apart.
    .goto 1451,48.57,37.78
    .turnin -8318 >>Turn in Secret Communication - |cMC_FRIENDLY_Bor Wildmane|r
    .goto 1451,49.2,34.18
    .turnin -8287 >>Turn in A Terrible Purpose
    .goto 1451,49.2,34.18
    .turnin -8304 >>Turn in Dearest Natalia
    .goto 1451,51.63,38.5
    .turnin -8282 >>Turn in Noggle's Lost Satchel - |cMC_FRIENDLY_Noggle Ficklespragg|r
    >>Mar'alith's next errand, Into the Maw of Madness, leads into {area:2744=Hive'Regal} among elites. Skip it.
step
    .se onquest,8283
    >>|cffffd100Vish Kozus|r
    >>Vish Kozus, Captain of the Guard, pays out for Deathclasp's pincer.
    .goto 1451,50.75,33.65
    .turnin -8283 >>Turn in WANTED: Deathclasp, Terror of the Sands - |cMC_FRIENDLY_Vish Kozus|r
step
    >>|cffffd100Hermit Ortell|r
    .goto 1451,67.19,69.76
    .turnin -8323 >>Turn in True Believers - |cMC_FRIENDLY_Hermit Ortell|r
step
    >>|cffffd100Layo Starstrike|r
    >>Ride north-east to {area:3077=Valor's Rest}; you leave {zone:1451=Silithus} through the pass beside it.
    .goto 1451,81.76,18.92
    .turnin -1126 >>Turn in Hive in the Tower - |cMC_FRIENDLY_Layo Starstrike|r
    .goto 1451,81.76,18.92
    .accept 6844 >>Accept Umber, Archivist - |cMC_FRIENDLY_Layo Starstrike|r
    .req nivel=54;pre=1126
step
    >>|cffffd100{zone:1449=Un'Goro Crater}|r
    .goto 1449,44.7,8.1,20
step
    .se available,4492,50,,,
    >>|cffffd100{area:541=Marshal's Refuge}|r
    >>You missed this on the Un'Goro guide's loop: through the pass and east along the northern cliffs to {area:541=Marshal's Refuge}. Spraggle Frock stands beside the flight master.
    .goto 1449,43.57,8.33
    .accept 4492 >>Accept Lost! - |cMC_FRIENDLY_Spraggle Frock|r
    .req nivel=50
step
    .se available,974,51,,,
    >>|cffffd100Krakle|r
    >>You missed this on the Un'Goro guide's loop: Krakle the goblin sits at {area:543=Golakka Hot Springs}, just east of the pylon.
    .goto 1449,30.94,50.25
    .accept 974 >>Accept Finding the Source - |cMC_FRIENDLY_Krakle|r
    .req nivel=51
step
    .se onquest,974
    >>|cffffd100Krakle's Thermometer|r
    >>Ride east to {area:537=Fire Plume Ridge}, climb it and use Krakle's Thermometer at the lava vent near the top, then ride back west to Krakle.
    .goto 1449,49.7,45.6
    .complete -974 >>Complete Finding the Source
step
    .se onquest,974
    >>|cffffd100Krakle|r
    .goto 1449,30.94,50.25
    .turnin -974 >>Turn in Finding the Source - |cMC_FRIENDLY_Krakle|r
    .goto 1449,30.94,50.25
    .accept 980 >>Accept The New Springs - |cMC_FRIENDLY_Krakle|r
    .req nivel=51;pre=974
    >>Krakle sends you to Donova Snowden in {zone:1452=Winterspring}: keep it.
step
    .se onquest,4496
    >>|cffffd100Bungle in the Jungle|r
    >>Only if you took Bungle in the Jungle in {area:976=Gadgetzan} on the way here: the Gorishi of the {area:540=Slithering Scar}, south of {area:537=Fire Plume Ridge}, drop the Scent Gland, and most of the crater's beasts and plants drop Un'Goro Soil.
    .goto 1449,46.4,73.4,40,0
    .goto 1449,44.4,76.7,40,0
    .goto 1449,47.7,76.5,40,0
    .goto 1449,44,80.8,40,0
    .goto 1449,51.6,73.1,26,0
    .goto 1449,50.9,76.9,40,0
    .complete -4496,1 >>Collect |cMC_LOOT_Gorishi Scent Gland|r (Gorishi Reaver, Gorishi Wasp, Gorishi Stinger)
    .goto 1449,48.1,76,40,0
    .goto 1449,68.8,77.6,40,0
    .goto 1449,74.2,51,40,0
    .goto 1449,63.8,42.3,40,0
    .goto 1449,52.7,45.5,40,0
    .goto 1449,55.5,28.8,40,0
    .goto 1449,56.1,9.8,40,0
    .goto 1449,70.7,27.7,40,0
    .complete -4496,2 >>Collect |cMC_LOOT_Un'Goro Soil|r (Gorishi Wasp, Gorishi Hive Guard, Gorishi Worker)
step
    .se onquest,4507
    >>|cffffd100Pawn Captures Queen|r
    >>Use the Gorishi Queen Lure where the arrow points, inside the Gorishi hive of the {area:540=Slithering Scar}, to call the Gorishi Hive Queen (level 56).
    .goto 1449,43.5,81
    .complete -4507,1 >>Use |cMC_LOOT_Gorishi Queen Lure|r
    .use 11833
    .goto 1449,43.9,81.4
    .complete -4507,1 >>Collect |cMC_LOOT_Gorishi Queen Brain|r (Gorishi Hive Queen)
step
    >>|cffffd100Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .accept 4292 >>Accept The Bait for Lar'korwi - |cMC_FRIENDLY_Torwa Pathfinder|r
    .req nivel=48;pre=4291
    .goto 1449,71.51,76.01
    .accept 4301 >>Accept The Mighty U'cha - |cMC_FRIENDLY_Torwa Pathfinder|r |cff9a9a9a(The Mighty U'cha: his north-east cave is on your way back here from {area:541=Marshal's Refuge})|r
    .req nivel=50;pre=4289
    >>Keep the bait for Lar'korwi's lair, next (he is level 56).
step
    >>|cffffd100Lar'korwi|r
    >>Open Torwa's Pouch: it holds the meat and the pheromone mixture. Lar'korwi's lair is the bone-strewn valley just south of the pylon: place the meat among the bones, then use the mixture on it to call Lar'korwi. He is level 56 and hits hard, so start at full health.
    .goto 1449,79.65,49.83
    .complete -4292,1 >>Collect |cMC_LOOT_Lar'korwi's Head|r (Lar'korwi)
step
    .se onquest,4492
    >>|cffffd100Ringo|r
    >>Ringo sits on the ridge, lost and exhausted.
    .goto 1449,51.84,49.92
    .turnin -4492 >>Turn in Lost! - |cMC_FRIENDLY_Ringo|r
    .goto 1449,51.84,49.92
    .accept 4491 >>Accept A Little Help From My Friends - |cMC_FRIENDLY_Ringo|r
    .req nivel=50;pre=4492
step
    .se onquest,4491
    >>|cffffd100Escort Ringo|r
    >>Lead Ringo north to {area:541=Marshal's Refuge}. When he faints, use Spraggle's Canteen on him to wake him.
    .complete -4491 >>Complete A Little Help From My Friends
step
    .se onquest,4491
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,43.57,8.33
    .turnin -4491 >>Turn in A Little Help From My Friends - |cMC_FRIENDLY_Spraggle Frock|r
step
    .se onquest,4301
    >>|cffffd100The Mighty U'cha|r
    >>From {area:541=Marshal's Refuge} ride east to the cave in the crater's north-east corner: U'cha (55) sits at its back among his gorillas, well under you now. Then south down the crater's east side to Torwa Pathfinder.
    .goto 1449,68.1,12.6
    .complete -4301,1 >>Collect |cMC_LOOT_U'cha's Pelt|r (U'cha)
step
    >>|cffffd100Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -4292 >>Turn in The Bait for Lar'korwi - |cMC_FRIENDLY_Torwa Pathfinder|r
    .goto 1449,71.51,76.01
    .turnin -4301 >>Turn in The Mighty U'cha - |cMC_FRIENDLY_Torwa Pathfinder|r
step
    >>|cffffd100{zone:1446=Tanaris}|r
    >>Torwa Pathfinder's corner has no flight master: ride north to {area:541=Marshal's Refuge} and fly to {area:976=Gadgetzan}.
    .goto 1446,52.4,27,20
step
    .se has,8564,1
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Still carrying The Super Egg-O-Matic? The machine stands in the middle of {area:976=Gadgetzan}.
    .goto 1446,52.34,26.97
    .turnin -2741 >>Turn in The Super Egg-O-Matic
step
    .se onquest,4496
    >>|cffffd100Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .turnin -4496 >>Turn in Bungle in the Jungle - |cMC_FRIENDLY_Alchemist Pestlezugg|r
step
    .se onquest,4507
    >>|cffffd100Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .turnin -4507 >>Turn in Pawn Captures Queen - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .goto 1446,50.88,26.96
    .accept 4509 >>Accept Calm Before the Storm - |cMC_FRIENDLY_Alchemist Pestlezugg|r
    .req nivel=50;pre=4507
step
    >>|cffffd100Fly to {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Fly to {area:1637=Orgrimmar}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Class trainer|r
    .goto 1454,35.49,87.79 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.33,86.04 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,80.39,32.13 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Train your class spells << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Paladin
    >>|cffffd100Paladin trainer|r
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Train your class spells |cff9a9a9a(Alodan the Hopeful in {zone:1456=Thunder Bluff}; {zone:1454=Orgrimmar} has no paladin trainer)|r << Paladin
step
    .se onquest,4509
    >>|cffffd100Zilzibin Drumlore|r
    .goto 1454,56.34,46.64
    .turnin -4509 >>Turn in Calm Before the Storm - |cMC_FRIENDLY_Zilzibin Drumlore|r
    .goto 1454,56.26,46.8
    .accept 4511 >>Accept Calm Before the Storm - |cMC_FRIENDLY_Zilzibin Drumlore|r
    .req nivel=50;pre=4509
step
    .se onquest,4511
    >>|cffffd100Karus|r
    .goto 1454,49.59,68.81
    .turnin -4511 >>Turn in Calm Before the Storm - |cMC_FRIENDLY_Karus|r
]===])

MagraoRegisterGuide("en", [===[
#forever
<< Horde
#key P:horde/50-60/07-felwood
#levels 59-60
#name 59-60 {zone:1448=Felwood}, {zone:1450=Moonglade} & {zone:1452=Winterspring}
#group Magrão Community

step
    .se !has,14047,60
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,45.3,63.7,20
step
    .se has,14047,60
    >>|cffffd100Vehena|r
    >>In the Valley of Spirits.
    .goto 1454,37.93,87.43
    .turnin -7836 >>Turn in A Donation of Runecloth - |cMC_FRIENDLY_Vehena|r
step
    .se has,14047,60
    >>|cffffd100Rashona Straglash|r
    .goto 1454,63.29,51.12
    .turnin -7824 >>Turn in A Donation of Runecloth - |cMC_FRIENDLY_Rashona Straglash|r
step
    >>|cffffd100Fly to {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Fly to {area:431=Splintertree Post}
step
    >>|cffffd100{zone:1448=Felwood}|r
    .goto 1448,51.2,82.1,20
step
    >>|cffffd100The {area:2479=Emerald Sanctuary}|r
    >>Fly to {area:431=Splintertree Post} and ride north-west along the road out of {zone:1440=Ashenvale} into {zone:1448=Felwood}. The {area:2479=Emerald Sanctuary} is the druids' camp just past the border.
    .goto 1448,51.29,81.6
    .turnin -3942 >>Turn in Linken's Memory - |cMC_FRIENDLY_Eridan Bluewind|r
    .goto 1448,51.29,81.6
    .accept 4084 >>Accept Silver Heart - |cMC_FRIENDLY_Eridan Bluewind|r
    .req nivel=47;pre=3942
    >>Silver Heart's Silvery Claws and Irontree Heart come from {area:1767=Irontree Woods} on this guide's ride north; Eridan Bluewind takes them at the end of the guide, back here.
step
    .se onquest,5204
    >>|cffffd100Rakaiah|r
    >>Only if Jessir Moonbow sent you after Rakaiah (the Blood Red Key's chain): on the ride north, turn west into {area:1763=Jaedenar} and go into {area:1770=Shadow Hold}, the cave at the back of the camp. Rakaiah (56) and the remains of Trey Lightforge are inside: kill her first, then the remains take her quest and give the next, which goes back to Jessir Moonbow at the end of this guide.
    .goto 1448,38.3,50.51
    .complete -5204,1 >>Kill |cMC_ENEMY_Rakaiah|r
    .goto 1448,38.44,50.46
    .turnin -5204 >>Turn in Retribution of the Light - |cMC_FRIENDLY_Remains of Trey Lightforge|r
    .goto 1448,38.44,50.46
    .accept 5385 >>Accept The Remains of Trey Lightforge - |cMC_FRIENDLY_Remains of Trey Lightforge|r
    .req nivel=49;pre=5204
step
    .se turnedin,5204
    .se available,5385,49,5204,,
    >>|cffffd100Remains of Trey Lightforge|r
    >>Only if Jessir Moonbow sent you after Rakaiah (the Blood Red Key's chain): on the ride north, turn west into {area:1763=Jaedenar} and go into {area:1770=Shadow Hold}, the cave at the back of the camp. Rakaiah (56) and the remains of Trey Lightforge are inside: kill her first, then the remains take her quest and give the next, which goes back to Jessir Moonbow at the end of this guide.
    .goto 1448,38.44,50.46
    .accept 5385 >>Accept The Remains of Trey Lightforge - |cMC_FRIENDLY_Remains of Trey Lightforge|r
    .req nivel=49;pre=5204
step
    .se complete,4741
    >>|cffffd100Trull Failbane|r
    >>Ride north along the road, past {area:1763=Jaedenar}, to {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .turnin -4741 >>Turn in Wild Guardians - |cMC_FRIENDLY_Trull Failbane|r
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>Ride north along the road, past {area:1763=Jaedenar}, to {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .accept 4721 >>Accept Wild Guardians - |cMC_FRIENDLY_Trull Failbane|r
    .req nivel=52;pre=4741
    >>Trull Failbane's last Wild Guardians are the Berserk Owlbeasts north of {area:2255=Everlook}, on this guide's {zone:1452=Winterspring} loop; he takes them at the end of the guide, back here.
step
    >>|cffffd100Toxic Horrors|r
    >>Ride north up the {zone:1448=Felwood} road to {area:1767=Irontree Woods}; the Toxic Horrors ooze between the trees, and most of them drop a droplet. The Irontree Wanderers and Stompers (52-53) there carry Eridan Bluewind's Irontree Heart, the Angerclaw bears and Felpaw wolves his Silvery Claws.
    .goto 1448,51.01,23.18,38,0
    .goto 1448,49.38,23.27,40,0
    .complete -5086,1 >>Collect |cMC_LOOT_Toxic Horror Droplet|r (Toxic Horror)
    .goto 1448,53.7,27.4,40,0
    .goto 1448,48,38.5,40,0
    .goto 1448,39.5,30.9,40,0
    .goto 1448,38,43.7,40,0
    .goto 1448,38.1,56,40,0
    .goto 1448,44,65.3,40,0
    .goto 1448,50,77.1,40,0
    .goto 1448,40.4,80.4,40,0
    .complete -4084,1 >>Collect |cMC_LOOT_Silvery Claws|r (Angerclaw Grizzly, Angerclaw Bear, Angerclaw Mauler)
    .goto 1448,51.8,24.8,40,0
    .goto 1448,53.2,23.4,16,0
    .goto 1448,52.9,21.7,26,0
    .goto 1448,51,20.7,40,0
    .goto 1448,48.8,20.3,37,0
    .goto 1448,47.9,27.2,31,0
    .complete -4084,2 >>Collect |cMC_LOOT_Irontree Heart|r (Irontree Stomper, Irontree Wanderer)
step
    >>|cffffd100{zone:1450=Moonglade}|r
    .goto 1450,44.9,35.6,20
step
    >>|cffffd100Umber|r
    >>Through the Timbermaw tunnel to {zone:1450=Moonglade}. Umber reads in a house in {area:2361=Nighthaven}.
    .goto 1450,44.88,35.6
    .turnin -6844 >>Turn in Umber, Archivist - |cMC_FRIENDLY_Umber|r
    .goto 1450,44.88,35.6
    .accept 6845 >>Accept Uncovering Past Secrets - |cMC_FRIENDLY_Umber|r
    .req nivel=54;pre=6844
step
    .se complete,5527
    >>|cffffd100Rabine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -5527 >>Turn in A Reliquary of Purity - |cMC_FRIENDLY_Rabine Saturna|r
step << Druid
    >>|cffffd100Class trainer|r
    .goto 1450,52.3,40.51 << Druid
    .trainer >>Train your class spells << Druid
step
    >>|cffffd100Rabine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -6845 >>Turn in Uncovering Past Secrets - |cMC_FRIENDLY_Rabine Saturna|r
    >>Rabine Saturna's Shards of the Felvine needs {area:2577=Dire Maul}. Skip it.
step
    >>|cffffd100Umber|r
    .goto 1450,44.88,35.6
    .turnin -1185 >>Turn in Under the Chitin Was... - |cMC_FRIENDLY_Umber|r
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,31.3,45.2,20
step
    >>|cffffd100Donova Snowden|r
    >>Back into the Timbermaw tunnel and take the {zone:1452=Winterspring} exit; Donova Snowden camps by the hot springs just outside.
    .goto 1452,31.2,45.13
    .turnin -980 >>Turn in The New Springs - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .accept 4842 >>Accept Strange Sources - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=51;pre=980
    .goto 1452,31.2,45.13
    .turnin -5086 >>Turn in Toxic Horrors - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .accept 5087 >>Accept Winterfall Runners - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=52;pre=5086
step
    >>|cffffd100Winterfall Runners|r
    >>The runners walk the road from {area:1769=Timbermaw Hold} toward {area:2244=Winterfall Village} in small groups; wait by the road near Donova Snowden and kill them as they pass. Each one carries a crate. Careful: Turning in spawns three or four level 56-57 Winterfall ambushers that attack you; you can escape them while mounted, in stealth or with {spell:5384=Feign Death}, and they then gather by the lake so you can take the next quest.
    .goto 1452,27.9,34.48
    .complete -5087,1 >>Collect |cMC_LOOT_Winterfall Crate|r (Winterfall Runner)
step
    >>|cffffd100Salfa|r
    .goto 1452,27.71,34.48
    .accept 8464 >>Accept Winterfall Activity - |cMC_FRIENDLY_Salfa|r
    .req nivel=45
    >>Winterfall Activity's village is north-east of {area:2255=Everlook}, on this guide's way back from {area:2256=Darkwhisper Gorge}.
step
    .se complete,6031
    .se rep,576,5
    >>|cffffd100Meilosh|r
    >>With 30 Runecloth in your bags: follow the road north to {area:1769=Timbermaw Hold}; Meilosh trades just inside the entrance.
    .goto 1448,65.69,2.81
    .turnin -6031 >>Turn in Runecloth - |cMC_FRIENDLY_Meilosh|r
step
    .se onquest,8470
    .se rep,576,4
    >>|cffffd100Kernda|r
    >>The Deadwood totem from {area:1762=Felpaw Village}, if you are Neutral with the Timbermaw now (the {area:1769=Timbermaw Hold} reputation guide gets you there): Kernda waits at the tunnel mouth of {area:1769=Timbermaw Hold}.
    .goto 1448,65.41,2.76
    .turnin -8470 >>Turn in Deadwood Ritual Totem - |cMC_FRIENDLY_Kernda|r
step
    >>|cffffd100Witch Doctor Mau'ari|r
    >>Ride east along the road to {area:2255=Everlook}: Harlo Wigglesworth sends you to Witch Doctor Mau'ari, who stands in the town, on the way to {area:2249=Frostwhisper Gorge}.
    .goto 1452,61.84,38.3
    .turnin -6606 >>Turn in A Little Luck - |cMC_FRIENDLY_Witch Doctor Mau'ari|r
    .req pronta=1
    .goto 1452,61.84,38.3
    .accept 969 >>Accept Luck Be With You - |cMC_FRIENDLY_Witch Doctor Mau'ari|r
    .req nivel=55
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,59.8,74.3,20
step
    >>|cffffd100{area:2256=Darkwhisper Gorge}|r
    >>Ride east, then south down {area:2249=Frostwhisper Gorge}. The Frostmaul giants there are elite level 59-60: keep to the middle and keep moving. The strange source is at the mouth of {area:2256=Darkwhisper Gorge}, at the south end.
    .complete -4842 >>Complete Strange Sources
step
    .se onquest,969
    >>|cffffd100Frostmaul Shards|r
    >>The shards lie on the ground along the west side of {area:2249=Frostwhisper Gorge}, among the Frostmaul Giants and Preservers. Careful: the giants are elites of 59-60: pick up the shards that lie clear of them, wait for a patrol to pass, and leave Kashoch the Reaver (60, east side) alone.
    .goto 1452,58.34,67.38,8,0
    .goto 1452,58.38,66.38,8,0
    .goto 1452,58.66,63.58,8,0
    .goto 1452,58.72,69.29,8,0
    .goto 1452,58.93,66.06,8,0
    .goto 1452,59.04,64.47,8,0
    .goto 1452,59.14,67,8,0
    .goto 1452,59.38,67.61,8,0
    .complete -969,1 >>Collect |cMC_LOOT_Frostmaul Shards|r (Frostmaul Shards)
step
    .se level,<,59.72
    >>|cffffd100Level 59.7|r
    >>Top up here to about level 59.7 before the last hand-ins: Umi, Vizzie, Mau'ari, {area:2244=Winterfall Village}, Donova Snowden, Salfa, Trull Failbane and Eridan Bluewind take you the rest of the way to 60. The Rabid Shardtooths (59) of {area:2249=Frostwhisper Gorge}, just north of the strange source, give far more experience than the furbolgs by {area:1769=Timbermaw Hold}.
    .goto 1452,59.9,71.8,40,0
    .goto 1452,58.5,71.7,40,0
    .goto 1452,58.7,74,40,0
    .goto 1452,61.1,72.9,40,0
    .goto 1452,63.4,74.4,40,0
    .goto 1452,66.9,69.7,40,0
    .goto 1452,57,69,40,0
    .goto 1452,57,70.9,40,0
    .xp 59.72 >>Reach level 59 |cff9a9a9a(grind on Rabid Shardtooth)|r
step
    .se onquest,93406
    >>|cffffd100Ice Thistle yetis|r
    >>On the ride north to {area:2255=Everlook}, the Ice Thistle Yetis (55-56) in the hills south-east of the town carry Vizzie's Missing Mail: four pieces.
    .goto 1452,66.7,45,40,0
    .goto 1452,66,42.2,40,0
    .goto 1452,67.7,42,40,0
    .goto 1452,69.7,40.4,40,0
    .goto 1452,71.2,39.5,40,0
    .goto 1452,65,39.9,40,0
    .goto 1452,61.4,31.8,40,0
    .goto 1452,58.3,33.6,40,0
    .collect 258323,4 >>Collect |cMC_LOOT_Missing Mail|r (4)
step
    >>|cffffd100Are We There, Yeti?|r
    >>Ride north to {area:2255=Everlook}.
    .goto 1452,61.5,38.6
    .complete -5163,1 >>Kill |cMC_ENEMY_Legacki|r
step
    >>|cffffd100{area:2255=Everlook}|r
    .goto 1452,60.88,37.69
    .turnin -5163 >>Turn in Are We There, Yeti?
    .goto 1452,61.31,38.87
    .turnin -93406 >>Turn in Unfrozen Deliveries - |cMC_FRIENDLY_Innkeeper Vizzie|r
step
    .se onquest,969
    >>|cffffd100Witch Doctor Mau'ari|r
    .goto 1452,61.84,38.3
    .turnin -969 >>Turn in Luck Be With You - |cMC_FRIENDLY_Witch Doctor Mau'ari|r
step
    >>|cffffd100{area:2244=Winterfall Village}|r
    >>The furbolg village fills the valley north-east of {area:2255=Everlook}. Kill Shamans first; they heal. High Chief Winterfall (59, elite) and Xandivious (62) are in the cave at the back: stay out.
    .goto 1452,66.5,34.9,40,0
    .goto 1452,67.6,35.9,40,0
    .goto 1452,68.3,34.7,40,0
    .goto 1452,41.6,42.6,40,0
    .goto 1452,40,43.23,40,0
    .goto 1452,32.84,36.95,40,0
    .goto 1452,30.5,36.3,40,0
    .complete -8464,2 >>Kill |cMC_ENEMY_Winterfall Den Watcher|r
    .goto 1452,65.8,37.6,40,0
    .goto 1452,67.2,39.4,40,0
    .goto 1452,68.3,37.6,39,0
    .complete -8464,3 >>Kill |cMC_ENEMY_Winterfall Ursa|r
    .goto 1452,67.03,36.35,40,0
    .goto 1452,68,37.5,32,0
    .goto 1452,69.5,38.3,15,0
    .goto 1452,67.5,39.8,15,0
    .complete -8464,1 >>Kill |cMC_ENEMY_Winterfall Shaman|r
step
    >>|cffffd100Berserk Owlbeasts|r
    >>The Berserk Owlbeasts (58-59) roam the slopes of {area:2241=Frostsaber Rock}, north of {area:2255=Everlook} and west of the furbolg valley. Now and then an owlbeast drops a Blue-feathered Necklace: use it to start Guarding Secrets.
    .goto 1452,63.3,20.7
    .complete -4721,1 >>Kill |cMC_ENEMY_Berserk Owlbeast|r
step
    >>|cffffd100Donova Snowden|r
    >>Ride back west along the road to {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -4842 >>Turn in Strange Sources - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .turnin -5087 >>Turn in Winterfall Runners - |cMC_FRIENDLY_Donova Snowden|r
step
    .se group
    >>|cffffd100High Chief Winterfall|r
    >>A group choice: Donova Snowden sends you after High Chief Winterfall (59, elite, with his guards) in the cave at the back of {area:2244=Winterfall Village}, back east past {area:2255=Everlook}; Xandivious (62) shares the cave: leave him. The High Chief carries a log for Donova Snowden, and her next errand goes to Kelek Skykeeper at the {area:2479=Emerald Sanctuary}, this guide's last stop.
    .goto 1452,31.2,45.13
    .accept 5121 >>Accept High Chief Winterfall - |cMC_FRIENDLY_Donova Snowden|r
    .req nivel=52;pre=5087
    .goto 1452,69.6,38.3
    .complete -5121,1 >>Kill |cMC_ENEMY_High Chief Winterfall|r |cff9a9a9a(High Chief Winterfall, in the cave)|r
    .goto 1452,69.56,38.31
    .collect 12842,1 >>Collect |cMC_LOOT_Crudely-written Log|r (1) |cff9a9a9a(the log he carries)|r
    .accept 5123 >>Accept The Final Piece
    .req nivel=52;pre=5087;item=12842
    .goto 1452,31.2,45.13
    .turnin -5121 >>Turn in High Chief Winterfall - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .turnin -5123 >>Turn in The Final Piece - |cMC_FRIENDLY_Donova Snowden|r
    .goto 1452,31.2,45.13
    .accept 5128 >>Accept Words of the High Chief - |cMC_FRIENDLY_Donova Snowden|r |cff9a9a9a(for Kelek Skykeeper at the {area:2479=Emerald Sanctuary})|r
    .req nivel=52;pre=5123
step
    >>|cffffd100Salfa|r
    >>North of Donova, at the tunnel's {zone:1452=Winterspring} exit.
    .goto 1452,27.71,34.48
    .turnin -8464 >>Turn in Winterfall Activity - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Beads for Salfa|r
    >>Salfa takes the beads only once Winterfall Activity is handed in: any Winterfall furbolg can carry them, and the camps just south of Salfa are the closest.
    .goto 1452,31.4,36.3,40,0
    .goto 1452,32.8,37.3,40,0
    .goto 1452,34.7,37,40,0
    .goto 1452,39.6,43.5,40,0
    .goto 1452,41.1,42.9,40,0
    .goto 1452,42.2,44.4,40,0
    .goto 1452,27.9,34.5,40,0
    .goto 1452,65.5,37.8,40,0
    .collect 21383,5 >>Collect |cMC_LOOT_Winterfall Spirit Beads|r (5)
step
    .se has,21383,5
    >>|cffffd100Salfa|r
    .goto 1452,27.71,34.48
    .turnin -8469 >>Turn in Beads for Salfa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Trull Failbane|r
    >>Back through the Timbermaw tunnel and south down the {zone:1448=Felwood} road to {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .turnin -4721 >>Turn in Wild Guardians - |cMC_FRIENDLY_Trull Failbane|r
step
    .se onquest,4882
    >>|cffffd100Trull Failbane|r
    .goto 1448,34.68,52.76
    .turnin -4882 >>Turn in Guarding Secrets - |cMC_FRIENDLY_Trull Failbane|r
    >>Guarding Secrets goes on to Nara Wildmane in {zone:1456=Thunder Bluff}, off this route: leave it.
step
    .se onquest,5385
    >>|cffffd100Jessir Moonbow|r
    >>South along the road to the {area:2479=Emerald Sanctuary}: Jessir Moonbow, at its east side, takes Trey Lightforge's remains.
    .goto 1448,51.28,82.06
    .turnin -5385 >>Turn in The Remains of Trey Lightforge - |cMC_FRIENDLY_Jessir Moonbow|r
step
    .se onquest,5128
    >>|cffffd100Kelek Skykeeper|r
    >>Kelek Skykeeper, at the {area:2479=Emerald Sanctuary}, takes the High Chief's words.
    .goto 1448,51.07,81.81
    .turnin -5128 >>Turn in Words of the High Chief - |cMC_FRIENDLY_Kelek Skykeeper|r
step
    >>|cffffd100Eridan Bluewind|r
    >>South along the road to the {area:2479=Emerald Sanctuary}.
    .goto 1448,51.29,81.6
    .turnin -4084 >>Turn in Silver Heart - |cMC_FRIENDLY_Eridan Bluewind|r
    >>Eridan Bluewind's Aquementas leads on to {zone:1446=Tanaris} and Un'Goro: leave it.
]===])
