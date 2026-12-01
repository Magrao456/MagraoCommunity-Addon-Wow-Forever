-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- ============================================================================
-- Guias convertidas do Polestar (https://github.com/fitzforge/polestar), de fitzforge e colaboradores.
-- Licença deste arquivo: GNU GPL v3.0 (arquivo LICENSE).
-- Mudanças: convertidas para o leitor deste addon e textos em pt, en e es.
if UnitFactionGroup("player") ~= "Horde" then return end

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/skyborne/01-zephras-isle
#levels 1-15
#name 1-15 {zone:2521=Zephras Isle}
#group Magrão Community
#defaultfor Skyborne
#next 12-17 Los Baldíos

step
    >>|cffffd100{area:16635=Thendal Village}|r
    >>Despiertas en {area:16635=Thendal Village}, al norte de la isla. Ailee Corazón Lejano está junto al sendero y Rorian el Buscadía en el centro del pueblo.
    .goto 2521,42.76,23.46
    .accept 92460 >>Acepta Edad adulta - |cMC_FRIENDLY_Ailee Corazón Lejano|r
    .req nivel=1
    .goto 2521,42.01,23.44
    .turnin -92460 >>Entrega Edad adulta - |cMC_FRIENDLY_Rorian el Buscadía|r
    .goto 2521,42.01,23.44
    .accept 92461 >>Acepta Armonía en el equilibrio - |cMC_FRIENDLY_Rorian el Buscadía|r
    .req nivel=1;pre=92460
    .goto 2521,43.36,24.78
    .accept 92462 >>Acepta Investigación de plagas - |cMC_FRIENDLY_Elatrell Plumaligera|r
    .req nivel=1;pre=92460
step
    >>|cffffd100{area:16622=Thendal Grove}: mátalos según te los encuentres|r
    >>Moscas de cirro molestas y Vuldren juvenil deambulan por la arboleda justo al sureste del pueblo.
    .goto 2521,43.2,23.7,40,0
    .goto 2521,44.2,26.7,40,0
    .goto 2521,42.4,27.9,40,0
    .goto 2521,44.8,22.2,40,0
    .goto 2521,46,24.2,40,0
    .goto 2521,45.6,28.1,40,0
    .complete -92461,1 >>Mata |cMC_ENEMY_Vuldren juvenil|r
    .goto 2521,44.3,27.6,40,0
    .goto 2521,45.7,25.2,40,0
    .goto 2521,45.5,23.7,29,0
    .goto 2521,46.5,27.8,40,0
    .goto 2521,46.3,29.6,38,0
    .goto 2521,47,26,40,0
    .goto 2521,47.6,27.9,40,0
    .complete -92462,1 >>Mata |cMC_ENEMY_Mosca de cirro molesta|r
step
    >>|cffffd100De vuelta a {area:16635=Thendal Village}|r
    >>Halaan Ojo de Halcón y Myriaal Brumapaso están en lo alto de la atalaya, a pocos pasos al noreste de Elatrell Plumaligera.
    .goto 2521,43.36,24.78
    .turnin -92462 >>Entrega Investigación de plagas - |cMC_FRIENDLY_Elatrell Plumaligera|r
    .goto 2521,43.36,24.78
    .accept 92463 >>Acepta La reina mosca de cirro - |cMC_FRIENDLY_Elatrell Plumaligera|r
    .req nivel=2;pre=92462
    .goto 2521,43.71,24.11
    .accept 94414 >>Acepta Los anclajes de Zephras - |cMC_FRIENDLY_Halaan Ojo de Halcón|r
    .req nivel=2
    .goto 2521,43.77,24.08
    .complete -94414 >>Completa Los anclajes de Zephras |cff9a9a9a(habla con Halaan Ojo de Halcón)|r
    .goto 2521,43.71,24.11
    .turnin -94414 >>Entrega Los anclajes de Zephras - |cMC_FRIENDLY_Halaan Ojo de Halcón|r
    .goto 2521,43.65,24.06
    .accept 92474 >>Acepta Caer con elegancia - |cMC_FRIENDLY_Myriaal Brumapaso|r
    .req nivel=2
step
    >>|cffffd100Los recados de Rorian el Buscadía|r
    >>Salta desde lo alto de la atalaya y usa {spell:1259416=Walk on Air} para bajar flotando hasta Rorian el Buscadía, al oeste de la torre.
    .goto 2521,43.7,24.1
    .complete -92474 >>Completa Caer con elegancia
    .goto 2521,42.53,24.42
    .accept 92598 >>Acepta El don de la Visión cielonata - |cMC_FRIENDLY_Ventaari Deseo Claro|r
    .req nivel=2
    .goto 2521,42.01,23.44
    .turnin -92461 >>Entrega Armonía en el equilibrio - |cMC_FRIENDLY_Rorian el Buscadía|r
    .goto 2521,42.01,23.44
    .turnin -92474 >>Entrega Caer con elegancia - |cMC_FRIENDLY_Rorian el Buscadía|r
    .goto 2521,42.01,23.44
    .accept 92464 >>Acepta Agitación elemental - |cMC_FRIENDLY_Rorian el Buscadía|r
    .req nivel=2
    .goto 2521,42.01,23.44 << Warrior
    .accept 92532 >>Acepta La senda del guerrero - |cMC_FRIENDLY_Rorian el Buscadía|r |cff9a9a9a(Rorian el Buscadía: la Nota arrugada)|r << Warrior
    .req nivel=2;pre=92461 << Warrior
    .goto 2521,42.01,23.44 << Hunter
    .accept 92482 >>Acepta La senda del cazador - |cMC_FRIENDLY_Rorian el Buscadía|r |cff9a9a9a(Rorian el Buscadía: una nota de tu instructor)|r << Hunter
    .req nivel=2;pre=92461 << Hunter
    .goto 2521,42.01,23.44 << Shaman
    .accept 92484 >>Acepta Uno con los elementos - |cMC_FRIENDLY_Rorian el Buscadía|r |cff9a9a9a(Rorian el Buscadía: examina el Cristal de regreso zumbante)|r << Shaman
    .req nivel=2;pre=92461 << Shaman
    .goto 2521,42.01,23.44 << Druid
    .accept 92485 >>Acepta El estudio de la naturaleza - |cMC_FRIENDLY_Rorian el Buscadía|r << Druid
    .req nivel=2;pre=92461 << Druid
    .goto 2521,42.01,23.44 << Rogue
    .accept 92483 >>Acepta At Home in the Shadows - |cMC_FRIENDLY_Rorian el Buscadía|r |cff9a9a9a(Rorian el Buscadía: lee la Nota simple)|r << Rogue
    .req nivel=2;pre=92461 << Rogue
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92484 >>Entrega Uno con los elementos - |cMC_FRIENDLY_Formavientos Boro|r << Shaman
    .goto 2521,41.65,23.34 << Druid
    .turnin -92485 >>Entrega El estudio de la naturaleza - |cMC_FRIENDLY_Xyton Ventargento|r << Druid
    .goto 2521,41.65,23.34 << Shaman/Druid
    .goto 2521,42.71,23.56 << Shaman/Druid
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Boro y Xyton Ventargento, mientras estés a su lado)|r << Shaman/Druid
    .goto 2521,43.29,24.03
    .accept 93552 >>Acepta Cosecha de piedras de viento - |cMC_FRIENDLY_Dalia la Coleccionista|r
    .req nivel=2;pre=92461
step
    >>|cffffd100Piedras de viento en bruto|r
    >>Las Piedras de viento en bruto son cristales azules en las laderas alrededor del pueblo.
    .goto 2521,35.8,30.77,8,0
    .goto 2521,38.28,29.99,8,0
    .goto 2521,38.55,34.39,8,0
    .goto 2521,39.31,27.71,8,0
    .goto 2521,40.38,30.47,8,0
    .goto 2521,41.45,27.01,8,0
    .goto 2521,41.92,23.71,8,0
    .goto 2521,42.82,22.27,8,0
    .complete -93552,1 >>Recoge |cMC_LOOT_Cúmulo de piedras de viento|r (Piedra de viento en bruto)
step
    >>|cffffd100Dalia la Coleccionista|r
    .goto 2521,43.29,24.03
    .turnin -93552 >>Entrega Cosecha de piedras de viento - |cMC_FRIENDLY_Dalia la Coleccionista|r
step
    >>|cffffd100Las piedras erguidas|r
    >>Yala Cazavientos está en {area:17678=Thendal Standing Stones}, al este del pueblo. Vientos arremolinados y Convertidos Al'Aketh se reúnen justo al norte de ella. Elemental Convergence está justo al noreste de ella: lanza tu habilidad racial {spell:1259686=Skysight} a su lado.
    .goto 2521,47.21,21.91
    .turnin -92464 >>Entrega Agitación elemental - |cMC_FRIENDLY_Yala Cazavientos|r
    .goto 2521,47.21,21.91
    .accept 92465 >>Acepta Agitadores - |cMC_FRIENDLY_Yala Cazavientos|r
    .req nivel=2
    .goto 2521,47.1,21.1,40,0
    .goto 2521,48.5,20.2,40,0
    .goto 2521,46.6,18.9,40,0
    .goto 2521,46.6,17.8,16,0
    .complete -92465,1 >>Mata |cMC_ENEMY_Convertido Al'Aketh|r
    .goto 2521,47.3,20.6,40,0
    .goto 2521,46.6,22.2,31,0
    .goto 2521,48.7,20.4,40,0
    .goto 2521,46.8,18.8,33,0
    .goto 2521,45.1,20.4,40,0
    .complete -92465,2 >>Mata |cMC_ENEMY_Vientos arremolinados|r
    .goto 2521,48.28,20.62
    .complete -92598,1 >>Interactúa con |cMC_PICK_Elemental Convergence|r
    .goto 2521,47.21,21.91
    .turnin -92465 >>Entrega Agitadores - |cMC_FRIENDLY_Yala Cazavientos|r
    .goto 2521,47.21,21.91
    .accept 92469 >>Acepta Vuelve con Rorian - |cMC_FRIENDLY_Yala Cazavientos|r
    .req nivel=3;pre=92465
step
    >>|cffffd100La reina mosca de cirro|r
    >>La Reina mosca de cirro revolotea en el extremo sureste de la arboleda, de camino de vuelta de las piedras.
    .goto 2521,47,28.9,24,0
    .goto 2521,48.4,28.5,15,0
    .complete -92463,1 >>Mata |cMC_ENEMY_Reina mosca de cirro|r
step
    >>|cffffd100Entregas en {area:16635=Thendal Village}|r
    .goto 2521,43.36,24.78
    .turnin -92463 >>Entrega La reina mosca de cirro - |cMC_FRIENDLY_Elatrell Plumaligera|r
    .goto 2521,42.53,24.42
    .turnin -92598 >>Entrega El don de la Visión cielonata - |cMC_FRIENDLY_Ventaari Deseo Claro|r
    .goto 2521,42.01,23.44
    .turnin -92469 >>Entrega Vuelve con Rorian - |cMC_FRIENDLY_Rorian el Buscadía|r
    .goto 2521,42.01,23.44
    .accept 92471 >>Acepta Aetheen de los Vendavales - |cMC_FRIENDLY_Rorian el Buscadía|r
    .req nivel=4
    .goto 2521,42.4,23.78 << Hunter
    .turnin -92482 >>Entrega La senda del cazador - |cMC_FRIENDLY_Tai'ree Vista Lejana|r << Hunter
    .goto 2521,43.68,24.31 << Rogue
    .turnin -92483 >>Entrega At Home in the Shadows - |cMC_FRIENDLY_Akeri Hoja Umbría|r << Rogue
    .goto 2521,43.6,24.2 << Warrior
    .turnin -92532 >>Entrega La senda del guerrero - |cMC_FRIENDLY_Maestra del acero Ren|r << Warrior
    .goto 2521,42.69,23.61
    .turnin -92471 >>Entrega Aetheen de los Vendavales - |cMC_FRIENDLY_Aetheen de los Vendavales|r
    .goto 2521,42.69,23.61
    .accept 92470 >>Acepta Matriarca funesta - |cMC_FRIENDLY_Aetheen de los Vendavales|r
    .req nivel=2;pre=92471
    .goto 2521,42.71,23.56 << Shaman
    .goto 2521,42.4,23.78 << Hunter
    .goto 2521,43.6,24.2 << Warrior
    .goto 2521,41.65,23.34 << Druid
    .goto 2521,43.68,24.31 << Rogue
    .goto 2521,45.03,45.79 << Mage
    .trainer >>Entrena tus hechizos de clase
    .goto 2521,42.71,23.56 << Shaman
    .accept 92466 >>Acepta La llamada de la tierra - |cMC_FRIENDLY_Formavientos Boro|r << Shaman
    .req nivel=3;fechada=1516+1519 << Shaman
    .goto 2521,42.32,25.15
    .accept 92473 >>Acepta Invasión agresiva - |cMC_FRIENDLY_Valreaa Valleviento|r
    .req nivel=3;pre=92471
step
    >>|cffffd100{area:16622=Thendal Grove}: mátalos según te los encuentres|r
    >>Ursera escuálido merodean por las laderas al suroeste del pueblo, de camino a Hanaa Brisanoche. La guarida de los Ursera está al oeste del pueblo. Urs'anah, su matriarca, está al fondo.
    .goto 2521,41.4,26.4,40,0
    .goto 2521,39.2,28,40,0
    .complete -92473,1 >>Recoge |cMC_LOOT_Zarpa de ursera escuálido|r (Ursera escuálido)
    .goto 2521,40.7,26.7,34,0
    .goto 2521,39.6,28,40,0
    .goto 2521,38.3,28.4,40,0
    .goto 2521,37.8,26.6,22,0
    .goto 2521,37.4,24.6,37,0
    .goto 2521,36.2,23.2,31,0
    .goto 2521,35.7,25.1,37,0
    .complete -92470,1 >>Mata |cMC_ENEMY_Ursera carroñero|r |cff9a9a9a(Bajo tierra)|r
    .goto 2521,35.65,26.07
    .complete -92470,2 >>Recoge |cMC_LOOT_Cabeza de Urs'anah|r (Urs'anah) |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100De vuelta a {area:16635=Thendal Village}|r
    >>Vuelve a subir desde la guarida hasta Valreaa Valleviento y Aetheen de los Vendavales en la aldea antes de ir al suroeste con Hanaa Brisanoche: el camino desde su campamento sigue al sur hasta Shen'dar.
    .goto 2521,42.32,25.15
    .turnin -92473 >>Entrega Invasión agresiva - |cMC_FRIENDLY_Valreaa Valleviento|r
    .goto 2521,42.69,23.61
    .turnin -92470 >>Entrega Matriarca funesta - |cMC_FRIENDLY_Aetheen de los Vendavales|r
    .goto 2521,42.69,23.61
    .accept 92472 >>Acepta El paso siguiente - |cMC_FRIENDLY_Aetheen de los Vendavales|r
    .req nivel=3;pre=92470
    .goto 2521,42.69,23.61
    .accept 96638 >>Acepta El aventurero - |cMC_FRIENDLY_Aetheen de los Vendavales|r
    .req nivel=4;pre=92470;fechada=96627+96628+96630+96652+96656+96659
    .goto 2521,42.71,23.56 << Shaman
    .goto 2521,42.4,23.78 << Hunter
    .goto 2521,43.6,24.2 << Warrior
    .goto 2521,41.65,23.34 << Druid
    .goto 2521,43.68,24.31 << Rogue
    .goto 2521,45.03,45.79 << Mage
    .trainer >>Entrena tus hechizos de clase
step
    >>|cffffd100Hanaa Brisanoche|r
    >>Hanaa Brisanoche espera en {area:16622=Thendal Grove}, al suroeste del pueblo. El campamento Al'Aketh está justo detrás de ella; lo dirige Malduko Crujenubes. Cuidado: Malduko Crujenubes lanza descargas; apártalo de los demás cultistas antes de luchar para que no se unan.
    .goto 2521,38.25,30.26
    .accept 92544 >>Acepta Maleantes Al'Aketh - |cMC_FRIENDLY_Hanaa Brisanoche|r
    .req nivel=2
    .goto 2521,38.1,30.8
    .complete -92544,1 >>Mata |cMC_ENEMY_Bruto Al'Aketh|r
    .goto 2521,38.7,30.5,40,0 << Shaman
    .goto 2521,37.4,31.2,40,0 << Shaman
    .goto 2521,38.1,32.7,40,0 << Shaman
    .goto 2521,39,34.2,40,0 << Shaman
    .goto 2521,37.2,34.4,40,0 << Shaman
    .goto 2521,36,33,40,0 << Shaman
    .goto 2521,43.8,24.1,40,0 << Shaman
    .goto 2521,47.1,21.1,40,0 << Shaman
    .complete -92466,1 >>Recoge |cMC_LOOT_Sello de Akir|r (Bruto Al'Aketh, Convertido Al'Aketh, Neófito Al'Aketh) |cff9a9a9a(Sello de Akir: lo llevan los Al'Aketh del campamento de Hanaa Brisanoche)|r << Shaman
    .goto 2521,38.1,30.7,40,0
    .goto 2521,38,32.4,39,0
    .complete -92544,2 >>Mata |cMC_ENEMY_Neófito Al'Aketh|r
    .goto 2521,36,33.5
    .complete -92544,3 >>Mata |cMC_ENEMY_Malduko Crujenubes|r
    .goto 2521,38.25,30.26
    .turnin -92544 >>Entrega Maleantes Al'Aketh - |cMC_FRIENDLY_Hanaa Brisanoche|r
step << Shaman
    >>|cffffd100Formavientos Boro|r
    >>Vuelve con Boro en {area:16635=Thendal Village} con el Sello.
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92466 >>Entrega La llamada de la tierra - |cMC_FRIENDLY_Formavientos Boro|r << Shaman
    .goto 2521,42.71,23.56 << Shaman
    .accept 92467 >>Acepta La llamada de la tierra - |cMC_FRIENDLY_Formavientos Boro|r << Shaman
    .req nivel=3;pre=1516+1519+92466 << Shaman
    .goto 2521,49.69,23.93 << Shaman
    .turnin -92467 >>Entrega La llamada de la tierra - |cMC_FRIENDLY_Manifestación de tierra menor|r << Shaman
    .goto 2521,49.69,23.93 << Shaman
    .accept 92468 >>Acepta La llamada de la tierra - |cMC_FRIENDLY_Manifestación de tierra menor|r << Shaman
    .req nivel=3;pre=92467 << Shaman
    .goto 2521,42.71,23.56 << Shaman
    .turnin -92468 >>Entrega La llamada de la tierra - |cMC_FRIENDLY_Formavientos Boro|r << Shaman
step
    >>|cffffd100{area:16624=Shen'dar Village}|r
    >>Sigue el camino al sur hasta {area:16624=Shen'dar Village}, en el centro de la isla. Condestable Aonda está en su lado este, Illaya Ventámbar en el centro, Coriella Brisa Calmada justo al noroeste de ella, Raan Vientosalvaje junto a la hoguera del lado oeste. Con una profesión aprendida, Raan Vientosalvaje también ofrece su Campamento 101: su instructor está en el poblado. El ermitaño extraño tiene el suyo para ingenieros.
    .goto 2521,45.58,45.45
    .turnin -92472 >>Entrega El paso siguiente - |cMC_FRIENDLY_Condestable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92514 >>Acepta La Aldea Shen'dar - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=4
    .goto 2521,43.47,44.67
    .accept 92595 >>Acepta Los Formavientos - |cMC_FRIENDLY_Illaya Ventámbar|r
    .req nivel=4
    .goto 2521,43.53,44.78
    .complete -92595,1 >>Habla con |cMC_FRIENDLY_Illaya Ventámbar|r |cff9a9a9a(habla con Illaya Ventámbar)|r
    .goto 2521,43.47,44.67
    .turnin -92595 >>Entrega Los Formavientos - |cMC_FRIENDLY_Illaya Ventámbar|r
    .goto 2521,43.47,44.67
    .accept 94411 >>Acepta Magos entrometidos - |cMC_FRIENDLY_Illaya Ventámbar|r
    .req nivel=4;pre=92595
    .goto 2521,43.5,44.8
    .complete -92514,1 >>Habla con |cMC_FRIENDLY_Illaya Ventámbar|r
    .goto 2521,43.05,43.3
    .complete -92514,2 >>Habla con |cMC_FRIENDLY_Coriella Brisa Calmada|r
    .goto 2521,41.65,44.71
    .turnin -96638 >>Entrega El aventurero - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .goto 2521,41.65,44.71
    .accept 96101 >>Acepta El gran mundo exterior - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=96638;fechada=95998+96604+96605+96606+96607+96608
    .goto 2521,41.73,44.78
    .complete -96101 >>Completa El gran mundo exterior |cff9a9a9a(/sentarse junto a la hoguera de Raan Vientosalvaje hasta obtener {spell:1229451=Boosted Rest})|r
    .goto 2521,41.65,44.71
    .turnin -96101 >>Entrega El gran mundo exterior - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .goto 2521,41.65,44.71
    .accept 96646 >>Acepta Acampada para novatos: cocinar - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96626+96629+96634+96655+96658+96661
step
    .se skill,393,1,Skinning
    .se !knows,1229517
    >>|cffffd100Acampada para novatos: desuello|r
    >>Mendalass Coseandrajo la recoge en cuanto tu habilidad de Skinning llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97971 >>Acepta Acampada para novatos: desuello - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96056+97908+97924+97936+97949+97960;prof=393:1:Skinning
step
    .se skill,129,1,First Aid
    .se !knows,1230117
    >>|cffffd100Acampada para novatos: primeros auxilios|r
    >>Naleeia Coseandrajo la recoge en cuanto tu habilidad de First Aid llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97965 >>Acepta Acampada para novatos: primeros auxilios - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;todas=92472;fechada=96047+97903+97919+97931+97942+97955;prof=129:1:First Aid
step
    .se skill,165,1,Leatherworking
    .se !knows,1229432
    >>|cffffd100Acampada para novatos: peletería|r
    >>Indari Vetasol la recoge en cuanto tu habilidad de Leatherworking llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97969 >>Acepta Acampada para novatos: peletería - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;todas=92472;fechada=96031+97906+97922+97934+97946+97958;prof=165:1:Leatherworking
step
    .se skill,186,1,Mining
    .se !knows,1230161
    >>|cffffd100Acampada para novatos: minería|r
    >>Messana Ventoblasón la recoge en cuanto tu habilidad de Mining llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97970 >>Acepta Acampada para novatos: minería - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96046+97907+97923+97935+97948+97959;prof=186:1:Mining
step
    .se skill,171,1,Alchemy
    .se !knows,1230564
    >>|cffffd100Acampada para novatos: alquimia|r
    >>Nyassa Prestobrebaje la recoge en cuanto tu habilidad de Alchemy llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97963 >>Acepta Acampada para novatos: alquimia - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96045+97899+97915+97927+97938+97951;prof=171:1:Alchemy
step
    .se skill,164,1,Blacksmithing
    .se !knows,1230171
    >>|cffffd100Acampada para novatos: herrería|r
    >>Aedi Tripleforjado la recoge en cuanto tu habilidad de Blacksmithing llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97964 >>Acepta Acampada para novatos: herrería - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96044+97900+97916+97928+97939+97952;prof=164:1:Blacksmithing
step
    .se skill,356,1,Fishing
    .se !knows,1229745
    >>|cffffd100Acampada para novatos: pesca|r
    >>Fenn Buentiempo la recoge en cuanto tu habilidad de Fishing llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97967 >>Acepta Acampada para novatos: pesca - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96050+97904+97920+97932+97943+97956;prof=356:1:Fishing
step
    .se skill,182,1,Herbalism
    .se !knows,1229705
    >>|cffffd100Acampada para novatos: herboristería|r
    >>Halassa Brisafronda la recoge cuando tu habilidad de Herbalism llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97968 >>Acepta Acampada para novatos: herboristería - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96055+97905+97921+97933+97944+97957;prof=182:1:Herbalism
step
    .se skill,197,1,Tailoring
    .se !knows,1229504
    >>|cffffd100Acampada para novatos: sastrería|r
    >>Taleen Pañobrillante la recoge en cuanto tu habilidad de Tailoring llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 97972 >>Acepta Acampada para novatos: sastrería - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96057+96102+97925+97937+97950+97961+97973;prof=197:1:Tailoring
step
    .se skill,333,1,Enchanting
    .se !knows,1230643
    >>|cffffd100Acampada para novatos: encantamiento|r
    >>Nasalanna Vientocantor la recoge en cuanto tu habilidad de Enchanting llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,41.65,44.71
    .accept 98284 >>Acepta Acampada para novatos: encantamiento - |cMC_FRIENDLY_Raan Vientosalvaje|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96059+97901+97917+97929+97940+97953+98286;prof=333:1:Enchanting
step
    >>|cffffd100{area:16624=Shen'dar Village}|r
    .goto 2521,45.58,45.45
    .turnin -92514 >>Entrega La Aldea Shen'dar - |cMC_FRIENDLY_Condestable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92517 >>Acepta El elemento criminal - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.39,44.94
    .accept 92516 >>Acepta Incordio hipogrífico - |cMC_FRIENDLY_Teeri Bonviento|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.39,44.94
    .accept 93319 >>Acepta Piedras de viento birladas - |cMC_FRIENDLY_Teeri Bonviento|r
    .req nivel=4;pre=92514+93461
    .goto 2521,44.59,44.46
    .accept 92515 >>Acepta El problema con las garramanadas - |cMC_FRIENDLY_Indari Vetasol|r
    .req nivel=4;pre=92514+93461;todas=92472
    .goto 2521,44.8,44.25
    .accept 93951 >>Acepta Belleza de un plumazo - |cMC_FRIENDLY_Taleen Pañobrillante|r
    .req nivel=4;pre=92514+93461
    .goto 2521,43.85,43.9
    .complete -96646 >>Completa Acampada para novatos: cocinar
    .goto 2521,43.78,43.85
    .turnin -96646 >>Entrega Acampada para novatos: cocinar - |cMC_FRIENDLY_Zerril Brisaleve|r
    .goto 2521,43.78,43.85
    .accept 92553 >>Acepta Reponer la alacena - |cMC_FRIENDLY_Zerril Brisaleve|r
    .req nivel=4;pre=92514+93461;todas=92472
step
    .se onquest,97971
    .se complete,97971
    >>|cffffd100Mendalass Coseandrajo|r
    .goto 2521,43.29,43.37
    .complete -97971 >>Completa Acampada para novatos: desuello
    .req prof=393:1:Skinning
    .goto 2521,43.21,43.45
    .turnin -97971 >>Entrega Acampada para novatos: desuello - |cMC_FRIENDLY_Mendalass Coseandrajo|r
    .req prof=393:1:Skinning
step
    .se onquest,97965
    .se complete,97965
    >>|cffffd100Naleeia Coseandrajo|r
    .goto 2521,43.08,46.31
    .complete -97965 >>Completa Acampada para novatos: primeros auxilios
    .req prof=129:1:First Aid
    .goto 2521,43.09,46.29
    .turnin -97965 >>Entrega Acampada para novatos: primeros auxilios - |cMC_FRIENDLY_Naleeia Coseandrajo|r
    .req prof=129:1:First Aid
step
    .se onquest,97969
    .se complete,97969
    >>|cffffd100Indari Vetasol|r
    .goto 2521,44.68,44.52
    .complete -97969 >>Completa Acampada para novatos: peletería
    .req prof=165:1:Leatherworking
    .goto 2521,44.59,44.46
    .turnin -97969 >>Entrega Acampada para novatos: peletería - |cMC_FRIENDLY_Indari Vetasol|r
    .req prof=165:1:Leatherworking
step
    .se onquest,97970
    .se complete,97970
    >>|cffffd100Messana Ventoblasón|r
    .goto 2521,44.77,44.56
    .complete -97970 >>Completa Acampada para novatos: minería
    .req prof=186:1:Mining
    .goto 2521,44.68,44.53
    .turnin -97970 >>Entrega Acampada para novatos: minería - |cMC_FRIENDLY_Messana Ventoblasón|r
    .req prof=186:1:Mining
step
    .se onquest,97963
    .se complete,97963
    >>|cffffd100Nyassa Prestobrebaje|r
    .goto 2521,43.69,43.42
    .complete -97963 >>Completa Acampada para novatos: alquimia
    .req prof=171:1:Alchemy
    .goto 2521,43.69,43.4
    .turnin -97963 >>Entrega Acampada para novatos: alquimia - |cMC_FRIENDLY_Nyassa Prestobrebaje|r
    .req prof=171:1:Alchemy
step
    .se onquest,97964
    .se complete,97964
    >>|cffffd100Aedi Tripleforjado|r
    .goto 2521,44.88,44.37
    .complete -97964 >>Completa Acampada para novatos: herrería
    .req prof=164:1:Blacksmithing
    .goto 2521,44.81,44.36
    .turnin -97964 >>Entrega Acampada para novatos: herrería - |cMC_FRIENDLY_Aedi Tripleforjado|r
    .req prof=164:1:Blacksmithing
step
    .se onquest,97967
    .se complete,97967
    >>|cffffd100Fenn Buentiempo|r
    .goto 2521,45.02,48.44
    .complete -97967 >>Completa Acampada para novatos: pesca
    .req prof=356:1:Fishing
    .goto 2521,44.94,48.43
    .turnin -97967 >>Entrega Acampada para novatos: pesca - |cMC_FRIENDLY_Fenn Buentiempo|r
    .req prof=356:1:Fishing
step
    .se onquest,97968
    .se complete,97968
    >>|cffffd100Halassa Brisafronda|r
    .goto 2521,42.97,43.54
    .complete -97968 >>Completa Acampada para novatos: herboristería
    .req prof=182:1:Herbalism
    .goto 2521,42.97,43.54
    .turnin -97968 >>Entrega Acampada para novatos: herboristería - |cMC_FRIENDLY_Halassa Brisafronda|r
    .req prof=182:1:Herbalism
step
    .se onquest,97972
    .se complete,97972
    >>|cffffd100Taleen Pañobrillante|r
    .goto 2521,44.8,44.25
    .complete -97972 >>Completa Acampada para novatos: sastrería
    .req prof=197:1:Tailoring
    .goto 2521,44.8,44.25
    .turnin -97972 >>Entrega Acampada para novatos: sastrería - |cMC_FRIENDLY_Taleen Pañobrillante|r
    .req prof=197:1:Tailoring
step
    .se onquest,98284
    .se complete,98284
    >>|cffffd100Nasalanna Vientocantor|r
    .goto 2521,43.2,43.24
    .complete -98284 >>Completa Acampada para novatos: encantamiento
    .req prof=333:1:Enchanting
    .goto 2521,43.2,43.24
    .turnin -98284 >>Entrega Acampada para novatos: encantamiento - |cMC_FRIENDLY_Nasalanna Vientocantor|r
    .req prof=333:1:Enchanting
step
    >>|cffffd100{area:16624=Shen'dar Village}: mátalos según te los encuentres|r
    >>Las garramanadas y los Galestrid comparten los prados alrededor de {area:16624=Shen'dar Village}; los Galestrid pastan más justo al oeste. Sueltan tanto los Huevos pequeños como Carne de zancudo para Zerril Brisaleve.
    .goto 2521,42.32,39.19,40,0
    .goto 2521,45.67,41.41,40,0
    .goto 2521,47.66,38.93,29,0
    .goto 2521,37,46.86,28,0
    .goto 2521,36.3,52.76,40,0
    .complete -92553,1 >>Recoge |cMC_LOOT_Huevo pequeño|r (Protector hipogrifo, Matriarca hipogrifo)
    .goto 2521,38.6,43.6,40,0
    .goto 2521,39.6,42.3,40,0
    .goto 2521,40.1,44.7,40,0
    .goto 2521,40.4,40,40,0
    .goto 2521,41.6,42,40,0
    .goto 2521,42.1,44.4,40,0
    .goto 2521,41.4,38.3,40,0
    .goto 2521,42.8,40.3,40,0
    .complete -92553,2 >>Recoge |cMC_LOOT_Carne de zancudo|r (Zancavendavales)
step
    >>|cffffd100Entregas en {area:16624=Shen'dar Village}|r
    >>Zerril Brisaleve, Teeri Bonviento, Taleen Pañobrillante, Danarii Velobramido y Condestable Aonda están en {area:16624=Shen'dar Village}. Si aún te falta Carne de zancudo, los zancudos vendaval pastan justo al oeste del poblado; los campamentos Al'Aketh al sur y sureste son un nivel o dos más altos.
    .goto 2521,43.78,43.85
    .turnin -92553 >>Entrega Reponer la alacena - |cMC_FRIENDLY_Zerril Brisaleve|r
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: mátalos según te los encuentres|r
    >>Los aprendices practican al noreste del pueblo. Los campamentos de bandidos están al noreste del pueblo; "Malabrisa" Bennic ocupa el campamento de arriba. Los bandidos llevan las piedras de viento robadas.
    .goto 2521,41.8,42.6,40,0
    .goto 2521,42.4,45.4,40,0
    .goto 2521,43.9,43.3,40,0
    .goto 2521,44.7,45.4,40,0
    .goto 2521,46.3,42.9,40,0
    .goto 2521,45.5,41,40,0
    .goto 2521,45.1,38.7,40,0
    .goto 2521,46.1,36.6,40,0
    .complete -92515,1 >>Recoge |cMC_LOOT_Pelambre de garramanada|r (Garramanada)
    .goto 2521,45.8,41.6,40,0
    .goto 2521,45.9,40.3,22,0
    .goto 2521,46.2,39.1,36,0
    .goto 2521,47.2,40.4,28,0
    .goto 2521,45.9,37.3,40,0
    .goto 2521,47.6,38.8,40,0
    .complete -94411,1 >>Mata |cMC_ENEMY_Aprendiz de la Orden Eminente|r
    .goto 2521,47.1,40.2,25,0
    .goto 2521,48.3,38,40,0
    .goto 2521,47.4,36.4,40,0
    .goto 2521,49.6,39.4,40,0
    .goto 2521,49.7,35.3,33,0
    .goto 2521,50.5,33.9,31,0
    .complete -93319,1 >>Recoge |cMC_LOOT_Piedra de viento birlada|r (Bandido de las Tierras Altas, "Malabrisa" Bennic)
    .goto 2521,47.1,40.2,25,0
    .goto 2521,48.3,38,40,0
    .goto 2521,47.4,36.4,40,0
    .goto 2521,49.6,39.4,40,0
    .goto 2521,49.7,35.3,33,0
    .goto 2521,50.4,33.8,24,0
    .complete -92517,1 >>Mata |cMC_ENEMY_Bandido de las Tierras Altas|r
    .goto 2521,50.62,34.27
    .complete -92517,2 >>Mata |cMC_ENEMY_"Malabrisa" Bennic|r |cff9a9a9a(Bajo tierra)|r
step
    .se group
    >>|cffffd100Tablón de recompensas de Shen'dar|r
    .goto 2521,43.33,45.87
    .accept 93318 >>Acepta SE BUSCA: Vulgara el Insaciable - |cMC_FRIENDLY_Recompensa disponible: ¡Vulgara el Insaciable!|r |cff9a9a9a(el tablón de recompensas)|r
    .req nivel=4;pre=92514+93461
step
    >>|cffffd100Entregas en {area:16624=Shen'dar Village}|r
    .goto 2521,45.58,45.45
    .turnin -92517 >>Entrega El elemento criminal - |cMC_FRIENDLY_Condestable Aonda|r
    .goto 2521,45.58,45.45
    .accept 93036 >>Acepta Infiltrarse en el culto - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=5;pre=92517
    .goto 2521,44.79,45.43
    .turnin -93036 >>Entrega Infiltrarse en el culto - |cMC_FRIENDLY_Sania Torrenteplata|r
    .goto 2521,44.79,45.43
    .accept 92529 >>Acepta Aldea Falaath - |cMC_FRIENDLY_Sania Torrenteplata|r
    .req nivel=5;pre=93036
    .goto 2521,44.59,44.46
    .turnin -92515 >>Entrega El problema con las garramanadas - |cMC_FRIENDLY_Indari Vetasol|r
    .goto 2521,44.39,44.94
    .turnin -93319 >>Entrega Piedras de viento birladas - |cMC_FRIENDLY_Teeri Bonviento|r
    .goto 2521,44.86,45.13 << Warrior
    .goto 2521,45.13,44.31 << Druid
    .goto 2521,45.03,45.79 << Mage
    .goto 2521,45.2,44.28 << Hunter
    .goto 2521,43.45,44.81 << Shaman
    .goto 2521,43.1,43.32 << Rogue
    .trainer >>Entrena tus hechizos de clase
    .goto 2521,43.47,44.67
    .turnin -94411 >>Entrega Magos entrometidos - |cMC_FRIENDLY_Illaya Ventámbar|r
step
    .se group
    >>|cffffd100Vulgara el Insaciable|r
    >>Vulgara el Insaciable acecha al sur del pueblo, entre las Garramanadas. Vulgara el Insaciable es élite: se aconseja ir en grupo.
    .goto 2521,42.66,52.8
    .complete -93318,1 >>Recoge |cMC_LOOT_Cabeza de Vulgara|r (Vulgara el Insaciable)
step
    >>|cffffd100Aldea Falaath|r
    >>Aldea Falaath está al sur de Shen'dar. Misionero Jasaan te recibe en su linde; registra el armario de la casa detrás de él.
    .goto 2521,46.8,56.18
    .turnin -92529 >>Entrega Aldea Falaath - |cMC_FRIENDLY_Misionero Jasaan|r
    .goto 2521,46.8,56.18
    .accept 92528 >>Acepta Entre los fieles - |cMC_FRIENDLY_Misionero Jasaan|r
    .req nivel=5;pre=92529
    .goto 2521,48.84,53.93
    .complete -92528 >>Completa Entre los fieles |cff9a9a9a(registra el armario)|r
step
    >>|cffffd100Condestable Aonda|r
    >>Condestable Aonda espera en {area:16624=Shen'dar Village} lo que encontraste en el armario.
    .goto 2521,45.58,45.45
    .turnin -92528 >>Entrega Entre los fieles - |cMC_FRIENDLY_Condestable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92550 >>Acepta Caos en las Tierras Altas - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=5;pre=92528
    .goto 2521,45.58,45.45
    .accept 93926 >>Acepta La torre occidental - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=5;pre=92528
    .goto 2521,45.15,45.19
    .accept 92551 >>Acepta Suministros robados - |cMC_FRIENDLY_Danarii Velobramido|r
    .req nivel=5;pre=92528
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: mátalos según te los encuentres|r
    >>De vuelta en Aldea Falaath: Clamatormentas Al'Aketh y Relámpago viviente llenan el pueblo, los Cajones de provisiones están entre las casas y Comandante Cyclas espera en su extremo sureste.
    .goto 2521,48.3,55,40,0
    .goto 2521,49.7,55.1,30,0
    .goto 2521,48.8,57.7,34,0
    .complete -92550,2 >>Mata |cMC_ENEMY_Relámpago viviente|r
    .goto 2521,48.08,54.52,8,0
    .goto 2521,48.5,55.8,8,0
    .goto 2521,48.83,54.26,8,0
    .goto 2521,49,53.6,8,0
    .goto 2521,49.06,53.99,8,0
    .goto 2521,49.4,57.08,8,0
    .goto 2521,49.46,56.3,8,0
    .goto 2521,49.49,54.65,8,0
    .complete -92551,1 >>Recoge |cMC_LOOT_Suministros de Shen'dar robados|r (Cajón de provisiones)
    .goto 2521,47.7,54.7,39,0
    .goto 2521,48.4,53.2,40,0
    .goto 2521,49.6,56.1,40,0
    .goto 2521,48.2,57.4,40,0
    .goto 2521,50.3,54.3,16,0
    .goto 2521,49.8,58.3,40,0
    .complete -92550,1 >>Mata |cMC_ENEMY_Clamatormentas Al'Aketh|r
    .goto 2521,50.39,56.96
    .complete -92550,3 >>Recoge |cMC_LOOT_Cabeza del comandante Cyclas|r (Comandante Cyclas)
step
    .se group
    >>|cffffd100Danarii Velobramido|r
    .goto 2521,45.15,45.19
    .turnin -93318 >>Entrega SE BUSCA: Vulgara el Insaciable - |cMC_FRIENDLY_Danarii Velobramido|r
step
    >>|cffffd100{area:17674=West Pylon Watchtower}|r
    >>Ve al suroeste hasta {area:17674=West Pylon Watchtower}. Pacificador Vaaniel está arriba; la Nota ensangrentada está a su lado.
    .goto 2521,42.34,62.1
    .complete -93926,1 >>Habla con |cMC_FRIENDLY_Pacificador Vaaniel|r |cff9a9a9a(habla con Pacificador Vaaniel)|r
    .goto 2521,42.29,62.1
    .turnin -93926 >>Entrega La torre occidental - |cMC_FRIENDLY_Pacificador Vaaniel|r
    .goto 2521,42.29,62.1
    .accept 93927 >>Acepta Una última petición - |cMC_FRIENDLY_Pacificador Vaaniel|r
    .req nivel=5;pre=93926
    .goto 2521,42.37,62.07
    .complete -93927,1 >>Recoge |cMC_LOOT_Nota ensangrentada|r (Nota ensangrentada)
step
    >>|cffffd100Sacerdote del cielo Aanders|r
    >>Aanders y los guardias caídos están justo al suroeste de la torre. Coge la Pluma de la suerte de Raani y el sello Cantosombrío de los cuerpos.
    .goto 2521,41.55,62.99
    .complete -93927,2 >>Mata |cMC_ENEMY_Sacerdote del cielo Aanders|r
    .goto 2521,41.06,64.06
    .complete -93927,3 >>Recoge |cMC_LOOT_Pluma de la suerte de Raani|r (Raani Observaviento)
    .goto 2521,40.98,64.09
    .complete -93927,4 >>Recoge |cMC_LOOT_Sello de la familia Cantosombrío|r (Arvensus Cantosombrío)
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: mátalos según te los encuentres|r
    >>Los nidos de hipogrifo están al noroeste de {area:17674=West Pylon Watchtower}, al oeste de Aldea Falaath. La matriarca está en su extremo oeste; hay Hipogrifo caído en el suelo alrededor de los nidos.
    .goto 2521,40.3,59.4,30,0
    .goto 2521,39.8,57.1,40,0
    .goto 2521,40.7,54.8,40,0
    .goto 2521,37.7,57.2,40,0
    .goto 2521,38.7,54.7,40,0
    .goto 2521,36.7,59.7,36,0
    .goto 2521,40.2,52.5,40,0
    .goto 2521,35.82,56.96,40,0
    .complete -92516,1 >>Mata |cMC_ENEMY_Hipogrifo joven|r
    .goto 2521,37.8,56.4,40,0
    .goto 2521,36.7,56.4,40,0
    .goto 2521,38.2,54.4,40,0
    .goto 2521,36.3,54,40,0
    .goto 2521,34.7,58.6,40,0
    .goto 2521,34.5,56.2,40,0
    .goto 2521,38,52.5,40,0
    .goto 2521,34.4,54,40,0
    .complete -92516,2 >>Mata |cMC_ENEMY_Protector hipogrifo|r
    .goto 2521,33.19,54.37,8,0
    .goto 2521,33.92,55.21,8,0
    .goto 2521,34.23,58.03,8,0
    .goto 2521,34.28,51.31,8,0
    .goto 2521,34.47,52.82,8,0
    .goto 2521,34.95,56.97,8,0
    .goto 2521,35.04,53.99,8,0
    .goto 2521,35.15,51.03,8,0
    .complete -93951,1 >>Recoge |cMC_LOOT_Hipogrifo caído|r (Hipogrifo caído)
    .goto 2521,35.2,54.1,15,0
    .goto 2521,34.6,51.9,24,0
    .goto 2521,33,54.6,15,0
    .complete -92516,3 >>Mata |cMC_ENEMY_Matriarca hipogrifo|r
step
    >>|cffffd100Entregas en {area:16624=Shen'dar Village}|r
    .goto 2521,44.39,44.94
    .turnin -92516 >>Entrega Incordio hipogrífico - |cMC_FRIENDLY_Teeri Bonviento|r
    .goto 2521,44.8,44.25
    .turnin -93951 >>Entrega Belleza de un plumazo - |cMC_FRIENDLY_Taleen Pañobrillante|r
    .goto 2521,45.15,45.19
    .turnin -92551 >>Entrega Suministros robados - |cMC_FRIENDLY_Danarii Velobramido|r
    .goto 2521,45.58,45.45
    .turnin -92550 >>Entrega Caos en las Tierras Altas - |cMC_FRIENDLY_Condestable Aonda|r
    .goto 2521,45.58,45.45
    .turnin -93927 >>Entrega Una última petición - |cMC_FRIENDLY_Condestable Aonda|r
    .goto 2521,45.58,45.45
    .accept 92579 >>Acepta A Valanaar - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=6;todas=92550+93927
    .goto 2521,45.58,45.45
    .accept 93948 >>Acepta Entrega el sello - |cMC_FRIENDLY_Condestable Aonda|r
    .req nivel=6;todas=92550+93927
step
    >>|cffffd100Fendaal Piedraviento|r
    >>En el camino al sureste hacia {area:16638=Valanaar}, Fendaal Piedraviento vigila a Asesinos Al'Aketh, justo al norte de él.
    .goto 2521,56.73,61.04
    .accept 98512 >>Acepta Asesinos Al'Aketh - |cMC_FRIENDLY_Fendaal Piedraviento|r
    .req nivel=6
    .goto 2521,57.9,61.1,40,0
    .goto 2521,55.73,60.52,40,0
    .goto 2521,54.7,62.8,40,0
    .goto 2521,54.2,58.3,40,0
    .complete -98512,1 >>Mata |cMC_ENEMY_Asesino Al'Aketh|r
    .goto 2521,56.73,61.04
    .turnin -98512 >>Entrega Asesinos Al'Aketh - |cMC_FRIENDLY_Fendaal Piedraviento|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,66.16,76.54
    .turnin -93948 >>Entrega Entrega el sello - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .goto 2521,66.13,76.68
    .turnin -92579 >>Entrega A Valanaar - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,66.13,76.68
    .accept 92700 >>Acepta La suma vidente del cielo - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=4;pre=92579
    .goto 2521,66.13,76.68
    .accept 93949 >>Acepta Vigilados - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=6;pre=93948
step
    >>|cffffd100De vuelta a {area:16638=Valanaar}|r
    .goto 2521,65.88,74.36
    .accept 94897 >>Acepta El destino de un amado - |cMC_FRIENDLY_Ealaane Caminanimbo|r
    .req nivel=8
    .goto 2521,65.88,74.36
    .accept 94896 >>Acepta Ayuda para los refugiados - |cMC_FRIENDLY_Ealaane Caminanimbo|r
    .req nivel=8
    .goto 2521,63.93,75.06
    .accept 94484 >>Acepta Un silencio inquietante - |cMC_FRIENDLY_Lotheluum Brisa Estelar|r
    .req nivel=8;fechada=94493
step
    >>|cffffd100Saltanubes|r
    >>Los Saltanubes brincan por los campos justo al oeste de Valennia.
    .goto 2521,63.4,76.7,40,0
    .goto 2521,63.2,74,37,0
    .goto 2521,65.4,75.8,40,0
    .goto 2521,63.7,78.7,40,0
    .goto 2521,62,73.8,40,0
    .goto 2521,61.1,76.5,26,0
    .complete -93949,1 >>Mata |cMC_ENEMY_Saltanubes|r
step
    >>|cffffd100Ayessa Cantoalba|r
    .goto 2521,66.13,76.68
    .turnin -93949 >>Entrega Vigilados - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,59.07,79.75
    .turnin -92700 >>Entrega La suma vidente del cielo - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,59.07,79.75
    .accept 92708 >>Acepta Una gran aventura - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=7;pre=92700
    .goto 2521,59.07,79.75
    .accept 93735 >>Acepta El constructo roto - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=4;pre=92700
    .goto 2521,59.15,79.73
    .complete -92708 >>Completa Una gran aventura |cff9a9a9a(habla con Ayessa Cantoalba)|r
    .goto 2521,59.07,79.75
    .turnin -92708 >>Entrega Una gran aventura - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .xp 10 >>Alcanza el nivel 10 << Shaman
    .goto 2521,58.23,78.57 << Shaman
    .accept 97243 >>Acepta La llamada del fuego - |cMC_FRIENDLY_Sessaria Caminante del Cielo|r |cff9a9a9a(Sessaria Caminante del Cielo, junto a Ayessa Cantoalba: La llamada del fuego)|r << Shaman
    .req nivel=10;fechada=1524 << Shaman
    .goto 2521,58.13,78.29
    .accept 93736 >>Acepta Espíritus no deseados - |cMC_FRIENDLY_Endaria Brumavista|r
    .req nivel=4;pre=92700
step
    >>|cffffd100Nyalah Brillofuego y Alvarion Campovento|r
    >>Nyalah Brillofuego espera dentro de una casa en el borde oeste de {area:16638=Valanaar}; Alvarion Campovento está cerca.
    .goto 2521,62.13,72.63
    .home 16638 >>Fija tu Piedra de hogar: {area:16638=Valanaar}
    .goto 2521,62.09,73.26
    .accept 92679 >>Acepta Diezmo de sangre - |cMC_FRIENDLY_Alvarion Campovento|r
    .req nivel=5
    .goto 2521,62.09,73.26
    .complete -92679,2 >>Habla con |cMC_FRIENDLY_Alvarion Campovento|r
    .xp 10 >>Alcanza el nivel 10 << Hunter
    .goto 2521,59.58,72.6 << Hunter
    .accept 94978 >>Acepta Domar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r |cff9a9a9a(Quel'ana Prestovendaval, a pocos pasos al oeste de Nyalah Brillofuego: Domar a la bestia, la primera vara)|r << Hunter
    .req nivel=10 << Hunter
    .goto 2521,60.63,72.69
    .accept 93317 >>Acepta Temporada de cangrejo - |cMC_FRIENDLY_Nyalah Brillofuego|r |cff9a9a9a(Nyalah Brillofuego, dentro)|r
    .req nivel=4
step
    >>|cffffd100Riaani Brisanoche|r
    >>Riaani Brisanoche está en {area:16626=Gustberry Lowlands}, justo al noroeste del pueblo.
    .goto 2521,58.98,73.02
    .turnin -93735 >>Entrega El constructo roto - |cMC_FRIENDLY_Riaani Brisanoche|r
    .goto 2521,58.98,73.02
    .accept 93737 >>Acepta El constructo roto - |cMC_FRIENDLY_Riaani Brisanoche|r
    .req nivel=4;pre=93735
    .goto 2521,58.98,73.02
    .complete -93737,1 >>Habla con |cMC_FRIENDLY_Riaani Brisanoche|r
    .xp 10 >>Alcanza el nivel 10 << Warrior
    .goto 2521,59.82,72.85 << Warrior
    .accept 94003 >>Acepta El baluarte Rompecielos - |cMC_FRIENDLY_Seena Rompecielos|r |cff9a9a9a(Seena Rompecielos, junto a Riaani Brisanoche: El baluarte Rompecielos)|r << Warrior
    .req nivel=10 << Warrior
step
    >>|cffffd100{area:16663=Windfield Orchard}|r
    >>{area:16663=Windfield Orchard} está al oeste de {area:16638=Valanaar}, por el camino de la costa.
    .goto 2521,46.7,81.95
    .complete -92679,1 >>Habla con |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .turnin -92679 >>Entrega Diezmo de sangre - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .accept 92682 >>Acepta Prestar tus servicios - |cMC_FRIENDLY_Aamelia Campovento|r
    .req nivel=5;pre=92679
    .goto 2521,46.7,81.95
    .accept 92683 >>Acepta Polvo de alabatiente - |cMC_FRIENDLY_Aamelia Campovento|r
    .req nivel=5;pre=92679
    .goto 2521,46.7,81.95
    .accept 92684 >>Acepta Unos zancavendavales muy malhumorados - |cMC_FRIENDLY_Aamelia Campovento|r
    .req nivel=5;pre=92679
step
    >>|cffffd100El huerto|r
    >>Hay Manzanas tempestuosas y Polvo de alabatiente por todo el huerto; los Bandidos hambrientos lo saquean. Los Zancavendavales pastan en los campos al este. El autómata roto flota en el borde norte del huerto.
    .goto 2521,46.01,79.32,8,0
    .goto 2521,46.08,78.89,8,0
    .goto 2521,46.19,78.32,8,0
    .goto 2521,46.23,79.65,8,0
    .goto 2521,46.3,79.2,8,0
    .goto 2521,46.34,80.1,8,0
    .goto 2521,46.45,78.49,8,0
    .goto 2521,46.5,78.13,8,0
    .complete -92682,1 >>Recoge |cMC_LOOT_Manzana tempestuosa madura|r (Manzana tempestuosa madura) |cff9a9a9a(Manzanas tempestuosas maduras)|r
    .goto 2521,47.9,82.6,40,0
    .goto 2521,49.5,82.3,36,0
    .goto 2521,46.7,79.8,40,0
    .goto 2521,49,84.5,40,0
    .goto 2521,48.5,79.4,40,0
    .goto 2521,49.9,80.5,40,0
    .complete -92682,2 >>Mata |cMC_ENEMY_Bandido hambriento|r |cff9a9a9a(Bandidos hambrientos)|r
    .goto 2521,50,82.3,40,0
    .goto 2521,51.5,82.4,40,0
    .goto 2521,51.6,79.9,40,0
    .goto 2521,53.2,78.5,40,0
    .goto 2521,49.4,79.6,40,0
    .goto 2521,49.37,75.15,40,0
    .goto 2521,52.9,70.3,40,0
    .goto 2521,55.6,69.7,40,0
    .complete -92684,1 >>Recoge |cMC_LOOT_Solomillo de zancavendavales de las Tierras Bajas|r (Zancavendavales malhumorado)
    .goto 2521,49.9,81.5,40,0
    .goto 2521,50.5,80.1,26,0
    .goto 2521,48.4,78.7,37,0
    .goto 2521,51.7,82.7,40,0
    .goto 2521,49.7,77.4,35,0
    .goto 2521,47.6,76.8,40,0
    .goto 2521,51.4,76.5,19,0
    .complete -92683,1 >>Recoge |cMC_LOOT_Polvo de alabatiente|r (Polvo de alabatiente)
    .goto 2521,48.92,78.65
    .accept 92698 >>Acepta ¿Cuál es mi propósito? - |cMC_FRIENDLY_Ensamblaje de ciclón averiado|r
    .req nivel=5;pre=92679
    .goto 2521,51.18,86.09 << Shaman
    .turnin -97243 >>Entrega La llamada del fuego - |cMC_FRIENDLY_Olariaan Ardeveloz|r << Shaman
    .goto 2521,51.18,86.09 << Shaman
    .accept 97244 >>Acepta La llamada del fuego - |cMC_FRIENDLY_Olariaan Ardeveloz|r << Shaman
    .req nivel=10;pre=97243 << Shaman
step
    >>|cffffd100Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .turnin -92682 >>Entrega Prestar tus servicios - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .turnin -92684 >>Entrega Unos zancavendavales muy malhumorados - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .turnin -92683 >>Entrega Polvo de alabatiente - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .turnin -92698 >>Entrega ¿Cuál es mi propósito? - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .accept 92685 >>Acepta Las colinas tienen ojos - |cMC_FRIENDLY_Aamelia Campovento|r
    .req nivel=5;todas=92682+92683+92684
step
    >>|cffffd100{area:16626=Gustberry Lowlands}: mátalos según te los encuentres|r
    >>Los salteadores bandidos ocupan las colinas al norte de {area:16663=Windfield Orchard}; sueltan las Máscaras de bandido manchadas de sangre.
    .goto 2521,46.5,80.8,40,0
    .goto 2521,45.9,77.9,40,0
    .goto 2521,47.8,77.7,40,0
    .goto 2521,47.83,74.74,40,0
    .goto 2521,49.8,76.2,40,0
    .goto 2521,50.5,73.1,40,0
    .goto 2521,51.4,69.6,40,0
    .goto 2521,54.4,73.1,40,0
    .complete -92685,1 >>Recoge |cMC_LOOT_Máscara de bandido manchada de sangre|r (Bandido salteador)
    .goto 2521,43.26,74.5,8,0
    .goto 2521,43.54,74.64,8,0
    .goto 2521,43.66,75.08,8,0
    .goto 2521,43.85,75.37,8,0
    .goto 2521,44.7,73.4,8,0
    .goto 2521,44.71,76.76,8,0
    .goto 2521,44.8,74.2,8,0
    .goto 2521,45.04,73.61,8,0
    .complete -93737,4 >>Recoge |cMC_LOOT_Núcleo de ensamblaje de aire|r (Piezas de ensamblaje)
step
    >>|cffffd100Nos mantenemos firmes|r
    .goto 2521,46.7,81.95
    .turnin -92685 >>Entrega Las colinas tienen ojos - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,46.7,81.95
    .accept 92693 >>Acepta Nos mantenemos firmes - |cMC_FRIENDLY_Aamelia Campovento|r
    .req nivel=5;pre=92685
    .goto 2521,46.66,81.91
    .complete -92693,1 >>Habla con |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,47.53,78.51,15,0
    .goto 2521,49,77.9,40,0
    .goto 2521,48.3,76.1,40,0
    .complete -92693,2 >>Mata |cMC_ENEMY_Ferauu el Cachiporra|r
    .goto 2521,47.28,79.86
    .turnin -92693 >>Entrega Nos mantenemos firmes - |cMC_FRIENDLY_Aamelia Campovento|r
    .goto 2521,47.28,79.86
    .accept 92703 >>Acepta La entrega de las noticias - |cMC_FRIENDLY_Aamelia Campovento|r
    .req nivel=5;pre=92693
step
    >>|cffffd100{area:16623=Shen'dar Highlands}: mátalos según te los encuentres|r
    >>Relámpago cristalizado está en una cueva en las colinas al noroeste de Riaani Brisanoche.
    .goto 2521,51.54,70.55,34,0
    .goto 2521,52.2,74.8,40,0
    .goto 2521,53.6,77.4,40,0
    .complete -93317,1 >>Recoge |cMC_LOOT_Carne de reptador Canzalvaje|r (Reptador Canzalvaje)
    .goto 2521,51.4,67.5,8,0
    .goto 2521,51.8,67.28,8,0
    .goto 2521,51.9,65.6,8,0
    .goto 2521,52.8,64.8,8,0
    .goto 2521,52.87,66.23,8,0
    .goto 2521,53.16,65.56,8,0
    .complete -93737,2 >>Recoge |cMC_LOOT_Relámpago cristalizado|r (Piezas de ensamblaje) |cff9a9a9a(Bajo tierra)|r
    .goto 2521,51.6,71.9 << Hunter
    .complete -94978,1 >>Mata |cMC_ENEMY_Reptador Canzalvaje|r |cff9a9a9a(doma uno con la primera Fusta de domador de Quel'ana Prestovendaval mientras estés entre ellos)|r << Hunter
step
    >>|cffffd100Girocéfiro encantado|r
    >>Los Girocéfiros encantados están bajo el agua, lejos al norte, al este de {area:16624=Shen'dar Village} y al suroeste de {area:16625=Windsong Lake}.
    .goto 2521,49.4,46,8,0
    .goto 2521,49.94,44.85,8,0
    .goto 2521,50.56,44.37,8,0
    .goto 2521,51.51,46.51,8,0
    .goto 2521,52.4,45.8,8,0
    .goto 2521,52.77,51.6,8,0
    .goto 2521,52.8,49.7,8,0
    .goto 2521,53.07,51.26,8,0
    .complete -93737,3 >>Recoge |cMC_LOOT_Girocéfiro encantado|r (Piezas de ensamblaje) |cff9a9a9a(Bajo el agua)|r
step
    >>|cffffd100Alvarion Campovento y Riaani Brisanoche|r
    .goto 2521,62.09,73.26
    .turnin -92703 >>Entrega La entrega de las noticias - |cMC_FRIENDLY_Alvarion Campovento|r
step << Warrior/Hunter/Rogue/Shaman/Druid
    >>|cffffd100Instructor de clase|r
    .goto 2521,63.93,75.06 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.82,72.85 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.82,72.48 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,59.58,72.6 << Warrior/Hunter/Rogue/Shaman/Druid
    .goto 2521,58.23,78.57 << Warrior/Hunter/Rogue/Shaman/Druid
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Shaman/Druid
step << Warlock
    >>|cffffd100Instructor de brujos|r
    .goto 1411,40.6,68.4 << Warlock
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Rupert Boch en {zone:1420=Tirisfal Glades}; {area:16638=Valanaar} no tiene instructor de brujos)|r << Warlock
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,60.63,72.69
    .turnin -93317 >>Entrega Temporada de cangrejo - |cMC_FRIENDLY_Nyalah Brillofuego|r
    .goto 2521,58.98,73.02
    .turnin -93737 >>Entrega El constructo roto - |cMC_FRIENDLY_Riaani Brisanoche|r
    .goto 2521,58.98,73.02
    .accept 93738 >>Acepta The Broken Construct - |cMC_FRIENDLY_Riaani Brisanoche|r
    .req nivel=4;pre=93737
step << Hunter
    >>|cffffd100Domar a la bestia|r
    >>Quel'ana Prestovendaval recupera la primera Fusta de domador y te da dos más, de a una: los Zancavendavales malhumorados y los alfas Vuldren recorren los campos justo al norte de ella. Doma a cada uno con su vara y devuélvele la vara. Quel'dora Prestovendaval, a su lado, enseña {spell:5149=Beast Training}.
    .goto 2521,59.58,72.6
    .turnin -94978 >>Entrega Domar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r
    .goto 2521,59.58,72.6
    .accept 94979 >>Acepta Domar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r
    .req nivel=10;pre=94978
    .goto 2521,59.9,69.8
    .complete -94979,1 >>Mata |cMC_ENEMY_Zancavendavales malhumorado|r
    .goto 2521,59.58,72.6
    .turnin -94979 >>Entrega Domar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r
    .goto 2521,59.58,72.6
    .accept 94013 >>Acepta Domar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r
    .req nivel=10;pre=94979;fechada=6063
    .goto 2521,61.6,68.8
    .complete -94013,1 >>Mata |cMC_ENEMY_Vuldren alfa|r
    .goto 2521,59.58,72.6
    .turnin -94013 >>Entrega Domar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r
    .goto 2521,59.58,72.6
    .accept 94050 >>Acepta Entrenar a la bestia - |cMC_FRIENDLY_Quel'ana Prestovendaval|r
    .req nivel=10;pre=94013
    .goto 2521,59.59,72.53
    .turnin -94050 >>Entrega Entrenar a la bestia - |cMC_FRIENDLY_Quel'dora Prestovendaval|r
step
    >>|cffffd100Ayessa Cantoalba|r
    >>Belathaan Deseo Claro espera en el camino al norte de {area:16638=Valanaar}, hacia {area:16629=Shrine of Akir}.
    .goto 2521,59.07,79.75
    .turnin -93738 >>Entrega The Broken Construct - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,59.07,79.75
    .accept 93746 >>Acepta Una respuesta firme - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=4;pre=93738
    .goto 2521,59.92,57.03
    .complete -93746,1 >>Mata |cMC_ENEMY_Belathaan Deseo Claro|r
    .goto 2521,59.07,79.75
    .turnin -93746 >>Entrega Una respuesta firme - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,59.07,79.75
    .accept 92871 >>Acepta Al servicio de Zephras - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=6;pre=93746
    .goto 2521,59.07,79.75
    .accept 93740 >>Acepta Sangre por sangre - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=6;pre=93746
step
    >>|cffffd100Valennia Puñotormenta|r
    .goto 2521,66.13,76.68
    .turnin -92871 >>Entrega Al servicio de Zephras - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,66.13,76.68
    .accept 93320 >>Acepta Defender las torres - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=6;pre=92860+92871
step << Druid
    >>|cffffd100Lotheluum Brisa Estelar|r
    >>Lotheluum Brisa Estelar está en el lado este de {area:16638=Valanaar}. Urs'endris espera junto a las cascadas, justo al norte de {area:17675=East Pylon Watchtower}: sal del pueblo hacia el norte, sube a la cresta al este del camino y planea hasta él con {spell:1259416=Walk on Air}.
    .goto 2521,63.93,75.06
    .accept 94006 >>Acepta El gran espíritu de Ursera - |cMC_FRIENDLY_Lotheluum Brisa Estelar|r
    .req nivel=10
    .goto 2521,69.69,61.57
    .turnin -94006 >>Entrega El gran espíritu de Ursera - |cMC_FRIENDLY_Urs'endris|r
    .goto 2521,69.69,61.57
    .accept 94638 >>Acepta Fuerza y misericordia - |cMC_FRIENDLY_Urs'endris|r
    .req nivel=10;pre=94006
step
    >>|cffffd100{area:17675=East Pylon Watchtower}|r
    >>Ve al noreste hasta {area:17675=East Pylon Watchtower}. El campamento Al'Aketh está justo al oeste, con Comandante Belguilos en su extremo norte. Cualquier cultista puede soltar un Talismán de piedra de viento de Al'Aketh.
    .goto 2521,69.57,67.12
    .turnin -93320 >>Entrega Defender las torres - |cMC_FRIENDLY_Yorana Juncoventoso|r
    .goto 2521,69.57,67.12
    .accept 92642 >>Acepta Ataque a la logística - |cMC_FRIENDLY_Yorana Juncoventoso|r
    .req nivel=6;pre=93320
    .goto 2521,69.57,67.12
    .accept 92645 >>Acepta Romper a la Rompedora - |cMC_FRIENDLY_Yorana Juncoventoso|r
    .req nivel=6;pre=93320
    .goto 2521,65,66.7
    .complete -92642,1 >>Mata |cMC_ENEMY_Sanador Al'Aketh|r
    .goto 2521,65.2,67.9,40,0
    .goto 2521,65.1,66.1,35,0
    .goto 2521,65.8,64.9,40,0
    .goto 2521,65.5,69.8,28,0
    .goto 2521,62.9,66.8,34,0
    .goto 2521,63.6,69.6,40,0
    .complete -92642,2 >>Mata |cMC_ENEMY_Camorrista Al'Aketh|r
    .goto 2521,65.58,65.62
    .complete -92645,1 >>Mata |cMC_ENEMY_Comandante Belguilos|r
    .goto 2521,65.7,65.1,40,0
    .goto 2521,64.8,66.9,40,0
    .goto 2521,62.7,62,40,0
    .goto 2521,60.3,62.6,40,0
    .goto 2521,61.4,70.9,40,0
    .goto 2521,65.5,56.7,40,0
    .goto 2521,62.6,52.7,40,0
    .goto 2521,59.4,52.5,40,0
    .complete -93740,1 >>Recoge |cMC_LOOT_Talismán de piedra de viento de Al'Aketh|r (Predicador Al'Aketh, Saqueador Al'Aketh, Rastreatormentas Al'Aketh)
    .goto 2521,64.43,63.71 << Shaman
    .complete -97244,1 >>Recoge |cMC_LOOT_Corazón de Faladiel|r (Sacerdote del cielo Faladiel) |cff9a9a9a(Sacerdote del cielo Faladiel, en la colina al oeste de la cascada, justo al norte de la atalaya)|r << Shaman
    .goto 2521,69.57,67.12
    .turnin -92642 >>Entrega Ataque a la logística - |cMC_FRIENDLY_Yorana Juncoventoso|r
    .goto 2521,69.57,67.12
    .turnin -92645 >>Entrega Romper a la Rompedora - |cMC_FRIENDLY_Yorana Juncoventoso|r
    .goto 2521,69.57,67.12
    .accept 92880 >>Acepta Regreso a Valanaar - |cMC_FRIENDLY_Yorana Juncoventoso|r
    .req nivel=6;todas=92642+92645
step
    >>|cffffd100De vuelta a {area:16638=Valanaar}|r
    .goto 2521,59.07,79.75
    .turnin -93740 >>Entrega Sangre por sangre - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,66.13,76.68
    .turnin -92880 >>Entrega Regreso a Valanaar - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,66.13,76.68
    .accept 92881 >>Acepta La petición del sumo anciano - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=6;pre=92880
    .goto 2521,66.16,76.54
    .turnin -92881 >>Entrega La petición del sumo anciano - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .goto 2521,66.16,76.54
    .accept 92643 >>Acepta Cambiacapas - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .req nivel=6;todas=92881+92880
step
    >>|cffffd100El traidor|r
    >>La casa del traidor está en {area:16626=Gustberry Lowlands}, al noroeste de {area:16638=Valanaar}, justo al norte de Fendaal Piedraviento.
    .goto 2521,56,58.8
    .complete -92643 >>Completa Cambiacapas |cff9a9a9a(registra al cultista muerto de la casa)|r
    .goto 2521,55.99,58.76
    .turnin -92643 >>Entrega Cambiacapas - |cMC_FRIENDLY_Cultor muerto|r
    .goto 2521,55.99,58.76
    .accept 92644 >>Acepta Malas noticias - |cMC_FRIENDLY_Cultor muerto|r
    .req nivel=6;pre=92643
step << Druid
    >>|cffffd100Ur'endra|r
    >>Ur'endra tiene su guarida en una cueva en los riscos justo al sur de la casa del traidor, donde {area:16623=Shen'dar Highlands} se une con {area:16626=Gustberry Lowlands}.
    .goto 2521,53.92,65.36,15,0
    .goto 2521,55.4,67.7,18,0
    .complete -94638,1 >>Mata |cMC_ENEMY_Ur'endra|r
step << Shaman
    >>|cffffd100{zone:2521=Zephras Isle}|r
    .goto 2521,51.2,86.2,20
step << Shaman
    >>|cffffd100Olariaan Ardeveloz|r
    >>Lleva Corazón de Faladiel a Olariaan Ardeveloz en el Santuario de las Llamas, al suroeste de {area:16638=Valanaar}, y luego ve al oeste hacia {area:16623=Shen'dar Highlands}: el hogar de Kuramaa está en las colinas al sur de los lagos de los reptadores Canzalvaje.
    .goto 2521,51.18,86.09
    .turnin -97244 >>Entrega La llamada del fuego - |cMC_FRIENDLY_Olariaan Ardeveloz|r
    .goto 2521,51.18,86.09
    .accept 97245 >>Acepta Call of Fire - |cMC_FRIENDLY_Olariaan Ardeveloz|r
    .req nivel=10;pre=97244
    .goto 2521,42.44,68.75
    .complete -97245,1 >>Recoge |cMC_LOOT_Máscara de Kuramaa|r (Kuramaa)
step << Shaman
    >>|cffffd100{zone:2521=Zephras Isle}|r
    .goto 2521,51.2,86.2,20
step << Shaman
    >>|cffffd100Llama eterna|r
    >>Vuelve con Olariaan Ardeveloz. Espera a que encienda el Blandón de ofrendas y lleva la llama directamente al Blandón de la Llama eterna, junto a Sessaria Caminante del Cielo en {area:16638=Valanaar}, antes de que se acabe el tiempo.
    .goto 2521,51.18,86.09
    .turnin -97245 >>Entrega Call of Fire - |cMC_FRIENDLY_Olariaan Ardeveloz|r
    .goto 2521,51.18,86.09
    .accept 97257 >>Acepta La llamada del fuego - |cMC_FRIENDLY_Olariaan Ardeveloz|r
    .req nivel=10;pre=97245
    .complete -97257 >>Completa La llamada del fuego
    .goto 2521,58.23,78.57
    .turnin -97257 >>Entrega La llamada del fuego - |cMC_FRIENDLY_Sessaria Caminante del Cielo|r
step
    >>|cffffd100Malas noticias|r
    .goto 2521,66.16,76.54
    .turnin -92644 >>Entrega Malas noticias - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .goto 2521,66.16,76.54
    .accept 94568 >>Acepta Las verdaderas intenciones del culto - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .req nivel=6;pre=92644
    .goto 2521,66.17,76.51
    .complete -94568 >>Completa Las verdaderas intenciones del culto |cff9a9a9a(habla con Talaanis Cantosombrío)|r
    .goto 2521,66.16,76.54
    .turnin -94568 >>Entrega Las verdaderas intenciones del culto - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .goto 2521,66.16,76.54
    .accept 92640 >>Acepta Tiempos desesperados - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .req nivel=6;pre=94568
step
    >>|cffffd100Tiempos desesperados|r
    >>Valennia te pide que escuches a ambos líderes: Ayessa Cantoalba de la Horda y Elaadrin Vendaval del Atardecer de la Alianza. El nombre de Elaadrin Vendaval del Atardecer te aparece en rojo, pero habla contigo igualmente, y la misión necesita a ambos.
    .goto 2521,66.13,76.68
    .complete -92640,1 >>Habla con |cMC_FRIENDLY_Valennia Puñotormenta|r |cff9a9a9a(Piso de arriba)|r
    .goto 2521,59.07,79.75
    .complete -92640,2 >>Habla con |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,66.59,79.92
    .complete -92640,3 >>Habla con |cMC_FRIENDLY_Elaadrin Vendaval del Atardecer|r
    .goto 2521,66.13,76.68
    .turnin -92640 >>Entrega Tiempos desesperados - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,66.13,76.68
    .accept 93065 >>Acepta Preparativos para la batalla - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=7;pre=92640
step
    >>|cffffd100De vuelta a {area:16638=Valanaar}|r
    .goto 2521,63.93,75.06 << Druid
    .goto 2521,65.91,80.57 << Mage
    .goto 2521,59.82,72.85 << Warrior
    .goto 2521,59.82,72.48 << Rogue
    .goto 2521,59.58,72.6 << Hunter
    .goto 2521,58.23,78.57 << Shaman
    .trainer >>Entrena tus hechizos de clase
step
    >>|cffffd100Tiempos desesperados|r
    .goto 2521,61.18,70.95
    .complete -93065,1 >>Habla con |cMC_FRIENDLY_Valennia Puñotormenta|r |cff9a9a9a(habla con Valennia Puñotormenta)|r
    .goto 2521,61.09,70.98
    .turnin -93065 >>Entrega Preparativos para la batalla - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,61.09,70.98
    .accept 92947 >>Acepta Es nuestro turno - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=7;pre=93065
step << Warrior
    >>|cffffd100Zaal Escudo de Tormenta|r
    >>Zaal Escudo de Tormenta tiene el Baluarte de El Rompecielos en el lado oeste del santuario.
    .goto 2521,56.5,50.5
    .complete -94003,1 >>Recoge |cMC_LOOT_Baluarte de El Rompecielos|r (Zaal Escudo de Tormenta)
step << Druid
    >>|cffffd100Fuerza y misericordia|r
    >>De camino al norte desde Valennia, Urs'endris espera junto a las cascadas al noreste, justo al norte de {area:17675=East Pylon Watchtower}: desde la cresta de arriba, planea hasta abajo con {spell:1259416=Walk on Air}.
    .goto 2521,69.69,61.57
    .turnin -94638 >>Entrega Fuerza y misericordia - |cMC_FRIENDLY_Urs'endris|r
step
    >>|cffffd100Elegael Pataespina|r
    >>Ve al norte hacia {area:16631=Shadowgale Forest}; Elegael Pataespina acampa en su borde sur.
    .goto 2521,61.68,39.13
    .turnin -94484 >>Entrega Un silencio inquietante - |cMC_FRIENDLY_Elegael Pataespina|r
    .goto 2521,61.68,39.13
    .accept 94485 >>Acepta Lágrimas de doncella - |cMC_FRIENDLY_Elegael Pataespina|r
    .req nivel=8;pre=94484+94493
    .goto 2521,61.68,39.13
    .accept 94486 >>Acepta Vendas plumíferas - |cMC_FRIENDLY_Elegael Pataespina|r
    .req nivel=8;pre=94484+94493
    .goto 2521,61.68,39.13
    .accept 94487 >>Acepta Indeseados e indignos - |cMC_FRIENDLY_Elegael Pataespina|r
    .req nivel=8;pre=94484+94493
step
    >>|cffffd100{area:16631=Shadowgale Forest}: mátalos según te los encuentres|r
    >>El Musgo de lágrima de doncella crece alrededor del campamento de Elegael Pataespina y los chilladores vuelan por encima. El campamento Al'Aketh al este de ella guarda la Reliquia sangrienta.
    .goto 2521,58.53,40.31,8,0
    .goto 2521,58.69,39.98,8,0
    .goto 2521,58.93,38.62,8,0
    .goto 2521,59.19,38.44,8,0
    .goto 2521,59.4,39.49,8,0
    .goto 2521,59.44,39.87,8,0
    .goto 2521,59.6,40.37,8,0
    .goto 2521,59.64,40.68,8,0
    .complete -94485,1 >>Recoge |cMC_LOOT_Musgo de lágrima de doncella|r (Musgo de lágrima de doncella)
    .goto 2521,62.9,38.8,40,0
    .goto 2521,62.7,36.9,40,0
    .goto 2521,60.2,37.8,15,0
    .goto 2521,61.1,35.5,40,0
    .goto 2521,64.8,37.7,40,0
    .goto 2521,65.1,39.7,38,0
    .complete -94487,1 >>Recoge |cMC_LOOT_Reliquia sangrienta|r (Soldado de a pie Al'Aketh, Rastreatormentas Al'Aketh)
    .goto 2521,60.5,39.5,40,0
    .goto 2521,60.6,37.6,40,0
    .goto 2521,61.7,36.2,40,0
    .goto 2521,60.2,34,40,0
    .goto 2521,58.1,37.3,40,0
    .goto 2521,56.1,37,40,0
    .goto 2521,55.5,39.1,40,0
    .goto 2521,57.2,40.7,40,0
    .complete -94486,1 >>Recoge |cMC_LOOT_Pluma de chilladora prístina|r (Chilladora ventosombra)
step
    >>|cffffd100Elegael Pataespina otra vez|r
    .goto 2521,61.68,39.13
    .turnin -94485 >>Entrega Lágrimas de doncella - |cMC_FRIENDLY_Elegael Pataespina|r
    .goto 2521,61.68,39.13
    .turnin -94487 >>Entrega Indeseados e indignos - |cMC_FRIENDLY_Elegael Pataespina|r
    .goto 2521,61.68,39.13
    .turnin -94486 >>Entrega Vendas plumíferas - |cMC_FRIENDLY_Elegael Pataespina|r
    .goto 2521,61.68,39.13
    .accept 94488 >>Acepta Los lazos que nos unen - |cMC_FRIENDLY_Elegael Pataespina|r
    .req nivel=8;todas=94485+94486+94487
    .goto 2521,61.68,39.13
    .accept 94489 >>Acepta Las heridas de la traición - |cMC_FRIENDLY_Elegael Pataespina|r
    .req nivel=8;todas=94485+94486+94487
step
    >>|cffffd100El campamento Al'Aketh|r
    >>Comandante Haalien, Jorel Vientocantor y Naaleos Hojasusurro están en el campamento del culto al este de Elegael Pataespina. Vayn Miraluna está en su borde. Haalien también suelta una La misiva rasgada: léela para iniciar la siguiente misión. Para Las heridas de la traición, entra en la Guarida Colmillo Nocturno, cura a 7 druidas heridos y encuentra a Jorel Vientocantor.
    .goto 2521,63.65,36.2
    .accept 93165 >>Acepta La misericordia no existe - |cMC_FRIENDLY_Vayn Miraluna|r
    .req nivel=8;pre=94484+94493
    .goto 2521,65.53,36.32
    .complete -94488,1 >>Recoge |cMC_LOOT_Cabeza cercenada del comandante Haalien|r (Comandante Haalien)
    .goto 2521,64.96,34.95
    .complete -94489,1 >>Mata |cMC_ENEMY_Naaleos Hojasusurro|r |cff9a9a9a(Bajo tierra)|r
    .goto 2521,64.45,34.64
    .complete -94489,2 >>Habla con |cMC_FRIENDLY_Jorel Vientocantor|r |cff9a9a9a(Bajo tierra)|r
    .goto 2521,63.7,37.1
    .complete -93165,1 >>Recoge |cMC_LOOT_Oreja de cultor Al'Aketh|r (Predicador Al'Aketh, Saqueador Al'Aketh, Camorrista Al'Aketh)
    .goto 2521,63.65,36.2
    .turnin -93165 >>Entrega La misericordia no existe - |cMC_FRIENDLY_Vayn Miraluna|r
step
    >>|cffffd100Elegael Pataespina, última vez|r
    .goto 2521,61.68,39.13
    .turnin -94488 >>Entrega Los lazos que nos unen - |cMC_FRIENDLY_Elegael Pataespina|r
    .goto 2521,61.68,39.13
    .turnin -94489 >>Entrega Las heridas de la traición - |cMC_FRIENDLY_Elegael Pataespina|r
    .goto 2521,61.68,39.13
    .turnin -94490 >>Entrega La misiva rasgada - |cMC_FRIENDLY_Elegael Pataespina|r
    .req pronta=1
step
    >>|cffffd100El ermitaño extraño|r
    >>El ermitaño vive en la orilla oeste de {area:16625=Windsong Lake}.
    .goto 2521,53.96,38.94
    .accept 93159 >>Acepta El ermitaño extraño - |cMC_FRIENDLY_Ermitaño extraño|r
    .req nivel=8
    .goto 2521,53.96,38.9
    .complete -93159,1 >>Habla con |cMC_FRIENDLY_Ermitaño extraño|r |cff9a9a9a(habla con Ermitaño extraño)|r
    .goto 2521,53.96,38.94
    .turnin -93159 >>Entrega El ermitaño extraño - |cMC_FRIENDLY_Ermitaño extraño|r
    .goto 2521,53.96,38.94
    .accept 93160 >>Acepta La recompensa del bosque - |cMC_FRIENDLY_Ermitaño extraño|r
    .req nivel=8;pre=93159
    .goto 2521,53.96,38.94
    .accept 93172 >>Acepta Libera a los huecos - |cMC_FRIENDLY_Ermitaño extraño|r
    .req nivel=8;pre=93159
step
    .se skill,202,1,Engineering
    .se !knows,1230656
    >>|cffffd100Camping 101: Engineering|r
    >>El ermitaño extraño también tiene un Campamento 101 para ingenieros, y lo recoge cuando tu habilidad de Engineering llegue a 20: recolecta o fabrica hasta entonces, la guía sigue mientras tanto.
    .goto 2521,53.96,38.94
    .accept 98285 >>Acepta Camping 101: Engineering - |cMC_FRIENDLY_Ermitaño extraño|r
    .req nivel=4;pre=95998+96101+96604+96605+96606+96607+96608;fechada=96058+97902+97918+97930+97941+97954+98287;prof=202:1:Engineering
step
    >>|cffffd100{area:16625=Windsong Lake}|r
    >>Las piñas de Semilla de céfiro crecen al sur del ermitaño; los huecos ventosos flotan al este del lago y también sueltan las Esencias de hueco ventoso para Espíritus no deseados de Endaria Brumavista. Las pertenencias de los refugiados están a lo largo de la orilla norte de {area:16625=Windsong Lake}; Resaan Caminanimbo está en su extremo noroeste.
    .goto 2521,55.56,39.25,8,0
    .goto 2521,55.71,40.4,8,0
    .goto 2521,55.92,40.72,8,0
    .goto 2521,56,37.78,8,0
    .goto 2521,56.02,39.97,8,0
    .goto 2521,56.8,37.98,8,0
    .goto 2521,56.92,37.25,8,0
    .goto 2521,57.03,39.33,8,0
    .complete -93160,1 >>Recoge |cMC_LOOT_Semilla de céfiro|r (Cono de semilla de céfiro)
    .goto 2521,56.7,35.3
    .complete -93172,1 >>Mata |cMC_ENEMY_Hueco ventoso|r
    .goto 2521,57.11,33.75,15,0
    .goto 2521,58.5,35.9,31,0
    .goto 2521,58.21,31.75,38,0
    .goto 2521,56.97,29.46,15,0
    .complete -93736,1 >>Recoge |cMC_LOOT_Esencia de hueco ventoso|r (Hueco ventoso)
    .goto 2521,56.64,29.35,8,0
    .goto 2521,56.68,33.5,8,0
    .goto 2521,56.78,33.96,8,0
    .goto 2521,56.95,29.34,8,0
    .goto 2521,57.18,33.37,8,0
    .goto 2521,57.54,31.93,8,0
    .goto 2521,57.56,31.12,8,0
    .goto 2521,57.93,26.93,8,0
    .complete -94896,1 >>Recoge |cMC_LOOT_Pertenencias abandonadas|r (Pertenencias abandonadas)
    .goto 2521,57.01,29.44
    .complete -94897,1 >>Recoge |cMC_LOOT_Reliquia de Resaan|r (Resaan Caminanimbo)
step
    >>|cffffd100El ermitaño extraño|r
    .goto 2521,53.96,38.94
    .turnin -93160 >>Entrega La recompensa del bosque - |cMC_FRIENDLY_Ermitaño extraño|r
    .goto 2521,53.96,38.94
    .turnin -93172 >>Entrega Libera a los huecos - |cMC_FRIENDLY_Ermitaño extraño|r
step
    .se onquest,98285
    .se complete,98285
    >>|cffffd100Ermitaño extraño|r
    .goto 2521,53.96,38.9
    .complete -98285 >>Completa Camping 101: Engineering |cff9a9a9a(habla con Ermitaño extraño)|r
    .req prof=202:1:Engineering
    .goto 2521,53.96,38.94
    .turnin -98285 >>Entrega Camping 101: Engineering - |cMC_FRIENDLY_Ermitaño extraño|r
    .req prof=202:1:Engineering
step
    >>|cffffd100{area:16629=Shrine of Akir}|r
    >>{area:16629=Shrine of Akir} está al norte de {area:16638=Valanaar}. Ábrete paso entre los guardias hasta Hyusaa Brisa Presta, en su lado este.
    .goto 2521,64,52.1,40,0
    .goto 2521,61.9,51.9,40,0
    .goto 2521,62.6,49.4,40,0
    .goto 2521,60.2,50.9,40,0
    .goto 2521,60.4,49.2,40,0
    .complete -92947,1 >>Mata |cMC_ENEMY_Guardián Al'Aketh|r
    .goto 2521,63,50.3,40,0
    .goto 2521,61.7,51.7,40,0
    .goto 2521,62.7,46.8,39,0
    .goto 2521,65,47.9,35,0
    .goto 2521,60.3,49.4,40,0
    .goto 2521,64.3,46,34,0
    .complete -92947,2 >>Mata |cMC_ENEMY_Clamaespíritus Al'Aketh|r
    .goto 2521,62.9,50.3,40,0
    .goto 2521,61.6,51.4,40,0
    .goto 2521,60.4,49.6,40,0
    .complete -92947,3 >>Mata |cMC_ENEMY_Maestro del acero Al'Aketh|r
    .goto 2521,63.77,50.51
    .complete -92947,4 >>Habla con |cMC_FRIENDLY_Hyusaa Brisa Presta|r
    .goto 2521,63.74,50.49
    .turnin -92947 >>Entrega Es nuestro turno - |cMC_FRIENDLY_Hyusaa Brisa Presta|r
    .goto 2521,63.74,50.49
    .accept 93958 >>Acepta El Sagrario Interior - |cMC_FRIENDLY_Hyusaa Brisa Presta|r
    .req nivel=7;pre=92947
    .goto 2521,65.2,50.33
    .turnin -93958 >>Entrega El Sagrario Interior - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .goto 2521,65.2,50.33
    .accept 92646 >>Acepta La confrontación con Lorthuna - |cMC_FRIENDLY_Valennia Puñotormenta|r
    .req nivel=7;pre=93958;fechada=93835
step
    >>|cffffd100Portal a {area:16630=Rohashi Spires}|r
    .goto 2521,65.6,50.3,20
step
    >>|cffffd100La confrontación con Lorthuna|r
    >>Toma el Portal a {area:16630=Rohashi Spires} en el santuario para subir a las alturas. Avanza peleando al este por la cornisa hasta los pacificadores del final, sube con la corriente de viento a la terraza superior y dile a Elaadrin Vendaval del Atardecer que estás listo. No toques Portal to Valanaar de arriba hasta que Rohash se haya retirado; después te lleva directo de vuelta al pueblo.
    .goto 2521,74.8,53.4
    .complete -92646 >>Completa La confrontación con Lorthuna
step
    >>|cffffd100El destino de Zephras|r
    .goto 2521,59.07,79.75
    .turnin -92646 >>Entrega La confrontación con Lorthuna - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,59.07,79.75
    .accept 93836 >>Acepta El destino de Zephras - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=7;pre=92646
    .goto 2521,58.13,78.29
    .turnin -93736 >>Entrega Espíritus no deseados - |cMC_FRIENDLY_Endaria Brumavista|r
step << Warrior
    >>|cffffd100Seena Rompecielos|r
    >>Seena Rompecielos está junto a Riaani Brisanoche, justo al noroeste de {area:16638=Valanaar}.
    .goto 2521,59.82,72.85
    .turnin -94003 >>Entrega El baluarte Rompecielos - |cMC_FRIENDLY_Seena Rompecielos|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    >>Ayessa Cantoalba te manda a Kalimdor. Cuando hayas entrenado, sube al cortacielos en el muelle del borde suroeste de {area:16638=Valanaar}: vuela al norte de {zone:1412=Mulgore}, donde espera Alaana Caminatormentas.
    .goto 2521,66.17,76.51
    .complete -93836,1 >>Habla con |cMC_FRIENDLY_Talaanis Cantosombrío|r |cff9a9a9a(habla con Talaanis Cantosombrío)|r
    .goto 2521,66.16,76.54
    .turnin -93836 >>Entrega El destino de Zephras - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .goto 2521,66.16,76.54
    .accept 93090 >>Acepta Lo que está por venir - |cMC_FRIENDLY_Talaanis Cantosombrío|r
    .req nivel=7;pre=93836
    .goto 2521,65.88,74.36
    .turnin -94896 >>Entrega Ayuda para los refugiados - |cMC_FRIENDLY_Ealaane Caminanimbo|r
    .goto 2521,65.88,74.36
    .turnin -94897 >>Entrega El destino de un amado - |cMC_FRIENDLY_Ealaane Caminanimbo|r
    .goto 2521,63.93,75.06
    .turnin -94491 >>Entrega El destino del cubil - |cMC_FRIENDLY_Lotheluum Brisa Estelar|r
step
    >>|cffffd100{area:16638=Valanaar}|r
    .goto 2521,63.93,75.06 << Druid
    .goto 2521,65.91,80.57 << Mage
    .goto 2521,59.82,72.85 << Warrior
    .goto 2521,59.82,72.48 << Rogue
    .goto 2521,59.58,72.6 << Hunter
    .goto 2521,58.23,78.57 << Shaman
    .trainer >>Entrena tus hechizos de clase
    .goto 2521,59.07,79.75
    .turnin -93090 >>Entrega Lo que está por venir - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .goto 2521,59.07,79.75
    .accept 95349 >>Acepta El Anillo de la Tierra - |cMC_FRIENDLY_Ayessa Cantoalba|r
    .req nivel=7;pre=93090
step
    >>|cffffd100Sal de {zone:2521=Zephras Isle} hacia {zone:1412=Mulgore}|r
    .goto 2521,57.9,80.8,20
step
    >>|cffffd100Norte de {zone:1412=Mulgore}|r
    >>Dejas la isla para siempre. Alaana Caminatormentas espera donde aterriza la aeronave.
    .goto 1412,33.3,22.47
    .turnin -95349 >>Entrega El Anillo de la Tierra - |cMC_FRIENDLY_Alaana Caminatormentas|r
    .goto 1412,33.3,22.47
    .accept 95350 >>Acepta La bienvenida a Azeroth - |cMC_FRIENDLY_Alaana Caminatormentas|r |cff9a9a9a(Alaana Caminatormentas: guárdala: Thrall en {zone:1454=Orgrimmar}, al principio de la siguiente guía)|r
    .req nivel=7
    .goto 1412,33.34,22.48 << Druid
    .accept 94911 >>Acepta Descendiente de la naturaleza - |cMC_FRIENDLY_Muln Furiatierra|r |cff9a9a9a(Muln Furiatierra, junto al aterrizaje: para Turak Runatótem en {zone:1456=Thunder Bluff})|r << Druid
    .req nivel=10 << Druid
step
    >>|cffffd100Clarice Foster|r
    >>Clarice Foster está en {area:2197=Pools of Vision}, la cueva debajo de {area:1640=Spirit Rise}: baja por dentro, la flecha no distingue los pisos.
    .xp 12 >>Alcanza el nivel 12
    .goto 1456,28.13,25.49
    .accept 264 >>Acepta Hasta que la muerte nos separe - |cMC_FRIENDLY_Clarice Foster|r
    .req nivel=12
step << Paladin/Priest/Mage
    >>|cffffd100Instructor de clase|r
    .goto 1456,25.64,20.7 << Paladin/Priest/Mage
    .goto 1456,25.13,20.92 << Paladin/Priest/Mage
    .goto 1456,25.08,14.54 << Paladin/Priest/Mage
    .trainer >>Entrena tus hechizos de clase << Paladin/Priest/Mage
step
    >>|cffffd100Tradiciones de la cima|r
    >>Eylah Solecuerno quiere incienso tauren: compra sus cuatro partes a Nida Pezuña Invernal la herbolaria, Nata Caminalba la proveedora de encantamiento, Mahu el proveedor de peletería y Naal Correbruma el proveedor de cocina; luego combínalas en Incienso preparado.
    .goto 1456,46.55,49.67
    .fp Thunder Bluff,22 >>Aprende la ruta de vuelo: {area:1638=Thunder Bluff}
    .goto 1456,38.42,55.66
    .accept 97485 >>Acepta Tradiciones de la cima - |cMC_FRIENDLY_Eylah Solecuerno|r
    .req nivel=3
    .goto 1456,49.23,40.05
    .collect 278079,1 >>Recoge |cMC_LOOT_Fardo de hierbas|r (1) |cff9a9a9a(Fardo de hierbas, de Nida Pezuña Invernal)|r
    .goto 1456,45.48,38.97
    .collect 278080,1 >>Recoge |cMC_LOOT_Fardo de ramas de cedro secas|r (1) |cff9a9a9a(Fardo de ramas de cedro secas, de Nata Caminalba)|r
    .goto 1456,43.7,44.25
    .collect 278081,1 >>Recoge |cMC_LOOT_Hilo tendinoso|r (1) |cff9a9a9a(Hilo tendinoso, de Mahu)|r
    .goto 1456,50.69,51.93
    .collect 278083,1 >>Recoge |cMC_LOOT_Sílex y yesca ceremoniales|r (1) |cff9a9a9a(Sílex y yesca ceremoniales, de Naal Correbruma)|r
step << Druid
    >>|cffffd100Turak Runatótem|r
    .goto 1456,75.03,28.26
    .turnin -94911 >>Entrega Descendiente de la naturaleza - |cMC_FRIENDLY_Turak Runatótem|r
    .goto 1456,75.03,28.26
    .accept 94913 >>Acepta Claro de la Luna - |cMC_FRIENDLY_Turak Runatótem|r
    .req nivel=10;pre=94911
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Entrena tus hechizos de clase
step
    >>|cffffd100{area:1641=Hunter Rise}|r
    >>Usa el Incienso preparado en la esterilla ceremonial y el quemador del acantilado sur de {area:1641=Hunter Rise}.
    .goto 1456,53.3,87.9
    .complete -97485,2 >>Usa |cMC_LOOT_Incienso preparado|r
    .use 278078
step
    >>|cffffd100Eylah Solecuerno|r
    .goto 1456,38.26,56.29
    .turnin -97485 >>Entrega Tradiciones de la cima - |cMC_FRIENDLY_Eylah Solecuerno|r
step << Warrior
    .se money,>=,1000
    .se !skill,160,1,Two-Handed Maces
    >>|cffffd100Ansekhwa|r
    >>Ya que estás aquí: aprende {spell:199=Two-Handed Maces} con Ansekhwa (10 de plata); las armas de dos manos hacen subir de nivel más rápido a un guerrero.
    .goto 1456,40.46,62.46
    .trainer >>Entrena tus hechizos de clase
step << Hunter
    .se money,>=,1000
    .se !skill,136,1,Staves
    >>|cffffd100Ansekhwa|r
    >>Ya que estás aquí: aprende Bastones con Ansekhwa (10 de plata); el arma cuerpo a cuerpo de un cazador vale sobre todo por sus estadísticas, y las de dos manos son las que más tienen.
    .goto 1456,40.46,62.46
    .trainer >>Entrena tus hechizos de clase
step
    >>|cffffd100Hacia {zone:1412=Mulgore}|r
    >>Baja por el elevador oeste de {zone:1456=Thunder Bluff}: el camino al pie va al sureste por {zone:1412=Mulgore} hasta {zone:1413=Barrens}.
    .goto 1412,37.6,33,20
step
    >>|cffffd100Hacia {zone:1413=Barrens}|r
    .goto 1413,41.9,58.6,20
step
    >>|cffffd100{area:378=Camp Taurajo}|r
    >>El camino de {zone:1412=Mulgore} se une a {area:458=Gold Road} en {area:378=Camp Taurajo}: Omusa Tronacuerno, el maestro de jinetes del viento, está junto a Kirge Astadura de camino al norte hacia el Cruce.
    .goto 1413,44.4,59.13
    .fp Camp Taurajo,77 >>Aprende la ruta de vuelo: {area:378=Camp Taurajo} - |cMC_FRIENDLY_Omusa Tronacuerno|r
step
    >>|cffffd100{area:380=The Crossroads}|r
    .goto 1413,52.2,31,20
step
    >>|cffffd100{area:380=The Crossroads}|r
    >>Aprende la ruta de vuelo con Devrak en la plataforma de la torre. Las misiones propias de {area:380=The Crossroads} vienen después de {zone:1421=Silverpine Forest}, en la guía de {zone:1413=Barrens}.
    .goto 1413,51.46,30.31
    .fp Crossroads,25 >>Aprende la ruta de vuelo: Crossroads - |cMC_FRIENDLY_Devrak|r
step
    >>|cffffd100Rezlak|r
    .goto 1411,46.29,22.92
    .accept 834 >>Acepta Las arpías Viento Seco - |cMC_FRIENDLY_Rezlak|r
    .req nivel=7
    .goto 1411,49.38,22.2,20,0
    .goto 1411,50.17,25.72,40,0
    .goto 1411,48.41,32.93,40,0
    .complete -834,1 >>Recoge |cMC_LOOT_Saco de suministros|r (Saco de provisiones robado)
    .goto 1411,46.29,22.92
    .turnin -834 >>Entrega Las arpías Viento Seco - |cMC_FRIENDLY_Rezlak|r
    .goto 1411,46.29,22.92
    .accept 835 >>Acepta Asegurar las rutas - |cMC_FRIENDLY_Rezlak|r
    .req nivel=7;pre=834
step
    >>|cffffd100{area:370=Drygulch Ravine}|r
    .goto 1411,52.1,21,37,0
    .goto 1411,52.6,24.2,40,0
    .goto 1411,53.9,22.7,32,0
    .goto 1411,54,25.3,37,0
    .goto 1411,54,27.6,15,0
    .complete -835,1 >>Mata |cMC_ENEMY_Salvaje Viento Seco|r
    .goto 1411,51.4,19.6,23,0
    .goto 1411,51.6,22.8,40,0
    .goto 1411,53.7,22,27,0
    .goto 1411,53.2,24,15,0
    .complete -835,2 >>Mata |cMC_ENEMY_Bruja de la Tormenta Viento Seco|r
step
    >>|cffffd100Rezlak|r
    .goto 1411,46.29,22.92
    .turnin -835 >>Entrega Asegurar las rutas - |cMC_FRIENDLY_Rezlak|r
    .goto 1411,46.29,22.92
    .turnin -97281 >>Entrega Una tormenta inminente - |cMC_FRIENDLY_Rezlak|r
    .req pronta=1
step
    >>|cffffd100A {zone:1454=Orgrimmar}|r
    .goto 1454,55.6,72.3,20
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/05-stonetalon-mountains
#levels 22-23
#name 22-23 {zone:1440=Ashenvale} & {zone:1421=Silverpine Forest}
#group Magrão Community
#next P:horde/06-hillsbrad-foothills

step << Rogue
    >>|cffffd100Capataz Burbujita|r
    >>De camino al norte desde el campamento de Seereth, mantente al este del camino hacia la torre de Ventura y Cía., al norte de {area:382=Sludge Fen}. Antes de acercarte a Fizzule, usa el Pistola de bengalas para disparar dos bengalas, luego selecciónalo y haz /saludar: ataca a cualquiera que llegue sin hacer la señal primero.
    .goto 1413,55.41,5.42
    .turnin -2458 >>Entrega Agente encubierto - |cMC_FRIENDLY_Capataz Burbujita|r
    >>Misión: posible, pero no probable es para nivel 23 o más: los zánganos de la torre son de nivel 25 y Gallywix es un élite de 23. Hazla cuando puedas, en grupo, desde la guía de clase Venenos (Horda).
step
    >>|cffffd100Kadrak|r
    >>Desde el campamento de Seereth, dirígete al noreste a través de {zone:1413=Barrens} hasta el camino al norte del Cruce; los pícaros que vienen de la torre de Fizzule van hacia el oeste hasta él. Kadrak está en la torre de vigilancia de {area:1703=Mor'shan Rampart}, donde el camino entra en {zone:1440=Ashenvale}.
    .goto 1413,48.07,5.41
    .turnin -6541 >>Entrega Preséntate ante Kadrak - |cMC_FRIENDLY_Kadrak|r
step
    >>|cffffd100Hacia {zone:1440=Ashenvale}|r
    .goto 1440,71.1,68.1,20
step
    >>|cffffd100{area:431=Splintertree Post}|r
    >>{area:431=Splintertree Post} está justo al norte, subiendo por el camino. Al llegar desde el sur, primero vienen el maestro de vuelo y el tablón de caza de Senani Truenozón en {area:428=Night Run}, luego los vendedores. Kuray'bin, en el campamento maderero, ofrece Avanzada de Vallefresno: déjala para la próxima visita a {zone:1440=Ashenvale}, al nivel 26.
    .goto 1440,73.12,61.51
    .fp Splintertree Post,61 >>Aprende la ruta de vuelo: {area:431=Splintertree Post}
    .goto 1440,73.69,61.3
    .turnin -6382 >>Entrega La Caza de Vallefresno - |cMC_FRIENDLY_Senani Truenozón|r
    .goto 1440,73.69,61.3
    .turnin -6383 >>Entrega La Caza de Vallefresno - |cMC_FRIENDLY_Senani Truenozón|r
    >>Las presas de Senani Truenozón Ursangous y Shadumbra son para la próxima visita a {zone:1440=Ashenvale}, a nivel 26; Garrafilada (31), solo a partir del nivel 30.
    .goto 1440,73.45,60.36
    .vendor >>Vende la basura
step
    .se onquest,6503
    >>|cffffd100Avanzada de Vallefresno|r
    >>Los elfos de la noche de Avanzada de Vallefresno (23-24) acechan en los bosques al sur y al sureste del aserradero; usan sigilo, así que estate atento.
    .goto 1440,72.5,69.5
    .complete -6503,1 >>Mata |cMC_ENEMY_Avanzado de Vallefresno|r
step
    .se onquest,6503
    >>|cffffd100Aserradero Grito de Guerra|r
    >>Vuelve con Kuray'bin al aserradero, en el camino al norte hacia el Puesto del Hachazo.
    .goto 1440,71.07,68.17
    .turnin -6503 >>Entrega Avanzada de Vallefresno - |cMC_FRIENDLY_Kuray'bin|r
step
    >>|cffffd100Va'xug Firefure|r
    >>De camino al oeste, Va'xug Firefure está atrapado en un barranco al sur del camino principal, al sureste de {area:415=Astranaar}. Los Venados Necraste y los Osos de Vallefresno recorren los bosques a su alrededor.
    .goto 1440,40.4,61.5
    .accept 98251 >>Acepta Never Coming Back - |cMC_FRIENDLY_Va'xug Firefure|r
    .req nivel=18
    .goto 1440,40.1,63.3,40,0
    .goto 1440,37.9,61.1,40,0
    .goto 1440,38.4,67.1,40,0
    .goto 1440,37.19,71.5,23,0
    .goto 1440,40.6,72.9,40,0
    .goto 1440,42.9,68.5,40,0
    .goto 1440,42.3,59.7,40,0
    .goto 1440,47.2,52.9,40,0
    .complete -98251,1 >>Mata |cMC_ENEMY_Venado Necraste|r
    .goto 1440,38.6,62.5,40,0
    .goto 1440,39.6,65.2,40,0
    .goto 1440,40.7,66.7,40,0
    .goto 1440,42.1,64.5,40,0
    .goto 1440,42.2,61.9,40,0
    .goto 1440,45,58,40,0
    .goto 1440,48.5,64.2,40,0
    .goto 1440,41.5,70.3,40,0
    .complete -98251,2 >>Mata |cMC_ENEMY_Oso de Vallefresno|r
    .goto 1440,40.37,61.43
    .turnin -98251 >>Entrega Never Coming Back - |cMC_FRIENDLY_Va'xug Firefure|r
    .goto 1440,40.37,61.43
    .accept 98252 >>Acepta A Void Path - |cMC_FRIENDLY_Va'xug Firefure|r
    .req nivel=18;pre=98251
step
    >>|cffffd100A Void Path|r
    >>Guía el Eye of Kilrogg de Va'xug Firefure fuera del barranco hasta el camino principal en menos de cuatro minutos; si se rompe la canalización, vuelve a hablar con Va'xug Firefure.
    .goto 1440,38.2,58.1
    .complete -98252 >>Completa A Void Path
    .goto 1440,38.2,58.1
    .turnin -98252 >>Entrega A Void Path - |cMC_FRIENDLY_Eye of Kilrogg|r
    .req pronta=1
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Ve al oeste por el camino principal a través de {zone:1440=Ashenvale}, pasando {area:415=Astranaar} (Alianza: no te salgas del camino), hasta la costa. {area:2897=Zoram'gar Outpost} está en {area:414=Zoram Strand}, en el noroeste: Marukai y Muglash están a su alrededor, y Corredor Grito de Guerra junto al maestro de vuelo. Sus otras misiones, entre ellas la de Cardopelo, son para la próxima visita, a nivel 26.
    .goto 1440,12.14,33.8
    .fp Zoram'gar Outpost,58 >>Aprende la ruta de vuelo: {area:2897=Zoram'gar Outpost}
    .goto 1440,11.65,34.95
    .accept 6442 >>Acepta Naga en la Ensenada de Zoram - |cMC_FRIENDLY_Marukai|r
    .req nivel=14
    .goto 1440,11.98,34.6
    .accept 6641 >>Acepta Vorsha la Azotadora - |cMC_FRIENDLY_Muglash|r |cff9a9a9a(Muglash: tómala al final, su escolta empieza enseguida)|r
    .req nivel=20
step
    >>|cffffd100Vorsha la Azotadora|r
    >>Muglash camina al norte por la playa hasta un brasero naga. Apaga el brasero y protégelo durante las oleadas de nagas hasta que Vorsha la Azotadora muera; los nagas Cola Rabiosa sueltan las cabezas que quiere Marukai.
    .complete -6641 >>Completa Vorsha la Azotadora
step
    >>|cffffd100Cabezas de naga|r
    >>Todos los nagas Colafuria de la playa al norte del puesto sueltan cabezas.
    .goto 1440,8.9,29.5,40,0
    .goto 1440,11,28.9,40,0
    .goto 1440,11.3,26.7,40,0
    .goto 1440,11,25,40,0
    .goto 1440,11.8,24.3,40,0
    .goto 1440,9.7,25.3,40,0
    .goto 1440,12.8,28.8,40,0
    .goto 1440,13.7,30.9,40,0
    .complete -6442,1 >>Recoge |cMC_LOOT_Cabeza Colafuria|r (Filón Colafuria, Bruja de mar Colafuria, Sacerdotisa Colafuria)
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Vuelve al puesto.
    .goto 1440,12.12,34.23
    .turnin -6641 >>Entrega Vorsha la Azotadora - |cMC_FRIENDLY_Corredor Grito de Guerra|r
    .goto 1440,11.65,34.95
    .turnin -6442 >>Entrega Naga en la Ensenada de Zoram - |cMC_FRIENDLY_Marukai|r
step
    .se onquest,1063
    .se taxi,22
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    >>Primero La vieja bruja: vuela a {area:1638=Thunder Bluff} desde el maestro de vuelo de {area:2897=Zoram'gar Outpost}. Magatha Tótem Siniestro y Boticaria Zamah te envían con Boticario Lydon en {area:272=Tarren Mill}, la base de la siguiente guía, y la ruta de vuelo de {area:1638=Thunder Bluff} te lleva luego a {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock
    .se onquest,1063
    .se !taxi,22
    >>|cffffd100Vuela a {area:378=Camp Taurajo}|r
    >>Primero La vieja bruja: vuela a {area:378=Camp Taurajo} desde el maestro de vuelo de {area:2897=Zoram'gar Outpost} y sigue a pie hasta {zone:1456=Thunder Bluff}. Magatha Tótem Siniestro y Boticaria Zamah te envían con Boticario Lydon en {area:272=Tarren Mill}, la base de la siguiente guía, y la ruta de vuelo de {zone:1456=Thunder Bluff} te lleva luego a {zone:1454=Orgrimmar}.
    .fly Camp Taurajo,378 >>Vuela a {area:378=Camp Taurajo}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock
    .se onquest,1063
    .se !taxi,22
    >>|cffffd100A {zone:1456=Thunder Bluff}|r
    >>Desde {area:378=Camp Taurajo} sigue el camino al oeste y cruza la puerta hacia {zone:1412=Mulgore}; luego al norte, pasando {area:222=Bloodhoof Village}, hasta {zone:1456=Thunder Bluff}; un elevador al pie de las mesetas te sube.
    .goto 1456,47,49.8,20
step
    .se onquest,1063+1064+1065
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Tal, el maestro de jinetes del viento, está en la meseta central: consigue su ruta de vuelo si no la tienes. Magatha Tótem Siniestro está en {area:1639=Elder Rise}, al este; Boticaria Zamah, en {area:2197=Pools of Vision}, las cuevas bajo {area:1640=Spirit Rise}, al oeste.
    .goto 1456,46.99,49.66
    .fp Thunder Bluff,22 >>Aprende la ruta de vuelo: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
    .goto 1456,69.7,31.1
    .turnin -1063 >>Entrega La vieja bruja - |cMC_FRIENDLY_Magatha Tótem Siniestro|r
    .goto 1456,69.7,31.1
    .accept 1064 >>Acepta La ayuda de los Renegados - |cMC_FRIENDLY_Magatha Tótem Siniestro|r
    .req nivel=13;pre=1063
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Turak Runatótem, {area:1639=Elder Rise})|r << Druid
    .goto 1456,23.1,20.97
    .turnin -1064 >>Entrega La ayuda de los Renegados - |cMC_FRIENDLY_Boticaria Zamah|r
    .goto 1456,23.1,20.97
    .accept 1065 >>Acepta Viaja a Molino Tarren - |cMC_FRIENDLY_Boticaria Zamah|r |cff9a9a9a(Boticaria Zamah: su nota es para Boticario Lydon en {area:272=Tarren Mill}, en la siguiente guía)|r
    .req nivel=13;pre=1064
step
    .se turnedin,1063
    .se available,1064,13,1063,,
    >>|cffffd100Magatha Tótem Siniestro|r
    >>El recado de La vieja bruja ya está con Magatha Tótem Siniestro: acepta La ayuda de los Renegados de ella en {area:1639=Elder Rise}, para Boticaria Zamah en {area:2197=Pools of Vision}, bajo {area:1640=Spirit Rise}.
    .goto 1456,69.7,31.1
    .accept 1064 >>Acepta La ayuda de los Renegados - |cMC_FRIENDLY_Magatha Tótem Siniestro|r |cff9a9a9a(Magatha Tótem Siniestro, {area:1639=Elder Rise})|r
    .req nivel=13;pre=1063
    .goto 1456,23.1,20.97
    .turnin -1064 >>Entrega La ayuda de los Renegados - |cMC_FRIENDLY_Boticaria Zamah|r
    .goto 1456,23.1,20.97
    .accept 1065 >>Acepta Viaja a Molino Tarren - |cMC_FRIENDLY_Boticaria Zamah|r |cff9a9a9a(Boticaria Zamah: su nota es para Boticario Lydon en {area:272=Tarren Mill}, en la siguiente guía)|r
    .req nivel=13;pre=1064
step
    .se turnedin,1064
    .se available,1065,13,1064,,
    >>|cffffd100Boticaria Zamah|r
    >>La ayuda de los Renegados ya está con Boticaria Zamah: coge su nota para {area:272=Tarren Mill} en {area:2197=Pools of Vision}, bajo {area:1640=Spirit Rise}.
    .goto 1456,23.1,20.97
    .accept 1065 >>Acepta Viaja a Molino Tarren - |cMC_FRIENDLY_Boticaria Zamah|r |cff9a9a9a(Boticaria Zamah: su nota es para Boticario Lydon en {area:272=Tarren Mill}, en la siguiente guía)|r
    .req nivel=13;pre=1064
step
    .se onquest,1065
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    >>Vuelve a subir hasta Tal en la meseta central y vuela a {area:1637=Orgrimmar}.
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    .se !onquest,1063+1064+1065
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    >>Vuela a {area:1637=Orgrimmar} desde el maestro de vuelo de {area:2897=Zoram'gar Outpost}.
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step << Druid
    .se !onquest,1065
    >>|cffffd100Instructor de druidas|r
    .goto 1412,33.39,22.17 << Druid
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Sheal Runatótem en {zone:1412=Mulgore}; {zone:1454=Orgrimmar} no tiene instructor de druidas)|r << Druid
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,35.49,87.79 << Priest
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Entrena tus hechizos de clase
step << Warlock
    >>|cffffd100El vínculo|r
    >>Ojo sangriento de Gan'rul está en Circo de las Sombras. Usa Colgante de Dogran en el círculo de invocación de allí y derrota a la súcubo para atarla.
    .goto 1454,48.29,45.5
    .turnin -1512 >>Entrega Un regalo de amor - |cMC_FRIENDLY_Ojo sangriento de Gan'rul|r
    .goto 1454,48.25,45.34
    .accept 1513 >>Acepta El vínculo - |cMC_FRIENDLY_Ojo sangriento de Gan'rul|r
    .req nivel=20;pre=1512;fechada=1472
    .goto 1454,49.43,50.04
    .complete -1513,1 >>Mata |cMC_ENEMY_Súcubo invocado|r
    .goto 1454,48.22,45.87
    .turnin -1513 >>Entrega El vínculo - |cMC_FRIENDLY_Ojo sangriento de Gan'rul|r
step << Rogue
    .se complete,2478
    >>|cffffd100Shenthul|r
    >>Si hiciste Misión: posible, pero no probable en grupo, Shenthul en Circo de las Sombras la recibe ahora.
    .goto 1454,43.02,53.32
    .turnin -2478 >>Entrega Misión: posible, pero no probable - |cMC_FRIENDLY_Shenthul|r
    .goto 1454,43.02,53.32
    .accept 2479 >>Acepta La ayuda de Hinott - |cMC_FRIENDLY_Shenthul|r |cff9a9a9a(Serge Hinott, en {area:272=Tarren Mill}, enseña Venenos: guárdala)|r
    .req nivel=20;pre=2478
step
    >>|cffffd100Zepelín a {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Paladin
    >>|cffffd100{area:159=Brill}|r
    >>Shari Fontana entrena a los paladines en {area:159=Brill}, a poca distancia al norte por el camino desde las torres de zepelín. Vuelve por el mismo camino para ir al Bosque de Argénteos.
    .goto 1420,30.99,66.33 << Paladin
    .trainer >>Entrena tus hechizos de clase
step << Tauren Druid/Skyborne Druid
    .se onquest,30
    >>|cffffd100Arcón extraño|r
    >>Desde las torres del zepelín, corre al sur hacia Bosque de Argénteos y al oeste pasando {area:240=Dead Field} hasta la costa: Arcón extraño está en el fondo de aguas muy profundas, junto a una fisura de aire donde puedes respirar. Cuida tu aliento al bajar. Contiene el Medio colgante de Buceo para la Prueba del león marino. Luego sigue hasta {area:228=The Sepulcher}.
    .goto 1421,29.53,29.4
    .collect 15882,1 >>Recoge |cMC_LOOT_Medio colgante de Buceo|r (1) |cff9a9a9a(Medio colgante de Buceo, de Arcón extraño)|r
step
    >>|cffffd100{area:228=The Sepulcher}|r
    >>Sigue el camino a través del Bosque de Argénteos hasta {area:228=The Sepulcher}: desde las torres de zepelín, al sur a través de Tirisfal; desde Arcón extraño, al sureste desde la costa hasta el camino. Sacerdote de las Sombras Allister y Boticario Renferrel están junto a la entrada de la cripta.
    .goto 1421,42.77,40.88
    .accept 493 >>Acepta Viaja a Laderas de Trabalomas - |cMC_FRIENDLY_Boticario Renferrel|r |cff9a9a9a(Boticario Renferrel: Lydon en {area:272=Tarren Mill}, en la siguiente guía)|r
    .req nivel=19
    .goto 1421,43.89,41
    .accept 95981 >>Acepta Vigilar los caminos - |cMC_FRIENDLY_Sacerdote de las Sombras Allister|r
    .req nivel=10;pre=482
    .goto 1421,43.89,41
    .accept 516 >>Acepta El Desafío de Beren - |cMC_FRIENDLY_Sacerdote de las Sombras Allister|r |cff9a9a9a(Sacerdote de las Sombras Allister: El Desafío de Beren, al sureste de {area:233=Ambermill})|r
    .req nivel=16
    .goto 1421,43.89,41
    .accept 479 >>Acepta Las investigaciones de Molino Ámbar - |cMC_FRIENDLY_Sacerdote de las Sombras Allister|r |cff9a9a9a(Sacerdote de las Sombras Allister: los colgantes de {area:233=Ambermill}, por los mismos caminos)|r
    .req nivel=10;pre=482
step << Undead
    .se onquest,6324
    >>|cffffd100Guardia de la Muerte Podrig|r
    >>Guardia de la Muerte Podrig está justo al oeste de la entrada de la cripta: entrégale Cajón de Gordok de {zone:1458=Undercity}.
    .goto 1421,43.37,41.54
    .turnin -6324 >>Entrega Vuelve con Podrig - |cMC_FRIENDLY_Guardia de la Muerte Podrig|r
step
    >>|cffffd100El Desafío de Beren|r
    >>Los no-muertos Garracuervo rondan las ruinas de El Desafío de Beren, al este del camino en el sureste del bosque; un Guardián Corvozarpa suelta el Trozo de nota, que lleva hasta Piedra de ofrendas. Un espíritu élite (20) suele estar junto a Piedra de ofrendas: aleja a los Garracuervo de la piedra antes de pelear con ellos.
    .accept 95884 >>Acepta La piedra de ofrendas |cff9a9a9a(Trozo de nota, de un Guardián Corvozarpa)|r
    .req nivel=20;item=271343
    .goto 1421,58.1,69.8
    .turnin -95884 >>Entrega La piedra de ofrendas - |cMC_FRIENDLY_Piedra de ofrendas|r
    .goto 1421,57.96,69.78
    .accept 95883 >>Acepta The Tortured Soul - |cMC_FRIENDLY_Piedra de ofrendas|r |cff9a9a9a(Piedra de ofrendas ofrece The Tortured Soul una vez entregado el Trozo de nota; bajo tierra)|r
    .req nivel=20;pre=95884
    .goto 1421,58.1,69.9
    .complete -95883,1 >>Recoge |cMC_LOOT_Alma torturada|r (Esclavo Corvozarpa, Guardián Corvozarpa) |cff9a9a9a(Alma torturada, de las Almas torturadas entre las ruinas; bajo tierra)|r
    .goto 1421,57.96,69.78
    .turnin -95883 >>Entrega The Tortured Soul - |cMC_FRIENDLY_Piedra de ofrendas|r
step
    >>|cffffd100La ofrenda de sangre|r
    >>La misión te da un Alma torturada: úsalo junto a Piedra de ofrendas para ofrecer tu sangre y luego mata al espíritu élite que responde. The Tortured Soul es de élite: se recomienda ir en grupo.
    .goto 1421,57.96,69.78
    .turnin -95885 >>Entrega La ofrenda de sangre - |cMC_FRIENDLY_Piedra de ofrendas|r
    .req pronta=1
step
    >>|cffffd100Hacia {area:287=Hillsbrad}|r
    .goto 1424,20.8,47.4,20
step
    >>|cffffd100{area:285=Southpoint Tower}|r
    >>Vuelve al camino hacia el sur. Donde gira al este hacia {area:287=Hillsbrad}, Mortacechador Lesh espera en {area:285=Southpoint Tower}.
    .goto 1424,20.71,47.32
    .accept 494 >>Acepta El momento de atacar - |cMC_FRIENDLY_Mortacechador Lesh|r |cff9a9a9a(Mortacechador Lesh: Darthalia en {area:272=Tarren Mill})|r
    .req nivel=19
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/06-hillsbrad-foothills
#levels 23-25
#name 23-25 {zone:1424=Hillsbrad Foothills}
#group Magrão Community
#next P:horde/04-the-barrens

step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>{area:272=Tarren Mill} es tu base en esta guía: vuelves aquí entre cada vuelta. Todos están alrededor de la plaza del pueblo.
    .goto 1424,60.1,18.54
    .fp Tarren Mill,13 >>Aprende la ruta de vuelo: {area:272=Tarren Mill}
    .goto 1424,61.41,19.09
    .accept 501 >>Acepta Elixir de dolor - |cMC_FRIENDLY_Boticario Lydon|r
    .req nivel=21
    .goto 1424,61.41,19.09
    .accept 496 >>Acepta Elixir del sufrimiento - |cMC_FRIENDLY_Boticario Lydon|r
    .req nivel=19
    .goto 1424,61.41,19.09
    .turnin -493 >>Entrega Viaja a Laderas de Trabalomas - |cMC_FRIENDLY_Boticario Lydon|r
    .goto 1424,61.41,19.09
    .turnin -1065 >>Entrega Viaja a Molino Tarren - |cMC_FRIENDLY_Boticario Lydon|r
    .goto 1424,61.41,19.09
    .accept 1066 >>Acepta Sangre de inocentes - |cMC_FRIENDLY_Boticario Lydon|r |cff9a9a9a(Boticario Lydon: los viales los sueltan los Magos oscuros de la Hermandad de camino a Durnholde)|r
    .req nivel=13;pre=1065
    .goto 1424,62.12,20.32
    .turnin -494 >>Entrega El momento de atacar - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 527 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19
    .goto 1424,62.49,20.6
    .accept 549 >>Acepta SE BUSCA: Personal de la Hermandad
    .req nivel=17
    .goto 1424,63.07,20.63
    .accept 498 >>Acepta El rescate - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, dentro)|r
    .req nivel=17
    .goto 1424,62.63,19.09
    .home 272 >>Fija tu Piedra de hogar: {area:272=Tarren Mill}
step << Rogue
    >>|cffffd100Serge Hinott|r
    >>Después de entregarle Misión: posible pero no probable a Shenthul, lleva La ayuda de Hinott a Serge Hinott en {area:272=Tarren Mill}. Quédate a su lado hasta que se complete el objetivo de preparación y luego entrega la continuación para aprender Venenos. Termínala aunque ya se haya quitado el veneno de Zanzil; quitar el efecto no enseña la habilidad.
    .goto 1424,61.47,19.15
    .turnin -2479 >>Entrega La ayuda de Hinott - |cMC_FRIENDLY_Serge Hinott|r
    .goto 1424,61.47,19.15
    .turnin -2480 >>Entrega La ayuda de Hinott - |cMC_FRIENDLY_Serge Hinott|r
    .req pronta=1
    >>¿La cadena de Venenos sin terminar? Retoma tu etapa actual en la guía de clase Venenos (Horda); las misiones completadas no hace falta volver a empezarlas. Arma un grupo para Gallywix, termina la continuación de Hinott y luego vuelve a esta guía de subida de nivel.
step
    >>|cffffd100Osos, trepamusgos y leones|r
    >>Al oeste de Molino Tarren, osos grises, trepamusgos del bosque y leones monteses hambrientos recorren las colinas de bajada a las granjas. Los trepamusgos sueltan Icor reptador rara vez; solo necesitas uno.
    .goto 1424,54.3,39.6,40,0
    .goto 1424,54.78,42.53,40,0
    .goto 1424,50.2,36.1,40,0
    .goto 1424,53.4,46.8,40,0
    .goto 1424,52.1,31.9,40,0
    .goto 1424,49.2,44.7,40,0
    .goto 1424,60,35.1,40,0
    .goto 1424,57.9,29.1,40,0
    .complete -496,1 >>Recoge |cMC_LOOT_Lengua de oso gris|r (Oso gris sañoso, Oso gris)
    .goto 1424,59.9,36.2,40,0
    .goto 1424,62.9,38.5,40,0
    .goto 1424,63.1,31.7,40,0
    .goto 1424,65.57,26.83,30,0
    .goto 1424,57.3,29.5,40,0
    .goto 1424,60.44,14.78,22,0
    .goto 1424,63.26,13.46,22,0
    .goto 1424,68.3,10.5,40,0
    .complete -496,2 >>Recoge |cMC_LOOT_Icor reptador|r (Trepamusgo del bosque, Trepamusgo gigante)
step
    >>|cffffd100{area:286=Hillsbrad Fields}|r
    >>Las granjas al este del pueblo de {area:287=Hillsbrad}. Granjero Ray trabaja el campo junto a la granja del norte y Granjero Getz el que está más al sureste; hay mozos de labranza y granjeros por todas partes. Granjero Kalaba cuida el campo al sur de las granjas. Cuidado: hay guardias del Kirin Tor (55) al norte de las granjas, en el camino que sube hacia Alterac: no salgas de los campos.
    .goto 1424,35.3,41,40,0
    .goto 1424,35,38,15,0
    .goto 1424,34.9,45.9,38,0
    .goto 1424,33,35.2,40,0
    .goto 1424,30.9,37.6,40,0
    .complete -527,1 >>Mata |cMC_ENEMY_Granjero de Trabalomas|r
    .goto 1424,35.1,40.7,40,0
    .goto 1424,35.2,38,15,0
    .goto 1424,32.5,35.6,28,0
    .goto 1424,30.7,37.7,40,0
    .complete -527,2 >>Mata |cMC_ENEMY_Mozo de labranza de Trabalomas|r
    .goto 1424,33.22,34.76
    .complete -527,3 >>Mata |cMC_ENEMY_Granjero Ray|r
    .goto 1424,35.2,38
    .complete -527,4 >>Mata |cMC_ENEMY_Granjero Getz|r
step
    >>|cffffd100Sangre de león montés|r
    >>Cuidado: cuando atacas a un león, los leones cercanos acuden en su ayuda, y los osos negros feroces que comparten esos campos también pueden unirse a la pelea.
    .goto 1424,54.3,39.6,40,0
    .goto 1424,53.2,36.3,40,0
    .goto 1424,54.9,43.4,40,0
    .goto 1424,51.2,42.5,40,0
    .goto 1424,58.3,41,40,0
    .goto 1424,53.7,31.9,40,0
    .goto 1424,49.8,35,40,0
    .goto 1424,52.9,48.9,40,0
    .complete -501,1 >>Recoge |cMC_LOOT_Sangre de león montés|r (León montés hambriento)
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -527 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 528 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19;pre=527
    .goto 1424,61.41,19.09
    .turnin -501 >>Entrega Elixir de dolor - |cMC_FRIENDLY_Boticario Lydon|r
    .goto 1424,61.41,19.09
    .accept 502 >>Acepta Elixir del dolor - |cMC_FRIENDLY_Boticario Lydon|r
    .req nivel=21;pre=501
    .goto 1424,61.41,19.09
    .turnin -496 >>Entrega Elixir del sufrimiento - |cMC_FRIENDLY_Boticario Lydon|r
    .goto 1424,61.41,19.09
    .accept 499 >>Acepta Elixir del sufrimiento - |cMC_FRIENDLY_Boticario Lydon|r
    .req nivel=19;pre=496
    .goto 1424,61.43,19.24
    .turnin -499 >>Entrega Elixir del sufrimiento - |cMC_FRIENDLY_Umpi|r
step
    >>|cffffd100Filoja|r
    >>Filoja es el perro de Granjero Ray, en la granja del norte de {area:286=Hillsbrad Fields}.
    .goto 1424,33.04,36.08
    .turnin -502 >>Entrega Elixir del dolor - |cMC_FRIENDLY_Filoja|r
step
    >>|cffffd100{area:286=Hillsbrad Fields}: mátalos según te los encuentres|r
    .goto 1424,30.2,41.7,40,0
    .goto 1424,35,46,40,0
    .complete -528,1 >>Mata |cMC_ENEMY_Campesino de Trabalomas|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -528 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
step
    >>|cffffd100{area:275=Durnholde Keep}: mátalos según te los encuentres|r
    >>Drull y Tog'thar están encadenados en los edificios del patio de {area:275=Durnholde Keep}. Sus cerrojos necesitan llaves: Carcelero Eston lleva Llave de hierro mate y Carcelero Marlgen, Llave de oro bruñida; ambos están en el castillo. Mátalos y luego abre ambos cerrojos. Desde {area:272=Tarren Mill}, ve al sureste por las colinas de camino a {area:275=Durnholde Keep}.
    .goto 1424,65.9,47.3,40,0
    .goto 1424,67.1,50.9,40,0
    .goto 1424,75.3,41.5,40,0
    .goto 1424,78.2,43,40,0
    .goto 1424,80.7,45.8,40,0
    .goto 1424,82.2,42.4,40,0
    .complete -549,1 >>Mata |cMC_ENEMY_Pícaro de la Hermandad|r
    .goto 1424,66.9,48,40,0
    .goto 1424,77.1,45.1,40,0
    .goto 1424,79.9,45.3,40,0
    .goto 1424,79.5,40.4,40,0
    .goto 1424,82.3,41.4,40,0
    .goto 1424,76.1,40.5,40,0
    .complete -549,2 >>Mata |cMC_ENEMY_Velador de la Hermandad|r |cff9a9a9a(Velador de la Hermandad da vueltas por aquí: búscalo dentro del círculo del mapa)|r
    .goto 1424,75.29,41.73,8,0
    .goto 1424,79.6,41.83,8,0
    .collect 3467,1 >>Recoge |cMC_LOOT_Llave de hierro mate|r (1) |cff9a9a9a(Llave de hierro mate, de Carcelero Eston)|r
    .goto 1424,78,40.16
    .collect 3499,1 >>Recoge |cMC_LOOT_Llave de oro bruñida|r (1) |cff9a9a9a(Llave de oro bruñida, de Carcelero Marlgen)|r
    .goto 1424,75.33,41.5
    .complete -498,1 >>Interactúa con |cMC_PICK_Cadena con bola de preso|r |cff9a9a9a(La bola y cadena de Drull)|r
    .goto 1424,79.79,39.65
    .complete -498,2 >>Interactúa con |cMC_PICK_Cadena con bola de preso|r |cff9a9a9a(La bola y cadena de Tog'thar)|r
    .goto 1424,78.9,40.1,40,0
    .goto 1424,75.9,41.5,40,0
    .goto 1424,80.6,44.3,40,0
    .goto 1424,80.3,46.9,40,0
    .goto 1424,82.7,40.1,40,0
    .goto 1424,66.02,47.75,40,0
    .complete -1066,1 >>Recoge |cMC_LOOT_Vial de sangre inocente|r (Mago oscuro de la Hermandad) |cff9a9a9a(Vial de sangre inocente, de los magos oscuros de la Hermandad)|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,63.35,20.75
    .turnin -498 >>Entrega El rescate - |cMC_FRIENDLY_Krusk|r
    .goto 1424,62.36,20.52
    .turnin -549 >>Entrega SE BUSCA: Personal de la Hermandad - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,61.41,19.09
    .turnin -1066 >>Entrega Sangre de inocentes - |cMC_FRIENDLY_Boticario Lydon|r
    .goto 1424,61.41,19.09
    .accept 1067 >>Acepta Vuelve a Cima del Trueno - |cMC_FRIENDLY_Boticario Lydon|r |cff9a9a9a(Boticario Lydon: su toxina es para Boticaria Zamah, en la parada de {zone:1456=Thunder Bluff} de la guía de {zone:1413=Barrens} y Sierra Espolón)|r
    .req nivel=13;pre=1066
step
    >>|cffffd100{area:228=The Sepulcher}|r
    >>Desde {area:272=Tarren Mill}, vuela a {area:228=The Sepulcher}: Sacerdote de las Sombras Allister está junto a la entrada de la cripta.
    .fly The Sepulcher,228 >>Vuela a {area:228=The Sepulcher}
step
    .se complete,95981
    >>|cffffd100Sacerdote de las Sombras Allister|r
    .goto 1421,43.89,41
    .turnin -95981 >>Entrega Vigilar los caminos - |cMC_FRIENDLY_Sacerdote de las Sombras Allister|r
step
    .se complete,479
    >>|cffffd100Sacerdote de las Sombras Allister|r
    .goto 1421,43.89,41
    .turnin -479 >>Entrega Las investigaciones de Molino Ámbar - |cMC_FRIENDLY_Sacerdote de las Sombras Allister|r
step
    .se complete,516
    >>|cffffd100Sacerdote de las Sombras Allister|r
    .goto 1421,43.89,41
    .turnin -516 >>Entrega El Desafío de Beren - |cMC_FRIENDLY_Sacerdote de las Sombras Allister|r
step
    >>|cffffd100Vuela a {area:1497=Undercity}|r
    >>Sigue en vuelo desde Karos Razok, el cuidador de murciélagos justo al este de la cripta, hasta {area:1497=Undercity}.
    .fly Undercity,1497 >>Vuela a {area:1497=Undercity}
step << Undead Priest
    >>|cffffd100Aelthalyste|r
    >>Aelthalyste está en Barrio de la Guerra.
    .goto 1458,49.08,18.34 << Undead
    .turnin -5646 >>Entrega Peste devoradora - |cMC_FRIENDLY_Aelthalyste|r << Undead
step
    >>|cffffd100Entrañas|r
    >>Entrena y reabastécete en {zone:1458=Undercity} antes de coger el zepelín.
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,48.26,15.51 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,58.64,32.08
    .vendor >>Vende la basura
step << Warrior
    .se money,>=,1000
    .se !skill,55,1,Two-Handed Swords
    >>|cffffd100Archibald|r
    >>Ya que estás aquí: aprende {spell:202=Two-Handed Swords} con Archibald (Barrio de la Guerra, 10 de plata); las armas de dos manos hacen subir de nivel más rápido a un guerrero.
    .goto 1458,57.1,32.26
    .trainer >>Entrena tus hechizos de clase
step << Warrior
    .se level,>=,20
    .se money,>=,10000
    .se !skill,229,1,Polearms
    >>|cffffd100Archibald|r
    >>Ya que estás aquí: aprende Armas de asta con Archibald (Barrio de la Guerra, 1 de oro); las armas de dos manos hacen subir de nivel más rápido a un guerrero.
    .goto 1458,57.1,32.26
    .trainer >>Entrena tus hechizos de clase
step << Paladin
    .se money,>=,1000
    .se !skill,55,1,Two-Handed Swords
    >>|cffffd100Archibald|r
    >>Ya que estás aquí: aprende {spell:202=Two-Handed Swords} con Archibald (Barrio de la Guerra, 10 de plata); las armas de dos manos hacen subir de nivel más rápido a un paladín.
    .goto 1458,57.1,32.26
    .trainer >>Entrena tus hechizos de clase
step << Hunter
    .se level,>=,20
    .se money,>=,10000
    .se !skill,229,1,Polearms
    >>|cffffd100Archibald|r
    >>Ya que estás aquí: aprende Armas de asta con Archibald (Barrio de la Guerra, 1 de oro); el arma cuerpo a cuerpo de un cazador vale sobre todo por sus estadísticas, y las de dos manos son las que más tienen.
    .goto 1458,57.1,32.26
    .trainer >>Entrena tus hechizos de clase
step << Rogue
    .se money,>=,1000
    .se !skill,43,1,Swords
    >>|cffffd100Archibald|r
    >>Ya que estás aquí: aprende Espadas con Archibald (Barrio de la Guerra, 10 de plata); una espada en la mano principal hace subir de nivel a un pícaro de forma constante.
    .goto 1458,57.1,32.26
    .trainer >>Entrena tus hechizos de clase
step << Tauren Druid/Skyborne Druid
    .se onquest,30
    >>|cffffd100La prueba del león marino|r
    >>Lanza {spell:18960=Teleport: Moonglade}. Une las dos mitades del colgante en {area:2362=Shrine of Remulos}, en la orilla noroeste del lago, antes de ver a Dendrite Rafagaestelar en {area:2361=Nighthaven}. Dendrite Rafagaestelar está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.
    .goto 1450,36,41.42
    .complete -30,1 >>Recoge |cMC_LOOT_Colgante del León Marino|r (Santuario de Remulos) |cff9a9a9a(Colgante del León Marino: usa una mitad en {area:2362=Shrine of Remulos})|r
    .goto 1450,56.07,30.38
    .turnin -30 >>Entrega La prueba del león marino - |cMC_FRIENDLY_Dendrite Rafagaestelar|r
step << Tauren Druid/Skyborne Druid
    .se turnedin,30
    .se !turnedin,31
    >>|cffffd100Forma acuática|r
    >>Acepta Forma acuática de Dendrite Rafagaestelar, que está en el piso de arriba de su edificio. Luego Bunthen Ventollano, en {area:2361=Nighthaven}, lleva volando a los druidas a {area:1638=Thunder Bluff}: Turak Runatótem está en {area:1639=Elder Rise}.
    .goto 1450,56.07,30.38
    .accept 31 >>Acepta Forma acuática - |cMC_FRIENDLY_Dendrite Rafagaestelar|r
    .req nivel=16;pre=30
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
    .goto 1456,76.21,27.6
    .turnin -31 >>Entrega Forma acuática - |cMC_FRIENDLY_Turak Runatótem|r
step << Tauren Druid/Skyborne Druid
    .se zone,1638
    >>|cffffd100De vuelta al Cruce|r
    >>Entrena con Turak Runatótem. Boticaria Zamah, en {area:2197=Pools of Vision}, bajo {area:1640=Spirit Rise}, recoge la toxina de Lydon si la llevas. Antes de seguir volando, Tah Pezuña Invernal y Zangen Pezuñapétrea, a poca distancia al este del maestro de jinetes del viento, te dan dos misiones que se completan por el camino en las siguientes guías; luego vuela a El Cruce, donde empieza la siguiente guía.
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Entrena tus hechizos de clase
    .goto 1456,23.1,20.97
    .turnin -1067 >>Entrega Vuelve a Cima del Trueno - |cMC_FRIENDLY_Boticaria Zamah|r
    .goto 1456,23.1,20.97
    .accept 1086 >>Acepta El minipuerto - |cMC_FRIENDLY_Boticaria Zamah|r |cff9a9a9a(Boticaria Zamah: Niebla tóxica, para {area:461=Windshear Crag} en la siguiente guía)|r
    .req nivel=13;pre=1067
    .goto 1456,53.76,47.35
    .accept 97538 >>Acepta Pigmentos para pinturas - |cMC_FRIENDLY_Tah Pezuña Invernal|r |cff9a9a9a(Tah Pezuña Invernal: Pigmentos para pinturas, la hierba lóbrega de {area:464=Mirkfallon Lake}, junto a Roca del Sol)|r
    .req nivel=20
    .fly Crossroads, >>Vuela a Crossroads
step
    .se !turnedin,31
    >>|cffffd100Zepelín a {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    .se !turnedin,31
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,45.3,63.7,20
step << Hunter/Shaman
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Entrena antes de seguir volando: la siguiente guía sale volando desde aquí.
    .goto 1454,38.68,36.64 << Shaman
    .goto 1454,66.91,19.95 << Hunter
    .trainer >>Entrena tus hechizos de clase
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    >>Vuela a {area:1638=Thunder Bluff} (sin su ruta de vuelo, la flecha pasa por {area:378=Camp Taurajo} y {zone:1412=Mulgore}): dos de sus ancianos dan misiones que se hacen en los recorridos de esta guía y de la siguiente, y Boticaria Zamah recibe la toxina de Lydon.
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step
    .se onquest,1067
    >>|cffffd100Boticaria Zamah|r
    >>Boticaria Zamah está en {area:2197=Pools of Vision}, las cuevas bajo {area:1640=Spirit Rise}, al oeste de Tal.
    .goto 1456,22.94,20.88
    .turnin -1067 >>Entrega Vuelve a Cima del Trueno - |cMC_FRIENDLY_Boticaria Zamah|r
    .goto 1456,22.8,20.97
    .accept 1086 >>Acepta El minipuerto - |cMC_FRIENDLY_Boticaria Zamah|r |cff9a9a9a(Boticaria Zamah: Niebla tóxica se usa en Ventura y Cía. Copter Pad de {area:461=Windshear Crag}, en la visita a Risco Cortaviento de esta guía)|r
    .req nivel=13;pre=1067
step
    .se turnedin,1067
    .se available,1086,13,1067,,
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Boticaria Zamah|r
    >>La toxina ya está con Boticaria Zamah: acepta El minipuerto de ella en {area:2197=Pools of Vision}, bajo {area:1640=Spirit Rise}.
    .goto 1456,22.8,20.97
    .accept 1086 >>Acepta El minipuerto - |cMC_FRIENDLY_Boticaria Zamah|r |cff9a9a9a(Boticaria Zamah: Niebla tóxica se usa en Ventura y Cía. Copter Pad de {area:461=Windshear Crag}, en la visita a Risco Cortaviento de esta guía)|r
    .req nivel=13;pre=1067
step
    .se !onquest,97538
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Tal, el maestro de jinetes del viento, está en la meseta central: consigue su ruta de vuelo si no la tienes. Tah Pezuña Invernal y Zangen Pezuñapétrea están a poca distancia al este de él.
    .goto 1456,46.55,49.67
    .fp Thunder Bluff,22 >>Aprende la ruta de vuelo: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
    .goto 1456,53.73,47.68
    .accept 97538 >>Acepta Pigmentos para pinturas - |cMC_FRIENDLY_Tah Pezuña Invernal|r |cff9a9a9a(Tah Pezuña Invernal: Hierbaoscura crece en {area:464=Mirkfallon Lake}, junto a Roca del Sol)|r
    .req nivel=20
step
    .pular camp-taurajo,!onquest,868+959+1094+1491+1536+6401
    >>|cffffd100Vuela a {area:378=Camp Taurajo}|r
    >>Vuela a {area:378=Camp Taurajo}: Tal, en la meseta central de {zone:1456=Thunder Bluff}, o el maestro de jinetes del viento de El Cruce si empiezas esta guía allí.
    .fly Camp Taurajo,378 >>Vuela a {area:378=Camp Taurajo}
step
    #label camp-taurajo
    >>|cffffd100{area:378=Camp Taurajo}|r
    >>El vuelo aterriza junto al maestro de jinetes del viento de {area:378=Camp Taurajo}. Tatternack Forjacero está en el borde norte del campamento, Jorn Vidente del Cielo y Quebrantadientes (en la jaula) en el centro.
    .goto 1413,45.06,57.68
    .accept 893 >>Acepta Una selección de armas - |cMC_FRIENDLY_Tatternack Forjacero|r |cff9a9a9a(Tatternack Forjacero, en el borde norte del campamento)|r
    .req nivel=17
    .goto 1413,44.78,59.14
    .accept 874 >>Acepta Mahren Visioceleste - |cMC_FRIENDLY_Jorn Vidente del Cielo|r
    .req nivel=9;pre=913
    .goto 1413,44.51,59.25
    .accept 879 >>Acepta Traidores - |cMC_FRIENDLY_Quebrantadientes|r |cff9a9a9a(Quebrantadientes, en la jaula)|r
    .req nivel=17;pre=5052
    .goto 1413,45.52,58.98
    .home 378 >>Fija tu Piedra de hogar: {area:378=Camp Taurajo}
step
    .se group
    >>|cffffd100Bruto Logmar|r
    >>Bruto Logmar está junto al maestro de vuelo. Su Saqueador indignado (23) es élite: se recomienda agruparse; los dos soldados invasores no lo son.
    .goto 1413,44.58,59.22
    .accept 97250 >>Acepta Culpa incorrecta, corregida - |cMC_FRIENDLY_Bruto Logmar|r |cff9a9a9a(Bruto Logmar: los soldados y el campamento del saqueador están justo al este de Gann Aguja de Piedra, de camino al sur)|r
    .req nivel=18
step
    >>|cffffd100{area:390=Field of Giants}|r
    >>Al sur de Campamento Taurajo, en el camino hacia Gann Aguja de Piedra, los Montículos de silítidos salpican {area:390=Field of Giants}; los huevos están en ellos, y los Enjambristas silítidos salen a defenderlos. Cuidado: los Enjambristas silítidos de la zona liberan muchos enemigos diminutos que interrumpen hechizos; los escudos de daño como Espinas los matan de un golpe.
    .goto 1413,42.45,69.72,8,0
    .goto 1413,42.6,69.98,8,0
    .goto 1413,42.66,71.29,8,0
    .goto 1413,42.87,71.07,8,0
    .goto 1413,42.88,70.12,8,0
    .goto 1413,42.91,71.5,8,0
    .goto 1413,42.92,69.55,8,0
    .goto 1413,43.05,71.78,8,0
    .complete -868,1 >>Recoge |cMC_LOOT_Huevo de silítido|r (Montículo de silítidos)
step << Shaman
    .se onquest,1536
    >>|cffffd100{zone:1413=The Barrens}|r
    .goto 1413,43.4,77.4,20
step << Shaman
    .se complete,1536
    >>|cffffd100Salmuera|r
    >>La choza de Salmuera está en la cresta sobre el abrevadero de los jabaespines, al sur de {area:378=Camp Taurajo}, de camino a {area:359=Bael Modan}.
    .goto 1413,43.41,77.46
    .turnin -1536 >>Entrega La llamada del agua - |cMC_FRIENDLY_Salmuera|r
step << Shaman
    >>|cffffd100Salmuera|r
    .goto 1413,43.41,77.46
    .accept 1534 >>Acepta La llamada del agua - |cMC_FRIENDLY_Salmuera|r |cff9a9a9a(Salmuera: el odre azul se llena en {zone:1440=Ashenvale}, en la siguiente guía)|r
    .req nivel=20;pre=1536
step
    >>|cffffd100Gann Aguja de Piedra|r
    >>Gann Aguja de Piedra recorre el camino al sur hacia {area:359=Bael Modan}, entre más o menos 46,75 y 46,81: si no está donde marca la flecha, sigue el camino hasta encontrarlo. Sulhasa está sentada en lo alto del árbol justo al este del camino, en 47.9,77.5.
    .goto 1413,45.75,78.07
    .accept 843 >>Acepta La reclamación de Gann - |cMC_FRIENDLY_Gann Aguja de Piedra|r |cff9a9a9a(Gann Aguja de Piedra da vueltas por {area:1701=Blackthorn Ridge}: búscalo dentro del círculo del mapa)|r
    .req nivel=17
    .goto 1413,47.8,77.6
    .accept 98093 >>Acepta Un campo que despejar - |cMC_FRIENDLY_Sulhasa|r |cff9a9a9a(Sulhasa, arriba en el árbol justo al este de Gann Aguja de Piedra)|r
    .req nivel=18
step
    .se group
    >>|cffffd100Culpa incorrecta, corregida|r
    >>A pocos pasos al este del árbol de Sulhasa, un pequeño campamento: dos soldados invasores y Saqueador indignado para Logmar. Saqueador indignado es élite: se recomienda agruparse.
    .goto 1413,48.8,77
    .complete -97250,1 >>Mata |cMC_ENEMY_Soldado invasor|r
    .goto 1413,48.8,77
    .complete -97250,2 >>Mata |cMC_ENEMY_Saqueador indignado|r
step
    >>|cffffd100{area:359=Bael Modan}|r
    >>Al sur de Gann, los enanos Bael'dun excavan en {area:359=Bael Modan}. Excavadores y Supervisores trabajan en el foso; Prospector Khazgorm (26) lleva el diario: atráelo solo. Cuidado: los Excavadores (nivel 21-22) y los Supervisores (nivel 22-23) huyen a pedir ayuda cuando bajan al 15 % de salud, así que pueden unirse más enanos al combate.
    .goto 1413,47.3,84.3,40,0
    .goto 1413,47.2,85.6,40,0
    .goto 1413,48,85,15,0
    .goto 1413,48.1,86.1,23,0
    .complete -843,1 >>Mata |cMC_ENEMY_Excavador de Bael'dun|r
    .goto 1413,47.6,84.6,27,0
    .goto 1413,47.4,85.5,15,0
    .goto 1413,48.1,85.9,15,0
    .complete -843,2 >>Mata |cMC_ENEMY_Supervisor de Bael'dun|r |cff9a9a9a(Supervisor de Bael'dun da vueltas por {area:359=Bael Modan}: búscalo dentro del círculo del mapa)|r
    .goto 1413,47.6,85.5,37,0
    .goto 1413,48.3,86.2,15,0
    .complete -843,3 >>Recoge |cMC_LOOT_Diario de Khazgorm|r (Prospector Khazgorm)
step
    >>|cffffd100{area:1701=Blackthorn Ridge}|r
    >>Al oeste de Gann, los Crines de Acero ocupan {area:1701=Blackthorn Ridge}. Kuz está en el lado este, Nak al sur y Lok Aterraorcos en el extremo oeste. Lok (25) y los Frenéticos bélicos (24-25) te sacan unos niveles; Hagg Taurruina, un élite raro, a veces recorre la cresta: déjalo.
    .goto 1413,43.75,83.26
    .complete -879,2 >>Recoge |cMC_LOOT_Calavera de Nak|r (Nak)
    .goto 1413,43.2,82.9,40,0
    .goto 1413,41.9,81.9,40,0
    .goto 1413,42.4,78.7,34,0
    .goto 1413,41,80.6,40,0
    .goto 1413,41.3,78.9,25,0
    .complete -893,2 >>Recoge |cMC_LOOT_Varita Crines de Acero carbonizada|r (Vidente Crines de Acero)
    .goto 1413,41.9,81.7,36,0
    .goto 1413,42,80.8,25,0
    .goto 1413,40.8,81.1,25,0
    .goto 1413,41.5,79,40,0
    .complete -893,3 >>Recoge |cMC_LOOT_Escudo de guerra Crines de Acero|r (Frenético bélico Crines de Acero)
    .goto 1413,40.15,80.54
    .complete -879,3 >>Recoge |cMC_LOOT_Calavera de Lok|r (Lok Aterraorcos)
    .goto 1413,42.7,81.5,40,0
    .goto 1413,43.1,82.9,40,0
    .goto 1413,44,80.5,36,0
    .goto 1413,44,82.2,31,0
    .goto 1413,41.9,79,18,0
    .goto 1413,44,83.5,40,0
    .goto 1413,44.7,81.2,15,0
    .goto 1413,45.4,80.1,15,0
    .complete -893,1 >>Recoge |cMC_LOOT_Puñal Crines de Acero|r (Acechador Crines de Acero, Abrecaminos Crines de Acero)
    .goto 1413,45.12,80.07
    .complete -879,1 >>Recoge |cMC_LOOT_Calavera de Kuz|r (Kuz)
step
    >>|cffffd100Un campo que despejar|r
    >>De regreso al este hacia Gann Aguja de Piedra: los acechadores Dentecenado y los lagartos Tormentero recorren la llanura entre la cresta y su campamento. Cuidado: a veces hay tenientes qiraji (28, élite) en esa llanura: mantente bien lejos de ellos.
    .goto 1413,45.3,77.7,40,0
    .goto 1413,44.2,76.6,40,0
    .goto 1413,44.4,74.8,40,0
    .goto 1413,45.5,75.3,40,0
    .goto 1413,47.1,77.4,40,0
    .goto 1413,46.7,79.9,40,0
    .goto 1413,46.8,81.3,40,0
    .goto 1413,48.3,81,40,0
    .complete -98093,1 >>Mata |cMC_ENEMY_Acechador Dentecenado|r |cff9a9a9a(Acechador Dentecenado da vueltas por {area:1156=Southern Barrens}: búscalo dentro del círculo del mapa)|r
    .goto 1413,44.5,78.9,40,0
    .goto 1413,45.18,77.59,40,0
    .goto 1413,46.6,77.3,40,0
    .goto 1413,46.5,79.5,40,0
    .goto 1413,47.9,80.9,40,0
    .goto 1413,49.3,79.3,40,0
    .goto 1413,50.1,80.4,40,0
    .goto 1413,50.4,76.5,40,0
    .complete -98093,2 >>Mata |cMC_ENEMY_Tormentero|r
step
    >>|cffffd100Gann Aguja de Piedra|r
    .goto 1413,45.83,78.7
    .turnin -843 >>Entrega La reclamación de Gann - |cMC_FRIENDLY_Gann Aguja de Piedra|r
    .goto 1413,45.83,78.7
    .accept 846 >>Acepta La venganza de Gann - |cMC_FRIENDLY_Gann Aguja de Piedra|r
    .req nivel=17;pre=843
    .goto 1413,47.8,77.6
    .turnin -98093 >>Entrega Un campo que despejar - |cMC_FRIENDLY_Sulhasa|r
step
    >>|cffffd100Fortaleza Bael'dun|r
    >>Los soldados, fusileros y oficiales Bael'dun custodian la fortaleza del lado este de la excavación; los tres objetos los sueltan ellos. General Trenzado (30) y sus oficiales están en el piso de abajo: encárgate de los soldados y fusileros de los niveles de arriba y mantente lejos de él. Cuidado: los fusileros (nivel 24-25) disparan de 5 a 30 m, así que los cercanos pueden sumarse a una pelea a distancia.
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,1 >>Recoge |cMC_LOOT_Nitroglicerina|r (Soldado Bael'dun, Oficial Bael'Dun, Lord Cyrik Forjanegra)
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,2 >>Recoge |cMC_LOOT_Pulpa de madera|r (Soldado Bael'dun, Fusilero Bael'dun, Lord Cyrik Forjanegra)
    .goto 1413,48.8,84.3,40,0
    .goto 1413,49.5,84,31,0
    .complete -846,3 >>Recoge |cMC_LOOT_Nitrato sódico|r (Soldado Bael'dun, Oficial Bael'Dun, Lord Cyrik Forjanegra)
step
    >>|cffffd100Gann Aguja de Piedra|r
    .goto 1413,46.09,81.28
    .turnin -846 >>Entrega La venganza de Gann - |cMC_FRIENDLY_Gann Aguja de Piedra|r
    .goto 1413,46.09,81.28
    .accept 849 >>Acepta La venganza de Gann - |cMC_FRIENDLY_Gann Aguja de Piedra|r
    .req nivel=17;pre=846
step
    >>|cffffd100La máquina voladora|r
    >>La máquina voladora de los enanos está en su plataforma dentro de la excavación. Usa en ella Palo explosivo de Gann que te dio Gann Aguja de Piedra.
    .goto 1413,46.97,85.63
    .complete -849,1 >>Interactúa con |cMC_PICK_Máquina voladora de Bael Modan|r
step
    >>|cffffd100Gann Aguja de Piedra|r
    .goto 1413,46.09,81.28
    .turnin -849 >>Entrega La venganza de Gann - |cMC_FRIENDLY_Gann Aguja de Piedra|r
step
    >>|cffffd100A {area:378=Camp Taurajo}|r
    >>Al norte por el camino hasta {area:378=Camp Taurajo}: tu piedra de hogar te lleva allí si está lista.
    .goto 1413,45.6,59,20
step
    >>|cffffd100{area:378=Camp Taurajo}|r
    .goto 1413,44.51,59.25
    .turnin -879 >>Entrega Traidores - |cMC_FRIENDLY_Quebrantadientes|r
    .goto 1413,44.51,59.25
    .accept 906 >>Acepta Traidores - |cMC_FRIENDLY_Quebrantadientes|r
    .req nivel=17;pre=879
    .goto 1413,44.78,59.14
    .turnin -885 >>Entrega Washte Pawne - |cMC_FRIENDLY_Jorn Vidente del Cielo|r
    .req pronta=1
    .goto 1413,45.06,58.99
    .vendor >>Vende la basura
    .goto 1413,45.06,57.68
    .turnin -893 >>Entrega Una selección de armas - |cMC_FRIENDLY_Tatternack Forjacero|r
step
    .se group
    >>|cffffd100Bruto Logmar|r
    .goto 1413,44.58,59.22
    .turnin -97250 >>Entrega Culpa incorrecta, corregida - |cMC_FRIENDLY_Bruto Logmar|r
step
    >>|cffffd100Vuela al Cruce|r
    .fly Crossroads, >>Vuela a Crossroads
step
    >>|cffffd100{area:380=The Crossroads}|r
    .goto 1413,51.47,30.83
    .turnin -906 >>Entrega Traidores - |cMC_FRIENDLY_Thork|r
    .goto 1413,51.03,29.57
    .turnin -868 >>Entrega ¡A cazar huevos! - |cMC_FRIENDLY_Korran|r
step
    .se onquest,1094+874+873
    >>|cffffd100Vuela a {area:392=Ratchet}|r
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
step
    .se onquest,1094
    >>|cffffd100Petardol|r
    >>Petardol está junto al maestro de vuelo donde aterrizas. Sus nuevas órdenes vuelven a Ziz Fizziks en {area:1076=Webwinder Path}, más adelante en esta guía.
    .goto 1413,62.94,37.2
    .turnin -1094 >>Entrega Más instrucciones - |cMC_FRIENDLY_Petardol|r
    .goto 1413,62.94,37.2
    .accept 1095 >>Acepta Más instrucciones - |cMC_FRIENDLY_Petardol|r |cff9a9a9a(Petardol: para Ziz Fizziks, subiendo por {area:1076=Webwinder Path})|r
    .req nivel=16;pre=1094
step
    .se turnedin,1094
    .se available,1095,16,1094,,
    >>|cffffd100Petardol|r
    >>Petardol está junto al maestro de vuelo. Sus nuevas órdenes vuelven a Ziz Fizziks en {area:1076=Webwinder Path}, más adelante en esta guía.
    .goto 1413,62.94,37.2
    .accept 1095 >>Acepta Más instrucciones - |cMC_FRIENDLY_Petardol|r |cff9a9a9a(Petardol: para Ziz Fizziks, subiendo por {area:1076=Webwinder Path})|r
    .req nivel=16;pre=1094
step
    >>|cffffd100{area:391=Merchant Coast}|r
    >>Mahren Visioceleste acampa en la orilla, justo al norte del maestro de vuelo de {area:392=Ratchet}.
    .goto 1413,65.8,43.81
    .turnin -874 >>Entrega Mahren Visioceleste - |cMC_FRIENDLY_Mahren Videncielo|r
    .goto 1413,65.8,43.81
    .accept 873 >>Acepta Isha Awak - |cMC_FRIENDLY_Mahren Videncielo|r
    .req nivel=10;pre=874
step
    >>|cffffd100Isha Awak|r
    >>Isha Awak, un gran trillanodonte, nada en las aguas poco profundas de {area:391=Merchant Coast}, al este de Mahren Videncielo.
    .goto 1413,65.5,47.2,15,0
    .goto 1413,64.27,50.54,25,0
    .goto 1413,63.6,53.9,15,0
    .complete -873,1 >>Recoge |cMC_LOOT_Corazón de Isha Awak|r (Isha Awak)
step
    >>|cffffd100{area:401=The Tidus Stair}|r
    .goto 1413,65.8,43.81
    .turnin -873 >>Entrega Isha Awak - |cMC_FRIENDLY_Mahren Videncielo|r
step
    .se turnedin,1062
    >>|cffffd100Seereth Rompepedras|r
    >>Sigue el camino al oeste pasando los búnkeres de Regthar: Seereth Rompepedras acampa junto a él, en el límite de Sierra Espolón.
    .goto 1413,35.23,27.84
    .accept 1068 >>Acepta Las sierras XT:4 y XT:9 - |cMC_FRIENDLY_Seereth Rompepedras|r |cff9a9a9a(Seereth Rompepedras: XT:9 y XT:4 deambulan al este de Ziz Fizziks, de bajada desde Roca del Sol)|r
    .req nivel=13;pre=1062
step
    >>|cffffd100El camino al oeste|r
    .goto 1413,35.3,27.9,20
step
    >>|cffffd100{area:2539=Malaka'jin}|r
    >>Sigue el camino más al oeste pasando el campamento de Seereth Rompepedras hasta Sierra Espolón: Médico brujo Jin'Zil espera bajo tierra en {area:2539=Malaka'jin}, al pie de {area:1076=Webwinder Path}.
    .goto 1442,74.48,97.81
    .accept 1058 >>Acepta Magia del bosque de Jin'Zil - |cMC_FRIENDLY_Médico brujo Jin'Zil|r |cff9a9a9a(Médico brujo Jin'Zil, bajo tierra)|r
    .req nivel=20
step
    .se onquest,1095
    >>|cffffd100Ziz Fizziks|r
    >>Sube por {area:1076=Webwinder Path} hasta la choza de Ziz Fizziks, donde el camino se bifurca al este hacia {area:461=Windshear Crag}: las órdenes de Petardol son para él.
    .goto 1442,58.94,62.61
    .turnin -1095 >>Entrega Más instrucciones - |cMC_FRIENDLY_Ziz Fizziks|r
    .goto 1442,58.94,62.61
    .accept 1096 >>Acepta Gerenzo Silbillave - |cMC_FRIENDLY_Ziz Fizziks|r |cff9a9a9a(Ziz Fizziks: Gerenzo Silbillave, en lo alto de la torre de Ventura y Cía. en {area:461=Windshear Crag})|r
    .req nivel=16;pre=1095
    >>Guarda Gerenzo Silbillave (27) y los robots de Seereth Rompepedras: {area:461=Windshear Crag} se hace en un solo viaje de bajada desde Roca del Sol.
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    >>Sigue subiendo por {area:1076=Webwinder Path} desde la choza de Ziz Fizziks hasta {area:460=Sun Rock Retreat}.
    .goto 1442,47.4,64.19
    .accept 6562 >>Acepta Problemas en las profundidades - |cMC_FRIENDLY_Tsunaman|r |cff9a9a9a(Tsunaman: Je'neu Sancrea en Zoram'gar, en la siguiente guía)|r
    .req nivel=17;fechada=6563
    .goto 1442,47.4,64.19
    .accept 6393 >>Acepta Guerra elemental - |cMC_FRIENDLY_Tsunaman|r
    .req nivel=19
    .goto 1442,47.1,61.11
    .accept 5881 >>Acepta La sustitución - |cMC_FRIENDLY_Ligaterra Maggram|r |cff9a9a9a(Ligaterra Maggram: Grish está en {area:1718=Great Lift}, en el camino de la siguiente guía hacia {zone:1441=Thousand Needles})|r
    .req nivel=23
    .goto 1442,47.1,61.11
    .accept 86576 >>Acepta Los dijes Furia sangrienta - |cMC_FRIENDLY_Ligaterra Maggram|r |cff9a9a9a(Ligaterra Maggram: Piedrasoles relumbrantes de las arpías Furia Sangrienta)|r
    .req nivel=18
    .goto 1442,47.1,61.11
    .accept 6282 >>Acepta La ameneza de la arpías - |cMC_FRIENDLY_Ligaterra Maggram|r
    .req nivel=18
    .goto 1442,47.38,58.42
    .accept 6301 >>Acepta El ciclo del renacimiento - |cMC_FRIENDLY_Tammra Campovento|r
    .req nivel=17
    .goto 1442,45.91,60.34
    .accept 1087 >>Acepta El legado de Cenario - |cMC_FRIENDLY_Braelyn Manofuego|r |cff9a9a9a(Braelyn Manofuego, fuera de la puerta)|r
    .req nivel=20
    .goto 1442,45.03,59.79
    .fp Sun Rock Retreat,29 >>Aprende la ruta de vuelo: {area:460=Sun Rock Retreat}
    .goto 1442,45.25,59.14
    .vendor >>Vende la basura
step
    .se onquest,6401
    >>|cffffd100Tammra Campovento|r
    >>Tammra Campovento está junto a la hoguera dentro del Refugio Roca del Sol: la noticia de Makaba de que Kaya está viva es para ella.
    .goto 1442,47.38,58.42
    .turnin -6401 >>Entrega Kaya está viva - |cMC_FRIENDLY_Tammra Campovento|r
step
    >>|cffffd100Semillas de Gaia|r
    >>Las Semillas de Gaia están en la hierba alrededor de la orilla sur de {area:464=Mirkfallon Lake}, al norte de Roca del Sol. Cuidado: los alaorgullo alrededor del lago pueden atacar en grupo vinculado.
    .goto 1442,45.74,43.08,8,0
    .goto 1442,45.91,40.68,8,0
    .goto 1442,46.25,39.45,8,0
    .goto 1442,46.58,37.52,8,0
    .goto 1442,47.9,44.29,8,0
    .goto 1442,47.97,39.65,8,0
    .goto 1442,48.33,35.96,8,0
    .goto 1442,48.84,43.81,8,0
    .complete -6301,1 >>Recoge |cMC_LOOT_Semilla de Gaia|r (Semilla de Gaia)
step
    >>|cffffd100{zone:1442=Stonetalon Mountains}: mata a estos según te los encuentres|r
    >>Sigue el camino al norte hacia {area:467=Stonetalon Peak}. Los Antlered Coursers pastan por el camino; las Bestias de savia, los Corredores Crepusculares y los Dragones clarividentes recorren los bosques bajo el pico, y los druidas Cenarion ocupan la arboleda de allí.
    .goto 1442,46.8,38.2,40,0
    .goto 1442,47.1,31.6,40,0
    .goto 1442,46.7,27.4,40,0
    .goto 1442,44.8,23.7,40,0
    .goto 1442,45.5,21,40,0
    .goto 1442,40.1,15.3,40,0
    .goto 1442,40.3,11.1,40,0
    .goto 1442,39.5,8.3,40,0
    .complete -1058,3 >>Recoge |cMC_LOOT_Ojo de corcel|r (Antlered Maledictor, Gran potro)
    .goto 1442,36.8,19.5,40,0
    .goto 1442,38.2,15.4,40,0
    .goto 1442,33.9,17.5,40,0
    .goto 1442,40,12.5,40,0
    .goto 1442,38.1,10.1,40,0
    .complete -1058,1 >>Recoge |cMC_LOOT_Salvia de Espolón|r (Bestia de savia)
    .goto 1442,39.6,17.7,40,0
    .goto 1442,39.64,14.03,40,0
    .goto 1442,33.9,9,40,0
    .goto 1442,32,11,40,0
    .complete -1058,2 >>Recoge |cMC_LOOT_Mostacho del Crepúsculo|r (Corredor Crepuscular)
    .goto 1442,33.13,13.21,8,0
    .goto 1442,37.41,20.93,8,0
    .goto 1442,39.77,13.76,8,0
    .complete -1058,4 >>Recoge |cMC_LOOT_Escama de dragón Fey|r (Dragón clarividente, Dragón vidente Wily)
    .goto 1442,38.3,13.3,15,0
    .goto 1442,36.5,13.1,15,0
    .goto 1442,36.7,15.6,15,0
    .goto 1442,35.3,11.6,19,0
    .complete -1087,2 >>Mata |cMC_ENEMY_Hija de Cenario|r
    .goto 1442,37.6,12.3,40,0
    .goto 1442,35.6,12.9,17,0
    .complete -1087,1 >>Mata |cMC_ENEMY_Hijo de Cenarius|r
    .goto 1442,36.5,14.8,28,0
    .goto 1442,36.4,11.9,15,0
    .goto 1442,34.7,12.4,15,0
    .complete -1087,3 >>Mata |cMC_ENEMY_Botánico Cenarion|r
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    .goto 1442,47.38,58.42
    .turnin -6301 >>Entrega El ciclo del renacimiento - |cMC_FRIENDLY_Tammra Campovento|r
    .goto 1442,47.38,58.42
    .accept 6381 >>Acepta Nueva vida - |cMC_FRIENDLY_Tammra Campovento|r
    .req nivel=17;pre=6301
    .goto 1442,45.91,60.34
    .turnin -1087 >>Entrega El legado de Cenario - |cMC_FRIENDLY_Braelyn Manofuego|r
    >>La siguiente misión de Braelyn Manofuego, Ordanus, está en el lado de la Alianza de {zone:1440=Ashenvale}. Sáltatela.
step
    >>|cffffd100{area:465=The Charred Vale}: mátalos según te los encuentres|r
    >>Al suroeste del Refugio Roca del Sol está {area:465=The Charred Vale}, quemada. Planta las Semillas de Gaia en los túmulos de tierra del fondo del valle; los elementales de fuego sueltan Incendritas. Las arpías Furia Sangrienta y las emboscadoras anidan en el lado norte; las destripadoras y las plumabribonas, al sur.
    .goto 1442,37,60.6,22,0
    .goto 1442,34.7,63.3,40,0
    .goto 1442,29.4,65.6,40,0
    .goto 1442,31.7,73.3,40,0
    .goto 1442,35.9,72.9,40,0
    .goto 1442,36.98,49.78,40,0
    .complete -6393,1 >>Recoge |cMC_LOOT_Incendritas|r (Pícaro espíritu flameante, Devastador ardiente, Destructor ardiente)
    .goto 1442,35,62.8,40,0
    .goto 1442,37.3,65.7,40,0
    .goto 1442,32.6,64.9,40,0
    .goto 1442,36.2,67.4,40,0
    .goto 1442,32.7,60.2,40,0
    .goto 1442,35.1,68.4,40,0
    .goto 1442,36.9,69.4,40,0
    .goto 1442,35,70.3,40,0
    .complete -86576,1 >>Recoge |cMC_LOOT_Piedrasol relumbrante|r (Clamavientos Furia Sangrienta, Bruja de la Tormenta Furia Sangrienta, Arpía Furia Sangrienta) |cff9a9a9a(Piedrasol relumbrante, de cualquier arpía Furia Sangrienta)|r
    .goto 1442,34.9,62,40,0
    .goto 1442,32.1,65.1,40,0
    .goto 1442,31.7,59.8,40,0
    .complete -6282,1 >>Mata |cMC_ENEMY_Arpía Furia Sangrienta|r
    .goto 1442,27.82,64.7,8,0
    .goto 1442,29.06,68.86,8,0
    .goto 1442,29.13,63.74,8,0
    .goto 1442,29.62,71.34,8,0
    .goto 1442,30.06,68.36,8,0
    .goto 1442,30.11,62.51,8,0
    .goto 1442,30.2,67.61,8,0
    .goto 1442,30.45,73.78,8,0
    .complete -6381,1 >>Interactúa con |cMC_PICK_Túmulo de Gaia|r |cff9a9a9a(Túmulos de Gaia)|r
    .goto 1442,35.2,67.4,33,0
    .goto 1442,36.8,67.7,15,0
    .goto 1442,35,69.9,32,0
    .goto 1442,29.8,69.3,40,0
    .complete -6282,4 >>Mata |cMC_ENEMY_Malapluma Furia Sangrienta|r
    .goto 1442,35.71,68.72,40,0
    .goto 1442,30.1,68.6,40,0
    .goto 1442,27.8,70.1,40,0
    .complete -6282,3 >>Mata |cMC_ENEMY_Destripadora Furia Sangrienta|r
    .goto 1442,35.4,63.8,20,0
    .goto 1442,30.8,65.3,15,0
    .goto 1442,31.6,59.5,40,0
    .goto 1442,30.1,61.9,40,0
    .complete -6282,2 >>Mata |cMC_ENEMY_Emboscadora Furia Sangrienta|r
step
    >>|cffffd100{area:460=Sun Rock Retreat}|r
    .goto 1442,47.38,58.42
    .turnin -6381 >>Entrega Nueva vida - |cMC_FRIENDLY_Tammra Campovento|r
    .goto 1442,47.41,61.04
    .turnin -6282 >>Entrega La ameneza de la arpías - |cMC_FRIENDLY_Ligaterra Maggram|r
    .goto 1442,47.11,64.07
    .turnin -86576 >>Entrega Los dijes Furia sangrienta - |cMC_FRIENDLY_Mor'rogal|r
    .goto 1442,47.12,64.3
    .turnin -6393 >>Entrega Guerra elemental - |cMC_FRIENDLY_Tsunaman|r
step
    .se onquest,1068
    >>|cffffd100Las sierras XT:4 y XT:9|r
    >>Vuelve a bajar por {area:1076=Webwinder Path} hasta la choza de Ziz Fizziks y luego ve al este por el camino hacia {area:461=Windshear Crag}: XT:9 patrulla el camino justo al este del cruce, y XT:4, las laderas más al noreste bajo el risco. Ambos son robots machacadores solitarios; deambulan, así que sigue el camino hasta encontrarlos.
    .goto 1442,64.09,56.62
    .complete -1068,2 >>Mata |cMC_ENEMY_XT:9|r
    .goto 1442,67.2,46.69
    .complete -1068,1 >>Mata |cMC_ENEMY_XT:4|r
step
    .se onquest,1096
    >>|cffffd100Gerenzo Silbillave|r
    >>Sigue al este hasta {area:461=Windshear Crag}, más allá de donde deambula XT:4: Gerenzo Silbillave (27) está en lo alto de la torre de Ventura y Cía. Acaba con los de Ventura y Cía. mientras subes. Su Brazo mecánico es para Ziz.
    .goto 1442,64.5,40.3,15,0
    .goto 1442,63,39.9,20,0
    .complete -1096,1 >>Recoge |cMC_LOOT_Brazo mecánico de Gerenzo|r (Gerenzo Silbillave) |cff9a9a9a(Brazo mecánico de Gerenzo, de Gerenzo Silbillave)|r
step
    .se complete,1096
    >>|cffffd100Ziz Fizziks|r
    >>Vuelve al oeste hasta la choza de Ziz Fizziks, bajando hacia {area:2539=Malaka'jin}.
    .goto 1442,58.94,62.61
    .turnin -1096 >>Entrega Gerenzo Silbillave - |cMC_FRIENDLY_Ziz Fizziks|r
step
    >>|cffffd100{area:2539=Malaka'jin}|r
    >>Sigue bajando por {area:1076=Webwinder Path} hasta {area:2539=Malaka'jin}.
    .goto 1442,74.48,97.81
    .turnin -1058 >>Entrega Magia del bosque de Jin'Zil - |cMC_FRIENDLY_Médico brujo Jin'Zil|r
step
    .se complete,1068
    >>|cffffd100Seereth Rompepedras|r
    >>Al este por el camino desde {area:2539=Malaka'jin} hasta el campamento de Seereth Rompepedras.
    .goto 1413,35.23,27.84
    .turnin -1068 >>Entrega Las sierras XT:4 y XT:9 - |cMC_FRIENDLY_Seereth Rompepedras|r
    >>La siguiente guía vuela a {area:2897=Zoram'gar Outpost}: usa la piedra de hogar para ir a {area:378=Camp Taurajo} si está lista, o sigue a pie al este hasta el maestro de vuelo del Cruce.
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/07-ashenvale
#levels 27-29
#name 27-29 {zone:1440=Ashenvale} & {zone:1441=Thousand Needles}
#group Magrão Community
#next P:horde/30-40/01-hillsbrad-foothills

step
    >>|cffffd100Vuela a {area:2897=Zoram'gar Outpost}|r
    >>Al este por el camino desde el campamento de Seereth hasta el maestro de jinetes del viento del Cruce, y vuela a {area:2897=Zoram'gar Outpost}. Si tu piedra de hogar está lista, úsala para ir a {area:378=Camp Taurajo} y vuela desde allí.
    .fly Zoram'gar Outpost,2897 >>Vuela a {area:2897=Zoram'gar Outpost}
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Je'neu Sancrea, Karang Amakkar y Mitsuwa están en el puesto.
    .goto 1440,11.52,34.3
    .turnin -6562 >>Entrega Problemas en las profundidades - |cMC_FRIENDLY_Je'neu Sancrea|r
    .goto 1440,11.52,34.3
    .accept 6563 >>Acepta La esencia de Aku'Mai - |cMC_FRIENDLY_Je'neu Sancrea|r
    .req nivel=17
    .goto 1440,11.83,34.48
    .accept 216 >>Acepta Entre una roca y un Piel de Cardo - |cMC_FRIENDLY_Karang Amakkar|r
    .req nivel=21
    .goto 1440,11.63,34.9
    .accept 6462 >>Acepta Los talismanes trols - |cMC_FRIENDLY_Mitsuwa|r |cff9a9a9a(Mitsuwa: los amuletos trol están en el Bastión Cardopelo, al este del puesto)|r
    .req nivel=19
step
    >>|cffffd100Ruinas de {area:2797=Blackfathom Deeps}|r
    >>El camino a los zafiros pasa por las ruinas sumergidas del extremo norte de la playa: baja las escaleras hasta el foso.
    .goto 1440,14.5,14.2,20
step
    >>|cffffd100Zafiros de Aku'Mai|r
    >>Los zafiros son cristales azules en las paredes de los túneles que llevan al portal de {area:2797=Blackfathom Deeps}, bajo tierra y fuera de la mazmorra: bucea desde el foso, por debajo del muro, hasta la cueva. Los sátiros y nagas de los túneles son élite: se recomienda ir en grupo. Los cristales reaparecen rápido, así que no hace falta adentrarse mucho.
    .goto 1440,12.9,13.22,8,0
    .goto 1440,13.07,12.87,8,0
    .goto 1440,13.17,13.49,8,0
    .goto 1440,13.35,12.78,8,0
    .goto 1440,13.45,12.56,8,0
    .goto 1440,13.53,11.85,8,0
    .goto 1440,13.59,13.14,8,0
    .goto 1440,13.69,12.27,8,0
    .complete -6563,1 >>Recoge |cMC_LOOT_Zafiro de Aku'Mai|r (Zafiro de Aku'Mai)
step
    >>|cffffd100{area:2301=Thistlefur Village}|r
    >>Al este de Zoram'gar, los fúrbolgs Cardopelo llenan la aldea y las colinas alrededor de su bastión. Cuidado: un chamán con 15 % de salud o menos huye a buscar ayuda, lo que puede atraer más fúrbolgs.
    .goto 1440,32.1,38.9,40,0
    .goto 1440,33.4,37.1,40,0
    .goto 1440,36.7,36.1,40,0
    .goto 1440,37.7,34.2,40,0
    .goto 1440,36,32.5,40,0
    .goto 1440,39.92,31.96,15,0
    .goto 1440,39.5,37.2,40,0
    .goto 1440,32.3,42.7,40,0
    .complete -216,1 >>Mata |cMC_ENEMY_Vengador Piel de Cardo|r
    .goto 1440,31.6,39.6,40,0
    .goto 1440,33.9,38.9,40,0
    .goto 1440,35.9,36.9,40,0
    .goto 1440,38,35,40,0
    .goto 1440,39.6,36.6,40,0
    .goto 1440,39.92,32.01,15,0
    .goto 1440,35.7,32.3,40,0
    .goto 1440,32.6,42.8,40,0
    .complete -216,2 >>Mata |cMC_ENEMY_Chamán Piel de Cardo|r
step
    >>|cffffd100Bastión Piel de Cardo|r
    >>Dentro del bastión, cofres trol (Cofre trol) bordean los túneles.
    .goto 1440,39.4,33.5,8,0
    .goto 1440,39.61,32.91,8,0
    .goto 1440,39.84,34.09,8,0
    .goto 1440,39.85,33.76,8,0
    .goto 1440,39.91,32.98,8,0
    .goto 1440,39.96,32.45,8,0
    .goto 1440,40.19,30.99,8,0
    .goto 1440,40.32,33.21,8,0
    .complete -6462,1 >>Recoge |cMC_LOOT_Talismán trol|r (Cofre trol) |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100Ruul Pezuña Nevada|r
    >>Ruul Pezuña Nevada está retenido en lo profundo del Bastión Piel de Cardo: libéralo y protégelo hasta la salida, y luego corre a casa, a {area:428=Night Run}. Cuidado: hay dos emboscadas programadas, cada una de tres Piel de Cardo (un chamán, un explorador y un vengador, ursa o vigía de la guarida): la primera al volver a la bifurcación del túnel dentro de la cueva, la segunda justo pasada la puerta por donde ronda Dal Zarpasangrante.
    .goto 1440,41.43,34.49
    .accept 6482 >>Acepta Liberar a Ruul - |cMC_FRIENDLY_Ruul Pezuña Nevada|r |cff9a9a9a(Ruul Pezuña Nevada, bajo tierra)|r
    .req nivel=19
    .complete -6482 >>Completa Liberar a Ruul
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    >>Vuelve al oeste a Zoram'gar desde Cardopelo antes de ir al este definitivamente.
    >>Je'neu Sancrea te ofrece después una misión de {area:2797=Blackfathom Deeps}; déjala salvo que tengas grupo.
    .goto 1440,11.52,34.3
    .turnin -6563 >>Entrega La esencia de Aku'Mai - |cMC_FRIENDLY_Je'neu Sancrea|r
    .goto 1440,11.83,34.48
    .turnin -216 >>Entrega Entre una roca y un Piel de Cardo - |cMC_FRIENDLY_Karang Amakkar|r
    .goto 1440,11.63,34.9
    .turnin -6462 >>Entrega Los talismanes trols - |cMC_FRIENDLY_Mitsuwa|r
    .goto 1440,11.83,34.48
    .accept 6621 >>Acepta El rey de los Corrupto - |cMC_FRIENDLY_Karang Amakkar|r |cff9a9a9a(Karang Amakkar: una defensa del estandarte en Maderiza, al este de {area:421=Mystral Lake}: oleadas de fúrbolgs y luego Jefe Murgut)|r
    .req nivel=21;pre=216
step << Shaman
    >>|cffffd100Fuente de {area:418=Ruins of Stardust}|r
    >>La fuente está en medio de {area:418=Ruins of Stardust}, por donde ronda Ursangous: usa allí Bota azul vacía.
    .goto 1440,33.55,67.47
    .complete -1534,1 >>Recoge |cMC_LOOT_Bota azul llena|r (Ruinas de la Fuente del Polvo Estelar)
step
    .se turnedin,6383
    >>|cffffd100Ursangous|r
    >>Sigue el camino principal al este, pasado {area:415=Astranaar} (Alianza: no te salgas del camino). Ursangous, un gran oso pardo, recorre {area:418=Ruins of Stardust} al sur del camino, al oeste de {area:421=Mystral Lake}. Su zarpa inicia la siguiente misión de caza.
    .goto 1440,39.8,65.2,15,0
    .goto 1440,40.7,66.4,15,0
    .goto 1440,42,68.7,15,0
    .goto 1440,43,63.1,15,0
    .goto 1440,43.7,68.8,15,0
    .collect 16303,1 >>Recoge |cMC_LOOT_Pata de Ursangous|r (1)
    .accept 23 >>Acepta La zarpa de Ursangous
    .req nivel=20;pre=6383;item=16303
step
    >>|cffffd100El rey de los Corrupto|r
    >>Los fúrbolgs Maderiza ocupan los bosques al este de {area:421=Mystral Lake}, al sur del camino. Coloca Estandarte de Karang en Foulweald Totem Mound y protégelo: los fúrbolgs vienen a derribarlo. Jefe Murgut llega el último; su tótem cae en la cesta.
    .goto 1440,56.4,63.5
    .complete -6621,1 >>Usa |cMC_LOOT_Estandarte de Karang|r
    .use 16972
    .goto 1440,56.17,63.12,8,0
    .goto 1440,56.32,63.53,8,0
    .goto 1440,56.36,63.92,8,0
    .goto 1440,56.62,63.38,8,0
    .goto 1440,56.77,63.73,8,0
    .goto 1440,56.96,65.9,8,0
    .goto 1440,56.99,63.97,8,0
    .goto 1440,57.02,63.49,8,0
    .complete -6621,1 >>Recoge |cMC_LOOT_Tótem de Murgut|r (Cesta de tótems de Murgut)
step
    >>|cffffd100El asalto de Torek|r
    >>Sigue al este por el camino. Torek espera al suroeste del Aserradero Grito de Guerra. Él y sus gruñones asaltan {area:2360=Silverwing Outpost}: deja que ellos atraigan a los enemigos y quédate con Torek hasta que muera Duriel Fuegolunar.
    .goto 1440,68.27,75.27
    .accept 6544 >>Acepta El asalto de Torek - |cMC_FRIENDLY_Torek|r
    .req nivel=20
    .complete -6544 >>Completa El asalto de Torek
step
    >>|cffffd100Aserradero Grito de Guerra|r
    >>Desde {area:2360=Silverwing Outpost}, ve al noreste hasta el Aserradero Grito de Guerra, junto al camino: allí está Kuray'bin.
    .goto 1440,71.07,68.17
    .accept 6503 >>Acepta Avanzada de Vallefresno - |cMC_FRIENDLY_Kuray'bin|r
    .req nivel=19
step
    >>|cffffd100Avanzada de Vallefresno|r
    >>Los elfos de la noche de Avanzada de Vallefresno (23-24) acechan en los bosques al sur y al sureste del aserradero; usan sigilo, así que estate atento.
    .goto 1440,72.5,69.5
    .complete -6503,1 >>Mata |cMC_ENEMY_Avanzado de Vallefresno|r
step
    >>|cffffd100Aserradero Grito de Guerra|r
    >>Vuelve con Kuray'bin al aserradero, en el camino al norte hacia el Puesto del Hachazo.
    .goto 1440,71.07,68.17
    .turnin -6503 >>Entrega Avanzada de Vallefresno - |cMC_FRIENDLY_Kuray'bin|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.03,62.53
    .turnin -6544 >>Entrega El asalto de Torek - |cMC_FRIENDLY_Ertog Colmillorrabioso|r
    .goto 1440,73.05,61.41
    .accept 6441 >>Acepta Los cuernos de sátiro - |cMC_FRIENDLY_Pixie|r
    .req nivel=21
step
    .se !turnedin,6383
    >>|cffffd100Senani Truenozón|r
    >>Senani Truenozón tiene el tablón de caza en {area:428=Night Run}, junto al maestro de vuelo: acepta La Caza de Vallefresno y entrégala de inmediato. Ursangous, Garrafilada y Shadumbra solo sueltan sus trofeos después.
    .goto 1440,73.69,61.3
    .turnin -6383 >>Entrega La Caza de Vallefresno - |cMC_FRIENDLY_Senani Truenozón|r
step
    .se onquest,23
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -23 >>Entrega La zarpa de Ursangous - |cMC_FRIENDLY_Senani Truenozón|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .accept 25 >>Acepta Paso del Espolón bloqueado - |cMC_FRIENDLY_Mastok Sibilante|r
    .req nivel=23
    .goto 1440,74.03,60.91
    .turnin -6482 >>Entrega Liberar a Ruul - |cMC_FRIENDLY_Yama Pezuñablanca|r
    .goto 1440,69.94,71.1
    .turnin -6504 >>Entrega Las páginas perdidas - |cMC_FRIENDLY_Gurda Cicafuria|r
    .req pronta=1
    .goto 1440,73.45,60.36
    .vendor >>Vende la basura
step
    >>|cffffd100Sátiros Putredores|r
    >>Al noroeste del Puesto del Hachazo, los sátiros Putredores acampan en el bosque. Cualquier sátiro puede soltar cuernos. Cuidado: los pícaros y acechasombras Putredores se mueven en sigilo y se unen a los combates sin avisar.
    .goto 1440,66.9,56.3,40,0
    .goto 1440,66.5,54.5,40,0
    .goto 1440,66.5,52.2,40,0
    .goto 1440,68.4,53.7,40,0
    .goto 1440,78.52,46.63,40,0
    .goto 1440,79.8,49.9,40,0
    .goto 1440,80.9,50.8,40,0
    .goto 1440,82.6,50.5,40,0
    .complete -6441,1 >>Recoge |cMC_LOOT_Cuernos de sátiro|r (Acechasombras Putredor, Jurapenas Xavian, Desertor Xavian)
step
    .se turnedin,6383
    >>|cffffd100Shadumbra|r
    >>Shadumbra, una pantera de las sombras, acecha en los bosques alrededor de {area:426=Raynewood Retreat}, al oeste del campamento Putredor. Su cabeza inicia la siguiente misión de caza.
    .goto 1440,60.4,52.2,15,0
    .goto 1440,59.3,54,15,0
    .goto 1440,61.4,49.8,15,0
    .goto 1440,57.5,56.1,15,0
    .goto 1440,54.4,54.9,15,0
    .collect 16304,1 >>Recoge |cMC_LOOT_Cabeza de Shadumbra|r (1)
    .accept 24 >>Acepta La cabeza de Shadumbra
    .req nivel=20;pre=6383;item=16304
step
    .se onquest,1195
    >>|cffffd100Hermanas risueñas|r
    >>Las Hermanas risueñas, dríadas, deambulan por {area:426=Raynewood Retreat}, alrededor de los bosques de Shadumbra; una de ellas suelta el Vial grabado de Zangen Pezuñapétrea, y puede hacer falta matar a varias.
    .goto 1440,59,56.1
    .collect 5867,1 >>Recoge |cMC_LOOT_Vial grabado|r (1) |cff9a9a9a(Vial grabado, de una Hermana sonriente)|r
step
    .se onquest,1195
    >>|cffffd100Poza de la Luna de Vallefresno|r
    >>Al sur del refugio, el pozo de la luna está en una hondonada al oeste del río, difícil de ver desde el camino; {area:421=Mystral Lake} queda al oeste. Usa el Vial grabado en el pozo de la luna para llenarlo.
    .goto 1440,60.2,72.9
    .complete -1195,1 >>Usa |cMC_LOOT_Vial grabado|r |cff9a9a9a(Vial grabado, en Poza de la Luna de Vallefresno)|r
    .use 5867
    .goto 1440,60.2,72.91
    .complete -1195,1 >>Recoge |cMC_LOOT_Ampolla grabada llena|r (Poza de la Luna de Vallefresno)
step
    >>|cffffd100Tideress|r
    >>De vuelta al suroeste, a {area:421=Mystral Lake}. Tideress, un elemental de agua corrupto, flota alrededor de la isla del lago y bajo el agua. Solo suelta el Globo de agua contaminada cuando tienes Paso del Espolón bloqueado de Mastok Sibilante; inicia una misión para Hachazo.
    .goto 1440,46,70
    .collect 16408,1 >>Recoge |cMC_LOOT_Globo de agua contaminada|r (1)
    .accept 1918 >>Acepta El elemento podrido
    .req nivel=23;item=16408
step
    >>|cffffd100{area:421=Mystral Lake}|r
    >>Los Elementales de agua podrida flotan por las orillas del lago; el cenador está en la isla, frente a la avanzada de la Alianza.
    .goto 1440,45.9,69.6,40,0
    .goto 1440,47.5,71.2,40,0
    .goto 1440,47.8,69.1,39,0
    .goto 1440,46.8,67.4,24,0
    .goto 1440,48.8,72.3,32,0
    .goto 1440,49.9,70.1,40,0
    .complete -25,1 >>Mata |cMC_ENEMY_Elemental de agua podrida|r |cff9a9a9a(Bajo el agua)|r
    .complete -25 >>Completa Paso del Espolón bloqueado
step
    .se turnedin,6383
    .se !onquest,23
    .se !turnedin,23
    >>|cffffd100Ursangous|r
    >>Al oeste del Lago Mystral, Ursangous, un gran oso pardo, recorre {area:418=Ruins of Stardust}: ahora ya te suelta su zarpa.
    .goto 1440,39.8,65.2
    .collect 16303,1 >>Recoge |cMC_LOOT_Pata de Ursangous|r (1)
    .accept 23 >>Acepta La zarpa de Ursangous
    .req nivel=20;pre=6383;item=16303
step
    .se turnedin,6383
    .se !onquest,2
    .se !turnedin,2
    .se level,>=,30
    >>|cffffd100Garrafilada|r
    >>De vuelta al noreste hacia el Puesto del Hachazo: Garrafilada merodea por los bosques al sureste del Aserradero Grito de Guerra. Su garra inicia la siguiente misión de caza. Cuidado: Garrafilada es una sable de la noche de nivel 31 y pega fuerte: atráela sola, lejos de los avanzados.
    .goto 1440,75,70.1
    .collect 16305,1 >>Recoge |cMC_LOOT_Garra de Garrafilada|r (1)
    .accept 2 >>Acepta La garra de Garrafilada
    .req nivel=20;pre=6383;item=16305
step
    .se onquest,23+24
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -23 >>Entrega La zarpa de Ursangous - |cMC_FRIENDLY_Senani Truenozón|r
    .goto 1440,73.69,61.3
    .turnin -24 >>Entrega La cabeza de Shadumbra - |cMC_FRIENDLY_Senani Truenozón|r
step
    .se onquest,2
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -2 >>Entrega La garra de Garrafilada - |cMC_FRIENDLY_Senani Truenozón|r
step
    .se turnedin,2
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.69,61.3
    .turnin -247 >>Entrega El fin de la Caza - |cMC_FRIENDLY_Senani Truenozón|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.05,61.41
    .turnin -6441 >>Entrega Los cuernos de sátiro - |cMC_FRIENDLY_Pixie|r
step
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .turnin -25 >>Entrega Paso del Espolón bloqueado - |cMC_FRIENDLY_Mastok Sibilante|r
step
    .se onquest,1918
    >>|cffffd100{area:431=Splintertree Post}|r
    .goto 1440,73.58,59.98
    .turnin -1918 >>Entrega El elemento podrido - |cMC_FRIENDLY_Mastok Sibilante|r
    .goto 1440,73.58,59.98
    .accept 824 >>Acepta Je'neu del Anillo de la Tierra - |cMC_FRIENDLY_Mastok Sibilante|r
    .req nivel=23;pre=1918
step
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    .fly Zoram'gar Outpost,2897 >>Vuela a {area:2897=Zoram'gar Outpost}
    .goto 1440,11.83,34.48
    .turnin -6621 >>Entrega El rey de los Corrupto - |cMC_FRIENDLY_Karang Amakkar|r
step
    .se onquest,824
    >>|cffffd100{area:2897=Zoram'gar Outpost}|r
    .goto 1440,11.52,34.3
    .turnin -824 >>Entrega Je'neu del Anillo de la Tierra - |cMC_FRIENDLY_Je'neu Sancrea|r
step
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    >>Vuela a {area:1638=Thunder Bluff} desde Zoram'gar. Si no conoces su ruta de vuelo, vuela a {area:378=Camp Taurajo} y ve a pie al norte por {zone:1412=Mulgore}.
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Orc Druid/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Troll Druid/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock/Undead Druid
    >>|cffffd100{area:17045=Skywatcher Plateau}|r
    >>El campamento del Anillo de la Tierra y sus tres misiones están arriba, en {area:17045=Skywatcher Plateau}, al norte de {zone:1456=Thunder Bluff}. Vuela a {zone:1456=Thunder Bluff} si conoces su ruta de vuelo y baja por un elevador; si no, vuela a {area:378=Camp Taurajo} y camina al norte por {zone:1412=Mulgore}; luego la flecha te lleva por el extremo norte de la meseta y te sube a ella.
    .goto 1412,40.6,22.2,20
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Warlock/Orc Druid/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Warlock/Troll Druid/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Warlock/Undead Druid
    >>|cffffd100{area:17045=Skywatcher Plateau}|r
    .goto 1412,30.5,8.2,20
step
    >>|cffffd100El Anillo de la Tierra|r
    >>El campamento del Anillo de la Tierra está al norte de las cimas: Mazu'kon, Yorn Tótem Siniestro y Muln Furiatierra. Desde {zone:1456=Thunder Bluff}, baja por un elevador; si vienes a pie desde {area:378=Camp Taurajo}, sigue al norte pasando las cimas.
    .goto 1412,32.43,20.03
    .accept 96260 >>Acepta Stronger than Steel - |cMC_FRIENDLY_Yorn Tótem Siniestro|r
    .req nivel=23
    .goto 1412,32.5,20.6
    .accept 96241 >>Acepta Talkin' bout Toxins, Mon - |cMC_FRIENDLY_Mazu'kon|r
    .req nivel=23
    .goto 1412,33.34,22.48
    .accept 96259 >>Acepta Defending the Dead - |cMC_FRIENDLY_Muln Furiatierra|r |cff9a9a9a(Muln Furiatierra: The Broodmother llega cuando entregas esta)|r
    .req nivel=23
step
    >>|cffffd100{area:17044=Gloomrise}: mátalos según te los encuentres|r
    >>Al norte del campamento, las arañas invaden el cementerio de {area:17044=Gloomrise}. Usa el Extractor de toxinas de Mazu'kon en los Cadáveres roídos; las tejedoras sueltan Seda cristalina. Broodmother Valraxx (30, élite) está en el extremo norte: déjala en paz salvo que hagas The Broodmother en grupo; su Papiro ensangrentado inicia A Darker Truth.
    .goto 1412,33.1,13.8,40,0
    .goto 1412,32.7,10.9,40,0
    .goto 1412,35.7,12.4,40,0
    .goto 1412,34.8,10.1,32,0
    .goto 1412,33.6,7.9,40,0
    .complete -96260,1 >>Recoge |cMC_LOOT_Seda cristalina|r (Gloomrise Spinner) |cff9a9a9a(Seda cristalina, de Gloomrise Spinner)|r
    .goto 1412,33.5,13.8,40,0
    .goto 1412,33.2,17.1,40,0
    .goto 1412,34.9,11.6,40,0
    .goto 1412,32.6,10.7,40,0
    .goto 1412,36.3,13.1,40,0
    .goto 1412,34.7,9.9,38,0
    .goto 1412,33.8,8,40,0
    .complete -96259,2 >>Mata |cMC_ENEMY_Gloomrise Soldier|r
    .goto 1412,33.2,16,34,0
    .goto 1412,33.4,13.3,40,0
    .goto 1412,34.9,11.5,40,0
    .goto 1412,36.1,12.5,40,0
    .goto 1412,33.2,10,40,0
    .goto 1412,33.7,7.9,38,0
    .complete -96259,1 >>Mata |cMC_ENEMY_Gloomrise Hatchling|r
    .goto 1412,33.3,15.8,40,0
    .goto 1412,32.9,13.5,40,0
    .goto 1412,34.2,12,40,0
    .goto 1412,33.3,18.7,40,0
    .goto 1412,35.7,12.1,40,0
    .goto 1412,32.6,10.6,40,0
    .goto 1412,34.9,10.3,40,0
    .goto 1412,36.6,17.4,40,0
    .complete -96241,1 >>Recoge |cMC_LOOT_Muestra de toxina de altopenumbra|r (Gnawed Corpse) |cff9a9a9a(Muestras de toxina de altopenumbra, de los Gnawed Corpse)|r
step
    >>|cffffd100El Anillo de la Tierra|r
    >>Muln Furiatierra ofrece The Broodmother solo cuando entregas Defending the Dead.
    .goto 1412,32.43,20.03
    .turnin -96260 >>Entrega Stronger than Steel - |cMC_FRIENDLY_Yorn Tótem Siniestro|r
    .goto 1412,32.49,20.64
    .turnin -96241 >>Entrega Talkin' bout Toxins, Mon - |cMC_FRIENDLY_Mazu'kon|r
    .goto 1412,33.34,22.48
    .turnin -96259 >>Entrega Defending the Dead - |cMC_FRIENDLY_Muln Furiatierra|r
step
    .se group
    >>|cffffd100The Broodmother|r
    .goto 1412,33.34,22.48
    .accept 96261 >>Acepta The Broodmother - |cMC_FRIENDLY_Muln Furiatierra|r
    .req nivel=23;pre=96259
step
    .se group
    >>|cffffd100Broodmother Valraxx|r
    >>Broodmother Valraxx está en el extremo norte de {area:17044=Gloomrise}; su Papiro ensangrentado inicia A Darker Truth. Broodmother Valraxx es élite: se recomienda agruparse.
    .goto 1412,33.74,6.77
    .complete -96261,1 >>Mata |cMC_ENEMY_Broodmother Valraxx|r
step
    .se group
    >>|cffffd100El Anillo de la Tierra|r
    >>Vuelve al sur al campamento y sube a {zone:1456=Thunder Bluff} para volar a {area:378=Camp Taurajo}.
    .goto 1412,33.34,22.48
    .turnin -96261 >>Entrega The Broodmother - |cMC_FRIENDLY_Muln Furiatierra|r
    .goto 1412,33.34,22.48
    .turnin -96294 >>Entrega A Darker Truth - |cMC_FRIENDLY_Muln Furiatierra|r
    .req pronta=1
step << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    >>|cffffd100Instructor de clase|r
    .goto 1456,22.46,14.87 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,25.08,14.54 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,25.41,15.63 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,22.22,19.07 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,76.28,27.59 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,57.76,85.4 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .goto 1456,59.18,86.49 << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
    .trainer >>Entrena tus hechizos de clase << Warrior/Paladin/Hunter/Priest/Shaman/Mage/Druid
step
    .se complete,1086
    >>|cffffd100Boticaria Zamah|r
    >>Boticaria Zamah está en {area:2197=Pools of Vision}, las cuevas bajo {area:1640=Spirit Rise}, al oeste de Tal.
    .goto 1456,22.94,20.88
    .turnin -1086 >>Entrega El minipuerto - |cMC_FRIENDLY_Boticaria Zamah|r
step
    .se onquest,1195+97538+1086
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,47,49.8,20
step
    .se onquest,1195+97538+1086
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Entra a {area:1638=Thunder Bluff} por un elevador: Tal, el maestro de jinetes del viento, está en la elevación central. Toma su ruta de vuelo si todavía no la conoces.
    .goto 1456,46.99,49.66
    .fp Thunder Bluff,22 >>Aprende la ruta de vuelo: {area:1638=Thunder Bluff} - |cMC_FRIENDLY_Tal|r
step
    .se complete,1195
    >>|cffffd100Zangen Pezuñapétrea|r
    >>Zangen Pezuñapétrea está a poca distancia al este de Tal.
    .goto 1456,55.26,51.16
    .turnin -1195 >>Entrega La llama Sagrada - |cMC_FRIENDLY_Zangen Pezuñapétrea|r
    .goto 1456,55.26,51.16
    .accept 1196 >>Acepta La llama Sagrada - |cMC_FRIENDLY_Zangen Pezuñapétrea|r |cff9a9a9a(Zangen Pezuñapétrea: Rau Abiscorredor en {area:484=Freewind Post}, más adelante en esta guía)|r
    .req nivel=20;pre=1195
step
    .se turnedin,1195
    .se available,1196,20,1195,,
    >>|cffffd100Zangen Pezuñapétrea|r
    >>El vial ya está con Zangen Pezuñapétrea: acepta La llama Sagrada de él, a poca distancia al este de Tal.
    .goto 1456,55.26,51.16
    .accept 1196 >>Acepta La llama Sagrada - |cMC_FRIENDLY_Zangen Pezuñapétrea|r |cff9a9a9a(Zangen Pezuñapétrea: Rau Abiscorredor en {area:484=Freewind Post}, más adelante en esta guía)|r
    .req nivel=20;pre=1195
step
    .se complete,97538
    >>|cffffd100Tah Pezuña Invernal|r
    >>Tah Pezuña Invernal está junto a Zangen Pezuñapétrea, al este de Tal.
    .goto 1456,54.29,47.65
    .turnin -97538 >>Entrega Pigmentos para pinturas - |cMC_FRIENDLY_Tah Pezuña Invernal|r
step << Warrior
    .se money,>=,1000
    .se !skill,160,1,Two-Handed Maces
    >>|cffffd100Ansekhwa|r
    >>Ya que estás aquí: aprende {spell:199=Two-Handed Maces} con Ansekhwa (10 de plata); las armas de dos manos hacen subir de nivel más rápido a un guerrero.
    .goto 1456,41.01,62.08
    .trainer >>Entrena tus hechizos de clase
step
    >>|cffffd100Melor Pezuñapétrea|r
    .goto 1456,61.16,80.28
    .accept 1131 >>Acepta Metaleador - |cMC_FRIENDLY_Melor Pezuñapétrea|r
    .req nivel=20
step
    >>|cffffd100Vuela a {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Vuela a {area:378=Camp Taurajo}
step
    >>|cffffd100Tatternack Forjacero|r
    .goto 1413,45.06,57.68
    .accept 1153 >>Acepta Una nueva muestra de mineral - |cMC_FRIENDLY_Tatternack Forjacero|r
    .req nivel=25;pre=893
step << Shaman
    >>|cffffd100Salmuera|r
    >>La cabaña de Salmuera está en la cresta sobre el abrevadero de los jabaespines, al sur de {area:378=Camp Taurajo}, en el camino a {area:485=Great Lift}.
    .goto 1413,43.41,77.46
    .turnin -1534 >>Entrega La llamada del agua - |cMC_FRIENDLY_Salmuera|r
    .goto 1413,43.41,77.46
    .accept 220 >>Acepta La llamada del agua - |cMC_FRIENDLY_Salmuera|r |cff9a9a9a(para Islen Vident'aqua, al sur de {area:392=Ratchet}: siguiente guía)|r
    .req nivel=20;pre=1534
step
    >>|cffffd100{area:485=Great Lift}|r
    >>Grish Largocamino y Valiente Lunasta esperan en lo alto de {area:485=Great Lift}: la carta de Maggran es para Grish Largocamino, y el mensaje de Moonhorn baja contigo a {area:484=Freewind Post}.
    .goto 1441,31.92,21.97
    .turnin -5881 >>Entrega La sustitución - |cMC_FRIENDLY_Grish Largocamino|r
    .goto 1441,32.15,22.11
    .accept 4542 >>Acepta Mensaje para el Poblado Viento Libre - |cMC_FRIENDLY_Valiente Lunasta|r |cff9a9a9a(Valiente Lunasta, en lo alto del elevador: Vigiarrisco Cuernolargo en {area:484=Freewind Post})|r
    .req nivel=23;fechada=4841
step
    >>|cffffd100El elevador de {area:484=Freewind Post}|r
    .goto 1441,44.9,48.9,20
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Baja en el elevador y sigue el camino al este por los cañones hasta {area:484=Freewind Post}, un poblado tauren en lo alto de las mesetas. Su elevador está en el lado norte.
    .goto 1441,45,49.07
    .fp Freewind Post,30 >>Aprende la ruta de vuelo: {area:484=Freewind Post}
    .goto 1441,45.04,48.91
    .accept 4767 >>Acepta Jinete del viento - |cMC_FRIENDLY_Elu|r |cff9a9a9a(Elu, junto al maestro de jinetes del viento)|r
    .req nivel=25
    .goto 1441,44.63,50.2
    .accept 4821 >>Acepta Un huevo extraño - |cMC_FRIENDLY_Hagar Relampafauce|r
    .req nivel=24
    .goto 1441,45.54,50.72
    .turnin -4542 >>Entrega Mensaje para el Poblado Viento Libre - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r
    .goto 1441,45.54,50.72
    .accept 4841 >>Acepta Apaciguar al centauro - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r
    .req nivel=23
    .goto 1441,45.9,50.78
    .accept 5147 >>Acepta Se busca: Arnak Tótem Siniestro - |cMC_FRIENDLY_Cartel de Se busca: Arnak Tótem Siniestro|r |cff9a9a9a(El cartel de Se busca junto a Vigiarrisco Cuernolargo)|r
    .req nivel=25
step
    .se onquest,1196
    >>|cffffd100Rau Abiscorredor|r
    >>Rau Abiscorredor está en {area:484=Freewind Post}: el vial lleno de Zangen Pezuñapétrea es para él.
    .goto 1441,46.06,51.6
    .turnin -1196 >>Entrega La llama Sagrada - |cMC_FRIENDLY_Rau Abiscorredor|r
    .goto 1441,46.06,51.6
    .accept 1197 >>Acepta La llama Sagrada - |cMC_FRIENDLY_Rau Abiscorredor|r |cff9a9a9a(Rau Abiscorredor: Blandón antiguo en {area:1557=Splithoof Hold}, entre los campamentos Galak)|r
    .req nivel=20;pre=1196
step
    >>|cffffd100Un huevo extraño|r
    >>Baja en el elevador. El huevo está en un nido en el fondo del cañón, en uno de tres sitios: al sureste de las mesetas (52.3,55.2), al este (56.4,50.4) o al suroeste (37.6,56.1).
    .goto 1441,37.51,56.17,8,0
    .goto 1441,52.21,55.21,8,0
    .goto 1441,56.23,50.37,8,0
    .complete -4821,1 >>Recoge |cMC_LOOT_Huevo extraño|r (Huevo extraño)
step
    >>|cffffd100Centauros Galak|r
    >>Los campamentos Galak llenan el cañón al norte del Poblado Viento Libre; exploradores, vaqueros y cazavientos comparten todos los campamentos. Un Mensajero Galak solitario recorre un largo camino entre los campamentos: si te lo encuentras, mátalo; su nota inicia una misión para {area:2237=Whitereach Post}. No lo esperes.
    .goto 1441,45.7,43.2,15,0
    .goto 1441,45.7,40.1,15,0
    .goto 1441,47.5,41.6,15,0
    .goto 1441,43.6,40.5,15,0
    .goto 1441,43.2,37.4,18,0
    .goto 1441,40.4,35.7,40,0
    .complete -4841,1 >>Mata |cMC_ENEMY_Explorador Galak|r
    .goto 1441,46.5,40.9,35,0
    .goto 1441,48.2,40.9,23,0
    .goto 1441,44.2,40,40,0
    .goto 1441,41.7,37.6,31,0
    .goto 1441,40,37.6,40,0
    .complete -4841,2 >>Mata |cMC_ENEMY_Retador Galak|r
    .goto 1441,46.6,41.2,15,0
    .goto 1441,44.8,40.6,40,0
    .goto 1441,48.5,41.1,25,0
    .goto 1441,43.7,36.4,40,0
    .goto 1441,42.1,38.6,40,0
    .goto 1441,41.6,40.8,31,0
    .goto 1441,40.8,35.7,15,0
    .goto 1441,39.1,37.9,15,0
    .complete -4841,3 >>Mata |cMC_ENEMY_Cazavientos Galak|r
step
    .se onquest,1197
    >>|cffffd100{area:1557=Splithoof Hold}|r
    >>A poca distancia al norte de los campamentos Galak, la cueva de {area:1557=Splithoof Hold} baja hasta su cámara más profunda, donde arde Blandón antiguo. Usa en él el Ampolla grabada llena y despoja enseguida la Pezuña Partida: la llama solo se apaga un momento, y si vuelve a encenderse pierdes el vial. Después ve al este, a la meseta de Dorn Acechallanos.
    .goto 1441,42,31.5
    .complete -1197,1 >>Usa |cMC_LOOT_Ampolla grabada llena|r |cff9a9a9a(Ampolla grabada llena, en Blandón antiguo)|r
    .use 5868
    .goto 1441,42,31.5
    .complete -1197,1 >>Recoge |cMC_LOOT_Pezuña Partida|r (Blandón antiguo) |cff9a9a9a(Pezuña Partida, de Blandón antiguo)|r
step
    >>|cffffd100Dorn Acechallanos|r
    >>Dorn Acechallanos está en lo alto de una mesa al este de los campamentos Galak. Tomar su Prueba de fe te deja en un acantilado alto, muy al oeste: sigue el sendero de piedra hasta el final de los tablones de madera y salta desde ahí, y caerás a salvo. Salta desde cualquier otro sitio y morirás al caer.
    .goto 1441,53.86,41.61
    .accept 1149 >>Acepta Prueba de fe - |cMC_FRIENDLY_Dorn Acechallanos|r |cff9a9a9a(Dorn Acechallanos, bajo tierra)|r
    .req nivel=25
    .goto 1441,26.43,32.93
    .complete -1149 >>Completa Prueba de fe |cff9a9a9a(el final de los tablones)|r
    .goto 1441,53.86,41.61
    .turnin -1149 >>Entrega Prueba de fe - |cMC_FRIENDLY_Dorn Acechallanos|r
    .goto 1441,53.86,41.61
    .accept 1150 >>Acepta Prueba de resistencia - |cMC_FRIENDLY_Dorn Acechallanos|r |cff9a9a9a(Dorn Acechallanos: Grenka Aullasangre, en la guarida de arpías al oeste del puesto)|r
    .req nivel=25;pre=1149
    >>Prueba de resistencia (Grenka Aullasangre, 31) espera a la siguiente visita a Viento Libre, hacia el nivel 30: guárdala.
step
    >>|cffffd100{area:484=Freewind Post}|r
    .goto 1441,45.54,50.72
    .turnin -4841 >>Entrega Apaciguar al centauro - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r
    .goto 1441,45.54,50.72
    .accept 5064 >>Acepta Espiando a los Tótem Siniestro - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r
    .req nivel=24;pre=4841
    .goto 1441,44.63,50.2
    .turnin -4821 >>Entrega Un huevo extraño - |cMC_FRIENDLY_Hagar Relampafauce|r
    .goto 1441,44.63,50.2
    .accept 4865 >>Acepta Venganza - |cMC_FRIENDLY_Hagar Relampafauce|r
    .req nivel=24;pre=4821
    .goto 1441,45.96,51.44
    .home 484 >>Fija tu Piedra de hogar: {area:484=Freewind Post}
    .goto 1441,46.06,51.57
    .accept 98070 >>Acepta Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .req nivel=25
    .goto 1441,46.06,51.57
    .accept 98069 >>Acepta Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
    .req nivel=25
step
    .se complete,1197
    >>|cffffd100Rau Abiscorredor|r
    .goto 1441,46.06,51.6
    .turnin -1197 >>Entrega La llama Sagrada - |cMC_FRIENDLY_Rau Abiscorredor|r
step
    >>|cffffd100{area:2097=Darkcloud Pinnacle}|r
    >>Al oeste del Poblado Viento Libre, los campamentos Tótem Siniestro bajo {area:2097=Darkcloud Pinnacle}. Las Notas secretas están en Cofres de documentos en los campamentos del sureste, suroeste y noroeste.
    .goto 1441,39.3,41.5
    .complete -5064,3 >>Interactúa con |cMC_PICK_Cofre de documentos|r |cff9a9a9a(Cofre de documentos, campamento del sureste)|r
    .goto 1441,33.8,40
    .complete -5064,2 >>Interactúa con |cMC_PICK_Cofre de documentos|r |cff9a9a9a(Cofre de documentos, campamento del suroeste)|r
    .goto 1441,31.8,32.6
    .complete -5064,1 >>Interactúa con |cMC_PICK_Cofre de documentos|r |cff9a9a9a(Cofre de documentos, campamento del noroeste)|r
step
    .se level,<,28
    >>|cffffd100Nivel 28|r
    >>¿No llegas a 28? Los Tótem Siniestro de estos campamentos (25-28) son del nivel adecuado: mata unos cuantos más antes de subir a por Lakota Son del Viento. Si ya lo superas, este paso se salta solo. O, con un grupo, haz la mazmorra {area:2797=Blackfathom Deeps}.
    .goto 1441,35.1,31.4,19,0
    .goto 1441,33,27.2,15,0
    .goto 1441,33.9,36.3,40,0
    .goto 1441,38.1,35.3,16,0
    .goto 1441,34.5,38.6,33,0
    .xp 28 >>Alcanza el nivel 28 |cff9a9a9a(mata Vapuleador Tótem Siniestro)|r
step
    >>|cffffd100Lakota Son del Viento|r
    >>Aviso de rodeo en {area:485=Great Lift}: la flecha puede no ver el sendero que sube a {area:2097=Darkcloud Pinnacle}. Si estás en el fondo del cañón, sigue el sendero y los puentes de cuerda hasta {area:2097=Darkcloud Pinnacle}. Arnak Tótem Siniestro (29) está entre sus guardias: limpia a los guardias y luego a Arnak Tótem Siniestro.
    .goto 1441,38.1,26.9
    .complete -5147,1 >>Recoge |cMC_LOOT_Pezuña de Arnak|r (Arnak Tótem Siniestro)
step
    >>|cffffd100Escolta a Lakota Son del Viento|r
    >>Lakota Son del Viento está cautiva junto a donde estaba Arnak Tótem Siniestro: libérala y protégela en la bajada; los emboscadores Tótem Siniestro te atacan por el camino.
    .goto 1441,37.95,26.45
    .accept 4904 >>Acepta Al fin libre - |cMC_FRIENDLY_Lakota Son del Viento|r
    .req nivel=25
    .complete -4904 >>Completa Al fin libre
step
    >>|cffffd100{area:482=Highperch}|r
    >>Al oeste del Tramo Blanco los dracoleones anidan en los acantilados de {area:482=Highperch}; los huevos están en los nidos. Cuidado: los dracoleones de nivel 28-29 vuelan por encima y pueden atraerse sin aviso. Un grupo de tres dracoleones puede emboscarte al pasar el primer pilar de abajo. Los patriarcas (30-31) y el raro Rajacorazones (32) anidan aquí también: rodéalos.
    .goto 1441,8.52,35.03,8,0
    .goto 1441,9.28,35.4,8,0
    .goto 1441,9.47,34.49,8,0
    .goto 1441,10.01,39.5,8,0
    .goto 1441,10.13,35.22,8,0
    .goto 1441,10.14,32.88,8,0
    .goto 1441,10.55,36.68,8,0
    .goto 1441,10.55,38.35,8,0
    .complete -4767,1 >>Recoge |cMC_LOOT_Huevo de dracoleón de Nido Alto|r (Huevo de Wyvern Nido Alto)
step
    >>|cffffd100Escolta a Pao'ka Monte Presto|r
    >>Pao'ka Monte Presto espera en el lado este de los nidos: libéralo y mantenlo con vida en el camino de vuelta a {area:2237=Whitereach Post}.
    .goto 1441,17.79,40.59
    .accept 4770 >>Acepta De vuelta casa - |cMC_FRIENDLY_Pao'ka Monte Presto|r
    .req nivel=25
    .complete -4770 >>Completa De vuelta casa
step
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.32,32.37
    .turnin -4770 >>Entrega De vuelta casa - |cMC_FRIENDLY_Motega Pirocabello|r
    .goto 1441,21.32,32.37
    .turnin -4865 >>Entrega Venganza - |cMC_FRIENDLY_Motega Pirocabello|r
    .goto 1441,21.32,32.37
    .accept 5062 >>Acepta El fuego Sagrado - |cMC_FRIENDLY_Motega Pirocabello|r
    .req nivel=24;pre=4865
step
    .se onquest,4881+4966
    >>|cffffd100Kanati Nubegris|r
    >>Solo si Mensajero Galak te soltó su plan: Kanati Nubegris está en {area:2237=Whitereach Post}.
    .goto 1441,21.3,32.26
    .turnin -4881 >>Entrega Complot de asesinato - |cMC_FRIENDLY_Kanati Nubegris|r
    .goto 1441,21.3,32.26
    .accept 4966 >>Acepta Defensa de Kanati Nube Gris - |cMC_FRIENDLY_Kanati Nubegris|r
    .req nivel=23;pre=4881
step
    .se group
    >>|cffffd100Wizlo Rodabrillante|r
    .goto 1441,21.32,32.49
    .accept 5151 >>Acepta Hipercondensador - |cMC_FRIENDLY_Wizlo Rodabrillante|r
    .req nivel=24
step
    .se group
    >>|cffffd100Hipercondensador|r
    >>Son enemigos élite: se recomienda agruparse, busca gente con quien hacerlo. Pantera iracunda es un élite de nivel 30: la mayoría de clases la matan solas a nivel 32, pero puede que necesites ayuda. Sáltala si vas solo.
    .goto 1441,22.8,24.6
    .complete -5151,1 >>Recoge |cMC_LOOT_Hipercondensador Gizmo|r (Pantera iracunda)
step
    .se onquest,4966
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.25,32.06
    .complete -4966 >>Completa Defensa de Kanati Nube Gris |cff9a9a9a(Mata al Asesino Galak que viene a por Kanati Nubegris)|r
step
    .se onquest,4966
    >>|cffffd100{area:2237=Whitereach Post}|r
    .goto 1441,21.18,31.96
    .turnin -4966 >>Entrega Defensa de Kanati Nube Gris - |cMC_FRIENDLY_Kanati Nubegris|r
step
    .se group
    >>|cffffd100Wizlo Rodabrillante|r
    .goto 1441,21.32,32.49
    .turnin -5151 >>Entrega Hipercondensador - |cMC_FRIENDLY_Wizlo Rodabrillante|r
step
    .goto 1441,17.24,22.17,25,0
    .goto 1441,14.98,31.92,29,0
    .complete -1131,1 >>Recoge |cMC_LOOT_Costilla de Metaleador|r (Metaleador)
    .goto 1441,12.2,18.2,40,0
    .goto 1441,55.7,47.3,40,0
    .goto 1441,60.9,58.8,40,0
    .goto 1441,67.5,60.1,40,0
    .goto 1441,65.2,48.2,40,0
    .complete -1153,1 >>Recoge |cMC_LOOT_Muestra de mineral bruta|r (Supervisor Gravamorro, Cavador Gravamorro, Gibblesnik)
step
    >>|cffffd100Pita incendiaria|r
    .goto 1441,33.29,32.94,8,0
    .goto 1441,33.31,33.45,8,0
    .goto 1441,33.36,33.93,8,0
    .goto 1441,33.59,34.16,8,0
    .goto 1441,34.56,34.07,8,0
    .goto 1441,34.82,34.82,8,0
    .goto 1441,34.89,33.28,8,0
    .goto 1441,35.49,33.9,8,0
    .complete -5062,1 >>Recoge |cMC_LOOT_Pita incendiaria|r (Pita incendiaria)
step
    >>|cffffd100{area:487=Roguefeather Den}|r
    .goto 1441,27.3,47.7,29,0
    .goto 1441,27.9,50.5,29,0
    .goto 1441,26.7,52.8,27,0
    .goto 1441,26.9,55.6,15,0
    .complete -98070,2 >>Mata |cMC_ENEMY_Malapluma estridente|r
    .goto 1441,26.6,53.2,40,0
    .goto 1441,26.3,56,15,0
    .complete -98070,3 >>Mata |cMC_ENEMY_Clamavientos estridente|r
    .goto 1441,26.5,52.3,15,0
    .goto 1441,26.4,55.3,20,0
    .goto 1441,28.1,48.4,28,0
    .complete -98070,1 >>Mata |cMC_ENEMY_Arpía estridente|r
    .goto 1441,25.82,52.44,8,0
    .goto 1441,25.87,55.65,8,0
    .goto 1441,26.05,56,8,0
    .goto 1441,26.06,54.82,8,0
    .goto 1441,26.15,52.36,8,0
    .goto 1441,26.23,55.46,8,0
    .goto 1441,26.4,52.19,8,0
    .goto 1441,26.41,52.99,8,0
    .complete -98069,1 >>Recoge |cMC_LOOT_Suministros de Viento Libre robados|r (Stolen Freewind Supplies) |cff9a9a9a(Stolen Freewind Supplies, en el suelo alrededor de la guarida)|r
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Vuelve al este a {area:484=Freewind Post}.
    .goto 1441,44.82,49.12
    .turnin -4767 >>Entrega Jinete del viento - |cMC_FRIENDLY_Elu|r
    .goto 1441,45.54,50.72
    .turnin -5147 >>Entrega Se busca: Arnak Tótem Siniestro - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r
    .goto 1441,45.54,50.72
    .turnin -5064 >>Entrega Espiando a los Tótem Siniestro - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r
    .goto 1441,45.96,51.54
    .turnin -4904 >>Entrega Al fin libre - |cMC_FRIENDLY_Thalia Pielámbar|r
    .goto 1441,46.06,51.57
    .turnin -98070 >>Entrega Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .goto 1441,46.06,51.57
    .turnin -98069 >>Entrega Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
step
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step
    >>|cffffd100Melor Pezuñapétrea|r
    .goto 1456,61.19,80.58
    .turnin -1131 >>Entrega Metaleador - |cMC_FRIENDLY_Melor Pezuñapétrea|r
step
    >>|cffffd100Magatha Tótem Siniestro|r
    .goto 1456,69.94,31.29
    .turnin -5062 >>Entrega El fuego Sagrado - |cMC_FRIENDLY_Magatha Tótem Siniestro|r
step
    >>|cffffd100Vuela a {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Vuela a {area:378=Camp Taurajo}
step
    >>|cffffd100Tatternack Forjacero|r
    .goto 1413,45.06,57.68
    .turnin -1153 >>Entrega Una nueva muestra de mineral - |cMC_FRIENDLY_Tatternack Forjacero|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/30-40/01-hillsbrad-foothills
#levels 29-31
#name 29-31 {zone:1424=Hillsbrad Foothills}
#group Magrão Community
#next P:horde/30-40/02-thousand-needles

step
    .se turnedin,1153
    >>|cffffd100Maestro de vuelo de {area:378=Camp Taurajo}|r
    .goto 1413,44.4,59.1,20
step << Shaman
    >>|cffffd100{area:392=Ratchet}|r
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
    .goto 1413,65.77,43.76
    .turnin -220 >>Entrega La llamada del agua - |cMC_FRIENDLY_Islen Vident'aqua|r
    .goto 1413,65.77,43.76
    .accept 63 >>Acepta La llamada del agua - |cMC_FRIENDLY_Islen Vident'aqua|r
    .req nivel=20;pre=220
step << Shaman
    >>|cffffd100Vuela al Cruce|r
    .fly Crossroads, >>Vuela a Crossroads
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock/Druid
    >>|cffffd100Vuela al Cruce|r
    .fly Crossroads, >>Vuela a Crossroads
step
    .se level,>=,29
    >>|cffffd100Korran|r
    .goto 1413,51.03,29.57
    .accept 1145 >>Acepta El enjambre crece - |cMC_FRIENDLY_Korran|r |cff9a9a9a(Korran: para Belgrom Destrozarroca en {zone:1454=Orgrimmar})|r
    .req nivel=29
step
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step << Skyborne
    >>|cffffd100Thrall|r
    >>Thrall espera en el Bastión Grommash, en Valle de la Sabiduría.
    .goto 1454,31.82,37.79
    .turnin -93739 >>Entrega Explorar la Horda - |cMC_FRIENDLY_Thrall|r
    .req pronta=1
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Entrena|r
    >>Entrena tus nuevos hechizos.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,35.72,86.9 << Priest
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Entrena tus hechizos de clase
step
    .se onquest,1145
    >>|cffffd100Belgrom Destrozarroca|r
    >>Belgrom Destrozarroca está en Valle del Honor, de camino a la puerta principal.
    .goto 1454,74.9,34.28
    .turnin -1145 >>Entrega El enjambre crece - |cMC_FRIENDLY_Belgrom Destrozarroca|r
    .goto 1454,74.9,34.28
    .accept 1146 >>Acepta El enjambre crece - |cMC_FRIENDLY_Belgrom Destrozarroca|r |cff9a9a9a(para Moktar Krin en {area:439=Shimmering Flats}, en la siguiente guía)|r
    .req nivel=29;pre=1145
step
    >>|cffffd100Zepelín a {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Paladin
    >>|cffffd100Garen Largo|r
    >>Garen Largo entrena a los paladines en {zone:1458=Undercity}.
    .goto 1458,47.36,15.24 << Paladin
    .trainer >>Entrena tus hechizos de clase
step << Shaman
    >>|cffffd100Maestro de vuelo de {zone:1458=Undercity}|r
    .goto 1458,63.1,48.3,20
step << Shaman
    >>|cffffd100Blandón de Siemprefuente|r
    >>Vuela a {area:228=Sepulcher}. Blandón de Siemprefuente está en la colina justo al suroeste: vence a la Manifestación de agua corrupta que está a su lado, pon sus brazales en el brasero, habla con Manifestación de agua menor y guarda Fragmento de Agua para Islen Vident'aqua. Sigue en vuelo hasta {area:272=Tarren Mill} desde {area:228=Sepulcher}.
    .fly The Sepulcher,228 >>Vuela a {area:228=The Sepulcher}
    .goto 1421,38.5,44.4
    .complete -63,1 >>Usa |cMC_LOOT_Sapta de agua|r |cff9a9a9a(Sapta de agua: bébelo junto a la piedra erguida para ver al elemental)|r
    .use 6637
    .goto 1421,38.78,44.26
    .complete -63,1 >>Recoge |cMC_LOOT_Brazales de manifestaciones corruptas|r (Manifestación menor de agua corrupta)
    .goto 1421,38.15,44.62
    .turnin -63 >>Entrega La llamada del agua - |cMC_FRIENDLY_Blandón de Siemprefuente|r
    .goto 1421,38.15,44.62
    .accept 100 >>Acepta La llamada del agua - |cMC_FRIENDLY_Blandón de Siemprefuente|r
    .req nivel=20;pre=63
    .goto 1421,38.65,44.55
    .turnin -100 >>Entrega La llamada del agua - |cMC_FRIENDLY_Manifestación de agua menor|r
    .goto 1421,38.65,44.55
    .accept 96 >>Acepta La llamada del agua - |cMC_FRIENDLY_Manifestación de agua menor|r |cff9a9a9a(para Islen Vident'aqua, en la siguiente guía)|r
    .req nivel=20;pre=100
step << Shaman
    >>|cffffd100Vuela a {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Vuela a {area:272=Tarren Mill}
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock/Druid
    >>|cffffd100Vuela a {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Vuela a {area:272=Tarren Mill}
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>El cartel de ¡Atención! cuelga junto a la posada; Boticario Lydon está dentro. Christoph Yabrigo, el cocinero junto a la posada, quiere carne de tortuga y vende las especias para ella.
    .goto 1424,62.47,19.72
    .accept 567 >>Acepta ¡Atención! - |cMC_FRIENDLY_¡Peligro!|r |cff9a9a9a(¡Atención!, el cartel junto a la posada)|r
    .req nivel=19
    .goto 1424,61.41,19.09
    .accept 509 >>Acepta Elixir de agonía - |cMC_FRIENDLY_Boticario Lydon|r |cff9a9a9a(Boticario Lydon, dentro)|r
    .req nivel=24
    .goto 1424,62.16,19.17
    .accept 7321 >>Acepta Sopa de tortuga reconfortante - |cMC_FRIENDLY_Christoph Yabrigo|r |cff9a9a9a(Christoph Yabrigo: Sopa de tortuga reconfortante, las Bocadientes del río al sur del pueblo)|r
    .req nivel=28;fechada=555;prof=185:1:Cooking
    .goto 1424,62.16,19.17
    .collect 3713,1 >>Recoge |cMC_LOOT_Especias calmantes|r (1) |cff9a9a9a(Especias calmantes, de Christoph Yabrigo)|r
step
    .se !turnedin,528
    >>|cffffd100Suma ejecutora Darthalia|r
    .goto 1424,62.34,20.11
    .accept 527 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19
step
    .se !turnedin,498
    >>|cffffd100Krusk|r
    >>Krusk quiere que liberes a sus dos exploradores de {area:275=Durnholde Keep}.
    .goto 1424,63.07,20.63
    .accept 498 >>Acepta El rescate - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, dentro)|r
    .req nivel=17
step
    .se !turnedin,528
    >>|cffffd100{area:286=Hillsbrad Fields}|r
    >>Al oeste, pasadas las colinas, hasta las granjas al este del pueblo de {area:287=Hillsbrad}. Granjero Ray trabaja el campo junto a la casa de labranza del norte, y Granjero Getz, el que está más al sureste; hay Mozos de labranza y Granjeros por todas partes. Cuidado: los guardias del Kirin Tor (55) patrullan los campos y caminos de {area:287=Hillsbrad} y atacan a la Horda: vigílalos y apártate de su camino.
    .goto 1424,35.3,41,40,0
    .goto 1424,35,38,15,0
    .goto 1424,34.9,45.9,38,0
    .goto 1424,33,35.2,40,0
    .goto 1424,30.9,37.6,40,0
    .complete -527,1 >>Mata |cMC_ENEMY_Granjero de Trabalomas|r
    .goto 1424,35.1,40.7,40,0
    .goto 1424,35.2,38,15,0
    .goto 1424,32.5,35.6,28,0
    .goto 1424,30.7,37.7,40,0
    .complete -527,2 >>Mata |cMC_ENEMY_Mozo de labranza de Trabalomas|r
    .goto 1424,33.22,34.76
    .complete -527,3 >>Mata |cMC_ENEMY_Granjero Ray|r
    .goto 1424,35.2,38
    .complete -527,4 >>Mata |cMC_ENEMY_Granjero Getz|r
step
    .se !turnedin,528
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Vuelve al este a {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -527 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 528 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19;pre=527
step
    .se !turnedin,528
    >>|cffffd100Campesinos de Trabalomas|r
    >>Vuelve a los campos: los Campesinos trabajan al sur de las casas de labranza. Cuidado: un campesino que huye y llega al ayuntamiento puede volver con refuerzos; las ralentizaciones o los enraizamientos impiden que escapen.
    .goto 1424,35,46,40,0
    .goto 1424,30.2,41.7,40,0
    .complete -528,1 >>Mata |cMC_ENEMY_Campesino de Trabalomas|r
step
    .se !turnedin,528
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.12,20.32
    .turnin -528 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
step
    .se !turnedin,529
    >>|cffffd100Suma ejecutora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 529 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19;pre=528
step
    .se !turnedin,498
    >>|cffffd100{area:275=Durnholde Keep}|r
    >>Al sureste del Molino Tarren. Drull y Tog'thar están encadenados en los edificios del patio del bastión, y cada cerradura necesita su llave: Carcelero Eston lleva el Llave de hierro mate para la de Drull, Carcelero Marlgen el Llave de oro bruñida para la de Tog'thar, ambos dentro del bastión. Mátalos primero y luego abre ambas cerraduras.
    .goto 1424,75.29,41.73,8,0
    .goto 1424,79.6,41.83,8,0
    .collect 3467,1 >>Recoge |cMC_LOOT_Llave de hierro mate|r (1) |cff9a9a9a(Llave de hierro mate, de Carcelero Eston)|r
    .goto 1424,78,40.16
    .collect 3499,1 >>Recoge |cMC_LOOT_Llave de oro bruñida|r (1) |cff9a9a9a(Llave de oro bruñida, de Carcelero Marlgen)|r
    .goto 1424,79.79,39.65
    .complete -498,2 >>Interactúa con |cMC_PICK_Cadena con bola de preso|r |cff9a9a9a(La bola y cadena de Tog'thar)|r
    .goto 1424,75.33,41.5
    .complete -498,1 >>Interactúa con |cMC_PICK_Cadena con bola de preso|r |cff9a9a9a(La bola y cadena de Drull)|r
step
    .se !turnedin,498
    >>|cffffd100Krusk|r
    >>Vuelve a {area:272=Tarren Mill}.
    .goto 1424,63.35,20.75
    .turnin -498 >>Entrega El rescate - |cMC_FRIENDLY_Krusk|r
step
    >>|cffffd100El río al sur de {area:272=Tarren Mill}: mátalos según te los encuentres|r
    .goto 1424,68.04,28.74,20,0
    .goto 1424,65.9,37.8,40,0
    .goto 1424,59.37,45.14,15,0
    .goto 1424,56.4,49.5,20,0
    .goto 1424,68.4,18.2,40,0
    .goto 1424,72.62,7.61,24,0
    .goto 1424,75.37,3.89,40,0
    .complete -7321,1 >>Recoge |cMC_LOOT_Carne de tortuga|r (Quijaforte) |cff9a9a9a(Carne de tortuga, de las Bocadientes)|r
    .req prof=185:1:Cooking
step
    >>|cffffd100Flores de Morrobarro|r
    >>Al sur del recodo del río, los gnolls Morrobarro (26-28) acampan en las colinas sobre {area:290=Dun Garok}; las flores crecen entre sus tiendas. Los chamanes curan y llaman a sus compañeros: atráelos primero.
    .goto 1424,64.2,61.4
    .complete -509,1 >>Recoge |cMC_LOOT_Flores de Morrobarro|r (Flor Morrobarro)
step
    >>|cffffd100Al norte de Costasur|r
    >>Desde las flores, vuelve al norte por el río y luego al oeste hasta el pueblo de {area:287=Hillsbrad}, bastante al norte de {area:271=Southshore} (sus guardias son de nivel 55).
    .goto 1424,60,42,20
step
    .se !turnedin,529
    >>|cffffd100La herrería|r
    >>Al oeste, por las estribaciones, hasta el pueblo de {area:287=Hillsbrad}: la herrería está en el centro. Herrero Verrintan y sus aprendices trabajan en la fragua; el Envío de hierro está apilado junto a ella. Ciudadano Wilkes recorre el lado oeste del pueblo; Granjero Kalaba trabaja el campo al sureste del pueblo.
    .goto 1424,32.11,44.42
    .complete -529,1 >>Mata |cMC_ENEMY_Herrero Verrintan|r
    .goto 1424,31.61,44.48
    .complete -529,2 >>Mata |cMC_ENEMY_Herrero aprendiz de Trabalomas|r
    .goto 1424,32,45.5
    .complete -529,3 >>Recoge |cMC_LOOT_Envío de hierro|r (Envío de hierro) |cff9a9a9a(Dentro)|r
    .goto 1424,30.6,40.5
    .complete -567,2 >>Mata |cMC_ENEMY_Ciudadano Wilkes|r |cff9a9a9a(Ciudadano Wilkes, en el lado oeste del pueblo)|r
    .goto 1424,35.88,46.57
    .complete -567,4 >>Mata |cMC_ENEMY_Granjero Kalaba|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Vuelve al este a {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -529 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 532 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19;pre=529
    .goto 1424,61.41,19.09
    .turnin -509 >>Entrega Elixir de agonía - |cMC_FRIENDLY_Boticario Lydon|r
    .goto 1424,61.41,19.09
    .accept 513 >>Acepta Elixir de agonía - |cMC_FRIENDLY_Boticario Lydon|r |cff9a9a9a(para el Maestro boticario Faranell, en la parada en {zone:1458=Undercity} al final de esta guía)|r
    .req nivel=24;pre=509
    .goto 1424,63.72,19.56
    .accept 552 >>Acepta La venganza de Helcular - |cMC_FRIENDLY_Novicio Thaivand|r |cff9a9a9a(Novicio Thaivand, en el pueblo: Vara de Helcular, de los yetis de camino al ayuntamiento)|r
    .req nivel=29
    .goto 1424,62,19.75
    .accept 546 >>Acepta Recuerdos de muerte - |cMC_FRIENDLY_Guardia de la Muerte Samsa|r
    .req nivel=20;pre=527
step
    >>|cffffd100Vara de Helcular|r
    >>Al oeste del Molino Tarren, los Yetis de cuevas y los Yetis feroces (30-32) llenan {area:277=Foothill Caverns}, en las colinas; más o menos uno de cada dieciséis lleva la vara. Quédate en estas cavernas: los Yetis monteses y Yetis gigantes (32-34) de la cueva más al norte también la llevan, pero pegan fuerte y van en parejas.
    .goto 1424,44.5,29.4
    .complete -552,1 >>Recoge |cMC_LOOT_Vara de Helcular|r (Yeti de cuevas, Yeti feroz, Yeti gigante)
step
    >>|cffffd100Ayuntamiento|r
    .goto 1424,32.06,42.43
    .complete -532,2 >>Mata |cMC_ENEMY_Consejero de Trabalomas|r
    .goto 1424,29.73,41.75
    .complete -532,3 >>Interactúa con |cMC_PICK_Proclamación de Trabalomas|r |cff9a9a9a(Proclamación de Trabalomas, dentro)|r
    .goto 1424,29.52,41.53
    .complete -532,4 >>Recoge |cMC_LOOT_Registro de Trabalomas|r (Registro de Trabalomas) |cff9a9a9a(Dentro)|r
    .goto 1424,29.51,42.41
    .complete -567,1 >>Mata |cMC_ENEMY_Dependiente Horracio Corzalbal|r |cff9a9a9a(Dentro)|r
    .goto 1424,29.67,41.64
    .complete -532,1 >>Mata |cMC_ENEMY_Magistrado Ladoquemao|r |cff9a9a9a(Dentro)|r
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Vuelve al este a {area:272=Tarren Mill}.
    .goto 1424,62.12,20.32
    .turnin -532 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.12,20.32
    .accept 539 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19;pre=532
    .goto 1424,63.72,19.56
    .turnin -552 >>Entrega La venganza de Helcular - |cMC_FRIENDLY_Novicio Thaivand|r
    >>El siguiente encargo de Thaivand, las llamas, te manda entre los Yetis monteses y Yetis gigantes (32-34) y a la tumba de Helcular dentro de {area:271=Southshore}: sáltalo.
step
    >>|cffffd100{area:288=Azurelode Mine}|r
    >>Ve al suroeste pasando el pueblo de {area:287=Hillsbrad} hasta {area:288=Azurelode Mine}. Los mineros trabajan dentro de {area:288=Azurelode Mine}, bajo la colina: entra por su boca del lado oeste, adonde la flecha lleva primero. Los mineros (26-27) trabajan en los túneles; Supervisor Bonds (30) y Minero Hackett (29) están al fondo.
    .goto 1424,28.2,56.5,40,0
    .goto 1424,29.7,53.7,40,0
    .goto 1424,30.9,58.3,40,0
    .goto 1424,31.9,54.7,22,0
    .goto 1424,31.8,52.5,23,0
    .complete -539,2 >>Mata |cMC_ENEMY_Minero de Trabalomas|r
    .goto 1424,31.8,52.7
    .complete -567,3 >>Mata |cMC_ENEMY_Minero Hackett|r
    .goto 1424,31.21,56.01
    .complete -539,1 >>Mata |cMC_ENEMY_Supervisor Bonds|r |cff9a9a9a(Dentro de {area:288=Azurelode Mine})|r
    .goto 1424,29.5,56.5,40,0
    .goto 1424,29.5,52.8,40,0
    .goto 1424,31.5,53.4,40,0
    .goto 1424,34.9,45.9,40,0
    .goto 1424,35.2,40.8,40,0
    .goto 1424,35.1,38,40,0
    .goto 1424,32.8,35.3,40,0
    .goto 1424,27.1,60.3,40,0
    .complete -546,1 >>Recoge |cMC_LOOT_Calavera humana de Trabalomas|r (Supervisor de Trabalomas, Pícaro de la Hermandad, Velador de la Hermandad)
step
    .se onquest,7321
    .se !has,3712,10
    >>|cffffd100Termina de conseguir la Carne de tortuga|r
    .goto 1424,68,24,15,0
    .goto 1424,68.4,18.2,40,0
    .complete -7321,1 >>Recoge |cMC_LOOT_Carne de tortuga|r (Quijaforte)
    .req prof=185:1:Cooking
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Vuelve al noreste a {area:272=Tarren Mill}, pasando bien al norte de {area:271=Southshore} (sus guardias son de nivel 55).
    .goto 1424,62.16,19.17
    .turnin -7321 >>Entrega Sopa de tortuga reconfortante - |cMC_FRIENDLY_Christoph Yabrigo|r
    .req prof=185:1:Cooking
    .goto 1424,62.34,20.11
    .turnin -539 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.34,20.11
    .turnin -567 >>Entrega ¡Atención! - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62,19.75
    .turnin -546 >>Entrega Recuerdos de muerte - |cMC_FRIENDLY_Guardia de la Muerte Samsa|r
    .goto 1424,63.07,20.63
    .accept 533 >>Acepta Infiltración - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, dentro: Infiltration, para la visita de 38-39 (su Sindicato es de nivel 32-35))|r
    .req nivel=29;pre=498
    >>Guarda Infiltration en tu registro: su Sindicato (32-35) está por encima de ti ahora, y la guía de 38-39 (Alterac y Arathi) la hace en su primera vuelta por {area:272=Tarren Mill}.
step
    .se level,<,30
    >>|cffffd100Nivel 30|r
    .goto 1424,68.4,18.2,40,0
    .goto 1424,68.1,28.9,40,0
    .goto 1424,65.9,37.8,40,0
    .goto 1424,59.2,45,40,0
    .goto 1424,56.1,53.9,40,0
    .xp 30 >>Alcanza el nivel 30
step
    .se level,>=,30
    >>|cffffd100Vacuamirada, Bel'varil y Sebo|r
    >>Magus Wordeen Vacuamirada y Vigilante Bel'varil están dentro de la posada, y Sebo justo fuera. Sus misiones se ofrecen desde el nivel 30; por debajo, la primera parada en {area:272=Tarren Mill} de la guía de 38-39 las recoge.
    .goto 1424,61.5,20.81
    .accept 544 >>Acepta Colarse en la cárcel - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r |cff9a9a9a(Magus Wordeen Vacuamirada, dentro: Colarse en la cárcel, para la visita de 38-39 (los traidores del cráter de {area:279=Dalaran} son de nivel 33-35))|r
    .req nivel=30
    .goto 1424,61.5,20.81
    .accept 93680 >>Acepta Key to the City - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r |cff9a9a9a(Magus Wordeen Vacuamirada: Key to the City, junto con Colarse en la cárcel en la visita de 38-39)|r
    .req nivel=30
    .goto 1424,61.46,20.91
    .accept 556 >>Acepta Muestras de piedra - |cMC_FRIENDLY_Vigilante Bel'varil|r |cff9a9a9a(Vigilante Bel'varil, dentro: Muestras de piedra, junto con el cráter en la visita de 38-39)|r
    .req nivel=30
    .goto 1424,61.76,19.63
    .accept 676 >>Acepta La Sentencia - |cMC_FRIENDLY_Sebo|r |cff9a9a9a(Sebo, fuera de la posada: los ogros Puño de Roca (32-34) en la visita a Arathi de 38-39)|r
    .req nivel=30;fechada=677
    >>Guarda estas en tu registro: sus campamentos están de dos a cuatro niveles por encima de ti ahora, y la guía de 38-39 las hace en su primera vuelta por {area:272=Tarren Mill} y en {area:321=Hammerfall}.
step
    .se group
    >>|cffffd100La batalla de Trabalomas en grupo|r
    >>La última batalla de Darthalia es en {area:290=Dun Garok}, la fortaleza enana al sureste de {area:271=Southshore}: todos los enanos de ahí son élite (28-32), también Capitán Ferrocolina. Mucha experiencia si tienes grupo para ello.
    .goto 1424,62.12,20.32
    .accept 541 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .req nivel=19;pre=539
step
    .se group
    >>|cffffd100La espada de Humbert en grupo|r
    >>La espada de Guardia de la Muerte Humbert la sueltan los mismos enanos de {area:290=Dun Garok} (más o menos uno de cada doce).
    .goto 1424,62.6,20.3
    .accept 547 >>Acepta La espada de Humbert - |cMC_FRIENDLY_Guardia de la Muerte Humbert|r
    .req nivel=26
step
    .se onquest,541+547
    >>|cffffd100{area:290=Dun Garok}|r
    >>Despeja {area:290=Dun Garok} desde la puerta hacia adentro; los enanos huyen a pedir ayuda al 30 % de salud.
    .goto 1424,71.2,79,40,0
    .goto 1424,70.1,73.8,27,0
    .complete -541,1 >>Mata |cMC_ENEMY_Montaraz de Dun Garok|r
    .goto 1424,71,78.3,40,0
    .goto 1424,72,80.4,25,0
    .goto 1424,71.4,74.7,15,0
    .complete -541,2 >>Mata |cMC_ENEMY_Fusilero de Dun Garok|r
    .goto 1424,71.6,79.2
    .complete -541,3 >>Mata |cMC_ENEMY_Sacerdote de Dun Garok|r
    .goto 1424,72.2,79.8
    .complete -541,4 >>Mata |cMC_ENEMY_Capitán Ferrocolina|r
    .goto 1424,71.2,79
    .complete -547,1 >>Recoge |cMC_LOOT_Espada de Humbert|r (Sacerdote de Dun Garok, Fusilero de Dun Garok, Montaraz de Dun Garok)
step
    .se onquest,541
    >>|cffffd100{area:272=Tarren Mill}|r
    .goto 1424,62.36,20.52
    .turnin -541 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r
    .goto 1424,62.36,20.52
    .accept 550 >>Acepta La batalla de Trabalomas - |cMC_FRIENDLY_Suma ejecutora Darthalia|r |cff9a9a9a(para Varimathras en {zone:1458=Undercity}, al final de esta guía)|r
    .req nivel=19;pre=541
step
    .se onquest,547
    >>|cffffd100Guardia de la Muerte Humbert|r
    .goto 1424,62.6,20.3
    .turnin -547 >>Entrega La espada de Humbert - |cMC_FRIENDLY_Guardia de la Muerte Humbert|r
step
    >>|cffffd100Vuela a {area:1497=Undercity}|r
    .fly Undercity,1497 >>Vuela a {area:1497=Undercity}
step
    >>|cffffd100Maestro boticario Faranell|r
    >>Maestro boticario Faranell está en el Apothecarium, en Barrio Real.
    .goto 1458,48.68,69.35
    .turnin -513 >>Entrega Elixir de agonía - |cMC_FRIENDLY_Maestro boticario Faranell|r
    >>La siguiente misión de Faranell, Elixir de agonía, requiere un Elixir de sangre de trol inferior (Alchemy) y la costa de {area:287=Hillsbrad}: déjala.
step
    .se onquest,550
    >>|cffffd100Varimathras|r
    >>Varimathras está junto a Sylvanas en Barrio Real.
    .goto 1458,55.87,91.49
    .turnin -550 >>Entrega La batalla de Trabalomas - |cMC_FRIENDLY_Varimathras|r
step
    .se group
    >>|cffffd100Calder Gray|r
    >>Calder Gray está en el Apothecarium. Su Thundering Hearts es para Stormheart, un élite de nivel 30 que recorre el cañón al este de {area:484=Freewind Post}, en el camino de la siguiente guía hacia {area:439=Shimmering Flats}.
    .goto 1458,49.42,70.69
    .accept 97985 >>Acepta Thundering Hearts - |cMC_FRIENDLY_Calder Gray|r |cff9a9a9a(Calder Gray: vuelve con él en la próxima parada en {zone:1458=Undercity}, hacia el nivel 38)|r
    .req nivel=25
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Instructores de {zone:1458=Undercity}|r
    >>Entrena mientras estés en {zone:1458=Undercity}: los instructores están en Barrio de la Guerra, Barrio de los Pícaros y Barrio de la Magia (paladines: Garen Largo).
    .goto 1458,47.49,19.26 << Priest
    .goto 1458,83.91,72.08 << Rogue
    .goto 1458,47.08,17.04 << Warrior
    .goto 1458,47.36,15.24 << Paladin
    .goto 1458,85.07,14.36 << Mage
    .goto 1458,85.92,15.46 << Warlock
    .trainer >>Entrena tus hechizos de clase
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Zepelín a {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.8,20
step
    .se level,>=,30
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Las relaciones de la Alianza|r
    >>El zepelín aterriza en la torre que hay fuera de la puerta principal de {zone:1454=Orgrimmar}. Craven Drok recorre La Calle Mayor: si no está en la flecha, búscalo por sus calles al suroeste. Keldran está en Valle de los Espíritus, en el lado oeste de la ciudad.
    .goto 1454,46.19,50.35
    .accept 1431 >>Acepta Las relaciones de la Alianza - |cMC_FRIENDLY_Craven Drok|r |cff9a9a9a(Craven Drok: se ofrece desde el nivel 30)|r
    .req nivel=30
    .goto 1454,22.46,54.03
    .turnin -1431 >>Entrega Las relaciones de la Alianza - |cMC_FRIENDLY_Keldran|r
    .goto 1454,22.46,54.03
    .accept 1432 >>Acepta Las relaciones de la Alianza - |cMC_FRIENDLY_Keldran|r |cff9a9a9a(para Takata Hoja de Acero en {zone:1443=Desolace}, más adelante en esta guía)|r
    .req nivel=30;pre=1431
step << Hunter/Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Instructores de {zone:1454=Orgrimmar}|r
    >>Entrena mientras estás en la ciudad.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,66.25,18.6 << Hunter
    .trainer >>Entrena tus hechizos de clase
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Searn Guardafogo|r
    >>Searn Guardafogo está en Valle de la Sabiduría.
    .goto 1454,37.9,37.59
    .accept 1531 >>Acepta La llamada del aire - |cMC_FRIENDLY_Searn Guardafogo|r |cff9a9a9a(Searn Guardafogo: para Prate Vidente de las Nubes junto a {area:484=Freewind Post}, más adelante en esta guía)|r
    .req nivel=30;fechada=1532+96136
step
    .se !turnedin,1145
    .se !onquest,1145
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Vuela al Cruce|r
    >>El enjambre crece de Korran requería nivel 29 en la parada en el Cruce de la guía anterior: acéptala ahora, con un vuelo corto al Cruce y de vuelta.
    .fly Crossroads, >>Vuela a Crossroads
step
    .se !turnedin,1145
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Korran|r
    >>Korran está junto al maestro de vuelo del Cruce.
    .goto 1413,51.03,29.57
    .accept 1145 >>Acepta El enjambre crece - |cMC_FRIENDLY_Korran|r |cff9a9a9a(Korran: para Belgrom Destrozarroca en {zone:1454=Orgrimmar})|r
    .req nivel=29
step
    .se onquest,1145
    >>|cffffd100Vuelve a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    .se onquest,1145
    >>|cffffd100Belgrom Destrozarroca|r
    >>Belgrom Destrozarroca está en Valle del Honor.
    .goto 1454,75.11,34.13
    .turnin -1145 >>Entrega El enjambre crece - |cMC_FRIENDLY_Belgrom Destrozarroca|r
    .goto 1454,75.15,34.11
    .accept 1146 >>Acepta El enjambre crece - |cMC_FRIENDLY_Belgrom Destrozarroca|r |cff9a9a9a(para Moktar Krin en {area:439=Shimmering Flats}, más adelante en esta guía)|r
    .req nivel=29;pre=1145
step
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Maestro de vuelo de {zone:1454=Orgrimmar}|r
    .goto 1454,45.3,63.7,20
step << Druid
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Vuela de {zone:1454=Orgrimmar} a {area:1638=Thunder Bluff} y entrena con Turak Runatótem en {area:1639=Elder Rise}; desde allí, sigue volando a {area:484=Freewind Post}.
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
    .goto 1456,76.88,27.24 << Druid
    .trainer >>Entrena tus hechizos de clase
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Islen Vident'aqua|r
    >>Vuela de {zone:1454=Orgrimmar} a {area:392=Ratchet}. Islen Vident'aqua acampa en la costa, a poca distancia al sur del pueblo; desde {area:392=Ratchet}, sigue volando a {area:484=Freewind Post}.
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
    .goto 1413,65.77,43.76
    .turnin -96 >>Entrega La llamada del agua - |cMC_FRIENDLY_Islen Vident'aqua|r
step << Druid
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Shaman
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Warrior/Paladin/Hunter/Rogue/Priest/Mage/Warlock
    .pular freewind-post,!onquest,96+1146+1150
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Shaman
    #label freewind-post
    >>|cffffd100Prate Vidente de las Nubes|r
    >>Prate Vidente de las Nubes se esconde en una pequeña cueva en la pared del cañón, al noreste del puesto, de camino al este.
    .goto 1441,53.52,42.66
    .turnin -1531 >>Entrega La llamada del aire - |cMC_FRIENDLY_Prate Vidente de las Nubes|r
    >>Prate Vidente de las Nubes también inicia Elemental Aid ({area:1717=Razorfen Kraul}), la cadena de 33-40 hasta las armas de la Tempestad: forever/class/shaman/call-of-air-horde.
step
    .se !turnedin,1149
    >>|cffffd100Dorn Acechallanos|r
    >>Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen. Dorn Acechallanos espera en la meseta justo al noreste de {area:484=Freewind Post}, cruzando los puentes de cuerda. Para Prueba de fe, salta desde el final de los tablones a su lado: aterrizarás sano y salvo.
    .goto 1441,53.86,41.61
    .accept 1149 >>Acepta Prueba de fe - |cMC_FRIENDLY_Dorn Acechallanos|r
    .req nivel=25
    .complete -1149 >>Completa Prueba de fe
    .goto 1441,53.86,41.61
    .turnin -1149 >>Entrega Prueba de fe - |cMC_FRIENDLY_Dorn Acechallanos|r
step
    >>|cffffd100Dorn Acechallanos|r
    >>Dorn Acechallanos espera en la meseta justo al noreste de {area:484=Freewind Post}, cruzando los puentes de cuerda.
    .goto 1441,53.86,41.61
    .accept 1150 >>Acepta Prueba de resistencia - |cMC_FRIENDLY_Dorn Acechallanos|r |cff9a9a9a(Dorn Acechallanos: Grenka Aullasangre, en la guarida de arpías al oeste del puesto)|r
    .req nivel=25;pre=1149
step
    .se !turnedin,98070
    >>|cffffd100Jandia|r
    .goto 1441,46.06,51.57
    .accept 98070 >>Acepta Stop the Screeching - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia: las arpías chillonas de {area:487=Roguefeather Den})|r
    .req nivel=25
    .goto 1441,46.06,51.57
    .accept 98069 >>Acepta Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r |cff9a9a9a(Jandia: sus suministros robados están en la misma guarida de arpías)|r
    .req nivel=25
step
    >>|cffffd100{area:483=The Screeching Canyon}: mátalos según te los encuentres|r
    .goto 1441,27.9,50.5,29,0
    .goto 1441,27.3,47.7,29,0
    .goto 1441,26.7,52.8,27,0
    .goto 1441,26.9,55.6,15,0
    .complete -98070,2 >>Mata |cMC_ENEMY_Malapluma estridente|r
    .goto 1441,26.6,53.2,40,0
    .goto 1441,26.3,56,15,0
    .complete -98070,3 >>Mata |cMC_ENEMY_Clamavientos estridente|r
    .goto 1441,26.5,52.3,15,0
    .goto 1441,26.4,55.3,20,0
    .goto 1441,28.1,48.4,28,0
    .complete -98070,1 >>Mata |cMC_ENEMY_Arpía estridente|r
    .goto 1441,25.82,52.44,8,0
    .goto 1441,25.87,55.65,8,0
    .goto 1441,26.05,56,8,0
    .goto 1441,26.06,54.82,8,0
    .goto 1441,26.15,52.36,8,0
    .goto 1441,26.23,55.46,8,0
    .goto 1441,26.4,52.19,8,0
    .goto 1441,26.41,52.99,8,0
    .complete -98069,1 >>Recoge |cMC_LOOT_Suministros de Viento Libre robados|r (Stolen Freewind Supplies) |cff9a9a9a(Stolen Freewind Supplies, en el suelo alrededor de la guarida)|r
    .goto 1441,26.8,55.4
    .complete -1150,1 >>Recoge |cMC_LOOT_Garra de Grenka|r (Grenka Aullasangre) |cff9a9a9a(Garra de Grenka, de Grenka Aullasangre)|r
step
    .se !turnedin,98070
    >>|cffffd100Jandia|r
    >>Vuelve al este a {area:484=Freewind Post}.
    .goto 1441,46.06,51.57
    .turnin -98070 >>Entrega Stop the Screeching - |cMC_FRIENDLY_Jandia|r
    .goto 1441,46.06,51.57
    .turnin -98069 >>Entrega Stolen Freewind Supplies - |cMC_FRIENDLY_Jandia|r
step
    >>|cffffd100Dorn Acechallanos|r
    >>Cruza de nuevo a la meseta de Dorn Acechallanos, al noreste del poblado, y baja en el elevador al fondo del cañón. La siguiente prueba de Dorn Acechallanos, Rok'Alim el Aporreador, es élite: déjala.
    .goto 1441,53.86,41.61
    .turnin -1150 >>Entrega Prueba de resistencia - |cMC_FRIENDLY_Dorn Acechallanos|r
step
    .se onquest,1146
    >>|cffffd100Moktar Krin|r
    >>Baja por el elevador y sigue el cañón al este. Moktar Krin acampa en el borde noroeste de las salinas.
    .goto 1441,67.52,63.96
    .turnin -1146 >>Entrega El enjambre crece - |cMC_FRIENDLY_Moktar Krin|r
    .goto 1441,67.52,63.96
    .accept 1147 >>Acepta El enjambre crece - |cMC_FRIENDLY_Moktar Krin|r
    .req nivel=29;pre=1146
step
    .se turnedin,1146
    .se available,1147,29,1146,,
    >>|cffffd100Moktar Krin|r
    >>La segunda parte de El enjambre crece ya está entregada: acepta la tercera de Moktar Krin, en el borde noroeste de las salinas.
    .goto 1441,67.52,63.96
    .accept 1147 >>Acepta El enjambre crece - |cMC_FRIENDLY_Moktar Krin|r
    .req nivel=29;pre=1146
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>Los goblins y los gnomos de {area:2240=Mirage Raceway} son neutrales y dan misiones a ambas facciones.
    .goto 1441,77.67,77.21
    .accept 1110 >>Acepta Piezas de coches cohete - |cMC_FRIENDLY_Kravel Karbarbán|r
    .req nivel=28
    .goto 1441,77.67,77.21
    .accept 5762 >>Acepta Hemet Decautela - |cMC_FRIENDLY_Kravel Karbarbán|r |cff9a9a9a(La caja de Kravel Karbarbán para Hemet Decautela en Tuercespina, más adelante en la ruta)|r
    .req nivel=28
    .goto 1441,77.95,77.15
    .accept 1104 >>Acepta Veneno de escórpidos salados - |cMC_FRIENDLY_Fizzle Pernolatón|r
    .req nivel=28
    .goto 1441,78.03,77.06
    .accept 1105 >>Acepta Caparazones endurecidos - |cMC_FRIENDLY_Wizzle Pernolatón|r
    .req nivel=28
    .goto 1441,80.05,75.86
    .accept 1176 >>Acepta Menos peso - |cMC_FRIENDLY_Pozík|r
    .req nivel=29
    .goto 1441,81.5,77.9
    .accept 1175 >>Acepta Un bache en la carretera - |cMC_FRIENDLY_Maestro rastreador Zherin|r
    .req nivel=28
step
    >>|cffffd100{area:439=Shimmering Flats}: mátalos según te los encuentres|r
    >>Al noreste del circuito, hacia los llanos. Los Basiliscos Gapo Salino (30-31) toman el sol al noroeste, y las Tortugas brillavalva (30-31) deambulan entre ellos en los llanos occidentales; los Carroñeros de los Llanos de Sal y los buitres sobrevuelan los llanos orientales. Cada buitre suelta un hueso y más o menos una de cada tres tortugas un caparazón. Cuidado: Carroñeros y buitres usan Ejecutar cuando tienes poca salud.
    .goto 1441,75.7,57.3,40,0
    .goto 1441,77.4,59.3,40,0
    .goto 1441,74.5,60.5,40,0
    .goto 1441,76.3,53.3,40,0
    .goto 1441,77.6,64.9,40,0
    .goto 1441,68.7,61.9,40,0
    .goto 1441,71.1,66.9,40,0
    .complete -1175,1 >>Mata |cMC_ENEMY_Basilisco Gapo Salino|r
    .goto 1441,74.7,56.4,40,0
    .goto 1441,76.2,58.6,40,0
    .goto 1441,76.5,53.8,40,0
    .goto 1441,74.9,62.4,40,0
    .goto 1441,82.6,54.6,40,0
    .complete -1105,1 >>Recoge |cMC_LOOT_Caparazón de tortuga endurecido|r (Tortuga brillavalva, Cavapozos caparallante) |cff9a9a9a(Caparazón de tortuga endurecido, de las Tortugas brillavalva de los llanos occidentales)|r
    .goto 1441,87.9,65.4
    .complete -1176,1 >>Recoge |cMC_LOOT_Hueso hueco de buitre|r (Carroñero de los Llanos de Sal, Buitre del Desierto de Sal)
    .goto 1441,74.7,56.4,40,0
    .goto 1441,73.4,58.9,40,0
    .goto 1441,74.1,60.7,40,0
    .goto 1441,71,57,40,0
    .goto 1441,78,53.6,40,0
    .goto 1441,72.3,62.8,40,0
    .goto 1441,74.1,63.7,40,0
    .goto 1441,79.5,59.1,40,0
    .complete -1110,1 >>Recoge |cMC_LOOT_Partes de coche cohete|r (Restos del coche cohete) |cff9a9a9a(Restos del coche cohete, por todos los llanos del norte: recógelos en los llanos occidentales, lejos de los Sacudidores)|r
    .goto 1441,74.7,56.4,15,0
    .goto 1441,74.8,59.7,40,0
    .goto 1441,72.3,57,40,0
    .goto 1441,77,52.8,40,0
    .goto 1441,78.2,55.9,40,0
    .goto 1441,75.4,68.5,40,0
    .goto 1441,78.9,67.9,40,0
    .complete -1104,1 >>Recoge |cMC_LOOT_Veneno de escórpido salado|r (Atracador escórpido) |cff9a9a9a(Veneno de escórpidos salados, de los atracadores escórpidos de la mitad norte)|r
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>De vuelta al suroeste, a la pista de carreras.
    .goto 1441,77.67,77.21
    .turnin -1110 >>Entrega Piezas de coches cohete - |cMC_FRIENDLY_Kravel Karbarbán|r
    .goto 1441,77.67,77.21
    .accept 1111 >>Acepta Maestro de los muelles Vertipeluca - |cMC_FRIENDLY_Kravel Karbarbán|r |cff9a9a9a(Kravel Karbarbán: su pedido de piezas va para Maestro de los muelles Vertipeluca en {area:392=Ratchet}, más adelante en la ruta)|r
    .req nivel=30
    .goto 1441,77.95,77.15
    .turnin -1104 >>Entrega Veneno de escórpidos salados - |cMC_FRIENDLY_Fizzle Pernolatón|r
    .goto 1441,78.03,77.06
    .turnin -1105 >>Entrega Caparazones endurecidos - |cMC_FRIENDLY_Wizzle Pernolatón|r
    .goto 1441,77.95,77.15
    .accept 1106 >>Acepta Martek el Exiliado - |cMC_FRIENDLY_Fizzle Pernolatón|r |cff9a9a9a(Fizzle Pernolatón: su carta va para Martek en {zone:1418=Badlands}, a nivel 39)|r
    .req nivel=26;todas=1104+1105
    .goto 1441,80.05,75.86
    .turnin -1176 >>Entrega Menos peso - |cMC_FRIENDLY_Pozík|r
    .goto 1441,80.05,75.86
    .accept 1178 >>Acepta Patrocinio goblin - |cMC_FRIENDLY_Pozík|r |cff9a9a9a(Pozík: para Gazlowe en {area:392=Ratchet}, más adelante en la ruta)|r
    .req nivel=29;pre=1176
step
    .se level,<,32
    >>|cffffd100Nivel 32|r
    >>El sur de los llanos y la excavación silítida son de nivel 32-35, y las misiones de {zone:1443=Desolace}, 32-38. ¿Sigues por debajo de 32 tras las entregas del circuito? Vuelve al norte de los llanos: los Atracadores escórpidos (31-32) deambulan entre basiliscos y tortugas; mátalos hasta el nivel 32 y deja en paz a los Sacudidores caparallantes (34-35) y los Terrores escórpidos (33-34). O, con grupo, haz la mazmorra {area:1717=Razorfen Kraul}.
    .goto 1441,74.8,59.7,40,0
    .goto 1441,72.3,57,40,0
    .goto 1441,69.7,64.2,40,0
    .goto 1441,70.4,68.9,40,0
    .goto 1441,71.7,73.3,40,0
    .goto 1441,75.4,68.5,40,0
    .goto 1441,78.9,67.9,40,0
    .goto 1441,82.8,67.7,40,0
    .xp 32 >>Alcanza el nivel 32 |cff9a9a9a(sube nivel con Atracador escórpido)|r
step
    >>|cffffd100Las salinas del sur|r
    >>Al sur del circuito, los Vitropiel Gapo Salino (32-33) y los Contempladores (34-35) recorren el extremo de los llanos. Cuidado: los Contempladores de nivel 35 aún pueden superarte en dos niveles: atráelos de uno en uno desde el borde del campamento, nunca dos a la vez.
    .goto 1441,78.4,87.9
    .complete -1175,2 >>Mata |cMC_ENEMY_Vitropiel Gapo Salino|r
    .goto 1441,77.1,88.4,40,0
    .goto 1441,76.5,86.3,40,0
    .goto 1441,79.3,88.3,40,0
    .goto 1441,77.7,83.6,40,0
    .complete -1175,3 >>Mata |cMC_ENEMY_Observador Gapo Salino|r
step
    .se onquest,1147
    >>|cffffd100{area:479=The Rustmaul Dig Site}|r
    >>Al oeste, los silítidos infestan la excavación. Buscadores y Zánganos de la colmena caminan entre los montículos; los Invasores (34-35) se quedan dentro de la cueva de la colmena. El primer silítido que mates suelta un Caparazón de silítido rajado: ábrelo.
    .goto 1441,69.8,83.3,39,0
    .goto 1441,71.7,83.3,15,0
    .complete -1147,1 >>Mata |cMC_ENEMY_Buscador silítido|r
    .goto 1441,68,85.7,40,0
    .goto 1441,69.7,83.1,40,0
    .goto 1441,70.6,86.2,40,0
    .complete -1147,2 >>Mata |cMC_ENEMY_Zángano de la Colmena silítida|r
    .goto 1441,64.8,86
    .complete -1147,3 >>Mata |cMC_ENEMY_Invasor silítido|r
    .goto 1441,64.5,85.9,40,0
    .goto 1441,67.6,86,40,0
    .goto 1441,68.3,82.2,40,0
    .goto 1441,69.1,88.5,40,0
    .goto 1441,69.7,85.7,40,0
    .goto 1441,70.8,83.4,40,0
    .collect 5877,1 >>Recoge |cMC_LOOT_Caparazón de silítido rajado|r (1)
    .accept 1148 >>Acepta Pedazos del enjambre
    .req nivel=28;item=5877
step
    >>|cffffd100Moktar Krin|r
    >>Al norte desde la excavación hasta el campamento de Moktar Krin, en el borde occidental de las salinas.
    .goto 1441,67.52,63.96
    .turnin -1147 >>Entrega El enjambre crece - |cMC_FRIENDLY_Moktar Krin|r
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>Ve al este hasta el circuito, de camino al sur hacia {area:976=Gadgetzan}.
    .goto 1441,81.5,77.9
    .turnin -1175 >>Entrega Un bache en la carretera - |cMC_FRIENDLY_Maestro rastreador Zherin|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Al sur desde el circuito, cruzando la frontera de {zone:1446=Tanaris}, hasta {area:976=Gadgetzan}, el pueblo goblin amurallado: aprende su ruta de vuelo y vuelve volando a {area:484=Freewind Post} desde allí, que es más rápido que cruzar a pie las salinas hacia el oeste, y las siguientes guías vuelan directamente a {area:976=Gadgetzan}.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Aprende la ruta de vuelo: {area:976=Gadgetzan} - |cMC_FRIENDLY_Bulkrek Puñofuria|r
step
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step
    >>|cffffd100{area:484=Freewind Post}|r
    >>Vigiarrisco Cuernolargo está en medio del puesto, de camino al maestro de vuelo.
    .goto 1441,45.54,50.72
    .accept 5361 >>Acepta Árbol genealógico - |cMC_FRIENDLY_Vigiarrisco Cuernolargo|r |cff9a9a9a(Vigiarrisco Cuernolargo: para Nataka Cuerno Largo en {zone:1443=Desolace}, a continuación)|r
    .req nivel=32
    .goto 1441,44.89,50.51
    .vendor >>Vende la basura
step
    >>|cffffd100Vuela a {area:460=Sun Rock Retreat}|r
    .fly Sun Rock Retreat,460 >>Vuela a {area:460=Sun Rock Retreat}
step
    >>|cffffd100{zone:1443=Desolace}|r
    .goto 1443,60.9,61.9,20
step
    >>|cffffd100{area:2617=Scrabblescrew's Camp}|r
    >>Dirígete al sur, saliendo de Sierra Espolón hacia {zone:1443=Desolace}, y sigue el camino al sur hasta el campamento de Smeed Mezclatornillos.
    .goto 1443,60.76,61.84
    .accept 5561 >>Acepta El rodeo kodo - |cMC_FRIENDLY_Smeed Mezclatornillos|r
    .req nivel=30
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>Felgur Doscortes está en el puesto, Nataka Cuerno Largo arriba en su loma; Takata Hoja de Acero y Maurin Partehuesos esperan en la loma al oeste, sobre {area:596=Kodo Graveyard}.
    .goto 1443,56.17,59.49
    .accept 1365 >>Acepta Khan Dez'hepah - |cMC_FRIENDLY_Felgur Doscortes|r
    .req nivel=30
    .goto 1443,55.34,55.71
    .turnin -5361 >>Entrega Árbol genealógico - |cMC_FRIENDLY_Nataka Cuerno Largo|r
step
    .se onquest,1432
    >>|cffffd100Takata Hoja de Acero|r
    .goto 1443,52.5,54.31
    .turnin -1432 >>Entrega Las relaciones de la Alianza - |cMC_FRIENDLY_Takata Hoja de Acero|r
step
    >>|cffffd100Takata Hoja de Acero y Maurin Partehuesos|r
    .goto 1443,52.5,54.31
    .accept 1433 >>Acepta Las relaciones de la Alianza - |cMC_FRIENDLY_Takata Hoja de Acero|r
    .req nivel=30;pre=1432
    .goto 1443,52.5,54.31
    .accept 1434 >>Acepta La contaminación del sátiro - |cMC_FRIENDLY_Takata Hoja de Acero|r
    .req nivel=25;pre=1432
    .goto 1443,52.14,53.42
    .turnin -1433 >>Entrega Las relaciones de la Alianza - |cMC_FRIENDLY_Maurin Partehuesos|r
    .goto 1443,52.14,53.42
    .accept 1435 >>Acepta Los espíritus ardientes - |cMC_FRIENDLY_Maurin Partehuesos|r
    .req nivel=25;pre=1433
step
    >>|cffffd100{area:2405=Ethel Rethor}|r
    .goto 1443,38.83,27.1
    .accept 5741 >>Acepta El Cetro de la Luz - |cMC_FRIENDLY_Azore Aldamort|r
    .req nivel=30
step
    >>|cffffd100{area:599=Thunder Axe Fortress}|r
    >>Ve al este hasta {area:599=Thunder Axe Fortress}. Debilita a un cultista Filo Ardiente y usa la Gema ardiente sobre él antes de que muera para llenar una Gema ardiente imbuida. El Vidente Filo Ardiente está en el piso superior de la fortaleza con el Cetro. Los cultistas también sueltan a veces una Piel de demonio despellejada (1-5%); si te sale una, léela.
    .goto 1443,55,26.5,40,0
    .goto 1443,55.6,29.8,40,0
    .complete -1435,1 >>Recoge |cMC_LOOT_Gema ardiente imbuida|r (Adepto Filo Ardiente, Mago oscuro Filo Ardiente, Jurapenas Filo Ardiente)
    .goto 1443,55.2,30.1
    .complete -5741,1 >>Recoge |cMC_LOOT_Cetro de Luz|r (Vidente Filo Ardiente) |cff9a9a9a(En el piso superior)|r
step
    >>|cffffd100{area:603=Sargeron}|r
    .goto 1443,72.6,17.4,40,0
    .goto 1443,73.7,10.4,40,0
    .goto 1443,74.9,23.5,40,0
    .goto 1443,79.1,20,40,0
    .complete -1434,1 >>Mata |cMC_ENEMY_Pícaro Odio Feroz|r
    .goto 1443,72.3,20.6,40,0
    .goto 1443,75.7,18.5,40,0
    .goto 1443,78,14.8,40,0
    .goto 1443,80.6,16.3,40,0
    .goto 1443,74.5,13.4,40,0
    .goto 1443,73.7,10.3,40,0
    .goto 1443,75,27,40,0
    .complete -1434,2 >>Mata |cMC_ENEMY_Jurapenas Odio Feroz|r
    .goto 1443,72.4,16,40,0
    .goto 1443,76,21.6,40,0
    .goto 1443,76.4,25.4,40,0
    .goto 1443,79.2,18.9,40,0
    .complete -1434,3 >>Mata |cMC_ENEMY_Traidor Odio Feroz|r
    .goto 1443,72.6,18,39,0
    .goto 1443,74.4,22.7,29,0
    .goto 1443,74.9,16,17,0
    .goto 1443,76,19.9,15,0
    .goto 1443,74.8,12,40,0
    .goto 1443,77.7,23.9,40,0
    .goto 1443,79.3,17.3,27,0
    .complete -1434,4 >>Mata |cMC_ENEMY_Clamainferno Odio Feroz|r
step
    >>|cffffd100Khan Dez'hepah|r
    .goto 1443,73.24,42.54,24,0
    .goto 1443,73.7,47.7,40,0
    .complete -1365,1 >>Recoge |cMC_LOOT_Cabeza de kan Dez'hepah|r (Khan Dez'hepah)
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,52.5,54.31
    .turnin -1434 >>Entrega La contaminación del sátiro - |cMC_FRIENDLY_Takata Hoja de Acero|r
    .goto 1443,52.14,53.42
    .turnin -1435 >>Entrega Los espíritus ardientes - |cMC_FRIENDLY_Maurin Partehuesos|r
    .goto 1443,52.14,53.42
    .turnin -1480 >>Entrega El corruptor - |cMC_FRIENDLY_Maurin Partehuesos|r
    .req pronta=1
    .goto 1443,52.5,54.31
    .accept 1436 >>Acepta Las relaciones de la Alianza - |cMC_FRIENDLY_Takata Hoja de Acero|r |cff9a9a9a(Takata Hoja de Acero: para Keldran en {zone:1454=Orgrimmar}, siguiente guía)|r
    .req nivel=30;todas=1434+1435
    .goto 1443,56.17,59.49
    .turnin -1365 >>Entrega Khan Dez'hepah - |cMC_FRIENDLY_Felgur Doscortes|r
    .goto 1443,56.17,59.49
    .accept 1366 >>Acepta Colección de orejas - |cMC_FRIENDLY_Felgur Doscortes|r
    .req nivel=30;pre=1365
    .goto 1443,56.22,59.56
    .accept 93225 >>Acepta Carved Centaur Totems - |cMC_FRIENDLY_Gurda Bravacrín|r
    .req nivel=30;fechada=93224
step
    >>|cffffd100{area:596=Kodo Graveyard}|r
    >>Usa el Recombobulador kodo de Smeed Mezclatornillos sobre un kodo envejecido, moribundo o Kodo anciano del cementerio y lleva el kodo domado de vuelta con Smeed Mezclatornillos. En su campamento, habla con el kodo: así cuenta y puedes domar el siguiente. Cinco kodos, de uno en uno. Cuidado: no toques los cráneos de kodo del suelo: al abrir uno aparece una Aparecido kodo (37-38) que pega fuerte.
    .goto 1443,60.6,61.6
    .complete -5561,1 >>Habla con |cMC_FRIENDLY_Kodo envejecido|r |cff9a9a9a(el kodo domado, en el campamento de Smeed Mezclatornillos: habla con él, cinco veces)|r
step
    >>|cffffd100{area:2617=Scrabblescrew's Camp}|r
    .goto 1443,60.76,61.84
    .turnin -5561 >>Entrega El rodeo kodo - |cMC_FRIENDLY_Smeed Mezclatornillos|r
step
    >>|cffffd100{area:604=Magram Village}|r
    .goto 1443,66,71,40,0
    .goto 1443,68.4,71.4,40,0
    .goto 1443,66.1,74.9,40,0
    .goto 1443,68.7,76.1,40,0
    .goto 1443,70,73.7,40,0
    .goto 1443,65.7,78.9,40,0
    .complete -1366,1 >>Recoge |cMC_LOOT_Oreja centauro|r (Cazavientos Magram, Explorador Magram, Retador Magram)
    .goto 1443,66,71,40,0
    .goto 1443,67.2,69.8,38,0
    .goto 1443,67,75,40,0
    .goto 1443,69.1,71.4,40,0
    .goto 1443,69.9,74.6,40,0
    .goto 1443,65.8,78.5,40,0
    .goto 1443,70.9,72.6,39,0
    .goto 1443,68.9,77.5,40,0
    .complete -93225,1 >>Recoge |cMC_LOOT_Tótem de los centauros tallado|r (Cazavientos Magram, Explorador Magram, Retador Magram)
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,56.17,59.49
    .turnin -1366 >>Entrega Colección de orejas - |cMC_FRIENDLY_Felgur Doscortes|r
    .goto 1443,56.22,59.56
    .turnin -93225 >>Entrega Carved Centaur Totems - |cMC_FRIENDLY_Gurda Bravacrín|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .goto 1443,24.03,68.25
    .home 2408 >>Fija tu Piedra de hogar: {area:2408=Shadowprey Village}
    .goto 1443,25.04,72.3
    .accept 5763 >>Acepta La caza en Tuercespina - |cMC_FRIENDLY_Roon Bravacrín|r |cff9a9a9a(Roon Bravacrín: para Hemet Decautela en Tuercespina, siguiente guía)|r
    .req nivel=28
    .goto 1443,22.61,71.92
    .accept 6142 >>Acepta Almejas - |cMC_FRIENDLY_Mai'Lahii|r
    .req nivel=31
    .goto 1443,21.49,74.17
    .fp Shadowprey Village,38 >>Aprende la ruta de vuelo: {area:2408=Shadowprey Village} - |cMC_FRIENDLY_Thalon|r
step
    .se level,>=,33.5
    >>|cffffd100Druzlzegar Garfarrapo|r
    >>Druzlzegar Garfarrapo está en el extremo sur de la aldea, junto a Mai'Lahii. A tu nivel, su Otros pescados para freír encaja con la caminata hacia el norte por la costa: la mitad sur del {area:598=Sar'theris Strand}, desde nivel 34.
    .goto 1443,23.21,72.88
    .accept 6143 >>Acepta Otros pescados para freír - |cMC_FRIENDLY_Druzlzegar Garfarrapo|r
    .req nivel=32
step
    >>|cffffd100{area:2405=Ethel Rethor}|r
    .goto 1443,38.83,27.1
    .turnin -5741 >>Entrega El Cetro de la Luz - |cMC_FRIENDLY_Azore Aldamort|r
    >>El siguiente encargo de Azore Aldamort, el Libro sobre los Antiguos, requiere a Lord Kragaru (38) en {area:2406=Ranazjar Isle}: déjalo, está por encima de tu nivel.
step
    >>|cffffd100Cuaderno de bitácora de Rackmore|r
    >>Cuaderno de bitácora de Rackmore está en el suelo justo al suroeste de la torre de Azore Aldamort, de camino a la orilla: léelo. Sus dos llaves solo caen mientras tienes la misión.
    .goto 1443,36.08,30.32
    .accept 6161 >>Acepta La búsqueda del tesoro de Masatormento - |cMC_FRIENDLY_Cuaderno de bitácora de Rackmore|r
    .req nivel=30
step
    >>|cffffd100Lechos de almejas|r
    >>Ve al oeste hasta la orilla. Las almejas gigantes de concha blanda yacen en los bajíos y los reptadores de arrecife enfurecidos recorren la playa: cada almeja que abres en el fondo del mar, y algunos reptadores, dan una Almeja de forma ovalada. Ábrela en tus bolsas para obtener su carne. Los reptadores y tenazas Pinzaseca de la misma playa llevan Llave de plata Rackmore, aproximadamente uno de cada siete.
    .goto 1443,23.73,40.49,8,0
    .goto 1443,24.54,44.05,8,0
    .goto 1443,25.34,47.8,8,0
    .goto 1443,25.53,38.85,8,0
    .goto 1443,26.16,36.65,8,0
    .goto 1443,26.43,41.19,8,0
    .goto 1443,27.9,37.43,8,0
    .goto 1443,28.15,34.2,8,0
    .complete -6142,1 >>Interactúa con |cMC_PICK_Almeja blanda gigante|r |cff9a9a9a(Almejas gigantes de concha blanda, en el fondo del mar)|r
    .goto 1443,30.6,31.9
    .complete -6142,1 >>Usa |cMC_LOOT_Almeja de forma ovalada|r |cff9a9a9a(Almeja de forma ovalada: ábrela en tus bolsas)|r
    .use 15874
    .goto 1443,32.5,33.3,40,0
    .goto 1443,32.9,26.8,40,0
    .goto 1443,36,23.4,40,0
    .complete -6142,1 >>Recoge |cMC_LOOT_Carne de almeja ovalada|r (Reptador Correarrecifes iracundo) |cff9a9a9a(Bajo el agua)|r
    .goto 1443,33.4,30.1,40,0
    .goto 1443,34.9,31.4,40,0
    .goto 1443,34.5,34.2,40,0
    .goto 1443,31.8,34.8,40,0
    .complete -6161,1 >>Recoge |cMC_LOOT_Llave de plata Rackmore|r (Reptador Golpeseco, Tenazario Golpeseco) |cff9a9a9a(Llave de plata Rackmore, de los cangrejos Pinzaseca)|r
step
    >>|cffffd100{area:598=Sar'theris Strand}|r
    .goto 1443,28.44,7.86
    .complete -6161,2 >>Recoge |cMC_LOOT_Llave de oro de Rackmore|r (Filozante detestable) |cff9a9a9a(Llave de oro de Rackmore, de los naga Filozante)|r
step
    .se onquest,6143
    .se level,>=,34
    >>Quédate en la mitad sur de la playa, donde cae la llave de Rackmore: ocho mírmidas (34-35) caminan entre los nagas, hechiceras y guerreros (32-34). Cuidado: la mitad norte pertenece a las brujas del mar (35-36, lanzadoras) y, en su punta, a los cazamareas (36-37): quédate al sur del centro de la playa.
    .goto 1443,32.2,21.5
    .complete -6143,1 >>Mata |cMC_ENEMY_Mirmidón Filozante|r |cff9a9a9a(Mirmidón Filozante, en la mitad sur de la playa)|r
    .goto 1443,36,23.3,40,0
    .goto 1443,35.5,27.2,24,0
    .goto 1443,36.7,21.2,26,0
    .goto 1443,38.5,23.7,15,0
    .goto 1443,38.5,21.3,18,0
    .goto 1443,41.7,19.4,20,0
    .complete -6143,2 >>Mata |cMC_ENEMY_Naga Filozante|r
    .goto 1443,31.42,22.13,8,0
    .goto 1443,31.57,17.02,8,0
    .goto 1443,32.94,23.32,8,0
    .goto 1443,35.91,28.84,8,0
    .goto 1443,36.05,24.78,8,0
    .goto 1443,38.97,20.12,8,0
    .complete -6143,3 >>Mata |cMC_ENEMY_Hechicera Filozante|r
step
    >>|cffffd100Cofre de Rackmore|r
    >>Nada hasta {area:2406=Ranazjar Isle}, frente al extremo norte: Cofre de Rackmore está en la orilla junto a la Estatua de serpiente. Ábrelo con ambas llaves; no toques la estatua.
    .goto 1443,30,8.7
    .turnin -6161 >>Entrega La búsqueda del tesoro de Masatormento - |cMC_FRIENDLY_Cofre de Rackmore|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .goto 1443,22.61,71.92
    .turnin -6142 >>Entrega Almejas - |cMC_FRIENDLY_Mai'Lahii|r
step
    .se complete,6143
    >>|cffffd100Druzlzegar Garfarrapo|r
    .goto 1443,23.21,72.88
    .turnin -6143 >>Entrega Otros pescados para freír - |cMC_FRIENDLY_Druzlzegar Garfarrapo|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/30-40/03-stranglethorn-vale
#levels 34-36
#name 34-36 {zone:1434=Stranglethorn Vale}
#group Magrão Community
#next P:horde/30-40/04-dustwallow-marsh

step << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step << Druid
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Vuela de {area:2408=Shadowprey Village} a {area:1638=Thunder Bluff} y entrena con Turak Runatótem en {area:1639=Elder Rise}; desde allí, sigue volando a {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
    .goto 1456,76.89,29.93 << Druid
    .trainer >>Entrena tus hechizos de clase
step << Druid
    >>|cffffd100Vuelve a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    >>|cffffd100Keldran|r
    >>Keldran está en Valle de los Espíritus, en el lado oeste de la ciudad.
    .goto 1454,22.23,53.33
    .turnin -1436 >>Entrega Las relaciones de la Alianza - |cMC_FRIENDLY_Keldran|r
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Instructores de {zone:1454=Orgrimmar}|r
    >>Entrena mientras estás en la ciudad.
    .goto 1454,37.95,36.53 << Shaman
    .goto 1454,42.77,51.38 << Rogue
    .goto 1454,47.91,46.15 << Warlock
    .goto 1454,35.72,86.9 << Priest
    .goto 1454,38.3,85.65 << Mage
    .goto 1454,66.25,18.6 << Hunter
    .goto 1454,79.6,31.34 << Warrior
    .trainer >>Entrena tus hechizos de clase
step
    >>|cffffd100Vuela a {area:392=Ratchet}|r
    >>Primero {area:35=Booty Bay}: el barco de los goblins zarpa hacia allí desde {area:392=Ratchet}, y todas las misiones de {area:35=Booty Bay} son para el norte de la vega, hacia donde luego subes a pie.
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
step
    >>|cffffd100{area:392=Ratchet}|r
    >>Gazlowe espera en el piso de arriba de la casa junto al maestro de vuelo; Maestro de los muelles Vertipeluca está en los muelles, junto al barco.
    .goto 1413,62.64,36.29
    .turnin -1178 >>Entrega Patrocinio goblin - |cMC_FRIENDLY_Gazlowe|r
    .goto 1413,62.64,36.29
    .accept 1180 >>Acepta Patrocinio goblin - |cMC_FRIENDLY_Gazlowe|r |cff9a9a9a(Gazlowe: para Jefe de embarcadero Lozgil en {area:35=Booty Bay}, adonde va el barco)|r
    .req nivel=29;pre=1178
    .goto 1413,63.3,38.43
    .turnin -1111 >>Entrega Maestro de los muelles Vertipeluca - |cMC_FRIENDLY_Maestro de muelles Vertipeluca|r
    >>Las piezas de Dizzywig vuelven a Kravel en {area:439=Shimmering Flats}, fuera de la ruta: déjalas.
step
    >>|cffffd100Barco a {area:35=Booty Bay}|r
    .goto 1413,63.4,38.5,20
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Jefe de embarcadero Lozgil está en el embarcadero donde atraca el barco. La tienda de Drizzlik está en el edificio al este de la posada; Loquillo Pinchabujas está en la planta baja de la posada, Barón Revilgaz, Kebok y Krazek en el piso de arriba, y Gringer, el maestro de vuelo, en la plataforma superior.
    .goto 1434,26.3,73.49
    .turnin -1180 >>Entrega Patrocinio goblin - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
    .goto 1434,26.3,73.49
    .accept 1181 >>Acepta Patrocinio goblin - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
    .req nivel=29;pre=1180
    .goto 1434,28.23,77.55
    .accept 575 >>Acepta La oferta y la demanda - |cMC_FRIENDLY_Drizzlik|r |cff9a9a9a(Drizzlik, dentro)|r
    .req nivel=26
    .goto 1434,28.15,77.54
    .vendor >>Vende la basura
    .goto 1434,27.05,77.15
    .accept 605 >>Acepta Fragmentos de cristales canto azules - |cMC_FRIENDLY_Loquillo Pinchabujas|r |cff9a9a9a(Loquillo Pinchabujas, adentro, en la planta baja)|r
    .req nivel=30
    .goto 1434,27.16,76.89
    .turnin -1181 >>Entrega Patrocinio goblin - |cMC_FRIENDLY_Barón Revilgaz|r
    .goto 1434,26.96,77.23
    .accept 213 >>Acepta OPA hostil - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, en el piso de arriba)|r
    .req nivel=31
    .goto 1434,26.96,77.23
    .accept 189 >>Acepta Orejas de Sangrapellejo - |cMC_FRIENDLY_Kebok|r
    .req nivel=30
    .goto 1434,26.93,77.2
    .accept 201 >>Acepta Investiga el campamento - |cMC_FRIENDLY_Krazek|r |cff9a9a9a(Krazek, en el piso de arriba)|r
    .req nivel=28
    .goto 1434,26.8,77.09
    .fp Booty Bay,18 >>Aprende la ruta de vuelo: {area:35=Booty Bay} - |cMC_FRIENDLY_Gringer|r
step
    >>|cffffd100Grom'gol|r
    >>Sal de {area:35=Booty Bay} por el túnel y sigue el camino hacia el norte hasta Grom'gol, el campamento orco en el lado oeste de la vega. No te salgas del camino: la selva de alrededor está por encima de tu nivel.
    .goto 1434,32.1,28.78
    .accept 568 >>Acepta La defensa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .req nivel=33
    .goto 1434,32.1,27.75
    .accept 638 >>Acepta Aterratrols - |cMC_FRIENDLY_Nimboya|r |cff9a9a9a(Nimboya: para las Tierras Altas de Arathi, más adelante en la ruta)|r
    .req nivel=32;fechada=639
    .goto 1434,32.1,27.75
    .accept 581 >>Acepta Caza para Yenniku - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30
    .goto 1434,32.18,27.72
    .accept 629 >>Acepta El Arrecife Mortal
    .req nivel=30
    .goto 1434,32.18,27.72
    .accept 596 >>Acepta Collares de huesos sangrientos
    .req nivel=30
    .goto 1434,32.48,29.26
    .fp Grom'gol,20 >>Aprende la ruta de vuelo: Grom'gol
step
    >>|cffffd100Campamento de Hemet Decautela|r
    >>Sigue el camino hacia el norte desde Grom'gol; el campamento de caza de Hemet Decautela está en la colina al noreste del río. Krazek quiere que lo investigues: camina entre sus tiendas. A partir de aquí, guarda cada página de Las verdes colinas de Tuercespina que consigas: Barnil Jarropetra las recoge en tu próxima visita a Tuercespina.
    .goto 1434,35.58,10.5
    .accept 583 >>Acepta Bienvenido a la jungla - |cMC_FRIENDLY_Barnil Jarropetra|r
    .req nivel=28
    .goto 1434,35.58,10.86
    .turnin -583 >>Entrega Bienvenido a la jungla - |cMC_FRIENDLY_Hemet Decautela|r
    .goto 1434,35.58,10.86
    .turnin -5762 >>Entrega Hemet Decautela - |cMC_FRIENDLY_Hemet Decautela|r
    .goto 1434,35.58,10.86
    .turnin -5763 >>Entrega La caza en Tuercespina - |cMC_FRIENDLY_Hemet Decautela|r
    .goto 1434,35.58,10.86
    .accept 194 >>Acepta Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
    .req nivel=28;pre=583
    .goto 1434,35.55,10.55
    .accept 185 >>Acepta Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=583
    .goto 1434,35.49,10.55
    .accept 190 >>Acepta Domina la pantera
    .req nivel=28;pre=583
    .goto 1434,35.65,10.59
    .complete -201 >>Completa Investiga el campamento
step
    >>|cffffd100{area:100=Nesingwary's Expedition}: mátalos según te los encuentres|r
    >>Los crocoliscos fluviales están a lo largo del río, bajo el campamento. Los tigres de Tuercespina jóvenes merodean al oeste del campamento, y las panteras jóvenes al este. Ve hacia el oeste pasado el campamento. Los raptores de Tuercespina (33-34) cazan en los claros, y los trols Cabellesangre ocupan las ruinas de la costa: cualquier Cabellesangre puede soltar un colmillo.
    .goto 1434,34.34,9.2,40,0
    .goto 1434,36.84,10.43,22,0
    .goto 1434,40.6,13.6,40,0
    .complete -575,1 >>Recoge |cMC_LOOT_Piel de crocolisco de río grande|r (Crocolisco fluvial)
    .goto 1434,34.7,12.7,40,0
    .goto 1434,32.9,10.2,40,0
    .goto 1434,31,8,40,0
    .goto 1434,35.9,7.3,21,0
    .goto 1434,37.21,8.3,19,0
    .goto 1434,37.2,11.4,40,0
    .goto 1434,37,14.1,40,0
    .goto 1434,38.9,14.4,40,0
    .complete -185,1 >>Mata |cMC_ENEMY_Tigre joven de Tuercespina|r
    .goto 1434,39.81,11,40,0
    .goto 1434,41.5,13.1,40,0
    .goto 1434,41.3,8.1,40,0
    .goto 1434,42.2,10.2,40,0
    .goto 1434,42.7,13,40,0
    .complete -190,1 >>Mata |cMC_ENEMY_Pantera joven|r
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,31.7,14,40,0
    .goto 1434,31.4,12.2,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,29.4,19.5,40,0
    .complete -581,1 >>Recoge |cMC_LOOT_Colmillo Sangrapellejo|r (Guerrero Cabellesangre, Carroñero Cabellesangre, Lanzahachas Cabellesangre)
step
    >>|cffffd100Campamento de Hemet Decautela|r
    .goto 1434,35.55,10.55
    .turnin -185 >>Entrega Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
    .goto 1434,35.55,10.55
    .accept 186 >>Acepta Maestría en tigres - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=185
    .goto 1434,35.49,10.55
    .turnin -190 >>Entrega Domina la pantera
    .goto 1434,35.49,10.55
    .accept 191 >>Acepta Domina la pantera
    .req nivel=28;pre=190
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}: mata a estos según te los encuentres|r
    >>Los tigres de Tuercespina (32) recorren las colinas al oeste del campamento y al este de este hacia el lago: la flecha lleva a los del este, de camino a los geólogos. Las panteras (32) recorren los claros al oeste y suroeste del campamento. Los geólogos de la Compañía de Ventura (34-36), que llevan los cristales caídos, trabajan en los campamentos de {area:37=Lake Nazferiti}, al sureste del campamento.
    .goto 1434,45,15,40,0
    .goto 1434,44,13.4,40,0
    .goto 1434,46.4,12.8,40,0
    .goto 1434,46.7,17.7,40,0
    .goto 1434,47.7,12.4,40,0
    .complete -186,1 >>Mata |cMC_ENEMY_Tigre de Tuercespina|r
    .goto 1434,46.3,21.4,40,0
    .goto 1434,46.5,19.2,40,0
    .goto 1434,44.8,22.8,40,0
    .goto 1434,44,20.7,40,0
    .goto 1434,43.6,23,40,0
    .goto 1434,44.2,17.9,40,0
    .goto 1434,44.8,16.4,40,0
    .goto 1434,42.7,18.9,40,0
    .complete -213,1 >>Recoge |cMC_LOOT_Cristal caído|r (Geólogo de Ventura y Cía.) |cff9a9a9a(Cristales caídos, de los geólogos de los campamentos del este)|r
    .goto 1434,30.4,11.3,40,0
    .goto 1434,30.5,13.4,40,0
    .goto 1434,30.3,9,40,0
    .goto 1434,28.9,9.8,40,0
    .goto 1434,28.4,12.6,40,0
    .goto 1434,28.9,14.5,40,0
    .goto 1434,30.2,15.7,40,0
    .goto 1434,28.5,16.3,40,0
    .complete -191,1 >>Mata |cMC_ENEMY_Pantera|r
step
    >>|cffffd100Campamento de Hemet Decautela|r
    .goto 1434,35.49,10.55
    .turnin -191 >>Entrega Domina la pantera
    .goto 1434,35.49,10.55
    .accept 192 >>Acepta Domina la pantera |cff9a9a9a(Las Panteras Faucesombría llegan mucho más tarde, junto a Grom'gol)|r
    .req nivel=28;pre=191
    .goto 1434,35.55,10.55
    .turnin -186 >>Entrega Maestría en tigres - |cMC_FRIENDLY_Ajeck Rouack|r
    .goto 1434,35.55,10.55
    .accept 187 >>Acepta Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=186
step
    >>|cffffd100Tigres de Tuercespina mayores|r
    >>Los Tigres de Tuercespina mayores (34-35) recorren las colinas al suroeste del campamento. Cuidado: los campamentos trols están cerca de la zona de los tigres, y los trols pueden unirse a la pelea si atraes sin cuidado.
    .goto 1434,33.8,18.4,40,0
    .goto 1434,35.5,19.1,36,0
    .goto 1434,32.2,19.1,40,0
    .goto 1434,31.5,17,40,0
    .complete -187,1 >>Mata |cMC_ENEMY_Tigre de Tuercespina mayor|r
step
    >>|cffffd100Campamento de Hemet Decautela|r
    >>Vuelve al norte, al campamento.
    .goto 1434,35.55,10.55
    .turnin -187 >>Entrega Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
    .goto 1434,35.55,10.55
    .accept 188 >>Acepta Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
    .req nivel=28;pre=187
step
    >>|cffffd100Thoroughly Scavenged Supplies|r
    >>De camino al oeste desde el campamento de Nesingwary, hay un montón de Thoroughly Scavenged Supplies junto al camino: inicia Anything of Value, cuyos envíos robados están en {area:102=Ruins of Zul'Kunda}, en la costa más adelante.
    .goto 1434,31.5,12.85
    .accept 97328 >>Acepta Anything of Value - |cMC_FRIENDLY_Thoroughly Scavenged Supplies|r
    .req nivel=30
step
    >>|cffffd100{area:301=The Savage Coast}: mátalos según te los encuentres|r
    .goto 1434,34.2,6.6,40,0
    .goto 1434,36.1,7.5,40,0
    .goto 1434,30.7,3.27,39,0
    .goto 1434,26.7,18.3,40,0
    .goto 1434,24.2,17.5,40,0
    .goto 1434,47.3,6.1,40,0
    .goto 1434,48.7,9.3,40,0
    .complete -605,1 >>Recoge |cMC_LOOT_Fragmento de cristal canto|r (Basilisco Morropiedra, Basilisco Espina de Cristal)
    .goto 1434,31.4,12.2,40,0
    .goto 1434,31.7,14,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,30,21.2,40,0
    .complete -189,1 >>Recoge |cMC_LOOT_Oreja Sangrapellejo|r (Carroñero Cabellesangre, Guerrero Cabellesangre, Lanzahachas Cabellesangre)
    .goto 1434,27.6,14.9,28,0
    .goto 1434,26.6,16.8,40,0
    .goto 1434,24.2,15.8,35,0
    .complete -194,1 >>Mata |cMC_ENEMY_Raptor de Tuercespina|r
step
    >>|cffffd100Zimmix Sputterspark|r
    >>Zimmix Sputterspark está retenido en el borde este de {area:102=Ruins of Zul'Kunda}; los cargamentos robados están entre las ruinas a su alrededor. Los exploradores, cazadores y místicos Cabellera Sangrienta (34-35) de allí llevan su Llave primitiva: Jefe de embarcadero Lozgil en {area:35=Booty Bay} recibe los cargamentos.
    .goto 1434,23.46,12.79
    .accept 97329 >>Acepta Where's the Key? - |cMC_FRIENDLY_Zimmix Sputterspark|r
    .req nivel=30
    .goto 1434,24.25,12.24,8,0
    .goto 1434,24.94,9.59,8,0
    .complete -97328,1 >>Recoge |cMC_LOOT_Envío robado|r (Stolen Shipment) |cff9a9a9a(Envíos robados, en las ruinas)|r
    .goto 1434,23.4,12.9,40,0
    .goto 1434,23.4,10.7,40,0
    .goto 1434,25.6,11.7,40,0
    .goto 1434,25,9.7,40,0
    .goto 1434,23.2,9,40,0
    .goto 1434,26.2,13.4,15,0
    .complete -97329,1 >>Recoge |cMC_LOOT_Llave primitiva|r (Místico Cabellesangre, Maestro de bestias Cabellesangre, Rebanacabezas Cabellesangre) |cff9a9a9a(Llave primitiva, de los exploradores, cazadores y místicos Cabellesangre)|r
    .goto 1434,23.38,12.75
    .turnin -97329 >>Entrega Where's the Key? - |cMC_FRIENDLY_Zimmix Sputterspark|r
step
    >>|cffffd100Escolta a Zimmix Sputterspark|r
    >>Saca a Zimmix Sputterspark de las ruinas y mantenlo con vida: Lozgil recibe la noticia cuando esté a salvo.
    .goto 1434,23.38,12.75
    .accept 97331 >>Acepta Zimmix's Great Escape - |cMC_FRIENDLY_Zimmix Sputterspark|r
    .req nivel=30;pre=97329
    .goto 1434,26.8,11.4
    .complete -97331 >>Completa Zimmix's Great Escape
    >>Escolta a Zimmix Sputterspark fuera de las ruinas y mantenlo con vida: Lozgil recibe la noticia cuando esté a salvo.
step
    >>|cffffd100Campamento de Hemet Decautela|r
    .goto 1434,35.58,10.86
    .turnin -194 >>Entrega Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
    .goto 1434,35.58,10.86
    .accept 195 >>Acepta Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
    .req nivel=28;pre=194
step
    >>|cffffd100Raptores colazote|r
    >>De vuelta al sur hacia Grom'gol, los raptores colazote (35-36) cazan en la selva entre el campamento y Grom'gol: cuentan para Hemet y para Comandante Aggro'gosh. Cuidado: los de 36 pueden sacarte dos niveles: atráelos de uno en uno. Las malas hierbas carnívoras (36-38) están enraizadas en la selva al sur de los raptores: rodéalas.
    .goto 1434,32.5,23.9,40,0
    .goto 1434,33.7,25,40,0
    .goto 1434,35.8,26.7,40,0
    .goto 1434,37.8,27.5,40,0
    .goto 1434,38.7,25.3,40,0
    .goto 1434,39,21.9,40,0
    .goto 1434,38.1,20.1,40,0
    .goto 1434,39.3,19.1,40,0
    .complete -568,1 >>Mata |cMC_ENEMY_Raptor colazote|r
step
    >>|cffffd100Grom'gol|r
    >>Comandante Aggro'gosh está en el centro de Grom'gol, Nimboya cerca de la torre del zepelín y Clarividente Mok'thardin junto al maestro de vuelo.
    .goto 1434,32.1,28.78
    .turnin -568 >>Entrega La defensa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .goto 1434,32.1,28.78
    .accept 569 >>Acepta La defensa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .req nivel=33;pre=568
    .goto 1434,32.1,27.75
    .turnin -581 >>Entrega Caza para Yenniku - |cMC_FRIENDLY_Nimboya|r
    .goto 1434,32.1,27.75
    .accept 582 >>Acepta Caza cabezas - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30;pre=581
    .goto 1434,32.08,29.15
    .accept 570 >>Acepta El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r |cff9a9a9a(Clarividente Mok'thardin: las garras de Faucesombría y el colmillo de tigresa vienen al final de esta guía)|r
    .req nivel=33
step
    >>|cffffd100Vuela a {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Vuela a {area:35=Booty Bay}
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>La tienda de Drizzlik está en el edificio al este de la posada; Loquillo Pinchabujas está en la planta baja de la posada, y Barón Revilgaz, Kebok y Krazek en el piso de arriba, junto al maestro de vuelo. Jefe de embarcadero Lozgil está en el muelle.
    .goto 1434,28.23,77.55
    .turnin -575 >>Entrega La oferta y la demanda - |cMC_FRIENDLY_Drizzlik|r
    .goto 1434,28.23,77.55
    .accept 577 >>Acepta Hay que ensamblar - |cMC_FRIENDLY_Drizzlik|r
    .req nivel=31;pre=575
    .goto 1434,27.05,77.15
    .turnin -605 >>Entrega Fragmentos de cristales canto azules - |cMC_FRIENDLY_Loquillo Pinchabujas|r
    .goto 1434,26.96,77.23
    .turnin -213 >>Entrega OPA hostil - |cMC_FRIENDLY_Kebok|r
    .goto 1434,26.96,77.23
    .turnin -189 >>Entrega Orejas de Sangrapellejo - |cMC_FRIENDLY_Kebok|r
    .goto 1434,26.93,77.2
    .turnin -201 >>Entrega Investiga el campamento - |cMC_FRIENDLY_Krazek|r
    .goto 1434,26.3,73.49
    .turnin -97328 >>Entrega Anything of Value - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
    .goto 1434,26.3,73.49
    .turnin -97331 >>Entrega Zimmix's Great Escape - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
step
    >>|cffffd100Vuela a Grom'gol|r
    .fly Grom'gol, >>Vuela a Grom'gol
step
    .se level,<,35
    >>|cffffd100Nivel 35|r
    >>Ahora tocan El Arrecife Mortal y las misiones de Zul'Kunda, con Rebanacabezas Cabellesangre de nivel 36-37. ¿Sigues por debajo del 35 tras las entregas de {area:35=Booty Bay}? Los tigres de Tuercespina mayores (34-35) merodean por las colinas al norte de Grom'gol, bajo el campamento de Hemet: mátalos hasta el nivel 35. Los raptores colazote (35-36) de al lado son un nivel más altos.
    .goto 1434,32.2,19.1,40,0
    .goto 1434,31.5,17,40,0
    .goto 1434,33.8,18.4,40,0
    .goto 1434,35.5,19.1,36,0
    .xp 35 >>Alcanza el nivel 35 |cff9a9a9a(mata Tigre de Tuercespina mayor)|r
step
    >>|cffffd100El Arrecife Mortal|r
    >>Al noroeste de Campamento Grom'gol, {area:104=Vile Reef} está bajo el agua, frente a la costa. Fragmento de tablilla reposa en el fondo del mar junto a las ruinas hundidas; vigila tu respiración y a los múrlocs.
    .goto 1434,24.65,22.86,8,0
    .goto 1434,24.73,23.06,8,0
    .complete -629,1 >>Recoge |cMC_LOOT_Fragmento de tablilla|r (Gri'lek el Trotamundos) |cff9a9a9a(Bajo el agua)|r
step
    >>|cffffd100{area:102=Ruins of Zul'Kunda}: mátalos según te los encuentres|r
    >>Los Rebanacabezas Cabellesangre (36-37) del poblado de la costa llevan las cabezas reducidas. Cuidado: los de nivel 37 pueden estar dos niveles por encima de ti: atráelos de uno en uno desde el borde del poblado, nunca al centro con los médicos brujos. Los trols Cabellesangre ocupan las ruinas costa arriba, al norte del arrecife, y el poblado de más allá; cualquiera puede soltar un Collar de huesos sangrientos.
    .goto 1434,29.4,19.5,40,0
    .goto 1434,30,21.2,40,0
    .goto 1434,30.7,19.4,40,0
    .goto 1434,30.5,17.4,40,0
    .goto 1434,33.9,16.1,40,0
    .goto 1434,34.3,14.6,40,0
    .goto 1434,33,13.5,40,0
    .goto 1434,31.4,12.2,40,0
    .complete -596,1 >>Recoge |cMC_LOOT_Collar de huesos sangrientos|r (Lanzahachas Cabellesangre, Chamán Cabellesangre, Guerrero Cabellesangre)
    .goto 1434,24.3,10.4,40,0
    .goto 1434,23,10.2,38,0
    .goto 1434,23.3,8.5,37,0
    .goto 1434,21.3,10.2,15,0
    .complete -582,1 >>Recoge |cMC_LOOT_Cabeza reducida|r (Rebanacabezas Cabellesangre)
step
    >>|cffffd100Grom'gol|r
    .goto 1434,32.1,27.75
    .turnin -582 >>Entrega Caza cabezas - |cMC_FRIENDLY_Nimboya|r
    .goto 1434,32.18,27.72
    .turnin -596 >>Entrega Collares de huesos sangrientos
    .goto 1434,32.18,27.72
    .turnin -629 >>Entrega El Arrecife Mortal
    .goto 1434,32.29,27.92
    .vendor >>Vende la basura
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}: mata a estos según te los encuentres|r
    >>Al este de las colinas Mosh'Ogg, las panteras Faucesombría (37-38) acechan en la selva hacia el lago; las tigresas de Tuercespina merodean por la misma zona y a veces sueltan un colmillo impecable. Los crocoliscos Quijaforte bordean el río justo al oeste de la selva; guarda sus pieles para Drizzlik.
    .goto 1434,36.5,35.2,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,37.3,39.1,40,0
    .goto 1434,37.78,41.74,25,0
    .goto 1434,39.7,40.5,40,0
    .goto 1434,41.1,40.3,40,0
    .complete -570,1 >>Recoge |cMC_LOOT_Garra Faucesombrías|r (Pantera Faucesombría)
    .goto 1434,36.46,35.05,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,37.3,39.1,40,0
    .goto 1434,39.7,40.5,40,0
    .goto 1434,41.1,40.3,40,0
    .goto 1434,41.9,38.4,40,0
    .complete -570,2 >>Recoge |cMC_LOOT_Colmillo de tigre prístino|r (Tigresa de Tuercespina)
step
    >>|cffffd100Campamento Mosh'Ogg|r
    >>Los ogros Mosh'Ogg acampan en las colinas justo al este de Grom'gol, de camino de vuelta. Mata a 10 toscos y 5 médicos brujos (36-37); atráelos de uno en uno. Cuidado: los de nivel 37 pueden estar dos niveles por encima de ti: atácalos desde el borde oeste del campamento, nunca dos a la vez.
    .goto 1434,37.3,31,40,0
    .goto 1434,35.6,30.9,15,0
    .complete -569,1 >>Mata |cMC_ENEMY_Tosco Mosh'Ogg|r
    .goto 1434,38.2,30.1,15,0
    .goto 1434,37,28.7,15,0
    .goto 1434,36.9,31.3,40,0
    .complete -569,2 >>Mata |cMC_ENEMY_Médico brujo Mosh'Ogg|r
step
    >>|cffffd100Grom'gol|r
    >>De vuelta a Grom'gol.
    .goto 1434,32.1,28.78
    .turnin -569 >>Entrega La defensa de Grom'gol - |cMC_FRIENDLY_Comandante Aggro'gosh|r
    .goto 1434,32.08,29.15
    .turnin -570 >>Entrega El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 572 >>Acepta El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .req nivel=33;pre=570
    .goto 1434,32.1,27.75
    .accept 584 >>Acepta Las cabezas de los Sangrapellejo - |cMC_FRIENDLY_Nimboya|r
    .req nivel=30;pre=582
step
    .se level,<,36
    >>|cffffd100Nivel 36|r
    .goto 1434,38.8,31.3,40,0
    .goto 1434,39.7,28.5,40,0
    .goto 1434,40.3,23.7,40,0
    .goto 1434,41.1,20.6,40,0
    .goto 1434,40.2,17,40,0
    .goto 1434,41.9,16.3,40,0
    .xp 36 >>Alcanza el nivel 36 |cff9a9a9a(mata Crocolisco Quijaforte)|r
step
    .se onquest,188
    .se level,>=,36
    >>|cffffd100Sin'Dall|r
    .goto 1434,31.47,15.5,8,0
    .goto 1434,32.21,17.39,8,0
    .complete -188,1 >>Recoge |cMC_LOOT_Garra de Sin'Dall|r (Sin'Dall)
step
    .se complete,188
    >>|cffffd100Campamento de Hemet Decautela|r
    .goto 1434,35.55,10.55
    .turnin -188 >>Entrega Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Zepelín a {zone:1454=Orgrimmar}|r
    .goto 1434,31.4,29.9,20
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Las paradas de {zone:1454=Orgrimmar} y El Cruce quedan de camino para los jugadores que vienen de la guía anterior; abierta sin ninguna de sus misiones en el registro, la guía empieza en {zone:1445=Dustwallow Marsh}.
    .goto 1454,51.5,45.6,20
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,57.57,53.13
    .collect 3713,3 >>Recoge |cMC_LOOT_Especias calmantes|r (3) |cff9a9a9a(Especias calmantes, para "Ojolodo" Jarl)|r
    .goto 1454,80.09,32.31 << Warrior
    .accept 1718 >>Acepta El isleño - |cMC_FRIENDLY_Sorek|r << Warrior
    .req nivel=30 << Warrior
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100Vuela al Cruce|r
    .fly Crossroads, >>Vuela a Crossroads
step
    .pular dustwallow,!onquest,1148
    >>|cffffd100Korran|r
    >>Korran está junto al maestro de vuelo del Cruce.
    .goto 1413,51.03,29.57
    .turnin -1148 >>Entrega Pedazos del enjambre - |cMC_FRIENDLY_Korran|r
    .goto 1413,51.03,29.57
    .accept 1184 >>Acepta Pedazos del enjambre - |cMC_FRIENDLY_Korran|r
    .req nivel=28;pre=1148
step
    >>|cffffd100Vuela a {area:378=Camp Taurajo}|r
    .fly Camp Taurajo,378 >>Vuela a {area:378=Camp Taurajo}
step
    #label dustwallow
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,29.7,47.6,20
step
    >>|cffffd100{area:403=Shady Rest Inn}|r
    >>Ve al este desde {area:378=Camp Taurajo} por el camino hacia el pantano. La {area:403=Shady Rest Inn} quemada está junto a él, justo pasada la frontera; el escudo, la insignia y las huellas de pezuña están dentro y al lado de la ruina.
    .goto 1445,29.64,47.63
    .accept 1268 >>Acepta Huellas pezuñales sospechosas - |cMC_FRIENDLY_Huellas pezuñales|r
    .req nivel=30
    .goto 1445,29.57,48.53
    .accept 1251 >>Acepta El escudo negro - |cMC_FRIENDLY_Escudo negro|r
    .req nivel=30
    .goto 1445,29.74,48.21
    .accept 1269 >>Acepta Teniente Paval Reethe - |cMC_FRIENDLY_Identificación de guardia de Theramore|r
    .req nivel=30
step
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,35.1,38.3,20
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>En el cruce, toma el camino del norte hasta el poblado ogro de Murohelecho.
    .goto 1445,35.06,38.25
    .accept 1177 >>Acepta ¡Qué hambre! - |cMC_FRIENDLY_Fangolpe Piesucio|r |cff9a9a9a(Fangolpe Piesucio, en el borde sur del poblado, donde entra el camino)|r
    .req nivel=32
    .goto 1445,36.34,31.81
    .turnin -1269 >>Entrega Teniente Paval Reethe - |cMC_FRIENDLY_Krog|r
    .goto 1445,36.34,31.81
    .turnin -1251 >>Entrega El escudo negro - |cMC_FRIENDLY_Krog|r
    .goto 1445,36.34,31.81
    .accept 1321 >>Acepta El escudo negro - |cMC_FRIENDLY_Krog|r
    .req nivel=30;pre=1251
    .goto 1445,36.34,31.81
    .turnin -1268 >>Entrega Huellas pezuñales sospechosas - |cMC_FRIENDLY_Krog|r
    .goto 1445,35.51,31.89
    .fp Brackenwall Village,55 >>Aprende la ruta de vuelo: {area:496=Brackenwall Village}
    .goto 1445,35.21,30.55
    .accept 1201 >>Acepta Los espías de Theramore - |cMC_FRIENDLY_Nazeer Picasangre|r
    .req nivel=30
    .goto 1445,36.45,30.85
    .turnin -1321 >>Entrega El escudo negro
    .goto 1445,36.45,30.85
    .accept 1322 >>Acepta El escudo negro
    .req nivel=30;pre=1321
step
    .se level,>=,36
    >>|cffffd100Ignatz el "Apestoso"|r
    >>Ve al norte hasta {area:502=Witch Hill}. Apestoso está al pie de la colina; escóltalo mientras recoge hojas de cienagrana justo al sur.
    .goto 1445,46.82,17.53
    .accept 1270 >>Acepta La fuga de Apestoso - |cMC_FRIENDLY_Ignatz el "Apestoso"|r
    .req nivel=36
    .complete -1270 >>Completa La fuga de Apestoso
step
    >>|cffffd100Múrlocs Ancalodo|r
    >>Los múrlocs Ancalodo abarrotan la costa al este y noreste de {area:502=Witch Hill}; todos sueltan cabezas.
    .goto 1445,54.5,15.4,40,0
    .goto 1445,56.8,17,40,0
    .goto 1445,57.6,15.6,40,0
    .goto 1445,58.6,15.7,40,0
    .goto 1445,58.19,10.65,40,0
    .goto 1445,59.8,7.7,40,0
    .goto 1445,63,7.5,40,0
    .goto 1445,62.4,18.58,40,0
    .complete -1177,1 >>Recoge |cMC_LOOT_Cabeza de Ancalodo|r (Múrloc Ancalodo, Oráculo Ancalodo, Correcostas Mirefín)
step
    >>|cffffd100"Ojolodo" Jarl|r
    >>Jarl vive en la {area:497=Swamplight Manor}, al sureste de {area:502=Witch Hill}.
    .goto 1445,55.35,25.86
    .accept 1238 >>Acepta El informe perdido - |cMC_FRIENDLY_Porquería blanda|r |cff9a9a9a(Porquería blanda, junto a la mansión)|r
    .req nivel=30
    .goto 1445,55.37,26.16
    .accept 1218 >>Acepta Especias calmantes - |cMC_FRIENDLY_"Ojolodo" Jarl|r
    .req nivel=30
    .goto 1413,55.1,32.09
    .collect 3713,3 >>Recoge |cMC_LOOT_Especias calmantes|r (3)
    .goto 1445,55.37,26.16
    .turnin -1218 >>Entrega Especias calmantes - |cMC_FRIENDLY_"Ojolodo" Jarl|r
    .goto 1445,55.37,26.16
    .accept 1206 >>Acepta Jarl necesita ojos - |cMC_FRIENDLY_"Ojolodo" Jarl|r
    .req nivel=30;pre=1218
step
    >>|cffffd100{area:496=Brackenwall Village}: mátalos según te los encuentres|r
    >>Vuelve al oeste cruzando el pantano. Los rondadores Colmilloumbrío (36-37) y los escupevenenos (37-38) de las crestas al norte de Murohelecho sueltan las bolsas de veneno. Los infiltradores de Theramore (35-36) se mueven sigilosos por el mismo bosque: van en sigilo, así que fíjate bien. Las arañas Niebla Negra abarrotan la entrada de la cueva al noroeste de Murohelecho; todas sueltan ojos.
    .goto 1445,56.2,23.5,40,0
    .goto 1445,58.82,21.65,40,0
    .goto 1445,53,23.4,40,0
    .goto 1445,49.75,23.11,26,0
    .goto 1445,49,26.4,40,0
    .goto 1445,45.04,27.58,15,0
    .goto 1445,44.12,30.36,25,0
    .goto 1445,43.61,35.15,23,0
    .complete -1322,1 >>Recoge |cMC_LOOT_Glándula de veneno ácido|r (Rondador Colmilloumbrío, Araña Colmiumbrío, Escupeveneno Colmilloumbrío)
    .goto 1445,34.6,24.7,34,0
    .goto 1445,34.9,21.4,40,0
    .goto 1445,32.8,22.5,40,0
    .goto 1445,30.8,21.4,40,0
    .complete -1206,1 >>Recoge |cMC_LOOT_Ojo Niebla Negra sin reventar|r (Araña Niebla Negra, Ermitaña Niebla Negra, Rondadora Niebla Negra)
    .goto 1445,38.9,22.9,40,0
    .goto 1445,38.2,26.3,40,0
    .goto 1445,41.79,25.77,36,0
    .goto 1445,44.05,27.34,15,0
    .goto 1445,43.03,30.39,30,0
    .goto 1445,40.61,34.95,40,0
    .goto 1445,38.06,33.95,15,0
    .goto 1445,36.68,35.58,15,0
    .complete -1201,1 >>Mata |cMC_ENEMY_Infiltrador de Theramore|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    .goto 1445,35.21,30.55
    .turnin -1238 >>Entrega El informe perdido - |cMC_FRIENDLY_Nazeer Picasangre|r
    .goto 1445,35.21,30.55
    .turnin -1201 >>Entrega Los espías de Theramore - |cMC_FRIENDLY_Nazeer Picasangre|r
    .goto 1445,35.21,30.55
    .accept 1202 >>Acepta El puerto de Theramore - |cMC_FRIENDLY_Nazeer Picasangre|r
    .req nivel=30;pre=1201
    .goto 1445,36.45,30.85
    .turnin -1322 >>Entrega El escudo negro
    .goto 1445,36.45,30.85
    .accept 1323 >>Acepta El escudo negro
    .req nivel=30;pre=1322
    .goto 1445,36.34,31.81
    .turnin -1323 >>Entrega El escudo negro - |cMC_FRIENDLY_Krog|r
step
    >>|cffffd100El interrogatorio de Reethe|r
    >>De camino al este, Ogron espera en {area:2302=Quagmire}, al este del poblado. Síguelo hasta Reethe y mantenlo con vida en la pelea que se desata: Soldado Hallan y varios tramadores de Theramonte (36) se unen a ella.
    .goto 1445,40.9,36.61
    .accept 1273 >>Acepta El interrogatorio de Reethe - |cMC_FRIENDLY_Ogron|r
    .req nivel=30;pre=1269
    .goto 1445,42.6,38.1
    .complete -1273 >>Completa El interrogatorio de Reethe
step
    >>|cffffd100"Ojolodo" Jarl|r
    >>Sigue al este hasta la {area:497=Swamplight Manor}.
    .goto 1445,55.35,25.86
    .accept 1239 >>Acepta La cabeza decapitada - |cMC_FRIENDLY_Porquería blanda|r |cff9a9a9a(Porquería blanda, ahora que Nazeer Picasangre ha leído el informe)|r
    .req nivel=30;pre=1238
    .goto 1445,55.37,26.16
    .turnin -1206 >>Entrega Jarl necesita ojos - |cMC_FRIENDLY_"Ojolodo" Jarl|r
    .goto 1445,55.37,26.16
    .turnin -1203 >>Entrega Jarl necesita una espada - |cMC_FRIENDLY_"Ojolodo" Jarl|r
    .req pronta=1
step
    >>|cffffd100El puerto de Theramore|r
    >>Al sureste desde la mansión hasta {area:513=Theramore Isle}: Baúl del Capitán está en el fondo del mar frente a los muelles del lado este de la isla. Entra y sal a nado y mantente lejos de los muelles y del pueblo: los guardias de Theramore son de nivel 53-57, y morir aquí supone una larga carrera de vuelta desde el Ángel de la Resurrección.
    .goto 1445,71.5,51.2
    .complete -1202,1 >>Recoge |cMC_LOOT_Documentos de capitán|r (Baúl del Capitán) |cff9a9a9a(Bajo el agua)|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Vuelve al oeste a Murohelecho con la cabeza: Fangolpe Piesucio está en el borde sur del poblado, donde entra el camino, y Nazeer Picasangre y Krog en el poblado.
    .goto 1445,35.06,38.25
    .turnin -1177 >>Entrega ¡Qué hambre! - |cMC_FRIENDLY_Fangolpe Piesucio|r
    .goto 1445,35.21,30.55
    .turnin -1202 >>Entrega El puerto de Theramore - |cMC_FRIENDLY_Nazeer Picasangre|r
    .goto 1445,35.21,30.55
    .turnin -1239 >>Entrega La cabeza decapitada - |cMC_FRIENDLY_Nazeer Picasangre|r
    .goto 1445,35.21,30.55
    .accept 1240 >>Acepta El trol médico brujo - |cMC_FRIENDLY_Nazeer Picasangre|r
    .req nivel=30;pre=1239
    .goto 1445,36.34,31.81
    .turnin -1273 >>Entrega El interrogatorio de Reethe - |cMC_FRIENDLY_Krog|r
step
    .se level,<,36
    >>|cffffd100Nivel 36|r
    >>Las últimas misiones de {zone:1443=Desolace} son de nivel 36-39. ¿Sigues por debajo del 36 tras las entregas de Murohelecho? Los crocoliscos secorrones (35-36) del río al este del poblado son los más cercanos a tu nivel: mátalos hasta el nivel 36.
    .goto 1445,46.1,21.1,40,0
    .goto 1445,44.8,19.3,40,0
    .goto 1445,48.9,22.1,40,0
    .goto 1445,51.4,20.2,40,0
    .goto 1445,40.6,26.8,40,0
    .goto 1445,38.1,28.9,40,0
    .goto 1445,36.7,26.6,40,0
    .xp 36 >>Alcanza el nivel 36 |cff9a9a9a(mata Crocolisco secorrón para subir de nivel)|r
step
    >>|cffffd100Vuela a {area:392=Ratchet}|r
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
step
    >>|cffffd100{area:392=Ratchet}|r
    >>Mebok Mizzyrix está debajo de la casa de Gazlowe, junto al maestro de vuelo, hacia los muelles.
    .goto 1413,62.33,37.65
    .turnin -1270 >>Entrega La fuga de Apestoso - |cMC_FRIENDLY_Mebok Mizzyrix|r
step << Warrior
    >>|cffffd100La Reyerta|r
    .goto 1413,68.6,49.11
    .turnin -1718 >>Entrega El isleño - |cMC_FRIENDLY_Klannoc Macleod|r
    .goto 1413,68.6,49.11
    .accept 1719 >>Acepta La Reyerta - |cMC_FRIENDLY_Klannoc Macleod|r
    .req nivel=30;pre=1718
    .goto 1413,68.6,48.7
    .complete -1719 >>Completa La Reyerta
    .goto 1413,68.6,49.11
    .turnin -1719 >>Entrega La Reyerta - |cMC_FRIENDLY_Klannoc Macleod|r
step << Warrior
    >>|cffffd100Maestro de vuelo de {area:392=Ratchet}|r
    >>Vuelve al norte por la costa hasta el maestro de vuelo de {area:392=Ratchet}.
    .goto 1413,63.1,37.1,20
step
    >>|cffffd100Vuela a {area:2408=Shadowprey Village}|r
    >>Vuela a {area:2408=Shadowprey Village} desde el maestro de vuelo que tengas al lado: el de {area:392=Ratchet}, o el de Murohelecho si no tenías nada que hacer en {area:392=Ratchet}.
    .fly Shadowprey Village,2408 >>Vuela a {area:2408=Shadowprey Village}
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    >>Taiga Melenasabia y Druzlzegar Garfarrapo están en el poblado.
    .goto 1443,23.21,72.88
    .accept 6143 >>Acepta Otros pescados para freír - |cMC_FRIENDLY_Druzlzegar Garfarrapo|r |cff9a9a9a(Druzlzegar Garfarrapo: los Filoescurridizo de la Playa de Sar'theris, a la vuelta de {area:599=Thunder Axe Fortress})|r
    .req nivel=32
    .goto 1443,25.69,68.16
    .accept 5381 >>Acepta La Mano de Iruxos - |cMC_FRIENDLY_Taiga Melenasabia|r |cff9a9a9a(Taiga Melenasabia: La Mano de Iruxos, en {area:599=Thunder Axe Fortress} más adelante en esta visita)|r
    .req nivel=32
step
    >>|cffffd100Aka'rai|r
    .goto 1443,25.31,67.17
    .accept 97265 >>Acepta Hate the Hatefury - |cMC_FRIENDLY_Aka'rai|r
    .req nivel=28
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    >>Ve al este por el camino hasta {area:597=Ghost Walker Post}; Gurda Bravacrín está junto a Felgur Doscortes.
    .goto 1443,56.22,59.56
    .accept 93225 >>Acepta Carved Centaur Totems - |cMC_FRIENDLY_Gurda Bravacrín|r
    .req nivel=30;fechada=93224
    .goto 1443,56.17,59.49
    .accept 1366 >>Acepta Colección de orejas - |cMC_FRIENDLY_Felgur Doscortes|r |cff9a9a9a(Felgur Doscortes: su Colección de orejas, de los mismos Maraudine que los tótems de Gurda)|r
    .req nivel=30;pre=1365
step
    >>|cffffd100{area:607=Valley of Spears}|r
    >>Al oeste del puesto, los centauros Maraudine ocupan {area:607=Valley of Spears}; cualquier Maraudine puede soltar un Tótem de los centauros tallado y una oreja para la Colección de orejas de Felgur Doscortes. Quédate con los exploradores y los cuatreros (36-38) en el borde este del valle; los machacadores y los cazavientos (38-39), algo más adentro, te sacan hasta dos niveles a nivel 37: atráelos de uno en uno.
    .goto 1443,33,54
    .complete -93225,1 >>Recoge |cMC_LOOT_Tótem de los centauros tallado|r (Aplastador Maraudine, Retador Maraudine, Cazavientos Maraudine)
    .goto 1443,35.11,82.45,40,0
    .goto 1443,35.3,89.7,40,0
    .goto 1443,40.3,89,40,0
    .goto 1443,38.7,96.2,40,0
    .goto 1443,65.4,76.5,40,0
    .goto 1443,67,74.4,40,0
    .goto 1443,66.4,70.9,40,0
    .goto 1443,68.6,70.9,40,0
    .complete -1366,1 >>Recoge |cMC_LOOT_Oreja centauro|r (Cazavientos Gelkis, Avanzado Gelkis, Centauro Kolkar)
step
    >>|cffffd100Melizza Zumbala|r
    >>Melizza Zumbala está retenida en el campamento Maraudine del extremo oeste del valle; libérala y escóltala fuera del valle por el este. Cuidado: seis centauros atacan durante la escolta, y no puedes limpiarlos antes: solo aparecen durante la escolta y vienen vinculados. En las grabaciones de los jugadores, 14 de las 30 personas que la aceptaron fallaron al menos una vez. Lleva a un amigo, o sáltala si vas solo.
    .goto 1443,33.9,53.5
    .accept 6132 >>Acepta ¡Sácame de aquí! - |cMC_FRIENDLY_Melizza Zumbala|r
    .req nivel=34
    .complete -6132 >>Completa ¡Sácame de aquí!
step
    .se complete,6132
    >>|cffffd100Hornizz Zumbala|r
    >>Hornizz Zumbala espera en el campamento goblin del lado oeste de {area:596=Kodo Graveyard}.
    .goto 1443,47.72,61.76
    .turnin -6132 >>Entrega ¡Sácame de aquí! - |cMC_FRIENDLY_Hornizz Zumbala|r
    .goto 1443,47.72,61.76
    .accept 6134 >>Acepta La caza de ectoplamas - |cMC_FRIENDLY_Hornizz Zumbala|r |cff9a9a9a(Hornizz Zumbala: el ectoplasma, después de {area:602=Mannoroc Coven} al final de esta visita)|r
    .req nivel=34
step
    >>|cffffd100{area:597=Ghost Walker Post}|r
    .goto 1443,56.22,59.56
    .turnin -93225 >>Entrega Carved Centaur Totems - |cMC_FRIENDLY_Gurda Bravacrín|r
    .goto 1443,56.17,59.49
    .turnin -1366 >>Entrega Colección de orejas - |cMC_FRIENDLY_Felgur Doscortes|r
step
    >>|cffffd100{area:599=Thunder Axe Fortress}|r
    >>Ve al norte por el camino hasta {area:599=Thunder Axe Fortress}. Despeja el centro del edificio más grande y usa el Pico de demonio en el Cristal de la mano de Iruxos rojo que hay allí. Sale un Espíritu demoníaco (37): mátalo para conseguir la Caja de demonio. Los Filo Ardiente de alrededor ya están muy por debajo de tu nivel.
    .goto 1443,55,26.7
    .complete -5381,1 >>Usa |cMC_LOOT_Pico de demonio|r |cff9a9a9a(Pico de demonio, en la Cristal de la mano de Iruxos)|r
    .use 14523
    .goto 1443,55,26.6
    .complete -5381,1 >>Recoge |cMC_LOOT_Caja de demonio|r (Espíritu demoníaco)
step
    >>|cffffd100{area:603=Sargeron}|r
    .goto 1443,72.81,19.83,40,0
    .goto 1443,73.3,23.4,40,0
    .goto 1443,77,28.5,40,0
    .goto 1443,78.9,23.5,40,0
    .goto 1443,78.69,19.8,36,0
    .goto 1443,79.86,17.66,36,0
    .goto 1443,73.7,12.2,40,0
    .complete -97265,1 >>Mata |cMC_ENEMY_Tramposo Odio Feroz|r
    .goto 1443,72.6,18,39,0
    .goto 1443,74.4,22.7,29,0
    .goto 1443,74.9,16,17,0
    .goto 1443,76,19.9,15,0
    .goto 1443,77,16.75,15,0
    .goto 1443,74.8,12,40,0
    .goto 1443,77.7,23.9,40,0
    .goto 1443,79.02,15.81,24,0
    .complete -97265,2 >>Mata |cMC_ENEMY_Clamainferno Odio Feroz|r
    .goto 1443,70.1,15.6,40,0
    .goto 1443,72.65,17.06,25,0
    .goto 1443,72.7,13.2,40,0
    .goto 1443,76.5,16.9,40,0
    .goto 1443,79.3,16,40,0
    .goto 1443,78.47,21.9,40,0
    .goto 1443,76.5,23.2,40,0
    .goto 1443,76.1,27.1,40,0
    .complete -97265,3 >>Mata |cMC_ENEMY_Acechasombras Odio Feroz|r
    .goto 1443,72.3,20.6,40,0
    .goto 1443,75.7,18.5,40,0
    .goto 1443,78,14.8,40,0
    .goto 1443,80.6,16.3,40,0
    .goto 1443,78.79,21.66,34,0
    .goto 1443,76.86,25.12,40,0
    .goto 1443,75,27,40,0
    .goto 1443,74.5,13.4,40,0
    .complete -97265,4 >>Mata |cMC_ENEMY_Jurapenas Odio Feroz|r
    .goto 1443,72.6,17.4,40,0
    .goto 1443,74.9,23.5,40,0
    .goto 1443,76.19,29.33,36,0
    .goto 1443,79.1,20,40,0
    .goto 1443,78.31,16.51,40,0
    .goto 1443,73.7,10.4,40,0
    .complete -97265,5 >>Mata |cMC_ENEMY_Pícaro Odio Feroz|r
step
    >>|cffffd100{area:598=Sar'theris Strand}|r
    .goto 1443,35.06,15.61,40,0
    .goto 1443,31.4,18.6,40,0
    .goto 1443,32.6,22.8,40,0
    .goto 1443,29.7,14,40,0
    .goto 1443,27.8,9,40,0
    .goto 1443,33.21,8.14,40,0
    .goto 1443,39.64,8.69,32,0
    .goto 1443,39.41,15.67,40,0
    .complete -6143,1 >>Mata |cMC_ENEMY_Mirmidón Filozante|r
    .goto 1443,36.7,21.2,26,0
    .goto 1443,36,23.3,40,0
    .goto 1443,38.5,21.3,18,0
    .goto 1443,38.5,23.7,15,0
    .goto 1443,35.5,27.2,24,0
    .goto 1443,41.7,19.4,20,0
    .complete -6143,2 >>Mata |cMC_ENEMY_Naga Filozante|r
    .goto 1443,31.42,22.13,8,0
    .goto 1443,31.57,17.02,8,0
    .goto 1443,32.94,23.32,8,0
    .goto 1443,35.91,28.84,8,0
    .goto 1443,36.05,24.78,8,0
    .goto 1443,38.97,20.12,8,0
    .complete -6143,3 >>Mata |cMC_ENEMY_Hechicera Filozante|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .goto 1443,25.31,67.17
    .turnin -97265 >>Entrega Hate the Hatefury - |cMC_FRIENDLY_Aka'rai|r
    .goto 1443,25.69,68.16
    .turnin -5381 >>Entrega La Mano de Iruxos - |cMC_FRIENDLY_Taiga Melenasabia|r
    .goto 1443,25.69,68.16
    .accept 5581 >>Acepta Los portales de la Legión - |cMC_FRIENDLY_Taiga Melenasabia|r
    .req nivel=32;pre=5381
    .goto 1443,23.21,72.88
    .turnin -6143 >>Entrega Otros pescados para freír - |cMC_FRIENDLY_Druzlzegar Garfarrapo|r
step
    >>|cffffd100Los portales de la Legión|r
    .complete -5581 >>Completa Los portales de la Legión
step
    >>|cffffd100{area:2657=Valley of Bones}|r
    >>Al sureste del aquelarre, los campos de huesos de {area:2657=Valley of Bones}, donde vagan los Devastadores no-muertos, en el borde sur de {zone:1443=Desolace}: mantente al sur del poblado Magram por el camino. Usa el Cajón de imanes fantasmales en la flecha para atraer a los espectros Magrami (38-39): vienen en grupo, así que lucha de espaldas al borde del valle. Sueltan el ectoplasma.
    .goto 1443,64.4,91.7
    .complete -6134,1 >>Usa |cMC_LOOT_Cajón de imanes fantasmales|r
    .use 15848
    .goto 1443,64.4,91.7
    .complete -6134,1 >>Recoge |cMC_LOOT_Ectoplasma|r (Espectro Magrami)
step
    >>|cffffd100Hornizz Zumbala|r
    >>Ve al noroeste hasta el campamento goblin del lado oeste de {area:596=Kodo Graveyard}, pasando de nuevo por {area:602=Mannoroc Coven}: mantente al oeste del poblado Magram.
    .goto 1443,47.72,61.76
    .turnin -6134 >>Entrega La caza de ectoplamas - |cMC_FRIENDLY_Hornizz Zumbala|r
step
    >>Usa la piedra de hogar para volver a Cazasombras: sigue vinculada allí.
    .goto 1443,25.69,68.16
    .turnin -5581 >>Entrega Los portales de la Legión - |cMC_FRIENDLY_Taiga Melenasabia|r
step << Druid
    >>|cffffd100{area:1638=Thunder Bluff}|r
    >>Vuela de {area:2408=Shadowprey Village} a {area:1638=Thunder Bluff} y entrena con Turak Runatótem en {area:1639=Elder Rise}; desde allí, sigue volando a {zone:1454=Orgrimmar}.
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
    .goto 1456,76.28,27.59 << Druid
    .trainer >>Entrena tus hechizos de clase
step << Warrior/Paladin/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step << Druid
    >>|cffffd100Vuelve a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    >>|cffffd100Belgrom Destrozarroca|r
    >>Belgrom Destrozarroca está en Valle del Honor.
    .goto 1454,75.11,34.13
    .turnin -1184 >>Entrega Pedazos del enjambre - |cMC_FRIENDLY_Belgrom Destrozarroca|r
step
    .se complete,2841
    >>|cffffd100Nogg|r
    .goto 1454,75.85,25.49
    .turnin -2841 >>Entrega Las guerras de la plataforma - |cMC_FRIENDLY_Nogg|r
    .req pronta=1
step << Hunter/Shaman
    >>|cffffd100Instructores de {zone:1454=Orgrimmar}|r
    .goto 1454,67.65,18.06 << Hunter
    .goto 1454,38.61,35.9 << Shaman
    .trainer >>Entrena tus hechizos de clase
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Zepelín a {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Instructores de {zone:1458=Undercity}|r
    >>Entrena mientras estés en {zone:1458=Undercity}: los instructores están en Barrio de la Guerra, Barrio de los Pícaros y Barrio de la Magia (paladines: Garen Largo).
    .goto 1458,85.92,15.46 << Warlock
    .goto 1458,85.07,14.36 << Mage
    .goto 1458,83.91,72.08 << Rogue
    .goto 1458,46.98,15.5 << Warrior
    .goto 1458,49.03,18.27 << Priest
    .goto 1458,47.36,15.24 << Paladin
    .trainer >>Entrena tus hechizos de clase
step
    .se complete,97985
    >>|cffffd100Calder Gray|r
    >>Calder Gray está en el Apothecarium.
    .goto 1458,49.03,70.18
    .turnin -97985 >>Entrega Thundering Hearts - |cMC_FRIENDLY_Calder Gray|r
step
    >>|cffffd100Vuela a {area:272=Tarren Mill}|r
    .goto 1458,63.85,49.85 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .accept 1164 >>Acepta Robar a un ladrón… - |cMC_FRIENDLY_Genavie Callow|r << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .req nivel=27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .fly Tarren Mill,272 >>Vuela a {area:272=Tarren Mill}
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Krusk, Magus Wordeen Vacuamirada y Vigilante Bel'varil están dentro de la posada; Sebo está fuera.
    .goto 1424,63.21,20.69
    .accept 533 >>Acepta Infiltración - |cMC_FRIENDLY_Krusk|r |cff9a9a9a(Krusk, dentro)|r
    .req nivel=29;pre=498
    .goto 1424,61.5,20.81
    .accept 544 >>Acepta Colarse en la cárcel - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r |cff9a9a9a(Magus Wordeen Vacuamirada, dentro)|r
    .req nivel=30
    .goto 1424,61.5,20.81
    .accept 93680 >>Acepta Key to the City - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r |cff9a9a9a(Magus Wordeen Vacuamirada: Key to the City, Llave pringosa está junto a los traidores)|r
    .req nivel=30
    .goto 1424,61.46,20.91
    .accept 556 >>Acepta Muestras de piedra - |cMC_FRIENDLY_Vigilante Bel'varil|r |cff9a9a9a(Vigilante Bel'varil, dentro)|r
    .req nivel=30
    .goto 1424,61.76,19.63
    .accept 676 >>Acepta La Sentencia - |cMC_FRIENDLY_Sebo|r |cff9a9a9a(Sebo: para Bombo Vil en {area:321=Hammerfall}, más adelante en esta guía)|r
    .req nivel=30;fechada=677
    .goto 1424,62.63,19.09
    .home 272 >>Fija tu Piedra de hogar: {area:272=Tarren Mill}
step
    .se onquest,533
    .se !complete,533
    >>|cffffd100Cerveza Costasur|r
    .goto 1424,62.63,19.09
    .collect 3703,1 >>Recoge |cMC_LOOT_Cerveza Costasur|r (1) |cff9a9a9a(Cerveza Costasur, para Secuaz Valik)|r
step
    .se onquest,533
    .se !complete,533
    >>|cffffd100Secuaz Valik|r
    >>Sigue el camino al norte desde {area:272=Tarren Mill} hacia las estribaciones de Alterac: Valik espera junto al campamento del Sindicato. Solo te ofrece su encargo si llevas la Infiltración de Krusk: dale la cerveza enseguida, y su recompensa es la Misiva del Sindicato que quiere Krusk. Una misiva del Sindicato de aquí sirve igual: con una en tus bolsas, la guía salta Valik.
    .goto 1416,57.1,69.41
    .accept 535 >>Acepta Valik - |cMC_FRIENDLY_Secuaz Valik|r
    .req nivel=29;pai=533
    .goto 1416,57.21,69.28
    .turnin -535 >>Entrega Valik - |cMC_FRIENDLY_Secuaz Valik|r
step
    >>|cffffd100Misivas del Sindicato|r
    >>Solo si no te llegó la misiva de Valik: los Asaltantes de caminos del Sindicato y los ladrones (32-34) de los campamentos al oeste del camino también llevan misivas; más o menos uno de cada tres suelta una.
    .goto 1416,57.07,69.43,15,0
    .goto 1416,47.8,81.7,40,0
    .complete -533,1 >>Recoge |cMC_LOOT_Misiva de la Hermandad|r (Ladrón del Sindicato, Asaltante de caminos del Sindicato)
step
    >>|cffffd100{zone:1416=Alterac Mountains}|r
    >>Ve al oeste por el pie de las colinas, al sur del camino: un Guardia del Kirin Tor (55) recorre ese camino desde el noreste hasta el campamento de los traidores.
    .goto 1416,22,93.5,20
step
    >>|cffffd100El cráter de {area:279=Dalaran}|r
    >>Desde el sur, sube al campamento bajo la cúpula violeta de {area:279=Dalaran}. Ricter, Alina y Dermot (33-34) están juntos en el campamento, y Kegan Darkmar (35) un poco al oeste; cada uno lleva un fragmento de piedra de sangre. Los guardias escudo y los teúrgos (31-33) de alrededor sueltan las Muestras de piedra desgastada: los del lado oeste del campamento son los más alejados del camino del guardia.
    .goto 1416,19.3,91.5
    .complete -544,1 >>Recoge |cMC_LOOT_Cuña de Petrosangre|r (Dermot)
    .goto 1416,19.5,90
    .complete -544,2 >>Recoge |cMC_LOOT_Canica de Petrosangre|r (Ricter)
    .goto 1416,19.6,90.9
    .complete -544,3 >>Recoge |cMC_LOOT_Fragmento de Petrosangre|r (Alina)
    .goto 1416,16.8,89.4
    .complete -544,4 >>Recoge |cMC_LOOT_Óvalo de Petrosangre|r (Kegan Darkmar)
    .goto 1416,16.4,89.3
    .complete -93680,1 >>Recoge |cMC_LOOT_Llave pringosa|r (Warden's Footlocker) |cff9a9a9a(Llave pringosa: un objeto para saquear, junto a los traidores)|r
    .goto 1416,17.7,83.6,40,0
    .goto 1416,20.1,88.4,40,0
    .goto 1416,20.5,91.4,40,0
    .complete -556,1 >>Recoge |cMC_LOOT_Muestra de piedra desgastada|r (Guardia escudero Dalaran, Alcaide Belamoore, Teurgista Dalaran) |cff9a9a9a(Muestras de piedra desgastada, de los guardias escudo y los teúrgos del lado oeste del campamento)|r
step
    >>|cffffd100{zone:1424=Hillsbrad Foothills}|r
    .goto 1424,61.5,20.9,20
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Vuelve al este por las estribaciones hasta {area:272=Tarren Mill}: todo lo de la primera vuelta se entrega dentro de la posada.
    .goto 1424,63.07,20.63
    .turnin -533 >>Entrega Infiltración - |cMC_FRIENDLY_Krusk|r
    .goto 1424,63.07,20.63
    .accept 503 >>Acepta Gol'dir - |cMC_FRIENDLY_Krusk|r
    .req nivel=29;pre=533
    .goto 1424,61.46,20.91
    .turnin -556 >>Entrega Muestras de piedra - |cMC_FRIENDLY_Vigilante Bel'varil|r
    .goto 1424,61.46,20.91
    .accept 557 >>Acepta Brazales de vínculo - |cMC_FRIENDLY_Vigilante Bel'varil|r
    .req nivel=30;pre=556
    .goto 1424,61.5,20.81
    .turnin -544 >>Entrega Colarse en la cárcel - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r
    .goto 1424,61.5,20.81
    .turnin -93680 >>Entrega Key to the City - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r
    .goto 1424,61.5,20.81
    .accept 545 >>Acepta Las patrullas de Dalaran - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r
    .req nivel=30;todas=544+93680
step
    .se onquest,503
    >>|cffffd100{zone:1416=Alterac Mountains}|r
    .goto 1416,60,43.7,20
step
    >>|cffffd100Gol'dir|r
    >>Sube al norte por el camino, más allá del campamento de Valik, hasta {area:280=Strahnbrad}, el pueblo en manos del Sindicato (35-37). Jailor Borhuin lleva la Llave de hierro oxidada; Gol'dir está en una jaula en la casa del lado norte. Cuidado: espías sigilosos del Sindicato recorren {area:280=Strahnbrad}, y los edificios están llenos de enemigos del Sindicato, magos entre ellos.
    .goto 1416,60.4,43.8
    .complete -503,1 >>Recoge |cMC_LOOT_Llave de hierro oxidada|r (Jailor Borhuin) |cff9a9a9a(Dentro)|r
    .goto 1416,60.6,43.8
    .complete -503 >>Completa Gol'dir |cff9a9a9a(Encuentra dónde tienen a Gol'dir, en el piso superior)|r
    .goto 1416,59.95,43.87
    .turnin -503 >>Entrega Gol'dir
    .goto 1416,59.95,43.87
    .accept 506 >>Acepta El legado de Lodonegro
    .req nivel=29;pre=503
    >>Krusk te ofrecerá a Lord Aliden Perenolde (41, en su mansión, muy arriba en {area:1339=Lordamere Lake}) por esto: déjalo, está por encima de tu nivel.
step
    >>|cffffd100{area:17707=Old Dalaran Ruins}: mátalos según te los encuentres|r
    >>Desde {area:280=Strahnbrad} sigue el camino al suroeste hasta {area:1357=Gallows' Corner} y luego al oeste hasta las ruinas al norte del cráter de {area:279=Dalaran}, por la orilla del lago. Los Invocadores Dalaran dirigen a los Esclavos elementales; los brazales los sueltan los esclavos.
    .goto 1416,22.4,58.6
    .complete -545,2 >>Mata |cMC_ENEMY_Esclavo elemental|r
    .goto 1416,21.6,61.9,15,0
    .goto 1416,24.1,57.7,40,0
    .goto 1416,21.6,53.7,40,0
    .goto 1416,24.5,52.4,40,0
    .complete -557,1 >>Recoge |cMC_LOOT_Brazales de Vínculo de Tierra|r (Esclavo elemental)
    .goto 1416,22,57.9,15,0
    .goto 1416,24.3,56.7,40,0
    .goto 1416,25.5,60.5,34,0
    .complete -545,1 >>Mata |cMC_ENEMY_Invocador Dalaran|r
step
    >>|cffffd100De vuelta a {area:272=Tarren Mill}|r
    >>Usa la piedra de hogar para volver a {area:272=Tarren Mill} (está vinculada allí) o vuelve a pie al sureste por el camino que sale de Alterac.
    .goto 1424,61.5,20.9,20
step
    >>|cffffd100{area:272=Tarren Mill}|r
    >>Usa la piedra de hogar para volver a {area:272=Tarren Mill}: está vinculada allí.
    .goto 1424,63.07,20.63
    .turnin -506 >>Entrega El legado de Lodonegro - |cMC_FRIENDLY_Krusk|r
    .goto 1424,61.46,20.91
    .turnin -557 >>Entrega Brazales de vínculo - |cMC_FRIENDLY_Vigilante Bel'varil|r
    .goto 1424,61.5,20.81
    .turnin -545 >>Entrega Las patrullas de Dalaran - |cMC_FRIENDLY_Magus Wordeen Vacuamirada|r
    >>Después, el magus ofrece un encargo de mazmorra: déjalo.
step
    >>|cffffd100{area:1057=Thoradin's Wall}|r
    .goto 1417,32.6,40.4,20
step
    >>|cffffd100Campamento Puño de Roca|r
    >>Sal de {area:272=Tarren Mill} hacia el este por {area:1057=Thoradin's Wall} y sigue el camino al este. Los ogros y los ejecutores Puño de Roca (32-34) acampan al sur del camino, al sur de {area:313=Northfold Manor}; los ejecutores se quedan en la cueva de ahí.
    .goto 1417,32.6,40.4,31,0
    .goto 1417,35.9,43.3,40,0
    .goto 1417,31.1,46.7,35,0
    .goto 1417,36.7,46.8,37,0
    .goto 1417,33.6,48.8,40,0
    .complete -676,1 >>Mata |cMC_ENEMY_Ogro Puño de Roca|r
    .goto 1417,32.82,43.14
    .complete -676,2 >>Mata |cMC_ENEMY_Déspota Puño de Roca|r |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100Fragmentos de Myzrael|r
    >>Sigue el camino al este. Los fragmentos violeta brillan justo al lado del camino, un poco al oeste de {area:321=Hammerfall}.
    .goto 1417,62.32,33.75
    .turnin -635 >>Entrega Cristal en las montañas - |cMC_FRIENDLY_Fragmentos de Myzrael|r
    .req pronta=1
    .goto 1417,62.32,33.75
    .accept 642 >>Acepta La princesa secuestrada - |cMC_FRIENDLY_Fragmentos de Myzrael|r
    .req nivel=30
step
    >>|cffffd100{area:321=Hammerfall}|r
    >>El bastión orco al extremo este del camino. Urda, la maestra de jinetes del viento, está junto a la puerta. Rutherford Twing solo ofrece Paquete de curación elemental de los Rapiñadores cuando eres Amistoso con los Rapiñadores ({zone:1461=Arathi Basin}): omítela si no te la ofrece.
    .goto 1417,72.57,33.91
    .accept 655 >>Acepta Sentencia - |cMC_FRIENDLY_Gor'mul|r |cff9a9a9a(Gor'mul, junto a la puerta)|r
    .req nivel=29
    .goto 1417,72.94,32.64
    .fp Hammerfall,17 >>Aprende la ruta de vuelo: {area:321=Hammerfall} - |cMC_FRIENDLY_Urda|r
    .goto 1417,73.27,29.73
    .turnin -8263 >>Entrega Paquete de curación elemental de los Rapiñadores - |cMC_FRIENDLY_Rutherford Twing|r
    .req pronta=1
    .goto 1417,73.73,33.82
    .turnin -638 >>Entrega Aterratrols - |cMC_FRIENDLY_Zengu|r
    .goto 1417,74.13,33.8
    .turnin -676 >>Entrega La Sentencia - |cMC_FRIENDLY_Bombo Vil|r
    .goto 1417,74.13,33.8
    .accept 677 >>Acepta Un llamamiento a las armas - |cMC_FRIENDLY_Bombo Vil|r
    .req nivel=30
    .goto 1417,74.57,36.27
    .turnin -655 >>Entrega Sentencia
    .goto 1417,74.57,36.27
    .accept 672 >>Acepta El despertar de los espíritus
    .req nivel=29;pre=655
    .goto 1417,73.27,36.88
    .accept 97539 >>Acepta Silky Sutures - |cMC_FRIENDLY_Doctor Gregory Víctor|r
    .req nivel=30
step
    .se group
    >>|cffffd100Misiones de Stromgarde en grupo|r
    >>El sigilo de Strom de Zengu lo suelta el Sindicato élite (35-38) de las ruinas de Stromgarde, en el oeste de las tierras altas. Da mucha XP si tienes grupo para hacerla: la ruta pasa por Stromgarde de camino al círculo interior.
    .goto 1417,73.73,33.82
    .accept 639 >>Acepta El sigilo de Strom - |cMC_FRIENDLY_Zengu|r
    .req nivel=32
step
    >>|cffffd100{area:318=Drywhisker Gorge}|r
    >>Al noreste de Sentencia, los kóbolds Mostacho Seco excavan en el cañón; los kóbolds de la entrada y los cavadores y peritos de más adentro sueltan las Motas de Myzrael. Cuidado: Todos los tipos de kóbold huyen en busca de ayuda cuando tienen poca salud (los kóbolds al 30 %, los peritos y los cavadores al 15 %), lo que puede atraer a más.
    .goto 1417,78.4,35.6,40,0
    .goto 1417,79.5,33.1,15,0
    .goto 1417,82.4,36.8,40,0
    .goto 1417,84.3,33.3,40,0
    .goto 1417,84.8,30.5,40,0
    .goto 1417,86.5,30.9,26,0
    .goto 1417,78.9,40.6,40,0
    .goto 1417,76.6,43.7,33,0
    .complete -642,1 >>Recoge |cMC_LOOT_Mota de Myzrael|r (Kóbold Mostacho Seco, Cavador Mostacho Seco, Perito Mostacho Seco)
step
    >>|cffffd100Fragmentos iridiscentes|r
    >>Fragmentos iridiscentes están al fondo de la garganta.
    .goto 1417,84.19,31.02
    .turnin -642 >>Entrega La princesa secuestrada - |cMC_FRIENDLY_Fragmentos iridiscentes|r
    .goto 1417,84.19,31.02
    .accept 651 >>Acepta Piedras de vínculo - |cMC_FRIENDLY_Fragmentos iridiscentes|r
    .req nivel=30;pre=642
step
    >>|cffffd100Piedra de Vínculo Oriental|r
    >>Cada Círculo de Vínculo es un anillo de piedras erguidas; la llave está en la piedra del centro. El círculo del este está en las colinas al noroeste de {area:321=Hammerfall}. Cuidado: Cada piedra central está vigilada por unos tres elementales de nivel 39 más o menos que atacan juntos si haces clic en la piedra sin despejarlos: éxilus coronadores en el Oeste, éxilus coronadores en el Exterior, éxilus coronadores en el Este.
    .goto 1417,66.56,29.65,8,0
    .goto 1417,66.72,29.93,8,0
    .goto 1417,66.87,29.65,8,0
    .complete -651,2 >>Recoge |cMC_LOOT_Llave emblemática|r (Piedra de Vínculo Oriental)
step
    >>|cffffd100{area:317=Witherbark Village}|r
    >>Al sur de Sentencia, los trols Secacorteza ocupan la aldea en las colinas. Los lanzahachas vigilan las chozas exteriores; los médicos brujos y los cazacabezas ocupan el centro de la aldea. Cuidado: Los tres tipos de trol huyen a pedir ayuda al 15 % de salud, lo que puede atraer más trols de los campamentos cercanos.
    .goto 1417,72.3,63.7,23,0
    .goto 1417,70.8,68.3,40,0
    .goto 1417,69.3,72.4,32,0
    .goto 1417,67.1,70.2,15,0
    .goto 1417,64.3,69,15,0
    .goto 1417,63,72.4,26,0
    .goto 1417,59.9,71.6,15,0
    .goto 1417,68.9,78,40,0
    .complete -677,2 >>Mata |cMC_ENEMY_Rebanacabezas Secacorteza|r
    .goto 1417,71.2,60.1,40,0
    .goto 1417,73.2,60.3,40,0
    .goto 1417,73.19,64.77,27,0
    .goto 1417,68.2,60.7,40,0
    .goto 1417,66.3,63.5,40,0
    .goto 1417,65.3,67.6,40,0
    .goto 1417,63.3,67.9,40,0
    .goto 1417,61.14,72.26,40,0
    .complete -677,1 >>Mata |cMC_ENEMY_Lanzahachas Secacorteza|r
    .goto 1417,72.2,64,40,0
    .goto 1417,70.4,68.4,40,0
    .goto 1417,66.4,63.8,40,0
    .goto 1417,64.2,68.4,40,0
    .goto 1417,65.3,72.5,40,0
    .goto 1417,61.31,71.41,31,0
    .goto 1417,68.5,79.2,40,0
    .goto 1417,31.6,44.6,40,0
    .complete -677,3 >>Mata |cMC_ENEMY_Médico brujo Secacorteza|r
step
    >>|cffffd100Raptores de las tierras altas y trepadores de las llanuras|r
    >>De regreso al norte, los zancudos de las Tierras Altas recorren las colinas alrededor de {area:321=Hammerfall} y sueltan los ojos, y al sur los trepadores de las llanuras (32-33) tejen sus telarañas en la hierba; ellos llevan la seda de araña.
    .goto 1417,67.1,56.3,40,0
    .goto 1417,69.4,50.7,40,0
    .goto 1417,64,50.5,40,0
    .goto 1417,62.5,45.6,40,0
    .goto 1417,65.2,45.1,40,0
    .goto 1417,64.9,41.2,40,0
    .goto 1417,65.7,37.2,40,0
    .goto 1417,67.2,34.1,40,0
    .complete -672,1 >>Recoge |cMC_LOOT_Ojo de raptor de tierra alta|r (Zancudo de las Tierras Altas, Descarnador de las Tierras Altas)
    .goto 1417,69.84,48.62,40,0
    .goto 1417,69,55.08,40,0
    .complete -97539,1 >>Recoge |cMC_LOOT_Seda de araña quirúrgica|r (Trepador de las llanuras, Trepador de las llanuras gigante) |cff9a9a9a(Seda de araña quirúrgica, de los trepadores de las llanuras)|r
step
    >>|cffffd100{area:321=Hammerfall}|r
    >>Vuelve al norte a {area:321=Hammerfall}: el doctor está en la puerta sur.
    .goto 1417,73.27,36.88
    .turnin -97539 >>Entrega Silky Sutures - |cMC_FRIENDLY_Doctor Gregory Víctor|r
    .goto 1417,73.27,36.88
    .accept 92519 >>Acepta Ward Restocking - |cMC_FRIENDLY_Doctor Gregory Víctor|r |cff9a9a9a(Doctor Gregory Víctor, en la puerta sur)|r
    .req nivel=30;pre=97539
    .goto 1417,74.57,36.27
    .turnin -672 >>Entrega El despertar de los espíritus
    .goto 1417,74.57,36.27
    .accept 674 >>Acepta El despertar de los espíritus
    .req nivel=29;pre=672
    .goto 1417,72.57,33.91
    .turnin -674 >>Entrega El despertar de los espíritus - |cMC_FRIENDLY_Gor'mul|r
    .goto 1417,72.57,33.91
    .accept 675 >>Acepta El despertar de los espíritus - |cMC_FRIENDLY_Gor'mul|r
    .req nivel=29;pre=674
    .goto 1417,74.57,36.27
    .turnin -675 >>Entrega El despertar de los espíritus
    .goto 1417,74.57,36.27
    .accept 701 >>Acepta La astucia del raptor
    .req nivel=29;pre=675
    .goto 1417,74.13,33.8
    .turnin -677 >>Entrega Un llamamiento a las armas - |cMC_FRIENDLY_Bombo Vil|r
    .goto 1417,74.13,33.8
    .accept 678 >>Acepta Un llamamiento a las armas - |cMC_FRIENDLY_Bombo Vil|r
    .req nivel=30;pre=677
step
    >>|cffffd100{area:316=Boulderfist Hall}|r
    >>Los Toscos Puño de Roca acampan fuera de la sala de los ogros muy al suroeste de {area:321=Hammerfall}; los magos están entre ellos. Atráelos de uno en uno.
    .goto 1417,54.8,73.3,19,0
    .goto 1417,53,74.2,40,0
    .goto 1417,54.6,79.6,36,0
    .goto 1417,50.7,77.9,40,0
    .complete -678,1 >>Mata |cMC_ENEMY_Tosco Puño de Roca|r
    .goto 1417,54.1,71.8,15,0
    .goto 1417,52.1,75.8,40,0
    .goto 1417,54.2,79.7,40,0
    .complete -678,2 >>Mata |cMC_ENEMY_Magus Puño de Roca|r
step
    >>|cffffd100Raptores acechacarne|r
    >>Los Acechacarnes de las Tierras Altas (36-37) cazan en las tierras altas del sur: una manada al norte de {area:316=Boulderfist Hall} y otra en la llanura al oeste. Atráelos de uno en uno.
    .goto 1417,54,68,40,0
    .goto 1417,54,64.6,40,0
    .goto 1417,51,64.3,40,0
    .goto 1417,50.7,68.8,40,0
    .goto 1417,47.6,75.2,40,0
    .goto 1417,46.1,77.7,40,0
    .goto 1417,47.8,81.6,40,0
    .complete -701,1 >>Recoge |cMC_LOOT_Corazón de raptor|r (Acechacarne de las Tierras Altas)
step
    >>|cffffd100Granja Go'shek|r
    >>La choza laboratorio de Boticario Jorell está en la Granja Go'shek, al noreste de la llanura de los raptores, de camino de vuelta a {area:321=Hammerfall}; la caja de Tónicos empaquetados está adentro.
    .goto 1417,60.04,59.05,8,0
    .goto 1417,60.06,58.56,8,0
    .goto 1417,60.28,58.87,8,0
    .complete -92519,1 >>Recoge |cMC_LOOT_Tónicos empaquetados|r (Packaged Tonics)
step
    >>|cffffd100Vuelve a {area:321=Hammerfall}|r
    >>Vuelve al noreste, a {area:321=Hammerfall}.
    .goto 1417,73.27,36.88
    .turnin -92519 >>Entrega Ward Restocking - |cMC_FRIENDLY_Doctor Gregory Víctor|r
    .goto 1417,74.57,36.27
    .turnin -701 >>Entrega La astucia del raptor
    .goto 1417,74.57,36.27
    .accept 702 >>Acepta La astucia del raptor
    .req nivel=29;pre=701
    .goto 1417,74.13,33.8
    .turnin -678 >>Entrega Un llamamiento a las armas - |cMC_FRIENDLY_Bombo Vil|r
    .goto 1417,72.57,33.91
    .turnin -702 >>Entrega La astucia del raptor - |cMC_FRIENDLY_Gor'mul|r
    .goto 1417,72.57,33.91
    .accept 847 >>Acepta La astucia del raptor - |cMC_FRIENDLY_Gor'mul|r
    .req nivel=29;pre=702
    .goto 1417,74.57,36.27
    .turnin -847 >>Entrega La astucia del raptor
    .goto 1417,72.47,33.48
    .vendor >>Vende la basura
step
    .se group
    >>|cffffd100Misiones de los Puño de Roca en grupo|r
    >>Las siguientes misiones, Un llamamiento a las armas de Bombo Vil y Una auténtica amenaza de Korin Fel, son los ogros élite (38-40) del barrio ogro de Stromgarde, en la misma salida en grupo que el Sigilo.
    .goto 1417,74.13,33.8
    .accept 679 >>Acepta Un llamamiento a las armas - |cMC_FRIENDLY_Bombo Vil|r
    .req nivel=30;pre=678
    .goto 1417,73.96,33.05
    .accept 680 >>Acepta Una auténtica amenaza - |cMC_FRIENDLY_Korin Fel|r |cff9a9a9a(Korin Fel, a su lado)|r
    .req nivel=30;pre=678
step
    >>|cffffd100Piedra de Vínculo Exterior|r
    >>Dirígete al oeste; el círculo exterior está en medio de las tierras altas.
    .goto 1417,51.89,50.68,8,0
    .goto 1417,52.1,50.93,8,0
    .goto 1417,52.18,50.59,8,0
    .complete -651,3 >>Recoge |cMC_LOOT_Llave del trueno|r (Piedra de Vínculo Exterior)
step
    >>|cffffd100{area:334=Circle of West Binding}|r
    >>El círculo del oeste está cerca de {area:1057=Thoradin's Wall}, al noroeste del exterior.
    .goto 1417,25.29,30.19,8,0
    .goto 1417,25.47,29.88,8,0
    .goto 1417,25.6,30.17,8,0
    .complete -651,1 >>Recoge |cMC_LOOT_Llave ardiente|r (Piedra de Vínculo Occidental)
step
    >>|cffffd100Piedra de Vínculo Interior|r
    >>El círculo interior está al sur del círculo oeste, al este de Stromgarde.
    .goto 1417,36.24,57.16
    .turnin -651 >>Entrega Piedras de vínculo - |cMC_FRIENDLY_Piedra de Vínculo Interior|r
    >>La siguiente tarea de la piedra requiere a Fozruk, un élite de nivel 42 que ronda al oeste de {area:321=Hammerfall}: déjala.
step
    .se onquest,639+679+680
    >>|cffffd100Stromgarde|r
    >>Al oeste del círculo interior, las ruinas de Stromgarde: el Sindicato ocupa la mitad este (el Sigilo lo sueltan sus conjuradores, merodeadores y magos) y los Puño de Roca la mitad oeste, junto a {area:325=Tower of Arathor} (Or'Kalar espera en una de las casas sin tejado de al lado).
    .goto 1417,27.3,63.8
    .complete -639,1 >>Recoge |cMC_LOOT_Sigilo de Strom|r (Merodeador del Sindicato, Magus del Sindicato, Conjurador del Sindicato)
    .goto 1417,20,67.4
    .complete -679,1 >>Mata |cMC_ENEMY_Chamán Puño de Roca|r
    .goto 1417,19,67.8
    .complete -679,2 >>Mata |cMC_ENEMY_Señor Puño de Roca|r
    .goto 1417,19.5,67.2
    .complete -680,1 >>Recoge |cMC_LOOT_Cabeza de Or'Kalar|r (Or'Kalar)
step
    >>|cffffd100{area:327=Faldir's Cove}|r
    >>Dirígete al sur, a la cala de los goblins en la costa sur. Lolo el Vigía vigila desde el acantilado que está encima.
    .goto 1417,31.64,82.66
    .accept 663 >>Acepta ¡Tierra a vista! - |cMC_FRIENDLY_Lolo el Vigía|r
    .req nivel=35
    .goto 1417,32.15,81.45
    .turnin -663 >>Entrega ¡Tierra a vista!
    .goto 1417,32.68,81.41
    .accept 662 >>Acepta Rescate en alta mar - |cMC_FRIENDLY_Primer oficial Nizlix|r
    .req nivel=35;pre=663
    .goto 1417,33.86,80.74
    .accept 664 >>Acepta Ahogar las penas - |cMC_FRIENDLY_Capitán Tripacero|r
    .req nivel=35;pre=663
    .goto 1417,33.78,80.62
    .accept 665 >>Acepta El tesoro sumergido - |cMC_FRIENDLY_Profesor Fiseltor|r
    .req nivel=35;pre=663
step
    >>|cffffd100Profesor Fiseltor|r
    >>Escolta al profesor colina arriba hasta la cueva sobre la cala y protégelo mientras trabaja. Dos elementales de agua de nivel 40 lo emboscan ahí, y son inmunes a la escarcha. Retenlos en la entrada de la cueva, lejos de él: si la pelea es dentro de la cueva, él se une en lugar de trabajar y siguen llegando más elementales.
    .complete -665 >>Completa El tesoro sumergido
step
    >>|cffffd100Doctor Draxlegauge|r
    .goto 1417,33.74,80.51
    .turnin -665 >>Entrega El tesoro sumergido - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .goto 1417,33.74,80.51
    .accept 666 >>Acepta El tesoro sumergido - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .req nivel=35;pre=665
step
    >>|cffffd100{area:328=The Drowned Reef}: mátalos según te los encuentres|r
    .goto 1417,23.8,85.7,40,0
    .goto 1417,25.1,89.2,40,0
    .goto 1417,22.4,89.6,40,0
    .goto 1417,20.6,85.6,40,0
    .goto 1417,17.6,89.3,31,0
    .complete -664,1 >>Mata |cMC_ENEMY_Asaltante Espinadaga|r |cff9a9a9a(Bajo el agua)|r
    .goto 1417,23.7,85.1,40,0
    .goto 1417,24.3,88.9,40,0
    .goto 1417,22.1,90.6,40,0
    .goto 1417,20.07,85.96,39,0
    .goto 1417,17.69,88.83,15,0
    .complete -666,1 >>Recoge |cMC_LOOT_Gema élfica|r (Gema élfica calcificada) |cff9a9a9a(Bajo el agua)|r
    .goto 1417,22.2,84.5,40,0
    .goto 1417,22.8,89.8,36,0
    .goto 1417,18.2,87,15,0
    .complete -664,2 >>Mata |cMC_ENEMY_Hechicera Espinadaga|r |cff9a9a9a(Bajo el agua)|r
    .goto 1417,23.35,85.16,8,0
    .goto 1417,23.53,84.9,8,0
    .complete -662,2 >>Recoge |cMC_LOOT_Cuaderno de bitácora de la doncella|r (Bitácora disparatada de Maiden) |cff9a9a9a(Bajo el agua)|r
    .goto 1417,22.89,84.6,8,0
    .goto 1417,23.01,84.27,8,0
    .complete -662,1 >>Recoge |cMC_LOOT_Cartas de navegación de la doncella|r (Mapas disparatados de Maiden) |cff9a9a9a(Bajo el agua)|r
    .goto 1417,20.57,84.97
    .complete -662,4 >>Recoge |cMC_LOOT_Bitácora del Espíritu de Argénteos|r (Bitácora del Espíritu de Argénteos) |cff9a9a9a(Bajo el agua)|r
    .goto 1417,20.3,85.52
    .complete -662,3 >>Recoge |cMC_LOOT_Carta de navegación del Espíritu de Argénteos|r (Carta de navegación del Espíritu de Argénteos) |cff9a9a9a(Bajo el agua)|r
step
    >>|cffffd100{area:327=Faldir's Cove}|r
    .goto 1417,32.68,81.41
    .turnin -662 >>Entrega Rescate en alta mar - |cMC_FRIENDLY_Primer oficial Nizlix|r
    .goto 1417,33.86,80.74
    .turnin -664 >>Entrega Ahogar las penas - |cMC_FRIENDLY_Capitán Tripacero|r
    .goto 1417,33.74,80.51
    .turnin -666 >>Entrega El tesoro sumergido - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .goto 1417,33.74,80.51
    .accept 668 >>Acepta El tesoro sumergido - |cMC_FRIENDLY_Doctor Draxlegauge|r
    .req nivel=35;pre=666
    .goto 1417,32.15,81.45
    .turnin -668 >>Entrega El tesoro sumergido
    .goto 1417,32.15,81.45
    .accept 669 >>Acepta El tesoro sumergido |cff9a9a9a(para Maestro de flota Cuernomarino en {area:35=Booty Bay}, alrededor del nivel 41)|r
    .req nivel=35;pre=668
    >>La siguiente guía cruza {area:880=Thandol Span} hacia {zone:1437=Wetlands} y se dirige a {zone:1418=Badlands}.
step
    .se onquest,639+679+680
    >>|cffffd100Vuelve a {area:321=Hammerfall}|r
    >>Solo si hiciste Stromgarde en grupo: de vuelta a {area:321=Hammerfall} para sus entregas, y luego sigue hasta {area:880=Thandol Span}.
    .goto 1417,73.73,33.82
    .turnin -639 >>Entrega El sigilo de Strom - |cMC_FRIENDLY_Zengu|r
    .goto 1417,74.13,33.8
    .turnin -679 >>Entrega Un llamamiento a las armas - |cMC_FRIENDLY_Bombo Vil|r
    .goto 1417,73.96,33.05
    .turnin -680 >>Entrega Una auténtica amenaza - |cMC_FRIENDLY_Korin Fel|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/30-40/06-badlands
#levels 38-39
#name 38-39 {zone:1418=Badlands}
#group Magrão Community
#next P:horde/40-50/01-stranglethorn-vale

step
    >>|cffffd100Hacia {zone:1418=Badlands}|r
    >>Dirígete a Puente Thandol, el gran puente en el borde sur de Arathi, crúzalo y sigue el camino al sur por {zone:1437=Wetlands} hasta el túnel de Dun Algaz que lleva a {zone:1432=Loch Modan}. {area:144=Thelsamar}, el pueblo enano en el camino en medio de {zone:1432=Loch Modan}, tiene guardias que atacan a la Horda: sal del camino antes de llegar y rodea el pueblo por las colinas del oeste.
    .goto 1418,42.3,52.8,20
step
    >>|cffffd100{area:1877=Valley of Fangs}|r
    .goto 1418,42.4,52.68
    .turnin -1106 >>Entrega Martek el Exiliado - |cMC_FRIENDLY_Martek el Exiliado|r
    .goto 1418,42.4,52.68
    .accept 1108 >>Acepta Indurio - |cMC_FRIENDLY_Martek el Exiliado|r
    .req nivel=28;pre=1106
    .goto 1418,42.37,52.62
    .accept 703 >>Acepta Alas de águila ratonera a la parrilla - |cMC_FRIENDLY_Aparejez|r
    .req nivel=33
step
    .se has,4611,9
    .goto 1418,42.17,52.87
    .turnin -705 >>Entrega La pesca de perlas - |cMC_FRIENDLY_Aparejez|r
    .req pronta=1
step
    >>|cffffd100{area:1878=The Dustbowl}|r
    >>Dirígete al oeste por el camino hacia {area:340=Kargath}; el campamento de Lotwil Veriatus está en {area:1878=The Dustbowl}, a medio camino.
    .goto 1418,26.05,45.76
    .accept 710 >>Acepta Estudio de los elementos: roca - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req nivel=35
step
    .se has,3829,1
    .goto 1418,25.67,44.88
    .turnin -713 >>Entrega Mantener la cabeza fría - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req pronta=1
step
    .se turnedin,713
    .se has,4389,1
    .goto 1418,25.67,44.88
    .turnin -714 >>Entrega Un giro... ¿Qué? - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req pronta=1
step
    .se turnedin,714
    .se has,929,1
    .se has,3823,1
    .goto 1418,25.79,44.33
    .turnin -715 >>Entrega Piedra líquida - |cMC_FRIENDLY_Lucien Tosselramienta|r
    .req pronta=1
step
    >>|cffffd100{area:340=Kargath}|r
    >>{area:340=Kargath} es la fortaleza de la Horda construida en los acantilados del borde oeste de la zona. Neeka Marca de Sangre está en el nivel superior de {area:340=Kargath}, muy por encima del maestro de vuelo: sube por las rampas, la flecha no distingue los niveles.
    .goto 1418,4.08,44.59
    .fp Kargath,21 >>Aprende la ruta de vuelo: {area:340=Kargath}
    .goto 1418,6.41,47.05
    .accept 1419 >>Acepta Ladrones coyote - |cMC_FRIENDLY_Neeka Marca de Sangre|r
    .req nivel=30
    .goto 1418,6.41,47.05
    .accept 1420 >>Acepta Un informe para Helgrum - |cMC_FRIENDLY_Neeka Marca de Sangre|r |cff9a9a9a(para Helgrum en {area:75=Stonard}, sobre el nivel 42)|r
    .req nivel=30
    .goto 1418,2.43,46.19
    .accept 2258 >>Acepta Componentes de Tierras Inhóspitas - |cMC_FRIENDLY_Jarkal Musgofusión|r |cff9a9a9a(Jarkal Musgofusión, dentro)|r
    .req nivel=36
    .goto 1418,4.9,94.7
    .vendor >>Vende la basura
step
    >>|cffffd100Elementales de piedra inferiores|r
    >>Los elementales pequeños flotan por la llanura entre {area:340=Kargath} y el campamento de Lotwil Veriatus, en el camino de vuelta al este. Cualquier elemental de roca de la zona puede soltar los Fragmentos de elemental de roca de Jarkal Musgofusión.
    .goto 1418,14.5,38.8,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,21.9,46.1,40,0
    .complete -710,1 >>Recoge |cMC_LOOT_Fragmento de piedra pequeño|r (Elemental de piedra inferior)
    .goto 1418,13.7,39.7,40,0
    .goto 1418,14.7,35.2,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,21.9,46.1,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .complete -2258,3 >>Recoge |cMC_LOOT_Fragmento de roca elemental|r (Elemental de piedra inferior, Elemental de piedra)
step
    >>|cffffd100Lotwil Veriatus|r
    .goto 1418,25.67,44.88
    .turnin -710 >>Entrega Estudio de los elementos: roca - |cMC_FRIENDLY_Lotwil Veriatus|r
    .goto 1418,25.67,44.88
    .accept 711 >>Acepta Estudio de los elementos: roca - |cMC_FRIENDLY_Lotwil Veriatus|r
    .req nivel=35;pre=710
step
    >>|cffffd100{zone:1418=Badlands}: mata a estos según te los encuentres|r
    .goto 1418,28.3,47.6,40,0
    .goto 1418,25.9,54.5,40,0
    .goto 1418,23.3,51.6,40,0
    .goto 1418,22.4,57.5,40,0
    .goto 1418,18.8,53.9,40,0
    .goto 1418,16.9,65.7,40,0
    .goto 1418,13.3,67.1,40,0
    .goto 1418,11.4,64.4,40,0
    .complete -1419,1 >>Recoge |cMC_LOOT_Mandíbula de coyote|r (Coyote del risco mayor, Coyote del risco, Coyote del risco feral)
    .goto 1418,28.3,47.6,40,0
    .goto 1418,25.9,54.5,40,0
    .goto 1418,23.3,51.6,40,0
    .goto 1418,22.4,57.5,40,0
    .goto 1418,18.8,53.9,40,0
    .goto 1418,16.9,65.7,40,0
    .goto 1418,13.3,67.1,40,0
    .goto 1418,11.4,64.4,40,0
    .complete -2258,2 >>Recoge |cMC_LOOT_Colmillo de coyote de risco|r (Coyote del risco mayor, Coyote del risco, Coyote del risco feral)
    .goto 1418,35.2,63.18,40,0
    .goto 1418,30.43,66.21,40,0
    .goto 1418,23.99,72.97,40,0
    .goto 1418,19.88,78.39,40,0
    .goto 1418,12.78,68.85,40,0
    .goto 1418,16.09,60.06,33,0
    .goto 1418,18.08,49.3,40,0
    .complete -2258,1 >>Recoge |cMC_LOOT_Molleja de águila ratonera|r (Águila ratonera Guardapaso)
step
    >>|cffffd100Elementales de piedra|r
    >>Al sureste cruzando la cuenca, los elementales de piedra más grandes (39) están en las laderas al oeste de {area:345=Agmond's End}; cada uno suelta una losa. Cualquier elemental de roca puede soltar los Fragmentos de elemental de roca de Jarkal Musgofusión. Cuidado: los espejismos malévolos (42, élite) también flotan por estas laderas.
    .goto 1418,40.4,77.1,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,46.1,77.6,40,0
    .complete -711,1 >>Recoge |cMC_LOOT_Losa de piedra grande|r (Elemental de piedra)
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .goto 1418,46.1,77.6,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,21.9,46.1,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,13.7,39.7,40,0
    .complete -2258,3 >>Recoge |cMC_LOOT_Fragmento de roca elemental|r (Elemental de piedra, Elemental de piedra inferior)
step
    .se group
    >>|cffffd100{area:345=Agmond's End}|r
    >>Theldurin está sentado entre las ruinas enanas de {area:345=Agmond's End}, justo al este de los elementales. Su tablilla está justo al entrar por la boca de la cueva de {area:1517=Uldaman}, junto a élites de nivel 38: una misión para grupo.
    .goto 1418,51.05,76.88
    .accept 709 >>Acepta La solución a la maldición - |cMC_FRIENDLY_Theldurin el Perdido|r
    .req nivel=30
step
    >>|cffffd100Troggs Grutacanto|r
    >>Los troggs Grutacanto excavan alrededor de las bocas de las cuevas al sur de {area:1877=Valley of Fangs}, de camino al norte desde {area:345=Agmond's End}; los Cascahuesos y los chamanes sueltan las escamas. Los buitres para las alas de Aparejez vuelan en círculos sobre las colinas entre {area:1877=Valley of Fangs} y {area:345=Agmond's End}.
    .goto 1418,49.8,69.6,40,0
    .goto 1418,51,66.1,40,0
    .complete -1108,1 >>Recoge |cMC_LOOT_Lámina de indurio|r (Partehuesos Grutacanto, Chamán Grutacanto)
    .goto 1418,50.1,77.9,40,0
    .goto 1418,58,73.8,40,0
    .goto 1418,55.25,62.74,40,0
    .goto 1418,62.5,54.9,40,0
    .goto 1418,62.21,45.01,40,0
    .goto 1418,55.89,46.43,32,0
    .goto 1418,58.8,27.7,40,0
    .goto 1418,48.9,27.4,40,0
    .complete -703,1 >>Recoge |cMC_LOOT_Ala de águila ratonera|r (Águila ratonera, Águila ratonera gigante, Águila ratonera hambriento)
step
    >>|cffffd100{area:1877=Valley of Fangs}|r
    >>El camino al norte hacia {area:1517=Uldaman} pasa por {area:1877=Valley of Fangs}: Aparejez y Martek el Exiliado reciben las alas y las escamas en el camino.
    .goto 1418,42.34,53.13
    .turnin -703 >>Entrega Alas de águila ratonera a la parrilla - |cMC_FRIENDLY_Aparejez|r
    .goto 1418,42.2,53.01
    .turnin -1108 >>Entrega Indurio - |cMC_FRIENDLY_Martek el Exiliado|r
    .goto 1418,42.2,53.01
    .accept 1137 >>Acepta Noticias para Fizzle - |cMC_FRIENDLY_Martek el Exiliado|r |cff9a9a9a(para Fizzle en {area:2240=Mirage Raceway}, de camino de {area:484=Freewind Post} a {zone:1446=Tanaris} alrededor del nivel 43)|r
    .req nivel=28;pre=1108
step
    .se group
    >>|cffffd100Cofre antiguo|r
    >>Sigue al norte por el camino hasta la entrada de {area:1517=Uldaman}, en el norte de {zone:1418=Badlands}: el cofre está justo dentro de la boca de la cueva. Magregan Sombraprofunda y los Gólems de obsidiana (38) están a su lado y los Excavadores Forjatiniebla (35-36) trabajan en el túnel, todos élite: mantén unido a tu grupo.
    .goto 1418,39.12,18.6,8,0
    .goto 1418,39.2,19.11,8,0
    .goto 1418,39.34,18.82,8,0
    .goto 1418,39.37,18.39,8,0
    .complete -709,1 >>Recoge |cMC_LOOT_Tablilla de Ryun'eh|r (Cofre antiguo) |cff9a9a9a(Bajo tierra)|r
step
    .se group
    >>|cffffd100{area:345=Agmond's End}|r
    >>Regresa al sur por el camino, pasando {area:1877=Valley of Fangs}.
    .goto 1418,51.08,76.56
    .turnin -709 >>Entrega La solución a la maldición - |cMC_FRIENDLY_Theldurin el Perdido|r
    .goto 1418,51.08,76.56
    .accept 728 >>Acepta Ir a Entrañas a buscar el "Compendio" de Yagyin - |cMC_FRIENDLY_Theldurin el Perdido|r
    .req nivel=30;pre=709
step
    >>|cffffd100{area:1878=The Dustbowl}|r
    >>Al noroeste cruzando la cuenca hasta el campamento de Lotwil Veriatus. ¿Te faltan fragmentos de Jarkal? Los elementales de piedra inferiores (37) de la llanura al oeste del campamento los sueltan más o menos una de cada cinco veces.
    .goto 1418,26.05,45.76
    .turnin -711 >>Entrega Estudio de los elementos: roca - |cMC_FRIENDLY_Lotwil Veriatus|r
    >>El siguiente estudio de Lotwil Veriatus pide brazales de los elementales de piedra mayores (42-44) de los barrancos del suroeste, que te superan bastante en nivel: déjalo.
    .goto 1418,21.9,46.1,40,0
    .goto 1418,18.6,42.9,40,0
    .goto 1418,13.7,39.7,40,0
    .goto 1418,14.7,35.2,40,0
    .goto 1418,36.7,74.9,40,0
    .goto 1418,40.9,77.8,40,0
    .goto 1418,43.5,82.5,40,0
    .goto 1418,43.3,86.8,40,0
    .complete -2258,3 >>Recoge |cMC_LOOT_Fragmento de roca elemental|r (Elemental de piedra inferior, Elemental de piedra)
step
    >>|cffffd100{area:340=Kargath}|r
    >>Regresa al oeste a {area:340=Kargath}. Neeka Marca de Sangre está en el nivel superior de {area:340=Kargath}, muy por encima del maestro de vuelo: sube por las rampas, la flecha no distingue los niveles.
    .goto 1418,6.45,47.35
    .turnin -1419 >>Entrega Ladrones coyote - |cMC_FRIENDLY_Neeka Marca de Sangre|r
    .goto 1418,2.43,46.19
    .turnin -2258 >>Entrega Componentes de Tierras Inhóspitas - |cMC_FRIENDLY_Jarkal Musgofusión|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/40-50/01-stranglethorn-vale
#levels 39-42
#name 39-42 {zone:1434=Stranglethorn Vale} & {zone:1435=Swamp of Sorrows}
#group Magrão Community
#next P:horde/40-50/01b-riverglades

step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Vuela a {area:1497=Undercity}|r
    >>Tu entrenamiento de nivel 40 está en {area:1497=Undercity}: vuela allí desde {area:340=Kargath}, entrena y toma el zepelín de las torres de fuera de la ciudad hasta Grom'gol.
    .fly Undercity,1497 >>Vuela a {area:1497=Undercity}
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .se complete,1164
    >>|cffffd100Genavie Callow|r
    .goto 1458,63.85,49.39
    .turnin -1164 >>Entrega Robar a un ladrón… - |cMC_FRIENDLY_Genavie Callow|r
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Instructores de {zone:1458=Undercity}|r
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.08,17.04 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step << Undead Warrior/Undead Paladin/Undead Rogue/Undead Priest/Undead Mage
    #completewith next
    .se level,>=,40
    >>|cffffd100Equitación a nivel 40|r
    >>La equitación requiere nivel 40 y cuesta 100 de oro; al aprenderla recibes una montura. Cada raza la aprende con el instructor de su propia raza: el tuyo es Velma Warnam en {area:159=Brill}, a poca distancia al norte de las torres de zepelín, con los caballos esqueléticos de Zacarías Posta (20 de oro cada uno) a su lado. Vuelve a las torres para el zepelín a Grom'gol.
    >>Caballos esqueléticos: Zacarías Posta, junto a Velma Warnam en {area:159=Brill}.
step << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    >>|cffffd100Zepelín a Grom'gol|r
    .goto 1420,61.8,59.2,20
step << Hunter/Shaman/Druid
    >>|cffffd100Vuela a Grom'gol|r
    .fly Grom'gol, >>Vuela a Grom'gol
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,31.42,29.71
    .home 117 >>Fija tu Piedra de hogar: {area:117=Grom'gol Base Camp}
    .goto 1434,32.18,27.72
    .turnin -1240 >>Entrega El trol médico brujo - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 95748 >>Acepta The Gurubashi Legends of Old - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=629
    .goto 1434,32.15,27.54
    .accept 1261 >>Acepta Las declaraciones de Marg - |cMC_FRIENDLY_Caldera en ebullición|r
    .req nivel=30;pre=1240
    .goto 1434,32.18,27.72
    .accept 598 >>Acepta Collares de huesos partidos - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;todas=596+629
    .goto 1434,32.1,27.75
    .accept 2932 >>Acepta Un macabro mensaje - |cMC_FRIENDLY_Nimboya|r
    .req nivel=35
step
    >>|cffffd100Acechadores de la selva|r
    >>Los Acechadores de la selva (40-41) cazan en la costa al sur de Grom'gol. Están muy por encima de ti: atráelos de uno en uno y descansa entre combates. Cuidado: Tethis, un raptor élite de nivel 43, ronda entre los acechadores: déjalo para el paso de grupo de Domina el raptor.
    .goto 1434,33,37,40,0
    .goto 1434,32.7,39.2,40,0
    .goto 1434,34.6,39.5,40,0
    .goto 1434,31.7,41.8,40,0
    .goto 1434,30.7,43.7,40,0
    .goto 1434,28.6,43.4,40,0
    .goto 1434,28.4,45.7,40,0
    .goto 1434,27.5,48.2,40,0
    .complete -572,1 >>Recoge |cMC_LOOT_Pluma de acechador de la selva|r (Acechador de la selva)
step
    >>|cffffd100Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .turnin -572 >>Entrega El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 571 >>Acepta El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .req nivel=33;pre=572
step
    >>|cffffd100Vuela a {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Vuela a {area:35=Booty Bay}
step
    .se complete,577
    >>|cffffd100Drizzlik|r
    >>La tienda de Drizzlik está en el edificio al este de la posada.
    .goto 1434,28.23,77.55
    .turnin -577 >>Entrega Hay que ensamblar - |cMC_FRIENDLY_Drizzlik|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Gringer, el maestro de vuelo, espera en la cubierta superior de {area:35=Booty Bay}. Los que dan misiones están en las pasarelas alrededor del puerto y en la posada.
    .goto 1434,28.23,77.55
    .accept 628 >>Acepta Borceguí - |cMC_FRIENDLY_Drizzlik|r |cff9a9a9a(Drizzlik: Crocolisco de agua salada viejo toma el sol en la costa entre Zul'Kunda y Grom'gol, más adelante en este recorrido)|r
    .req nivel=31;pre=577
step
    .se complete,213
    >>|cffffd100Kebok|r
    >>Kebok está en el piso de arriba, junto al maestro de vuelo.
    .goto 1434,26.96,77.23
    .turnin -213 >>Entrega OPA hostil - |cMC_FRIENDLY_Kebok|r
step
    .se turnedin,189
    >>|cffffd100Kebok|r
    >>Kebok, en el piso de arriba, ya tiene su siguiente encargo: los colmillos Machacacráneos los sueltan los trols de Zul'Mamwe, más adelante en este recorrido.
    .goto 1434,26.96,77.23
    .accept 209 >>Acepta Colmillos de Machacacráneos - |cMC_FRIENDLY_Kebok|r |cff9a9a9a(Kebok, en el piso de arriba)|r
    .req nivel=37;pre=189
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,26.3,73.49
    .turnin -1180 >>Entrega Patrocinio goblin - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
    .goto 1434,26.3,73.49
    .accept 1181 >>Acepta Patrocinio goblin - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
    .req nivel=29;pre=1180
    .goto 1434,26.3,73.49
    .accept 97332 >>Acepta Twice Misplaced Trust - |cMC_FRIENDLY_Jefe de embarcadero Lozgil|r
    .req nivel=36;todas=97328+97331
    .goto 1434,27.71,77.1
    .accept 606 >>Acepta Asusta a Trémulo - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r |cff9a9a9a(MacKinley «Lobo de Mar», en el piso superior)|r
    .req nivel=30
    .goto 1434,27.16,76.89
    .turnin -1181 >>Entrega Patrocinio goblin - |cMC_FRIENDLY_Barón Revilgaz|r
    .goto 1434,27.16,76.89
    .accept 1182 >>Acepta Apoyo al goblin - |cMC_FRIENDLY_Barón Revilgaz|r
    .req nivel=29;pre=1181
    .goto 1434,27.1,76.89
    .turnin -669 >>Entrega El tesoro sumergido - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r
    .goto 1434,27.05,77.15
    .accept 621 >>Acepta El secreto de Zanzil - |cMC_FRIENDLY_Loquillo Pinchabujas|r |cff9a9a9a(Dentro)|r
    .req nivel=35
    .goto 1434,27.05,77.15
    .accept 600 >>Acepta La minería de Ventura y Cía. - |cMC_FRIENDLY_Loquillo Pinchabujas|r
    .req nivel=30;pre=605
    .goto 1434,27.05,76.84
    .accept 617 >>Acepta Tallos de juncos akiris - |cMC_FRIENDLY_Corsario Bloads|r
    .req nivel=38
    .goto 1434,27.41,77.45
    .vendor >>Vende la basura
    .goto 1434,28.03,76.22
    .accept 595 >>Acepta Bucaneros Velasangre - |cMC_FRIENDLY_Contramaestre Crazz|r
    .req nivel=37
step
    >>|cffffd100Correspondencia de los Velasangre|r
    >>Sal del pueblo por el túnel; la nota está en la cala pirata justo al norte de {area:35=Booty Bay}.
    .goto 1434,27.19,69.48
    .turnin -595 >>Entrega Bucaneros Velasangre - |cMC_FRIENDLY_Correspondencia de los Velasangre|r
    .goto 1434,27.19,69.48
    .accept 597 >>Acepta Bucaneros Velasangre - |cMC_FRIENDLY_Correspondencia de los Velasangre|r
    .req nivel=37;pre=595
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,28.03,76.22
    .turnin -597 >>Entrega Bucaneros Velasangre - |cMC_FRIENDLY_Contramaestre Crazz|r
    .goto 1434,28.03,76.22
    .accept 599 >>Acepta Bucaneros Velasangre - |cMC_FRIENDLY_Contramaestre Crazz|r
    .req nivel=37;pre=597
    .goto 1434,27.1,76.89
    .turnin -599 >>Entrega Bucaneros Velasangre - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r
step
    .se level,>=,40
    .se onquest,571
    .se !complete,571
    >>|cffffd100Gorilas de Velo de Bruma|r
    >>Los gorilas recorren el valle alrededor de Unbagwa. Los ancianos sueltan las asaduras; cualquiera puede soltar un colmillo: si vas a aceptar La fiebre de Tuercespina con un grupo, guarda diez para Unbagwa, cuyo Mokk (44) espera tu parada en Tuercespina hacia el nivel 45. Cuidado: los gorilas ancianos del Velo de Bruma (40-41) están muy juntos en el valle: atráelos de uno en uno.
    .goto 1434,33,66.1
    .complete -571,1 >>Recoge |cMC_LOOT_Tendón de gorila mayor|r (Gorila Velo de Bruma anciano)
    .goto 1434,33.03,66.12
    .complete -606,1 >>Recoge |cMC_LOOT_Tripas de Velo de Bruma|r (Gorila Velo de Bruma anciano)
step
    .se level,>=,40
    .se onquest,606
    .se !complete,606
    .goto 1434,33.03,66.12,40,0
    .goto 1434,34.5,64.8,35,0
    .goto 1434,31.6,67.7,40,0
    .complete -606,1 >>Recoge |cMC_LOOT_Tripas de Velo de Bruma|r
step
    .se level,>=,39
    .se level,<,40
    .se onquest,571+606
    .goto 1434,33.03,66.12,22,0
    .goto 1434,32.57,66.64,22,0
    .complete -571,1 >>Recoge |cMC_LOOT_Tendón de gorila mayor|r
    .goto 1434,33.03,66.12,22,0
    .goto 1434,32.57,66.64,22,0
    .complete -606,1 >>Recoge |cMC_LOOT_Tripas de Velo de Bruma|r
step
    >>|cffffd100Mina de Ventura y Cía.|r
    >>Más al norte, los goblins de Ventura y Cía. excavan en la mina al este del camino; mineros, supervisores, peritos y manitas sueltan los cristales. Cuidado: Panteras Faucesombría y Tigresas de Tuercespina en sigilo rondan la zona alrededor del campamento.
    .goto 1434,42,45.1,40,0
    .goto 1434,41.1,43.5,40,0
    .goto 1434,41.8,42.1,40,0
    .complete -600,1 >>Recoge |cMC_LOOT_Cristal canto azul|r (Minero exterior de Ventura y Cía., Supervisor Cozzle, Manitas de Ventura y Cía.)
step
    .se onquest,192
    .goto 1434,41.3,34.8,40,0
    .goto 1434,40.2,37.7,40,0
    .goto 1434,39.1,35.4,40,0
    .goto 1434,41.9,38.4,40,0
    .goto 1434,38.5,33.5,40,0
    .goto 1434,38.5,37.4,40,0
    .goto 1434,41.1,40.3,40,0
    .goto 1434,39.7,40.5,40,0
    .complete -192,1 >>Mata |cMC_ENEMY_Pantera Faucesombría|r
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.08,29.15
    .turnin -571 >>Entrega El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .accept 573 >>Acepta El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
    .req nivel=33;pre=571
step
    .se onquest,195
    >>|cffffd100Raptores colazote|r
    .goto 1434,32.4,23.2,40,0
    .goto 1434,32.2,21.1,40,0
    .goto 1434,33.7,25,40,0
    .goto 1434,35.8,26.7,40,0
    .goto 1434,38.1,20.1,40,0
    .goto 1434,37.8,27.5,40,0
    .goto 1434,38.7,25.3,40,0
    .goto 1434,39,21.9,40,0
    .complete -195,1 >>Mata |cMC_ENEMY_Raptor colazote|r
step
    .se onquest,1182
    .goto 1434,42.6,18.4
    .collect 5851,1 >>Recoge |cMC_LOOT_Llave de Cozzle|r (1)
    .goto 1434,43.3,20.4
    .complete -1182,1 >>Recoge |cMC_LOOT_Planos de regulador de combustible|r (Baúl de Cozzle)
step
    >>|cffffd100Campamento de Hemet Decautela|r
    >>Ve al norte por el camino; los cazadores acampan en la colina sobre el río.
    .goto 1434,35.58,10.86
    .turnin -195 >>Entrega Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
    .goto 1434,35.58,10.86
    .accept 196 >>Acepta Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
    .req nivel=28;pre=195
    .goto 1434,35.49,10.55
    .turnin -192 >>Entrega Domina la pantera - |cMC_FRIENDLY_Sir S. J. Erlgadin|r
step
    .se onquest,188
    >>|cffffd100Sin'Dall|r
    >>Sin'Dall, el tigre tras el que te envió Ajeck Rouack en tu última visita, ronda la cima de la colina justo al suroeste del campamento.
    .goto 1434,31.47,15.5,8,0
    .goto 1434,32.21,17.39,8,0
    .complete -188,1 >>Recoge |cMC_LOOT_Garra de Sin'Dall|r (Sin'Dall)
step
    .se onquest,188
    >>|cffffd100Campamento de Hemet Decautela|r
    .goto 1434,35.55,10.55
    .turnin -188 >>Entrega Domina el tigre - |cMC_FRIENDLY_Ajeck Rouack|r
step
    .se group
    >>|cffffd100Campamento de Hemet Decautela|r
    .goto 1434,35.49,10.55
    .accept 193 >>Acepta Domina la pantera - |cMC_FRIENDLY_Sir S. J. Erlgadin|r
    .req nivel=28;pre=192
step
    .se !turnedin,583
    >>|cffffd100Campamento de Hemet Decautela|r
    >>Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen.
    .goto 1434,35.58,10.5
    .accept 583 >>Acepta Bienvenido a la jungla - |cMC_FRIENDLY_Barnil Jarropetra|r
    .req nivel=28
    .goto 1434,35.58,10.86
    .turnin -583 >>Entrega Bienvenido a la jungla - |cMC_FRIENDLY_Hemet Decautela|r
step
    .se onquest,338
    .se has,2725,1
    .se has,2728,1
    .se has,2730,1
    .se has,2732,1
    >>|cffffd100Capítulo I|r
    .goto 1434,35.58,10.5
    .accept 339 >>Acepta Capítulo I - |cMC_FRIENDLY_Barnil Jarropetra|r |cff9a9a9a(Barnil Jarropetra: todas las páginas del capítulo I están en tus bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -339 >>Entrega Capítulo I - |cMC_FRIENDLY_Barnil Jarropetra|r
step
    .se onquest,338
    .se has,2734,1
    .se has,2735,1
    .se has,2738,1
    .se has,2740,1
    >>|cffffd100Capítulo II|r
    .goto 1434,35.58,10.5
    .accept 340 >>Acepta Capítulo II - |cMC_FRIENDLY_Barnil Jarropetra|r |cff9a9a9a(Barnil Jarropetra: todas las páginas del capítulo II están en tus bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -340 >>Entrega Capítulo II - |cMC_FRIENDLY_Barnil Jarropetra|r
step
    .se onquest,338
    .se has,2742,1
    .se has,2744,1
    .se has,2745,1
    .se has,2748,1
    >>|cffffd100Capítulo III|r
    .goto 1434,35.58,10.5
    .accept 341 >>Acepta Capítulo III - |cMC_FRIENDLY_Barnil Jarropetra|r |cff9a9a9a(Barnil Jarropetra: todas las páginas del capítulo III están en tus bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -341 >>Entrega Capítulo III - |cMC_FRIENDLY_Barnil Jarropetra|r
step
    .se onquest,338
    .se has,2749,1
    .se has,2750,1
    .se has,2751,1
    >>|cffffd100Capítulo IV|r
    .goto 1434,35.58,10.5
    .accept 342 >>Acepta Capítulo IV - |cMC_FRIENDLY_Barnil Jarropetra|r |cff9a9a9a(Barnil Jarropetra: todas las páginas del capítulo IV están en tus bolsas)|r
    .req nivel=30;pai=338
    .goto 1434,35.58,10.5
    .turnin -342 >>Entrega Capítulo IV - |cMC_FRIENDLY_Barnil Jarropetra|r
step
    .se onquest,338
    .se has,2756,1
    .se has,2757,1
    .se has,2758,1
    .se has,2759,1
    >>|cffffd100Las verdes colinas de Tuercespina|r
    .goto 1434,35.58,10.5
    .turnin -338 >>Entrega Las verdes colinas de Tuercespina - |cMC_FRIENDLY_Barnil Jarropetra|r
step
    >>|cffffd100Zul'Kunda|r
    >>Al oeste de la expedición, los jefes Cabellesangre Gan'zulah y Nezzliok el Feroz están juntos en las Ruinas de Zul'Kunda. Limpia antes a sus guardias y luego atráelos. En la costa entre Zul'Kunda y Grom'gol, un Crocolisco de agua salada viejo (élite de nivel 38) comparte los puntos de aparición de los crocoliscos normales: mátalo si está y coge su piel para Drizzlik.
    .goto 1434,23.44,8.12
    .complete -584,1 >>Recoge |cMC_LOOT_Cabeza de Gan'zulah|r (Gan'zulah)
    .goto 1434,23,12
    .complete -95748,1 >>Recoge |cMC_LOOT_La tercera leyenda trol|r (La Caída de Gurubashi)
    .goto 1434,23.52,9.53
    .complete -584,2 >>Recoge |cMC_LOOT_Cabeza de Nezzliok|r (Nezzliok el Feroz)
step
    >>|cffffd100Grom'gol|r
    .goto 1434,32.15,27.54
    .turnin -584 >>Entrega Las cabezas de los Sangrapellejo - |cMC_FRIENDLY_Caldera en ebullición|r
    .goto 1434,32.18,27.72
    .turnin -95748 >>Entrega The Gurubashi Legends of Old - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.15,27.54
    .accept 585 >>Acepta Hablando con Nezzliok - |cMC_FRIENDLY_Caldera en ebullición|r
    .req nivel=30;pre=584
    .goto 1434,32.18,27.72
    .accept 598 >>Acepta Collares de huesos partidos - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;todas=596+629
    .goto 1434,32.18,27.72
    .accept 95770 >>Acepta Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: la entrada de la caverna bajo {area:104=Vile Reef}, al oeste del campamento)|r
    .req nivel=30;pre=95748
step << Orc Warrior/Orc Paladin/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    .goto 1454,69.22,13.09
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Kildar, instructor de equitación)|r
step << Troll Warrior/Troll Paladin/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    .goto 1411,55.17,75.5
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Xar'Ti, instructor de equitación)|r
step << Tauren
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    .goto 1412,46.75,61.92
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Kar Tormensón, instructor de equitación)|r
step << Skyborne Warrior/Skyborne Paladin/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage/Skyborne Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    .goto 2521,53.75,81.29
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Genn Buentiempo, instructor de equitación, en {area:17684=Fairweather Stables}, en {area:16638=Valanaar})|r
step << Undead Warrior/Undead Paladin/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Druid
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    .goto 1420,60.02,52.49
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Velma Warnam, instructora de equitación)|r
step << Warlock
    #completewith next
    .se level,>=,40
    >>|cffffd100Tu montura a nivel 40|r
    >>Los brujos no compran equitación: su montura es el Corcel vil, de la misión de clase. Zevrost, en el Circo de las Sombras de {zone:1454=Orgrimmar}, la inicia y Strahad Farsan, en {area:392=Ratchet}, la enseña; ambos están en la parada de {zone:1454=Orgrimmar} de la guía de {zone:1444=Feralas}, sobre el nivel 45.
    >>Corcel vil: Zevrost en {zone:1454=Orgrimmar}, luego Strahad Farsan en {area:392=Ratchet}, en la parada de {zone:1454=Orgrimmar} de la guía de {zone:1444=Feralas}.
step
    .se onquest,95770
    .se !complete,95770
    >>|cffffd100El Arrecife Mortal|r
    >>Locating the Lost City: al oeste de Grom'gol, nada sobre {area:104=Vile Reef} y bucea hasta la entrada de la caverna en el arrecife; la misión se completa al encontrarla. Deja la caverna por ahora: los acechadores de la selva están al sur, a lo largo de la costa.
    .goto 1434,21.8,27.6
    .complete -95770 >>Completa Locating the Lost City |cff9a9a9a(la entrada de {area:16550=Drowned City}, bajo el agua)|r
step
    >>|cffffd100Acechadores de la selva|r
    >>Los acechadores de la selva cazan en la jungla al sur de Grom'gol, hacia la costa oeste. Cuidado: aquí hay muchos Acechadores de la selva (40-41): atráelos de uno en uno y descansa entre combates.
    .goto 1434,28.6,43.4,40,0
    .goto 1434,28.4,45.7,40,0
    .goto 1434,27.5,48.2,40,0
    .goto 1434,26.7,50.4,40,0
    .goto 1434,24.9,51.2,40,0
    .goto 1434,23.4,50.3,40,0
    .goto 1434,23.5,48.6,40,0
    .goto 1434,30.7,43.7,40,0
    .complete -196,1 >>Mata |cMC_ENEMY_Acechador de la selva|r
    >>Los exploradores naga de la costa al sur de aquí (43-44) son para Bloads y Mok'thardin: guarda ambas misiones para tu parada en Tuercespina sobre el nivel 45.
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>Ve al sur hasta {area:35=Booty Bay}. "Trémulo" Phillipe espera en los muelles.
    .goto 1434,26.84,73.57
    .turnin -606 >>Entrega Asusta a Trémulo - |cMC_FRIENDLY_Phillipe el "Trémulo"|r
    .goto 1434,26.84,73.57
    .accept 607 >>Acepta Vuelve con MacKinley - |cMC_FRIENDLY_Phillipe el "Trémulo"|r
    .req nivel=30;pre=606
    .goto 1434,27.05,77.15
    .turnin -600 >>Entrega La minería de Ventura y Cía. - |cMC_FRIENDLY_Loquillo Pinchabujas|r
    .goto 1434,27.16,76.89
    .turnin -1182 >>Entrega Apoyo al goblin - |cMC_FRIENDLY_Barón Revilgaz|r
    .goto 1434,27.16,76.89
    .accept 1183 >>Acepta Apoyo al goblin - |cMC_FRIENDLY_Barón Revilgaz|r
    .req nivel=29;pre=1182
    .goto 1434,26.96,77.23
    .accept 209 >>Acepta Colmillos de Machacacráneos - |cMC_FRIENDLY_Kebok|r
    .req nivel=37;pre=189
    .goto 1434,27.71,77.1
    .turnin -607 >>Entrega Vuelve con MacKinley - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r
    .goto 1434,27.71,77.1
    .accept 609 >>Acepta El vudú debido - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r |cff9a9a9a(MacKinley: guárdala, los piratas fantasma (43-44) esperan a tu parada en Tuercespina sobre el nivel 45)|r
    .req nivel=30;pre=607
    .goto 1434,28.23,77.55
    .turnin -628 >>Entrega Borceguí - |cMC_FRIENDLY_Drizzlik|r
    .req pronta=1
    .goto 1434,28.52,75.87
    .accept 576 >>Acepta ¡Ojo! - |cMC_FRIENDLY_Dizzy el Tuerto|r |cff9a9a9a(Dizzy el Tuerto: guárdala para {area:43=Wild Shore} sobre el nivel 45)|r
    .req nivel=37;pre=597
    .goto 1434,27.1,76.89
    .accept 604 >>Acepta Bucaneros Velasangre - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r |cff9a9a9a(Maestro de flota Cuernomarino: guárdala para {area:43=Wild Shore} sobre el nivel 45)|r
    .req nivel=37;pre=599
    .goto 1434,26.93,77.34
    .accept 587 >>Acepta Tabaco rapé - |cMC_FRIENDLY_Deeg|r |cff9a9a9a(Deeg, en el piso superior: guárdala para {area:43=Wild Shore} sobre el nivel 45)|r
    .req nivel=37;pre=597
    .goto 1434,27.41,77.45
    .vendor >>Vende la basura
step
    .se level,>=,40
    >>Whiskey el Delgado, en la posada, y MacKinley «Lobo de Mar», en el piso de arriba, ofrecen estas misiones desde el nivel 40: acéptalas ahora. Por debajo de 40, la parada de {area:35=Booty Bay} de la guía de {zone:1444=Feralas} y {zone:1446=Tanaris} las vuelve a ofrecer.
    .goto 1434,27.07,77.36
    .accept 580 >>Acepta El grog de Whiskey Slim - |cMC_FRIENDLY_Whiskey el Delgado|r
    .req nivel=40
    .goto 1434,27.71,77.1
    .accept 2872 >>Acepta La deuda de Stoley - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r
    .req nivel=40;fechada=2873
step
    .se level,>=,40
    .se group
    >>|cffffd100Fin Fizqueta|r
    >>Misión de grupo: La fiebre de Tuercespina termina con Médico brujo Unbagwa en el Valle del Velo de Bruma. Dale diez colmillos de gorila y llama a tres oleadas de gorilas (41-42), una tras otra, y luego a Mokk el Salvaje (44). En las grabaciones de los jugadores, 12 de las 27 personas que la empezaron murieron allí. Acéptala si vas con un amigo o dos.
    .goto 1434,27.62,76.71
    .accept 348 >>Acepta La fiebre de Tuercespina - |cMC_FRIENDLY_Fin Fizqueta|r |cff9a9a9a(Fin Fizqueta, junto a la posada: la parte de Unbagwa, en la parada de Grom'gol de la guía de {zone:1444=Feralas})|r
    .req nivel=40
step
    .se group
    >>|cffffd100Los barcos Velasangre|r
    >>El pergamino, El enigma de Cortello, está en las cubiertas de los tres barcos frente a {area:43=Wild Shore}, tripulados por piratas de nivel 42-45 que van en parejas, con capitanes de 45-48: hazlo en grupo. Su cadena continúa por {zone:1435=Swamp of Sorrows}, {zone:1445=Dustwallow Marsh} y {zone:1425=Hinterlands}.
    .goto 1434,29.19,88.6,8,0
    .goto 1434,29.22,88.29,8,0
    .goto 1434,29.52,89.25,8,0
    .goto 1434,30.59,90.13,8,0
    .goto 1434,30.65,90.67,8,0
    .goto 1434,30.68,89.55,8,0
    .goto 1434,33.41,88.11,8,0
    .goto 1434,33.64,88.37,8,0
    .collect 4056,1 >>Recoge |cMC_LOOT_El enigma de Cortello|r (1)
    .accept 624 >>Acepta El enigma de Cortello |cff9a9a9a(para una parada posterior en {zone:1435=Swamp of Sorrows})|r
    .req nivel=35;item=4056
step
    >>|cffffd100Vuela a Grom'gol|r
    >>Vuela de vuelta a Grom'gol: los Partecráneos de Zul'Mamwe están justo al este.
    .fly Grom'gol, >>Vuela a Grom'gol
step
    .se level,>=,39
    .se onquest,209+598
    >>|cffffd100Zul'Mamwe|r
    .goto 1434,45.06,34.07,40,0
    .goto 1434,45.65,32.25,40,0
    .goto 1434,43.6,35.5,40,0
    .goto 1434,43,33.1,40,0
    .goto 1434,45.5,38,40,0
    .goto 1434,43.7,37.5,40,0
    .goto 1434,42.2,35.7,40,0
    .goto 1434,43.8,39.7,40,0
    .complete -598,1 >>Recoge |cMC_LOOT_Collar de hueso partido|r
step
    .goto 1434,47.57,39.51
    .complete -585,3 >>Recoge |cMC_LOOT_Trofeo Zul'Mamwe|r (Cráneos trofeo de Zul'Mamwe)
    .goto 1434,46.07,32.29
    .complete -585,1 >>Recoge |cMC_LOOT_Trofeo de Balia'mah|r (Cráneos trofeo de Balia'mah)
    .goto 1434,42.13,36.17
    .complete -585,2 >>Recoge |cMC_LOOT_Trofeo Ziata'jai|r (Cráneos trofeo de Ziata'jai)
step
    .se complete,598
    .se complete,95770
    >>|cffffd100Kin'weelay|r
    >>Ve al oeste hasta Grom'gol.
    .goto 1434,32.18,27.72
    .turnin -598 >>Entrega Collares de huesos partidos - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -95770 >>Entrega Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,598
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -598 >>Entrega Collares de huesos partidos - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,95770
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -95770 >>Entrega Locating the Lost City - |cMC_FRIENDLY_Kin'weelay|r
step
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.15,27.54
    .turnin -585 >>Entrega Hablando con Nezzliok - |cMC_FRIENDLY_Caldera en ebullición|r
    .goto 1434,32.1,28.78
    .accept 95141 >>Acepta Report to Rog'mar - |cMC_FRIENDLY_Comandante Aggro'gosh|r |cff9a9a9a(Comandante Aggro'gosh: para Krom'rosh en {area:16743=Rog'mar}, el fuerte de la Horda en {zone:2548=Riverglades}, en la siguiente guía)|r
    .req nivel=36
    >>Guarda El encantamiento de Mok'thardin, El secreto de Zanzil y los colmillos de Kebok: el jefe Partecráneos, los campamentos de Zanzil, la costa naga y {area:35=Booty Bay} llegan en tu parada en Tuercespina sobre el nivel 45, después de {zone:2548=Riverglades}.
step
    >>|cffffd100{zone:1434=Stranglethorn Vale}|r
    .goto 1434,35.7,10.8,20
step
    >>|cffffd100{area:100=Nesingwary's Expedition}|r
    >>Ve al norte por el camino hasta el campamento de los cazadores.
    .goto 1434,35.58,10.86
    .turnin -196 >>Entrega Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
step
    .se group
    >>|cffffd100{area:100=Nesingwary's Expedition}|r
    .goto 1434,35.58,10.86
    .accept 197 >>Acepta Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
    .req nivel=28;pre=196
step
    .se group
    >>|cffffd100Domina el raptor|r
    >>Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. Tethis es un élite de nivel 43: la mayoría de clases lo hacen solas a nivel 45, pero puede que necesites ayuda. Sáltalo si vas solo.
    .goto 1434,31.5,41.2,15,0
    .goto 1434,32.2,42.8,15,0
    .complete -197,1 >>Recoge |cMC_LOOT_Talón de Tethis|r (Tethis)
step
    .se group
    >>|cffffd100Domina la pantera|r
    >>Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. Bhag'thera es un élite de nivel 40: la mayoría de clases lo hacen solas a nivel 42, pero puede que necesites ayuda. Sáltalo si vas solo.
    .goto 1434,49.4,24
    .complete -193,1 >>Recoge |cMC_LOOT_Colmillo de Bhag'thera|r (Bhag'thera)
step
    .se group
    >>|cffffd100Sir S. J. Erlgadin|r
    .goto 1434,35.49,10.55
    .turnin -193 >>Entrega Domina la pantera - |cMC_FRIENDLY_Sir S. J. Erlgadin|r
step
    .se group
    >>|cffffd100Hemet Decautela|r
    .goto 1434,35.58,10.86
    .turnin -197 >>Entrega Domina el raptor - |cMC_FRIENDLY_Hemet Decautela|r
step
    .se group
    >>|cffffd100Hemet Decautela|r
    .goto 1434,35.58,10.86
    .accept 208 >>Acepta Caza mayor - |cMC_FRIENDLY_Hemet Decautela|r
    .req nivel=28;todas=188+193+197
step
    .se group
    >>|cffffd100Caza mayor|r
    >>Son enemigos élite: se recomienda ir en grupo, busca gente con quien hacerlo. Rey Bangalash es un élite de nivel 43: la mayoría de clases lo hacen solas a nivel 45, pero puede que necesites ayuda. Sáltalo si vas solo. Cuidado: tigres y panteras Faucesombría en sigilo rondan cerca de él. Límpialos antes de atraerlo. Al atraerlo, Rey Bangalash pide ayuda a las criaturas a menos de 20 m.
    .goto 1434,38.2,35.6
    .complete -208,1 >>Recoge |cMC_LOOT_Cabeza de Bangalash|r (Rey Bangalash)
step
    .se group
    >>|cffffd100Hemet Decautela|r
    .goto 1434,35.58,10.86
    .turnin -208 >>Entrega Caza mayor - |cMC_FRIENDLY_Hemet Decautela|r
step
    >>|cffffd100{zone:1431=Duskwood}|r
    .goto 1431,87.8,35.6,20
step
    >>|cffffd100Mortacechador Zraedus|r
    .goto 1431,87.71,35.74
    .accept 1372 >>Acepta El suero de la verdad - |cMC_FRIENDLY_Mortacechador Zraedus|r
    .req nivel=37
    .goto 1431,87.4,35.34
    .turnin -1372 >>Entrega El suero de la verdad - |cMC_FRIENDLY_Boticario Faustin|r
step
    >>|cffffd100{zone:1435=Swamp of Sorrows}|r
    .goto 1435,26,31.4,20
step
    >>|cffffd100Hacia {zone:1435=Swamp of Sorrows}|r
    >>Sigue el camino al este desde {zone:1431=Duskwood} a través de {zone:1430=Deadwind Pass} hasta el pantano. Magtoor espera en {area:657=Harborage}, el campamento draenei justo al lado del camino, donde entra desde {zone:1430=Deadwind Pass}.
    .goto 1435,26.09,31.31
    .accept 1389 >>Acepta Cristales draenetistas - |cMC_FRIENDLY_Magtoor|r
    .req nivel=30
step
    >>|cffffd100{area:75=Stonard}|r
    >>Ve al este hasta {area:75=Stonard}, entre los juncos al sur del camino.
    .goto 1435,44.82,56.89
    .accept 698 >>Acepta Falta de suministros - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, dentro)|r
    .req nivel=35
    .goto 1435,44.82,56.89
    .accept 1430 >>Acepta Carne fresca - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, dentro)|r
    .req nivel=35
    .goto 1435,45.86,54.83
    .fp Stonard,56 >>Aprende la ruta de vuelo: {area:75=Stonard}
    .goto 1435,47.72,55.11
    .turnin -1420 >>Entrega Un informe para Helgrum - |cMC_FRIENDLY_Helgrum el Veloz|r
    .goto 1435,47.82,54.85
    .accept 1424 >>Acepta Charca de Lágrimas - |cMC_FRIENDLY_Fel'zerul|r
    .req nivel=38
step
    >>|cffffd100Crocoliscos Denteserra|r
    >>Los crocoliscos se revuelcan en las charcas alrededor del campamento de Galen Bonguarda y hacia el sur hasta {area:75=Stonard}; uno de cada cuatro, más o menos, suelta un flanco.
    .goto 1435,54.9,56.2,40,0
    .goto 1435,55.8,48.7,40,0
    .goto 1435,50.4,41.5,40,0
    .goto 1435,56.5,37.3,40,0
    .goto 1435,62,31.5,40,0
    .goto 1435,70.9,17.2,40,0
    .goto 1435,80.14,19.71,40,0
    .goto 1435,83.6,33.5,40,0
    .complete -698,1 >>Recoge |cMC_LOOT_Costillar de Denteserra sin preparar|r (Crocolisco Denteserra, Sacudidor Denteserra)
step
    >>|cffffd100Noboru el Garrote|r
    >>Noboru el Garrote deambula por el claro al suroeste de {area:76=Fallow Sanctuary}; su garrote inicia una misión.
    .goto 1435,54.9,34.1
    .collect 6196,1 >>Recoge |cMC_LOOT_Cayada de Noboru|r (1)
    .accept 1392 >>Acepta Noboru el Garrote
    .req nivel=29;item=6196
step
    >>|cffffd100Cristales de draenetista|r
    >>Ve al noreste hasta {area:76=Fallow Sanctuary}. Los cristales están a lo largo de la subida hasta la jaula de Galen Bonguarda.
    .goto 1435,55.67,30.11,19,0
    .goto 1435,59.2,24.5,40,0
    .goto 1435,63.2,22.7,40,0
    .goto 1435,65.7,20.6,40,0
    .complete -1389,1 >>Recoge |cMC_LOOT_Cristal draenetista|r (Cristales draenetistas)
step
    >>|cffffd100La huida de Galen|r
    >>Galen Bonguarda está preso en {area:76=Fallow Sanctuary}, al noreste del pantano. Libéralo y síguelo, defendiéndolo de las criaturas del pantano que lo persiguen.
    .goto 1435,65.26,18.27
    .accept 1393 >>Acepta La huida de Galen - |cMC_FRIENDLY_Galen Bonguarda|r
    .req nivel=30
    .complete -1393 >>Completa La huida de Galen
step
    >>|cffffd100Caja fuerte de Galen|r
    >>Su caja fuerte espera en su antiguo campamento al norte de {area:75=Stonard}, de camino de vuelta al oeste.
    .goto 1435,47.93,39.81
    .turnin -1393 >>Entrega La huida de Galen - |cMC_FRIENDLY_Caja fuerte de Galen|r
step
    >>|cffffd100{area:657=Harborage}|r
    .goto 1435,26.12,31.65
    .turnin -1392 >>Entrega Noboru el Garrote - |cMC_FRIENDLY_Magtoor|r
    .goto 1435,26.12,31.65
    .turnin -1389 >>Entrega Cristales draenetistas - |cMC_FRIENDLY_Magtoor|r
step
    >>|cffffd100Charca de Lágrimas|r
    .goto 1435,62.44,53.12,15,0
    .goto 1435,65.4,53.5,40,0
    .goto 1435,61.5,57.9,15,0
    .goto 1435,67.5,47.3,40,0
    .goto 1435,67.5,59.8,40,0
    .goto 1435,66.6,43.4,40,0
    .goto 1435,70.7,46.2,40,0
    .goto 1435,71.7,59.89,40,0
    .complete -1424,1 >>Recoge |cMC_LOOT_Artefacto Atal'ai|r (Artefacto de Atal'ai)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.11,80.8
    .turnin -698 >>Entrega Falta de suministros - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.11,80.8
    .accept 699 >>Acepta Falta de suministros - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=698
step
    >>|cffffd100Sacudidores Denteserra|r
    .goto 1435,82.48,98.02,34,0
    .goto 1435,75.7,99.1,40,0
    .goto 1435,88.84,93.7,40,0
    .goto 1435,94.92,97.01,40,0
    .goto 1435,84.7,64.1,40,0
    .goto 1435,86.7,56.2,40,0
    .goto 1435,86.21,36.42,40,0
    .goto 1435,86.2,20,40,0
    .complete -699,1 >>Recoge |cMC_LOOT_Garra de pargos denteserra|r (Sacudidor Denteserra)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.13,81.16
    .turnin -699 >>Entrega Falta de suministros - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.13,81.16
    .accept 1422 >>Acepta La amenaza marítima - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=699
    .goto 1435,83.54,80.47
    .turnin -1422 >>Entrega La amenaza marítima - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1426 >>Acepta La amenaza marítima - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1422
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,48.04,55.06
    .turnin -1424 >>Entrega Charca de Lágrimas - |cMC_FRIENDLY_Fel'zerul|r
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Vuela a {area:340=Kargath}|r
    .fly Kargath,340 >>Vuela a {area:340=Kargath}
step
    .se taxi,21
    .se !zone,16591
    >>|cffffd100Hacia {area:16591=Riverglades}|r
    >>Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {area:16591=Riverglades}. Desde {area:340=Kargath}, cabalga al sureste a través de {area:3=Badlands} hasta el borde sur de la zona: el paso de {area:16685=Twilight's Shroud} baja hasta {area:16591=Riverglades}. {area:16743=Rog'mar}, el fuerte de la Horda, está en el centro de la zona, al este siguiendo el valle.
    .goto 2548,32,29.9
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    >>Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {zone:2548=Riverglades}. {zone:2548=Riverglades} están al otro lado del mar desde {zone:1446=Tanaris}: un barco goblin sale de {area:977=Steamwheedle Port}, al noreste de {area:976=Gadgetzan}, hacia {area:16727=Powderfuse Port}. Vuela a {area:484=Freewind Post} en {zone:1441=Thousand Needles} y ve al sureste por {area:439=Shimmering Flats} hasta {area:976=Gadgetzan}.
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Aprende la ruta de vuelo de {area:976=Gadgetzan}: te ahorrará el viaje la próxima vez.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Aprende la ruta de vuelo: {area:976=Gadgetzan} - |cMC_FRIENDLY_Bulkrek Puñofuria|r
step
    .se !taxi,21
    .se !zone,16591
    >>|cffffd100Barco a {area:16727=Powderfuse Port}|r
    >>{area:977=Steamwheedle Port} está en la costa al noreste de {area:976=Gadgetzan}: espera en el muelle el barco goblin a {area:16727=Powderfuse Port}.
    .goto 1446,67.57,23.1,20
step
    .se !taxi,21
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Friz Frazzlespark tiene un puesto en el extremo oeste de los muelles. Los demás encargos del puerto son para más adelante en esta guía: esta caja va al fuerte de la Horda.
    .goto 2548,77,52.83
    .accept 95062 >>Acepta Frazzlespark's Crate - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Frazzlespark's Crate: para Krom'rosh en {area:16743=Rog'mar})|r
    .req nivel=36
step
    .se !taxi,21
    >>|cffffd100Taller de Sleebo Fizzlespout|r
    >>Ve al oeste por el camino desde el puerto: Sleebo Fizzlespout tiene su taller en la colina. Las fumarolas de gas están en la marisma al suroeste, en tu primera cacería para Neza Bloodsnout.
    .goto 2548,68.1,48.6
    .accept 96063 >>Acepta Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Gaseous Gold)|r
    .req nivel=36
step
    >>|cffffd100{area:16743=Rog'mar}|r
    >>Ve al oeste hasta {area:16743=Rog'mar}, el fuerte de la Horda en el centro de la zona. Neza Bloodsnout está en el lado este, Kreza Darkthorn y Krom'rosh en el centro con Grakna, la maestra de jinetes del viento; Innkeeper Toka y Tan'jani en el lado oeste.
    .goto 2548,60.5,47.8
    .accept 96107 >>Acepta Feathers for Fletching - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36
    .goto 2548,59.82,45.98
    .accept 93788 >>Acepta Borrowed Blades - |cMC_FRIENDLY_Kreza Darkthorn|r
    .req nivel=36
    .goto 2548,59.28,45.64
    .turnin -95141 >>Entrega Report to Rog'mar - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 93786 >>Acepta A Message in Blood - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(A Message in Blood)|r
    .req nivel=35
    .goto 2548,59.28,45.64
    .accept 93787 >>Acepta Food for the Taking - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(Food for the Taking)|r
    .req nivel=36
    .goto 2548,59.51,45.01
    .fp Rog'mar,3203 >>Aprende la ruta de vuelo: {area:16743=Rog'mar} - |cMC_FRIENDLY_Grakna|r
    .goto 2548,58.01,45.12
    .home 16743 >>Fija tu Piedra de hogar: {area:16743=Rog'mar}
    .goto 2548,58.05,45.27
    .accept 95951 >>Acepta Fetch 'n' Fletch - |cMC_FRIENDLY_Tan'jani|r
    .req nivel=36
    .goto 2548,58.05,45.27
    .accept 95033 >>Acepta On the Other Side - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Tan'jani: On the Other Side, para Médico brujo Uzer'i en {area:1099=Camp Mojache}, en la guía de {zone:1444=Feralas})|r
    .req nivel=40
step
    .se onquest,95062
    >>|cffffd100Krom'rosh|r
    >>La caja de Frazzlespark del puerto es para Krom'rosh, en el centro del fuerte.
    .goto 2548,59.28,45.64
    .turnin -95062 >>Entrega Frazzlespark's Crate - |cMC_FRIENDLY_Krom'rosh|r
step
    .se available,96063,36,,,
    >>|cffffd100Taller de Sleebo Fizzlespout|r
    >>Al este de Rog'mar, en la colina sobre el camino a {area:16727=Powderfuse Port}: allí tiene su taller Sleebo Fizzlespout. Las fumarolas de gas están en la marisma al suroeste, en tu primera cacería para Neza Bloodsnout.
    .goto 2548,68.1,48.6
    .accept 96063 >>Acepta Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Gaseous Gold)|r
    .req nivel=36
step
    >>|cffffd100Las llanuras y la marisma|r
    >>Al sureste de Rog'mar, las llanuras bajan hasta {area:16729=Terral's Watch}. Los ratoneros de las Llanuras Bajas vuelan en círculos por todas partes; hay un cadáver descarnado en la hierba (su cráneo inicia A Feast for Buzzards), y las fumarolas de la marisma están justo después.
    .goto 2548,68.7,48.2,40,0
    .goto 2548,68.1,50.2,40,0
    .goto 2548,67.5,52.9,40,0
    .goto 2548,69.4,52.7,40,0
    .goto 2548,68.4,55.6,40,0
    .goto 2548,69.9,57.25,26,0
    .goto 2548,71.5,58.2,40,0
    .goto 2548,68.3,60.4,40,0
    .complete -96107,1 >>Recoge |cMC_LOOT_Pluma de águila ratonera de las llanuras|r (Low Plains Buzzard)
    .goto 2548,61.7,58.8
    .accept 96103 >>Acepta A Feast for Buzzards - |cMC_FRIENDLY_Picked Carcass|r
    .req nivel=36
    .goto 2548,59.5,59.3,8,0
    .goto 2548,60.1,58.5,8,0
    .goto 2548,60.2,60.8,8,0
    .goto 2548,60.6,59.4,8,0
    .goto 2548,60.8,57.6,8,0
    .goto 2548,60.9,61,8,0
    .goto 2548,61.7,60.8,8,0
    .goto 2548,62.2,55.2,8,0
    .complete -96063,1 >>Recoge |cMC_LOOT_Vial de gas del pantano|r (Marsh Gas Vial)
step
    .se onquest,96063
    >>|cffffd100Sleebo Fizzlespout|r
    >>Ve al noreste hasta el taller. La prueba de esfuerzo de Sleebo Fizzlespout es un combate contra su G45-B4G junto al taller: entrega la misión cuando lo derrotes.
    .goto 2548,68.1,48.6
    .turnin -96063 >>Entrega Gaseous Gold - |cMC_FRIENDLY_Sleebo Fizzlespout|r
    .goto 2548,68.1,48.6
    .accept 96067 >>Acepta Rock 'em and Sock 'em - |cMC_FRIENDLY_Sleebo Fizzlespout|r |cff9a9a9a(Rock 'em and Sock 'em)|r
    .req nivel=36;pre=96063
    .goto 2548,68.2,48.6
    .complete -96067 >>Completa Rock 'em and Sock 'em |cff9a9a9a(la prueba de resistencia: derrota a G45-B4G junto al taller)|r
    .goto 2548,68.1,48.6
    .turnin -96067 >>Entrega Rock 'em and Sock 'em - |cMC_FRIENDLY_Sleebo Fizzlespout|r
step
    >>|cffffd100Neza Bloodsnout|r
    >>Vuelve al oeste, al lado este de {area:16743=Rog'mar}.
    .goto 2548,60.5,47.8
    .turnin -96107 >>Entrega Feathers for Fletching - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96108 >>Acepta Poison Tips - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Poison Tips)|r
    .req nivel=36;pre=96107
    .goto 2548,60.5,47.8
    .turnin -96103 >>Entrega A Feast for Buzzards - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96104 >>Acepta Song of the Strider - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Song of the Strider)|r
    .req nivel=36;pre=96103
step
    >>|cffffd100Las víboras y los zancaltos|r
    >>Las Víboras del claro se esconden en la hierba alta al sureste del pueblo; los Zancaltos errantes pastan a su lado. Cavalry Scout Alturin, un élite de la Alianza (nivel 45), recorre el camino de {area:16729=Terral's Watch} a {area:16725=Wheeler's Grange} por el borde suroeste de la hierba: no te acerques a él.
    .goto 2548,62.2,52.3,40,0
    .goto 2548,60.4,54.5,40,0
    .goto 2548,64.1,51.8,40,0
    .goto 2548,61.7,56.5,40,0
    .goto 2548,63.4,55.4,40,0
    .goto 2548,58.3,55.1,40,0
    .goto 2548,60.2,58.7,40,0
    .goto 2548,63.1,58.9,40,0
    .complete -96108,1 >>Recoge |cMC_LOOT_Veneno de víbora del claro|r (Glade Viper)
    .goto 2548,63.7,53,40,0
    .goto 2548,66.49,55.19,15,0
    .goto 2548,68.6,53.8,40,0
    .goto 2548,68.5,48.1,40,0
    .goto 2548,66.17,44.82,35,0
    .goto 2548,65.9,41.4,40,0
    .goto 2548,62.01,47.05,15,0
    .goto 2548,58.3,54.2,40,0
    .complete -96104,1 >>Recoge |cMC_LOOT_Pico de zancudo intacto|r (Roving Tallstrider)
step
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96108 >>Entrega Poison Tips - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 96109 >>Acepta A Hunter's Quiver - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(A Hunter's Quiver)|r
    .req nivel=36;pre=96108
    .goto 2548,60.5,47.8
    .turnin -96104 >>Entrega Song of the Strider - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100King of the Wild Plains|r
    >>Ombassa, un león élite (nivel 41), merodea por las llanuras al sur de {area:16743=Rog'mar}, donde están los leones: se recomienda ir en grupo.
    .goto 2548,60.5,47.8
    .accept 96105 >>Acepta King of the Wild Plains - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36;pre=96104
step
    >>|cffffd100Los leones|r
    >>Los leones de las Llanuras Salvajes deambulan por las llanuras justo al sur de {area:16743=Rog'mar}. Cuidado: Ombassa, un león élite (nivel 41), merodea por las mismas llanuras hacia 59.6,53.2: vigílalo y aleja a los leones de su camino.
    .goto 2548,61.5,49.7,40,0
    .goto 2548,59.6,49,40,0
    .goto 2548,63.3,50.4,40,0
    .goto 2548,59.2,46.9,40,0
    .goto 2548,62,52.4,40,0
    .goto 2548,59.6,52.1,40,0
    .goto 2548,60.7,54.4,40,0
    .goto 2548,59.3,56.2,40,0
    .complete -96109,1 >>Recoge |cMC_LOOT_Piel de león preciada|r (Wildplains Patriarch, Wildplains Huntress)
step
    .se group
    >>|cffffd100Ombassa|r
    .goto 2548,59.6,53.6
    .complete -96105,1 >>Recoge |cMC_LOOT_Pellejo de Ombassa|r (Ombassa)
step
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96109 >>Entrega A Hunter's Quiver - |cMC_FRIENDLY_Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .accept 94532 >>Acepta Gnoll Infestation - |cMC_FRIENDLY_Neza Bloodsnout|r |cff9a9a9a(Gnoll Infestation)|r
    .req nivel=36;pre=96109;fechada=94678
step
    .se onquest,96105
    >>|cffffd100Los élites de Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -96105 >>Entrega King of the Wild Plains - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100Snargl's Snout|r
    >>Snargl es un gnoll élite (nivel 40) que recorre los campamentos del suroeste de {area:16737=Bristle Hills}: se recomienda ir en grupo.
    .goto 2548,60.5,47.8
    .accept 94533 >>Acepta Snargl's Snout - |cMC_FRIENDLY_Neza Bloodsnout|r
    .req nivel=36;pre=96109;fechada=94679
step
    >>|cffffd100Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .accept 94535 >>Acepta Bristle Hills Bandits - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(Bristle Hills Bandits)|r
    .req nivel=36;pre=96109
step
    >>|cffffd100{area:16736=Turner's Logging Camp}|r
    >>Al suroeste, cruzando el río, hasta el campamento maderero de la Alianza. Los leñadores llevan las hachas. Despoja Montones de madera de las Pilas de leña de campesino del campamento y úsalos para fabricar Lanzas trinchadoras improvisadas. Ghostmaw, un élite (nivel 42), merodea por el río junto al campamento: si viene hacia ti, retrocede y déjalo pasar.
    .goto 2548,43.4,57.5,32,0
    .goto 2548,42.6,58.8,40,0
    .goto 2548,42.3,61.2,40,0
    .goto 2548,39.7,57.3,40,0
    .goto 2548,39.9,60.2,40,0
    .goto 2548,43.2,63,40,0
    .goto 2548,38.1,59.1,40,0
    .goto 2548,40,63.3,40,0
    .complete -93788,1 >>Recoge |cMC_LOOT_Hacha de leñador|r (Turner's Mill Lumberjack)
    .goto 2548,37.3,61.4,8,0
    .goto 2548,37.7,60,8,0
    .goto 2548,37.8,58.5,8,0
    .goto 2548,38.3,63.5,8,0
    .goto 2548,38.5,65.4,8,0
    .goto 2548,38.7,62.4,8,0
    .goto 2548,39.5,62.3,8,0
    .goto 2548,39.8,62.8,8,0
    .collect 271629,1 >>Recoge |cMC_LOOT_Montón de madera|r (1) |cff9a9a9a(Montón de madera, de las Pilas de leña de campesino)|r
    .goto 2548,39.2,62.8
    .complete -95951,1 >>Usa |cMC_LOOT_Montón de madera|r |cff9a9a9a(Montón de madera: conviértelo en Lanzas trinchadoras improvisadas)|r
    .use 271629
step
    >>|cffffd100{area:16737=Bristle Hills}|r
    >>Al oeste, hacia {area:16737=Bristle Hills}: los gnolls Crestagrana acampan por las laderas y llevan el mineral robado. Avanza hacia el suroeste por sus campamentos. Cuidado: Snargl, un gnoll élite (nivel 40), deambula por los campamentos del suroeste: aleja a los gnolls de él.
    .goto 2548,33.1,62.3,40,0
    .goto 2548,32.3,60.3,40,0
    .goto 2548,30.7,61.3,40,0
    .goto 2548,31.3,63.8,40,0
    .goto 2548,31.9,66.2,40,0
    .goto 2548,30.4,66.2,40,0
    .goto 2548,30.4,68.2,40,0
    .goto 2548,29.6,59.1,40,0
    .complete -94532,1 >>Mata |cMC_ENEMY_Redridge Mystic|r
    .goto 2548,33.2,62,40,0
    .goto 2548,32.6,60.2,40,0
    .goto 2548,31.2,62.5,40,0
    .goto 2548,30.5,65.4,40,0
    .goto 2548,30.2,70,40,0
    .goto 2548,29.1,59.8,40,0
    .goto 2548,29.3,58,40,0
    .goto 2548,28.8,56.4,40,0
    .complete -94532,2 >>Mata |cMC_ENEMY_Redridge Trapper|r
    .goto 2548,33.5,61.2,40,0
    .goto 2548,32.4,63.1,40,0
    .goto 2548,30.7,62.8,40,0
    .goto 2548,30.6,66.3,40,0
    .goto 2548,31.8,66.1,40,0
    .goto 2548,30.2,69.2,40,0
    .goto 2548,28.4,66.3,40,0
    .goto 2548,28.1,60.2,40,0
    .complete -94532,3 >>Mata |cMC_ENEMY_Redridge Brute|r
    .goto 2548,32.8,62.6,40,0
    .goto 2548,32.5,60.2,40,0
    .goto 2548,30.3,60.2,40,0
    .goto 2548,29.1,57.8,40,0
    .goto 2548,27.9,59.9,40,0
    .goto 2548,31,63.2,40,0
    .goto 2548,30.6,65.7,40,0
    .goto 2548,31.9,65.9,40,0
    .complete -94535,1 >>Recoge |cMC_LOOT_Mena robada|r (Redridge Brute, Redridge Trapper, Redridge Scout)
step
    .se group
    >>|cffffd100Snargl|r
    .goto 2548,16.1,73.2
    .complete -94533,1 >>Recoge |cMC_LOOT_Hocico de Snargl|r (Snargl)
step
    >>|cffffd100Gelinda Coppergleam|r
    >>Al sureste, saliendo de las colinas: Gelinda Coppergleam, una prospectora que trata con ambos bandos, ha acampado junto a la hondonada de los dragontantes Escamaceniza.
    .goto 2548,30.2,69.2
    .accept 95792 >>Acepta Clear 'em Out - |cMC_FRIENDLY_Gelinda Coppergleam|r |cff9a9a9a(Clear 'em Out)|r
    .req nivel=36
    .goto 2548,30.2,69.2
    .accept 95934 >>Acepta Proof of Profit - |cMC_FRIENDLY_Gelinda Coppergleam|r |cff9a9a9a(Proof of Profit)|r
    .req nivel=36
step
    >>|cffffd100La hondonada Escamaceniza|r
    >>Las crías anidan por toda la hondonada; los guerreros guardan el fondo, junto a la Draconia cúbica. Los guerreros son de nivel 41-42: atráelos de uno en uno. Scaldaron, un draco élite raro, también puede estar aquí: no lo toques salvo que vayas en grupo.
    .goto 2548,30,72.2,40,0
    .goto 2548,31.1,73.4,26,0
    .goto 2548,29.7,74.5,40,0
    .complete -95792,1 >>Mata |cMC_ENEMY_Cinderscale Whelp|r
    .goto 2548,29.6,73.1
    .complete -95792,2 >>Mata |cMC_ENEMY_Cinderscale Warrior|r
    .goto 2548,30,73.3
    .complete -95934,1 >>Recoge |cMC_LOOT_Draconia cúbica|r (Cubic Draconia)
step
    >>|cffffd100Gelinda Coppergleam|r
    .goto 2548,30.2,69.2
    .turnin -95792 >>Entrega Clear 'em Out - |cMC_FRIENDLY_Gelinda Coppergleam|r
    .goto 2548,30.2,69.2
    .turnin -95934 >>Entrega Proof of Profit - |cMC_FRIENDLY_Gelinda Coppergleam|r
step
    >>|cffffd100{area:16735=Meadowsbrook}|r
    >>Al este, hacia {area:16735=Meadowsbrook}, la granja de la Alianza junto al río: los peones trabajan los campos y las bolsas de pienso están junto a los graneros. {area:16744=Southern Watch}, el puesto de la Alianza en el camino, tiene guardias: pasa al sur de él. Cuidado: Ghostmaw, un élite (nivel 42), caza a lo largo del río junto a la granja: vigila la orilla.
    .goto 2548,43.1,77.4,40,0
    .goto 2548,42.7,79.8,27,0
    .goto 2548,45.3,77,40,0
    .goto 2548,43.7,81.8,40,0
    .goto 2548,45.4,79.7,40,0
    .goto 2548,46.6,77.7,40,0
    .goto 2548,46,82.8,40,0
    .goto 2548,47.3,81,40,0
    .complete -93786,1 >>Mata |cMC_ENEMY_Meadowsbrook Farmhand|r
    .goto 2548,43.2,82.4,8,0
    .goto 2548,44.6,79.8,8,0
    .goto 2548,45,80.4,8,0
    .goto 2548,45.3,81.8,8,0
    .goto 2548,45.8,79.1,8,0
    .goto 2548,46,82.3,8,0
    .goto 2548,46.1,79.8,8,0
    .goto 2548,46.1,82.8,8,0
    .complete -93787,1 >>Recoge |cMC_LOOT_Bolsa para pienso|r (Feed Satchel)
step
    >>|cffffd100{area:16743=Rog'mar}|r
    >>Vuelve a {area:16743=Rog'mar}, donde tienes vinculada la Piedra de hogar: primero Tan'jani, en el lado oeste del fuerte; luego Krom'rosh, Gorg junto a la hoguera, Kreza Darkthorn y Neza Bloodsnout de camino al este por el fuerte.
    .goto 2548,58.05,45.27
    .turnin -95951 >>Entrega Fetch 'n' Fletch - |cMC_FRIENDLY_Tan'jani|r
    .goto 2548,58.05,45.27
    .accept 95955 >>Acepta Stick 'Em - |cMC_FRIENDLY_Tan'jani|r |cff9a9a9a(Stick 'Em)|r
    .req nivel=36;pre=95951
    .goto 2548,59.28,45.64
    .turnin -93786 >>Entrega A Message in Blood - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .turnin -93787 >>Entrega Food for the Taking - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 94480 >>Acepta A Gift From Our Enemies - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(A Gift From Our Enemies)|r
    .req nivel=36;pre=93787
    .goto 2548,59.28,45.64
    .accept 94483 >>Acepta Show Them How It's Done - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(Show Them How It's Done)|r
    .req nivel=36;todas=93786+93787
    .goto 2548,58.54,44.59
    .turnin -94480 >>Entrega A Gift From Our Enemies - |cMC_FRIENDLY_Gorg|r
    .goto 2548,58.54,44.59
    .accept 94481 >>Acepta A Serving of Strength - |cMC_FRIENDLY_Gorg|r |cff9a9a9a(A Serving of Strength)|r
    .req nivel=36;pre=94480
    .goto 2548,59.82,45.98
    .turnin -93788 >>Entrega Borrowed Blades - |cMC_FRIENDLY_Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .turnin -94535 >>Entrega Bristle Hills Bandits - |cMC_FRIENDLY_Kreza Darkthorn|r
    .goto 2548,59.82,45.98
    .accept 93976 >>Acepta The Goblin Trader - |cMC_FRIENDLY_Kreza Darkthorn|r |cff9a9a9a(The Goblin Trader: para Friz Frazzlespark en {area:16727=Powderfuse Port}, guárdala)|r
    .req nivel=36;pre=93788
    .goto 2548,60.5,47.8
    .turnin -94532 >>Entrega Gnoll Infestation - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se onquest,94533
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -94533 >>Entrega Snargl's Snout - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se group
    >>|cffffd100WANTED: Ghostmaw|r
    >>Ghostmaw es un élite (nivel 42) que caza a lo largo del río al suroeste de {area:16743=Rog'mar}, junto al campamento de Farholde al que vas después: se recomienda ir en grupo. El cartel cuelga en el centro del fuerte.
    .goto 2548,59.5,47
    .accept 95992 >>Acepta WANTED: Ghostmaw - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(el cartel de WANTED!)|r
    .req nivel=38
step
    >>|cffffd100El campo de entrenamiento|r
    >>Al norte del fuerte entrenan los Aprendices de Rog'mar: usa el Estofado suculento de Gorg con ellos. Cuidado: Ghostmaw, un élite (nivel 42), puede subir desde el río al sur del fuerte: déjalo pasar.
    .goto 2548,60.8,37
    .complete -94481,1 >>Usa |cMC_LOOT_Estofado suculento|r
    .use 265066
step
    >>|cffffd100Gorg|r
    .goto 2548,58.54,44.59
    .turnin -94481 >>Entrega A Serving of Strength - |cMC_FRIENDLY_Gorg|r
step
    >>|cffffd100El río y el campamento de Farholde|r
    >>Al suroeste de Rog'mar, el río corre entre las granjas: empala a los Crocoliscos de agua dulce con las lanzas de Tan'jani. La Alianza entrena a sus exploradores y sacerdotes en un campamento en la otra orilla. Cavalry Scout Alturin, el élite de la Alianza, recorre a caballo el camino justo al este del campamento: aleja a los exploradores y sacerdotes de él.
    .goto 2548,51.75,51.97
    .complete -95955,1 >>Usa |cMC_LOOT_Lanza trinchadora improvisada|r |cff9a9a9a(Las lanzas de Tan'jani, sobre los Cocodrilos de agua dulce del río)|r
    .use 271639
    .goto 2548,48.4,66,40,0
    .goto 2548,46.3,65.9,40,0
    .goto 2548,46.6,68.7,40,0
    .goto 2548,44.5,63.1,40,0
    .goto 2548,51.4,69.8,37,0
    .complete -94483,1 >>Mata |cMC_ENEMY_Farholde Priest|r
    .goto 2548,47.72,65.62,40,0
    .goto 2548,51.36,69.93,40,0
    .goto 2548,44.74,65.44,40,0
    .complete -94483,2 >>Mata |cMC_ENEMY_Farholde Scout|r
step
    .se group
    >>|cffffd100Ghostmaw|r
    .goto 2548,50,54.4
    .complete -95992,1 >>Recoge |cMC_LOOT_Colmillo de faucespectral|r (Ghostmaw)
step
    >>|cffffd100{area:16743=Rog'mar}|r
    .goto 2548,58.05,45.27
    .turnin -95955 >>Entrega Stick 'Em - |cMC_FRIENDLY_Tan'jani|r
    .goto 2548,59.28,45.64
    .turnin -94483 >>Entrega Show Them How It's Done - |cMC_FRIENDLY_Krom'rosh|r
step
    .se onquest,95992
    >>|cffffd100Tan'jani|r
    .goto 2548,58.05,45.27
    .turnin -95992 >>Entrega WANTED: Ghostmaw - |cMC_FRIENDLY_Tan'jani|r
step
    >>|cffffd100Tran'gul|r
    >>Tran'gul está junto a Krom'rosh en el centro de {area:16743=Rog'mar}: ahora que el campamento de Farholde ha recibido su lección, tiene trabajo en {area:16723=Sunnyglade}.
    .goto 2548,59.46,44.05
    .accept 94672 >>Acepta Encroaching Twilight - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Encroaching Twilight)|r
    .req nivel=36;pre=94483
    .goto 2548,59.46,44.05
    .accept 94680 >>Acepta Twilight Missives - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Twilight Missives)|r
    .req nivel=36;pre=94483
step
    >>|cffffd100Fuzzle|r
    .goto 2548,47.2,51.2
    .accept 94961 >>Acepta Biting the Hand - |cMC_FRIENDLY_Fuzzle|r
    .req nivel=36
step
    >>|cffffd100{area:16723=Sunnyglade}|r
    >>Los cultores llenan las calles y los campos; los Umbromantes del lado norte del pueblo llevan las misivas. Los huesos de dedo los sueltan todos. Cuidado: Chogg'Zac, un ogro élite (nivel 41), recorre las calles occidentales de {area:16723=Sunnyglade}, hacia 44-47,47-52. Atrae a los cultores hacia ti y déjalo pasar.
    .goto 2548,46.1,54.1,40,0
    .goto 2548,48.3,59,40,0
    .goto 2548,50.3,52.5,40,0
    .goto 2548,52.2,52,40,0
    .goto 2548,51.5,48.5,40,0
    .goto 2548,53.1,48.3,40,0
    .goto 2548,54.8,46.3,40,0
    .goto 2548,52.4,45.1,40,0
    .complete -94672,1 >>Mata |cMC_ENEMY_Twilight Raider|r
    .goto 2548,47.8,52.2,40,0
    .goto 2548,47.7,49.3,40,0
    .goto 2548,49.6,47.5,40,0
    .goto 2548,48.4,44.7,40,0
    .goto 2548,46.5,46.3,40,0
    .goto 2548,45.6,44,40,0
    .goto 2548,45,48.1,40,0
    .goto 2548,43,46.9,40,0
    .complete -94672,2 >>Mata |cMC_ENEMY_Twilight Shadowmancer|r
    .goto 2548,45.35,50.69,35,0
    .goto 2548,43.8,52.6,40,0
    .goto 2548,47.6,50.1,40,0
    .goto 2548,49,52.5,40,0
    .goto 2548,50,50.1,40,0
    .goto 2548,49.1,47.6,40,0
    .goto 2548,48,45,40,0
    .goto 2548,46.3,47.2,40,0
    .complete -94672,3 >>Mata |cMC_ENEMY_Twilight Neophyte|r
    .goto 2548,45.6,55,40,0
    .goto 2548,43.9,52.1,40,0
    .goto 2548,45.7,50.6,40,0
    .goto 2548,45,48.1,40,0
    .goto 2548,46.5,46.3,40,0
    .goto 2548,45.6,44,40,0
    .goto 2548,48.4,44.7,40,0
    .goto 2548,49.6,47.5,40,0
    .complete -94680,1 >>Recoge |cMC_LOOT_Misiva Crepuscular|r (Twilight Shadowmancer)
    .goto 2548,45.7,54.9,40,0
    .goto 2548,48.6,58.8,40,0
    .goto 2548,53.2,58,40,0
    .goto 2548,55.7,52.4,40,0
    .goto 2548,58.3,48.5,40,0
    .goto 2548,55.1,42.1,40,0
    .goto 2548,52.8,48.5,40,0
    .goto 2548,49.3,47.3,40,0
    .complete -94961,1 >>Recoge |cMC_LOOT_Dedo óseo Crepuscular|r (Twilight Shadowmancer, Twilight Raider, Twilight Neophyte)
step
    >>|cffffd100Fuzzle|r
    >>Fuzzle quiere salir de {area:16723=Sunnyglade}: llévalo al oeste hasta su tesoro, en el borde del pueblo, y mantén a los cultistas lejos de él.
    .goto 2548,47.2,51.2
    .turnin -94961 >>Entrega Biting the Hand - |cMC_FRIENDLY_Fuzzle|r
    .goto 2548,47.2,51.2
    .accept 94963 >>Acepta Biting the Hand - |cMC_FRIENDLY_Fuzzle|r |cff9a9a9a(Biting the Hand)|r
    .req nivel=36;pre=94961
    .goto 2548,41.6,47.7
    .complete -94963 >>Completa Biting the Hand |cff9a9a9a(guía a Fuzzle fuera de {area:16723=Sunnyglade} hasta su tesoro, al oeste del pueblo)|r
    .goto 2548,41.6,47.7
    .turnin -94963 >>Entrega Biting the Hand
step
    >>|cffffd100Tran'gul|r
    >>Vuelve al este a {area:16743=Rog'mar}.
    .goto 2548,59.46,44.05
    .turnin -94672 >>Entrega Encroaching Twilight - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .turnin -94680 >>Entrega Twilight Missives - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .accept 94727 >>Acepta Digging for Answers - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Digging for Answers: para Clubtoe en {area:16723=Sunnyglade})|r
    .req nivel=36;pre=94680;todas=94672+94680
step
    >>|cffffd100Clubtoe|r
    >>Otra vez al oeste a {area:16723=Sunnyglade}: Clubtoe, un minero Crepuscular que quiere salir, espera dentro de la cueva bajo el borde este del pueblo, un piso por debajo de la calle. Convéncelo y luego entrega la misión de Tran'gul; uno de los ogros desaparecidos está a unos pasos al oeste.
    .goto 2548,49.9,46.9
    .complete -94727 >>Completa Digging for Answers |cff9a9a9a(convence a Clubtoe)|r
    .goto 2548,49.9,47.1
    .turnin -94727 >>Entrega Digging for Answers - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .accept 95417 >>Acepta The Purple Ones - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(The Purple Ones)|r
    .req nivel=36;pre=94727
    .goto 2548,49.9,47.1
    .accept 95602 >>Acepta Sickening Lights - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(Sickening Lights)|r
    .req nivel=36;pre=94727
    .goto 2548,49.2,46.8
    .turnin -95417 >>Entrega The Purple Ones - |cMC_FRIENDLY_Twilight Brute|r
    .goto 2548,49.2,46.8
    .accept 95601 >>Acepta The Purple Ones - |cMC_FRIENDLY_Twilight Brute|r |cff9a9a9a(The Purple Ones)|r
    .req nivel=36;pre=95417
step
    >>|cffffd100Los terrenos del ritual|r
    >>Los ritualistas y sus brutos potenciados se reúnen en los círculos rituales del centro de {area:16723=Sunnyglade}: destruye cinco de los círculos. Cuidado: Chogg'Zac, el ogro élite (nivel 41), pasa por aquí desde las calles occidentales: búscalo antes de cada pull.
    .goto 2548,48.6,48.2,40,0
    .goto 2548,49.3,45.7,40,0
    .goto 2548,50.4,46.6,27,0
    .goto 2548,49.8,50,40,0
    .goto 2548,47.8,50.6,40,0
    .goto 2548,45.6,51.2,33,0
    .complete -95601,1 >>Mata |cMC_ENEMY_Empowered Brute|r
    .goto 2548,48.5,44.5,40,0
    .goto 2548,49,47.9,40,0
    .goto 2548,50.3,45.1,40,0
    .goto 2548,51,46.7,40,0
    .goto 2548,49.7,50,40,0
    .goto 2548,47.6,50.4,40,0
    .complete -95601,2 >>Mata |cMC_ENEMY_Twilight Ritualist|r
    .goto 2548,47.7,49.9
    .complete -95602 >>Completa Sickening Lights |cff9a9a9a(destruye 5 Círculos rituales Crepusculares)|r
step
    >>|cffffd100Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95601 >>Entrega The Purple Ones - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95602 >>Entrega Sickening Lights - |cMC_FRIENDLY_Clubtoe|r
step
    .se group
    >>|cffffd100Twilight No More!|r
    .goto 2548,49.9,47.1
    .accept 95427 >>Acepta Twilight No More! - |cMC_FRIENDLY_Clubtoe|r
    .req nivel=36;pre=95601;todas=95601+95602
step
    .se group
    >>|cffffd100Chogg'Zac|r
    .goto 2548,44.9,51
    .complete -95427,2 >>Recoge |cMC_LOOT_Cabeza de Chogg|r (Chogg'Zac)
    .goto 2548,44.9,51
    .complete -95427,1 >>Recoge |cMC_LOOT_Cabeza de Zac|r (Chogg'Zac)
step
    .se complete,95427
    >>|cffffd100Clubtoe|r
    .goto 2548,49.9,47.1
    .turnin -95427 >>Entrega Twilight No More! - |cMC_FRIENDLY_Clubtoe|r
    .goto 2548,49.9,47.1
    .accept 95418 >>Acepta Spread the Word - |cMC_FRIENDLY_Clubtoe|r |cff9a9a9a(Spread the Word: para Tran'gul en {area:16743=Rog'mar})|r
    .req nivel=36;pre=95427
step
    .se onquest,95418
    >>|cffffd100Tran'gul|r
    >>Vuelve al este a {area:16743=Rog'mar}: el mensaje de Clubtoe va para Tran'gul, y el de Tran'gul para Clugfist, el jefe de los ogros.
    .goto 2548,59.46,44.05
    .turnin -95418 >>Entrega Spread the Word - |cMC_FRIENDLY_Tran'gul|r
    .goto 2548,59.46,44.05
    .accept 95420 >>Acepta Land of Giants - |cMC_FRIENDLY_Tran'gul|r |cff9a9a9a(Land of Giants: para Clugfist en {area:16726=Bolder'ok})|r
    .req nivel=36;todas=95418+94672+94680+94727+95417+95427+95601+95602
step
    .se group
    >>|cffffd100WANTED: Scoutmaster Vargas|r
    >>Scoutmaster Vargas es un élite (nivel 42) en el campamento de exploradores de la Alianza, en las colinas al sureste de Na'zok, adonde vas a continuación: se recomienda ir en grupo. El cartel cuelga en el centro del fuerte; Neza Bloodsnout recibe el ojo, más adelante en esta guía.
    .goto 2548,59.6,46.9
    .accept 95882 >>Acepta WANTED: Scoutmaster Vargas
    .req nivel=38
step
    >>|cffffd100Campamento de Na'zok|r
    >>Al noreste de {area:16743=Rog'mar}, subiendo a las colinas: Na'zok vigila a los jabalíes Colmillo Pálido desde su campamento.
    .goto 2548,70.63,28.13
    .accept 95163 >>Acepta Drive Them Back - |cMC_FRIENDLY_Na'zok|r |cff9a9a9a(Drive Them Back)|r
    .req nivel=38
    .goto 2548,70.63,28.13
    .accept 95162 >>Acepta Paletusk Harvesting - |cMC_FRIENDLY_Na'zok|r |cff9a9a9a(Paletusk Harvesting)|r
    .req nivel=38
step
    .se onquest,95420
    >>|cffffd100{area:16726=Bolder'ok}|r
    >>Ve al noroeste hasta {area:16726=Bolder'ok}, el pueblo de los ogros. Clugfist, su jefe, está sentado en la colina. Los ogros son amistosos mientras no los molestes.
    .goto 2548,64.42,14.65
    .turnin -95420 >>Entrega Land of Giants - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .accept 95424 >>Acepta Might Makes Right - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Might Makes Right)|r
    .req nivel=36;pre=95420
    .goto 2548,64.42,14.65
    .accept 95425 >>Acepta Unworthy Champion - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Unworthy Champion)|r
    .req nivel=36;pre=95420
step
    .se onquest,95424+95425
    >>|cffffd100El campamento de los ogros Crepusculares|r
    >>Los Machacadores Crepusculares y los Clamafuegos acampan en la loma al este de Na'zok. Klunk, que lleva Partecráneos, está entre ellos. Justo al sur de los ogros, Scoutmaster Vargas (un élite de la Alianza, nivel 42) y sus Emboscadores de Farholde ocupan el campamento de exploradores: mantente al norte salvo que vengas en grupo a por él.
    .goto 2548,67.6,28.5,40,0
    .goto 2548,66.8,31.3,40,0
    .goto 2548,69.7,31.9,40,0
    .goto 2548,69.9,28.8,40,0
    .goto 2548,72.3,34.4,40,0
    .goto 2548,74.7,32.2,40,0
    .goto 2548,76.5,33.5,40,0
    .goto 2548,77.8,31.5,40,0
    .complete -95424,1 >>Mata |cMC_ENEMY_Twilight Mauler|r
    .goto 2548,75.7,26.9
    .complete -95424,2 >>Mata |cMC_ENEMY_Twilight Firecaller|r
    .goto 2548,76.1,27.3,37,0
    .goto 2548,74.06,26.9,18,0
    .goto 2548,73.8,25.1,23,0
    .complete -95425,1 >>Recoge |cMC_LOOT_Partecráneos|r (Klunk) |cff9a9a9a(Partecráneos, de Klunk)|r
step
    .se group
    >>|cffffd100Scoutmaster Vargas|r
    .goto 2548,75.4,34.3
    .complete -95882,1 >>Recoge |cMC_LOOT_Ojo de maestro de exploradores|r (Scoutmaster Vargas)
step
    >>|cffffd100Los Colmillo Pálido|r
    >>Baja al sur por las colinas, rodeando por el oeste el campamento de exploradores de la Alianza: toca a los Colmillo Pálido jóvenes con el bastón de Na'zok para mandarlos a casa; los Colmillo Pálido adultos de las colinas sueltan la carne de jabalí.
    .goto 2548,72.4,39.5
    .complete -95163,1 >>Usa |cMC_LOOT_Bastón de porquero|r |cff9a9a9a(Bastón de porquero, sobre los Colmillo Pálido jóvenes)|r
    .use 268521
    .goto 2548,70.58,31.48,40,0
    .goto 2548,66.65,27.1,40,0
    .goto 2548,71.81,26.54,15,0
    .complete -95162,1 >>Recoge |cMC_LOOT_Trozo de carne de jabalí|r |cff9a9a9a(Trozo de carne de jabalí, de los Colmillo Pálido adultos)|r
step
    >>|cffffd100Na'zok|r
    .goto 2548,70.63,28.13
    .turnin -95163 >>Entrega Drive Them Back - |cMC_FRIENDLY_Na'zok|r
    .goto 2548,70.63,28.13
    .turnin -95162 >>Entrega Paletusk Harvesting - |cMC_FRIENDLY_Na'zok|r
step
    >>|cffffd100Jom-jom's Escape|r
    .goto 2548,73.4,24.7
    .accept 94556 >>Acepta Jom-jom's Escape - |cMC_FRIENDLY_Jom-jom|r |cff9a9a9a(Jom-jom, en la cueva)|r
    .req nivel=36
    .goto 2548,64.4,15.6
    .complete -94556 >>Completa Jom-jom's Escape |cff9a9a9a(ayuda a Jom-jom a llegar a {area:16726=Bolder'ok})|r
step
    >>|cffffd100{area:16726=Bolder'ok}|r
    >>Vuelve con Clugfist a su colina. Jezap Jinglesprocket lleva Bloodmaster's Ring justo debajo.
    .goto 2548,64.42,14.65
    .turnin -94556 >>Entrega Jom-jom's Escape - |cMC_FRIENDLY_Clugfist|r
step
    .se turnedin,95420
    >>|cffffd100Clugfist|r
    .goto 2548,64.42,14.65
    .turnin -95424 >>Entrega Might Makes Right - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .turnin -95425 >>Entrega Unworthy Champion - |cMC_FRIENDLY_Clugfist|r
    .goto 2548,64.42,14.65
    .accept 95428 >>Acepta Clugfist's Decree - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Clugfist's Decree: para Krom'rosh en {area:16743=Rog'mar}, más adelante en esta guía)|r
    .req nivel=36;pre=95424;todas=95424+95425
    .goto 2548,64.42,14.65
    .accept 94668 >>Acepta Bloodmaster's Ring - |cMC_FRIENDLY_Clugfist|r |cff9a9a9a(Bloodmaster's Ring)|r
    .req nivel=36;pre=95424;todas=95424+95425
    .goto 2548,65.6,21.19
    .turnin -94668 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se onquest,94669
    >>|cffffd100Bloodmaster's Ring: Picozumbón|r
    >>Cada combate es una pelea en el anillo bajo la colina de Clugfist contra un élite: Picozumbón (41), Kronk y Roehuesos (42), Mog'thar (43), Hocicorresopla (44) y Chub'chob (45). Ve descansado, con la salud y el maná al máximo; si un combate sale mal, Jezap Jinglesprocket te lo vuelve a ofrecer.
    .goto 2548,65.6,21.19
    .turnin -94669 >>Entrega Pay to Play - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .goto 2548,65.7,20.2
    .complete -94670 >>Completa Bloodmaster's Ring |cff9a9a9a(derrota a Picozumbón)|r
    .goto 2548,65.6,21.19
    .turnin -94670 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94670
    >>|cffffd100Bloodmaster's Ring: Kronk y Roehuesos|r
    .goto 2548,65.7,20.2
    .complete -94739 >>Completa Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94739 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .goto 2548,65.7,20.2
    .complete -94962 >>Completa Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94962 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94962
    .se group
    >>|cffffd100Bloodmaster's Ring: Mog'thar|r
    .goto 2548,65.6,21.19
    .accept 94964 >>Acepta Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .req nivel=36;pre=94962
    .goto 2548,65.7,20.2
    .complete -94964 >>Completa Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94964 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94964
    .goto 2548,65.6,21.19
    .accept 94733 >>Acepta Our Ogre Friend - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .req nivel=36;pre=94964
    .goto 2548,66.89,17.25
    .turnin -94733 >>Entrega Our Ogre Friend - |cMC_FRIENDLY_Gobam|r
    .goto 2548,66.89,17.25
    .accept 94734 >>Acepta A Boar's Delight - |cMC_FRIENDLY_Gobam|r |cff9a9a9a(A Boar's Delight)|r
    .req nivel=36;pre=94733
    .goto 2548,67.11,21.71
    .accept 95183 >>Acepta Step One: Rock - |cMC_FRIENDLY_Hamur|r
    .req nivel=38;pre=95424
step
    .se onquest,95183
    .goto 2548,65.2,25,8,0
    .goto 2548,66.4,25.5,8,0
    .goto 2548,67.1,29,8,0
    .goto 2548,68.4,29.2,8,0
    .goto 2548,68.5,25.5,8,0
    .goto 2548,70.8,34.9,8,0
    .goto 2548,71.7,34,8,0
    .goto 2548,72.4,34.9,8,0
    .complete -95183,1 >>Recoge |cMC_LOOT_Piedra buena|r (Rock Pile)
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Baja de las colinas hacia el sureste hasta {area:16727=Powderfuse Port}, el puerto de los goblins en la costa. Friz Frazzlespark tiene un puesto en el extremo oeste de los muelles, Fimbo Greasemitz cocina junto a la posada y Wharfmaster Whizzbuzz trabaja en el embarcadero norte.
    .goto 2548,77,52.83
    .turnin -93976 >>Entrega The Goblin Trader - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95288 >>Acepta Smuggler's Paradise - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Smuggler's Paradise)|r
    .req nivel=38;pre=94928+93976
    .goto 2548,78.91,54.15
    .accept 95121 >>Acepta A Taste of the Sea - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .req nivel=36
    .goto 2548,78.5,53.9
    .accept 95254 >>Acepta WANTED: Trapclaw - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(El cartel de WANTED! junto a la posada: Trapclaw)|r
    .req nivel=36
    .goto 2548,79.34,52.69
    .accept 95118 >>Acepta Saltwater Savages - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .req nivel=36
    .goto 2548,79.34,52.69
    .accept 95119 >>Acepta Unfriendly Competition - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Unfriendly Competition)|r
    .req nivel=38
step
    .se onquest,97332
    >>|cffffd100Wharfmaster Whizzbuzz|r
    >>Wharfmaster Whizzbuzz, en el embarcadero norte, recibe el Paquete pedido dos veces de Lozgil.
    .goto 2548,79.34,52.69
    .turnin -97332 >>Entrega Twice Misplaced Trust - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
step
    .se group
    >>|cffffd100WANTED: Old Rot-Chum|r
    >>Old Rot-Chum es un élite (nivel 42) en la orilla sur: se recomienda ir en grupo.
    .goto 2548,78.5,53.9
    .accept 95120 >>Acepta WANTED: Old Rot-Chum - |cMC_FRIENDLY_WANTED!|r |cff9a9a9a(El cartel de WANTED! junto a la posada)|r
    .req nivel=36
step
    >>|cffffd100Los múrlocs, al suroeste|r
    >>Ve al suroeste por la orilla desde el puerto: los múrlocs de agua salada acampan en las playas. Por el camino, hay una piel pintada tendida junto al sendero: inicia Terrors From the Deep para Argo Brinewhistle en los muelles.
    .goto 2548,72.22,61.89
    .accept 95260 >>Acepta Terrors From the Deep - |cMC_FRIENDLY_Painted Hide|r
    .goto 2548,72.8,61.2,40,0
    .goto 2548,71.9,62.8,40,0
    .goto 2548,70.6,65.7,40,0
    .goto 2548,70.3,68.3,40,0
    .goto 2548,70.1,72.1,40,0
    .goto 2548,73,71.4,40,0
    .goto 2548,74.1,67.8,40,0
    .goto 2548,74.3,65.9,40,0
    .complete -95121,1 >>Recoge |cMC_LOOT_Ojo de múrloc Aguasalada|r (Murloc Warrior, Murloc Tideskimmer, Murloc Oracle)
    .goto 2548,71.8,62.8,40,0
    .goto 2548,70.6,67,40,0
    .goto 2548,70.1,72.1,40,0
    .goto 2548,66.79,74.02,36,0
    .goto 2548,73.8,75.1,40,0
    .goto 2548,74.1,77.4,40,0
    .goto 2548,76.4,72,40,0
    .goto 2548,78,72.8,40,0
    .complete -95118,1 >>Mata |cMC_ENEMY_Murloc Warrior|r
    .goto 2548,72.9,61,40,0
    .goto 2548,71.9,62.9,40,0
    .goto 2548,74.6,62.1,40,0
    .goto 2548,74.14,67.5,40,0
    .goto 2548,76.2,71.9,40,0
    .goto 2548,77.5,73.7,40,0
    .goto 2548,74.1,75.5,40,0
    .goto 2548,74.6,78,40,0
    .complete -95118,2 >>Mata |cMC_ENEMY_Murloc Oracle|r
step
    .se group
    >>|cffffd100Old Rot-Chum|r
    .goto 2548,77.4,72.3
    .complete -95120,1 >>Recoge |cMC_LOOT_Arpón cubierto de podredumbre|r (Old Rot-Chum)
step
    >>|cffffd100De vuelta por el puerto|r
    >>Vuelve al norte por la orilla: entrega los múrlocs y la piel en los muelles de camino a los reptadores.
    .goto 2548,79.34,52.69
    .turnin -95118 >>Entrega Saltwater Savages - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.85,52.43
    .turnin -95260 >>Entrega Terrors From the Deep - |cMC_FRIENDLY_Argo Brinewhistle|r
    .goto 2548,79.85,52.43
    .accept 95261 >>Acepta It Takes Guts - |cMC_FRIENDLY_Argo Brinewhistle|r |cff9a9a9a(It Takes Guts: las entrañas de las bestias salen sobre la marcha; los champiñones crecen en la cresta al oeste de los piratas)|r
    .req nivel=38;pre=95260
step
    #completewith argo
    >>|cffffd100Entrañas de bestia sobre la marcha|r
    >>La mayoría de las bestias de {zone:2548=Riverglades} sueltan Entrañas de bestia para Argo Brinewhistle: los reptadores de la orilla de esta costa y los jabalíes de la cresta al oeste de los piratas. Cuidado: Old Rot-Chum (élite, 42) deambula por la orilla y Ghostmaw (élite, 42) por el río: aleja de ellos a tus bestias.
    .goto 2548,81.6,51.5,40,0
    .goto 2548,80.69,53.41,31,0
    .goto 2548,81.2,49.1,40,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .goto 2548,85,41.4,40,0
    .goto 2548,86.3,43.6,40,0
    .complete -95261,1 >>Recoge |cMC_LOOT_Entrañas de bestia|r (Shore Crawler, Young Paletusk, High Plains Buzzard)
step
    >>|cffffd100Los reptadores y Trapclaw|r
    >>Hacia el norte por la playa desde los muelles: los reptadores sueltan la carne para Fimbo Greasemitz y sus entrañas cuentan para Argo Brinewhistle. Trapclaw, un cangrejo grande, corretea por las rocas al este de los muelles. Gul'gash, un élite raro de nivel 49, recorre esta costa desde los muelles hasta el campamento pirata: si lo ves, mantente bien lejos.
    .goto 2548,81.6,51.5,40,0
    .goto 2548,81.2,49.1,40,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .goto 2548,85,41.4,40,0
    .goto 2548,86.3,43.6,40,0
    .goto 2548,87.6,44.8,40,0
    .complete -95121,2 >>Recoge |cMC_LOOT_Carne de reptador de la arena|r (Shore Crawler, Sand Crawler)
    .goto 2548,81.6,54.9,40,0
    .goto 2548,82.1,52.3,40,0
    .goto 2548,83.3,55.2,40,0
    .goto 2548,80,56.1,40,0
    .goto 2548,79.4,52.9,40,0
    .goto 2548,84.4,53,36,0
    .goto 2548,80.6,50.1,40,0
    .goto 2548,83.9,50.6,40,0
    .complete -95254,1 >>Recoge |cMC_LOOT_Pinza de Garratrampa|r (Trapclaw)
step
    >>|cffffd100Los piratas de Mareste|r
    >>Ve al noreste por la costa hasta el campamento pirata de los acantilados. Los bucaneros y mosqueteros llevan la mercancía de contrabando. Gul'gash también recorre el campamento: no lo pierdas de vista.
    .goto 2548,82,45.1,40,0
    .goto 2548,84,45.4,40,0
    .goto 2548,85.5,40.4,40,0
    .goto 2548,87,38,40,0
    .goto 2548,87.7,40.7,40,0
    .goto 2548,90,39.9,40,0
    .goto 2548,88.3,35.3,40,0
    .goto 2548,88.1,32.2,40,0
    .complete -95119,1 >>Mata |cMC_ENEMY_Eastsea Buccaneer|r
    .goto 2548,83.5,43.7,40,0
    .goto 2548,83.4,41.2,40,0
    .goto 2548,85.4,42.3,40,0
    .goto 2548,85.2,39.1,40,0
    .goto 2548,87.1,38.6,40,0
    .goto 2548,88.1,41.1,40,0
    .goto 2548,88.8,43.3,40,0
    .goto 2548,90.2,40.2,40,0
    .complete -95119,2 >>Mata |cMC_ENEMY_Eastsea Musketeer|r
    .goto 2548,83.5,43.5,40,0
    .goto 2548,83.1,41,40,0
    .goto 2548,85.3,41.6,40,0
    .goto 2548,85.3,39.2,40,0
    .goto 2548,85.6,36.8,40,0
    .goto 2548,85.8,34,40,0
    .goto 2548,88.2,34.3,40,0
    .goto 2548,87.9,36.7,40,0
    .complete -95288,1 >>Recoge |cMC_LOOT_Bienes de contrabando|r (Eastsea Musketeer, Eastsea Buccaneer)
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Vuelve al puerto, desde el muelle norte hacia el oeste por los embarcaderos.
    .goto 2548,79.34,52.69
    .turnin -95119 >>Entrega Unfriendly Competition - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .accept 95122 >>Acepta Unchecked Expansion - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Unchecked Expansion)|r
    .req nivel=38;pre=95119
    .goto 2548,79.34,52.69
    .accept 95123 >>Acepta A Blast Ye Scurvy Dogs! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(A Blast Ye Scurvy Dogs!)|r
    .req nivel=38;pre=95119
    .goto 2548,78.91,54.15
    .turnin -95254 >>Entrega WANTED: Trapclaw - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .goto 2548,78.91,54.15
    .turnin -95121 >>Entrega A Taste of the Sea - |cMC_FRIENDLY_Fimbo Greasemitz|r
    .goto 2548,77,52.83
    .turnin -95288 >>Entrega Smuggler's Paradise - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95293 >>Acepta Smuggler's Special - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Smuggler's Special: para Captain Bentcoin, en el campamento pirata)|r
    .req nivel=38;pre=95288
step
    .se onquest,95120
    .se complete,95120
    >>|cffffd100Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95120 >>Entrega WANTED: Old Rot-Chum - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
step
    >>|cffffd100La segunda oleada pirata|r
    >>Hacia el norte por la costa desde el puerto: los asaltantes y bombarderos de Mareste se han atrincherado en las laderas al oeste del campamento de los bucaneros, entre sus barriles de pólvora. Atento a Gul'gash en estos acantilados. Cuidado: los Asaltantes de Mareste son de nivel 44-45, uno o dos niveles por encima de ti aquí: atráelos de uno en uno desde el borde de las laderas y no te acerques al campamento que hay detrás.
    .goto 2548,78.7,40.6,40,0
    .goto 2548,78.5,37.6,40,0
    .goto 2548,80.2,37,40,0
    .goto 2548,78.9,34.5,40,0
    .goto 2548,80.3,32.4,40,0
    .goto 2548,78.6,31.3,40,0
    .goto 2548,77.5,29,40,0
    .goto 2548,81.1,26.5,40,0
    .complete -95122,1 >>Mata |cMC_ENEMY_Eastsea Raider|r
    .goto 2548,79.1,33.8
    .complete -95122,2 >>Mata |cMC_ENEMY_Eastsea Bombardier|r
    .goto 2548,77.6,33.7,8,0
    .goto 2548,77.7,31.7,8,0
    .goto 2548,78.2,34.7,8,0
    .goto 2548,78.2,37.3,8,0
    .goto 2548,78.6,31.8,8,0
    .goto 2548,78.6,35.9,8,0
    .goto 2548,79.2,31.9,8,0
    .goto 2548,79.5,30.9,8,0
    .complete -95123,1 >>Recoge |cMC_LOOT_Tonel de pólvora de Estemar|r (Eastsea Powder Keg)
step
    .se onquest,94734
    .goto 2548,78.5,37.1,8,0
    .goto 2548,78.7,38.2,8,0
    .goto 2548,78.8,30.9,8,0
    .goto 2548,79.2,37.5,8,0
    .goto 2548,79.3,36.9,8,0
    .complete -94734,1 >>Recoge |cMC_LOOT_Bayadulce|r (Sweetberry)
step
    >>|cffffd100Captain Bentcoin|r
    >>Ve hacia el este por los acantilados hasta el otro extremo del campamento pirata: Captain Bentcoin espera junto al agua, con Captain Haynes a su lado.
    .goto 2548,91.2,39.7
    .turnin -95293 >>Entrega Smuggler's Special - |cMC_FRIENDLY_Captain Bentcoin|r
    .goto 2548,91.2,39.8
    .accept 95294 >>Acepta Smuggler's Bargain - |cMC_FRIENDLY_Captain Haynes|r
    .req nivel=38;pre=95293
step
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Vuelve al puerto.
    .goto 2548,79.34,52.69
    .turnin -95122 >>Entrega Unchecked Expansion - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95123 >>Entrega A Blast Ye Scurvy Dogs! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .accept 95165 >>Acepta See Ya, Scallywags! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(See Ya, Scallywags!)|r
    .req nivel=38;pre=95123
    .goto 2548,79.34,52.69
    .accept 95124 >>Acepta Admiral Lamora - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r |cff9a9a9a(Admiral Lamora)|r
    .req nivel=38;pre=95123
    .goto 2548,77,52.83
    .turnin -95294 >>Entrega Smuggler's Bargain - |cMC_FRIENDLY_Friz Frazzlespark|r
    .goto 2548,77,52.83
    .accept 95296 >>Acepta Shipping and Handling - |cMC_FRIENDLY_Friz Frazzlespark|r |cff9a9a9a(Friz Frazzlespark: Shipping and Handling, para Wharfmaster Steamfizzle en {area:977=Steamwheedle Port}, en la guía de {zone:1444=Feralas} y {zone:1446=Tanaris})|r
    .req nivel=36;pre=95294
step
    >>|cffffd100Los barcos piratas|r
    .goto 2548,90.9,39.5
    .complete -95165,3 >>Usa |cMC_LOOT_Carga explosiva por control remoto|r |cff9a9a9a(a bordo, donde la flecha)|r
    .use 268505
    .goto 2548,90.6,30
    .complete -95124,1 >>Mata |cMC_ENEMY_Admiral Lamora|r
    .goto 2548,90.5,29.4
    .complete -95124,2 >>Recoge |cMC_LOOT_Botín de Lamora|r (Lamora's Loot)
    .goto 2548,90.6,29.6
    .complete -95165,2 >>Usa |cMC_LOOT_Carga explosiva por control remoto|r |cff9a9a9a(a bordo, donde la flecha)|r
    .use 268505
    .goto 2548,88.3,25.8
    .complete -95165,1 >>Usa |cMC_LOOT_Carga explosiva por control remoto|r |cff9a9a9a(a bordo, donde la flecha)|r
    .use 268505
step
    >>|cffffd100Champiñones putricarne|r
    >>Al oeste del barco del norte, sube la cresta: los Champiñones putricarne crecen entre las rocas, cerca del campamento de los ogros Crepusculares. Los Colmipálidos maduros de la cresta también dan entrañas.
    .goto 2548,73.3,24.7,8,0
    .goto 2548,74,24.5,8,0
    .goto 2548,74,25.4,8,0
    .goto 2548,74.5,27.2,8,0
    .goto 2548,74.7,25.6,8,0
    .goto 2548,75.1,25.1,8,0
    .goto 2548,75.4,27.3,8,0
    .goto 2548,75.6,26,8,0
    .complete -95261,2 >>Recoge |cMC_LOOT_Champiñón putricarne|r (Rotflesh Mushroom)
step
    .se !has,268632,15
    >>|cffffd100Termina las Entrañas de bestia|r
    >>Vuelve hacia el sureste hacia el puerto: los reptadores de la playa al norte de los muelles son las entrañas más rápidas. Gul'gash también baja a esta playa.
    .goto 2548,81.2,49.1,40,0
    .goto 2548,81.6,51.5,40,0
    .goto 2548,80.69,53.41,31,0
    .goto 2548,82.3,47.1,40,0
    .goto 2548,83.9,49.2,40,0
    .goto 2548,82.7,43.2,40,0
    .goto 2548,84.2,45.9,40,0
    .goto 2548,84.3,43.5,40,0
    .complete -95261,1 >>Recoge |cMC_LOOT_Entrañas de bestia|r (Shore Crawler, Mature Paletusk, Plains Prowler)
step
    #label argo
    >>|cffffd100{area:16727=Powderfuse Port}|r
    >>Baja al puerto.
    .goto 2548,79.34,52.69
    .turnin -95165 >>Entrega See Ya, Scallywags! - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.34,52.69
    .turnin -95124 >>Entrega Admiral Lamora - |cMC_FRIENDLY_Wharfmaster Whizzbuzz|r
    .goto 2548,79.85,52.43
    .turnin -95261 >>Entrega It Takes Guts - |cMC_FRIENDLY_Argo Brinewhistle|r
step
    .se onquest,95267
    >>|cffffd100The Monster Surfaces|r
    >>Monstrous Threshadon sube cuando lo llamas: haz clic derecho en lo que flota en el agua donde la flecha, en los bajíos al suroeste del puerto, y emerge allí. Old Rot-Chum, un élite, camina por la orilla cerca: dale espacio.
    .goto 2548,74.4,72.4
    .complete -95267,1 >>Recoge |cMC_LOOT_Cabeza de monstruo marino|r (Monstrous Threshadon) |cff9a9a9a(Cabeza de monstruo marino, donde emerge el Threshadon cuando lo llamas)|r
step
    .se onquest,95267
    >>|cffffd100Argo Brinewhistle|r
    .goto 2548,79.85,52.43
    .turnin -95267 >>Entrega The Monster Surfaces - |cMC_FRIENDLY_Argo Brinewhistle|r
step
    .se onquest,94734
    .goto 2548,41.8,65.1,8,0
    .goto 2548,42.4,66.9,8,0
    .goto 2548,42.6,59.8,8,0
    .goto 2548,43.3,56.4,8,0
    .goto 2548,45.5,69.6,8,0
    .goto 2548,49,79.2,8,0
    .goto 2548,49.7,78.9,8,0
    .goto 2548,49.9,81.3,8,0
    .complete -94734,2 >>Recoge |cMC_LOOT_Alga de río|r (Riverweed)
step
    .se onquest,95183
    >>|cffffd100{area:16726=Bolder'ok}|r
    .goto 2548,67.11,21.71
    .turnin -95183 >>Entrega Step One: Rock - |cMC_FRIENDLY_Hamur|r
step
    .se onquest,94734
    >>|cffffd100Gobam|r
    .goto 2548,66.89,17.25
    .turnin -94734 >>Entrega A Boar's Delight - |cMC_FRIENDLY_Gobam|r
    .goto 2548,66.89,17.25
    .accept 94737 >>Acepta A Treat for a Friend - |cMC_FRIENDLY_Gobam|r |cff9a9a9a(A Treat for a Friend)|r
    .req nivel=36;pre=94734
    .goto 2548,65.6,21.19
    .turnin -94737 >>Entrega A Treat for a Friend - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94737
    .se group
    .goto 2548,65.6,21.19
    .accept 94965 >>Acepta Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r |cff9a9a9a(Hocicohusmeador (44))|r
    .req nivel=36;todas=94737+94734
    .goto 2548,65.7,20.2
    .complete -94965 >>Completa Bloodmaster's Ring
    .goto 2548,65.6,21.19
    .turnin -94965 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
step
    .se turnedin,94965
    .se group
    .goto 2548,65.6,21.19
    .accept 95063 >>Acepta Bloodmaster's Ring - |cMC_FRIENDLY_Jezap Jinglesprocket|r
    .req nivel=36;todas=94965+94734+94737
    .goto 2548,65.7,20.2
    .complete -95063 >>Completa Bloodmaster's Ring
    .goto 2548,64.42,14.65
    .turnin -95063 >>Entrega Bloodmaster's Ring - |cMC_FRIENDLY_Clugfist|r
step
    .se onquest,95428
    >>|cffffd100{area:16743=Rog'mar}|r
    .goto 2548,59.28,45.64
    .turnin -95428 >>Entrega Clugfist's Decree - |cMC_FRIENDLY_Krom'rosh|r
    .goto 2548,59.28,45.64
    .accept 94744 >>Acepta The Wayward Warrior - |cMC_FRIENDLY_Krom'rosh|r |cff9a9a9a(The Wayward Warrior: para Da'grosh, al oeste de {area:16723=Sunnyglade})|r
    .req nivel=38;pre=95428
step
    .se onquest,95882
    >>|cffffd100Neza Bloodsnout|r
    .goto 2548,60.5,47.8
    .turnin -95882 >>Entrega WANTED: Scoutmaster Vargas - |cMC_FRIENDLY_Neza Bloodsnout|r
step
    .se !onquest,94744
    .se !turnedin,94744
    .se taxi,21
    >>|cffffd100Vuela a {area:340=Kargath}|r
    .fly Kargath,340 >>Vuela a {area:340=Kargath}
step
    .se onquest,94744
    >>|cffffd100Da'grosh|r
    >>Hacia el oeste desde {area:16743=Rog'mar}, pasando por {area:16723=Sunnyglade} y subiendo por el valle hacia {area:16685=Twilight's Shroud}: Da'grosh, el guerrero descarriado de Krom'rosh, tiene un campamento en las colinas bajo la fortaleza del culto Crepuscular.
    .goto 2548,33.4,38
    .turnin -94744 >>Entrega The Wayward Warrior - |cMC_FRIENDLY_Da'grosh|r
    .goto 2548,33.4,38
    .accept 95431 >>Acepta Rumblings of Discontent - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Rumblings of Discontent)|r
    .req nivel=38;pre=94744
    .goto 2548,33.4,38
    .accept 94745 >>Acepta Carving a Path - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Carving a Path)|r
    .req nivel=38;pre=94744
    .goto 2548,33.4,38
    .accept 94748 >>Acepta Break Their Chains - |cMC_FRIENDLY_Da'grosh|r |cff9a9a9a(Break Their Chains)|r
    .req nivel=38;pre=94744
step
    .se onquest,95431
    >>|cffffd100Crag'rog|r
    >>Crag'rog, un ogro de {area:16726=Bolder'ok}, se esconde en la cueva al oeste del campamento de Da'grosh.
    .goto 2548,27.29,36.97
    .turnin -95431 >>Entrega Rumblings of Discontent - |cMC_FRIENDLY_Crag'rog|r
    .goto 2548,27.29,36.97
    .accept 95432 >>Acepta Rise Up! - |cMC_FRIENDLY_Crag'rog|r |cff9a9a9a(Rise Up!)|r
    .req nivel=36;pre=95431
step
    .se onquest,94745+94748
    >>|cffffd100Los campamentos Crepusculares|r
    .goto 2548,28,36.7,40,0
    .goto 2548,29.1,39.8,40,0
    .goto 2548,29.9,36,40,0
    .goto 2548,26.7,40.6,40,0
    .goto 2548,31.2,39.1,40,0
    .goto 2548,29.9,42.2,40,0
    .goto 2548,31.72,43.1,23,0
    .goto 2548,29.9,45.3,40,0
    .complete -94745,1 >>Mata |cMC_ENEMY_Twilight Fanatic|r
    .goto 2548,28.5,37.1,40,0
    .goto 2548,28.6,39.9,40,0
    .goto 2548,30.1,35.5,40,0
    .goto 2548,26.7,41.1,40,0
    .goto 2548,30.7,38.8,40,0
    .goto 2548,30.5,41.4,40,0
    .goto 2548,31.99,45.85,15,0
    .complete -94745,2 >>Mata |cMC_ENEMY_Twilight Corrupter|r
    .goto 2548,28.6,36.4,40,0
    .goto 2548,28.5,39.3,40,0
    .goto 2548,29.7,41.4,40,0
    .goto 2548,32.1,42.07,15,0
    .goto 2548,34,40.1,40,0
    .goto 2548,34.5,43.9,40,0
    .goto 2548,37.9,46.1,40,0
    .goto 2548,31.6,49.6,40,0
    .complete -94745,3 >>Mata |cMC_ENEMY_Twilight Champion|r
    .goto 2548,29.4,40.5
    .complete -94748 >>Completa Break Their Chains |cff9a9a9a(libera a cinco Exploradores Rog'mar cautivos)|r
step
    .se onquest,95432
    >>|cffffd100La mina de los ogros|r
    >>Al norte de los campamentos, el culto hace trabajar a mineros ogros en una mina: convence a cinco de que se rebelen contra sus amos. Cuidado: los Ejecutores Crepusculares (élites, nivel 45) pasan por la entrada de la mina en su ronda por los campamentos. Espera a que pase uno antes de entrar.
    .goto 2548,26.9,34.9
    .complete -95432 >>Completa Rise Up! |cff9a9a9a(recluta a cinco Mineros ogros)|r
step
    .se onquest,95432
    >>|cffffd100Crag'rog|r
    .goto 2548,27.29,36.97
    .turnin -95432 >>Entrega Rise Up! - |cMC_FRIENDLY_Crag'rog|r
step
    .se onquest,94745+94748
    >>|cffffd100Da'grosh|r
    .goto 2548,33.4,38
    .turnin -94745 >>Entrega Carving a Path - |cMC_FRIENDLY_Da'grosh|r
    .goto 2548,33.4,38
    .turnin -94748 >>Entrega Break Their Chains - |cMC_FRIENDLY_Da'grosh|r
step
    .se group
    .se turnedin,94745
    >>|cffffd100Bring Me His Head|r
    >>Overlord Kilgar es un élite (nivel 46) en la fortaleza al fondo del valle, rodeado de Ejecutores: se recomienda ir en grupo.
    .goto 2548,33.4,38
    .accept 94768 >>Acepta Bring Me His Head - |cMC_FRIENDLY_Da'grosh|r
    .req nivel=38;todas=94745+94748
    .goto 2548,26.1,43.9
    .complete -94768,1 >>Recoge |cMC_LOOT_Cabeza de Kilgar|r (Overlord Kilgar)
    .goto 2548,33.4,38
    .turnin -94768 >>Entrega Bring Me His Head - |cMC_FRIENDLY_Da'grosh|r
step
    .se !zone,3
    >>|cffffd100{area:16685=Twilight's Shroud}|r
    .goto 2548,32,29.9,20
step
    >>|cffffd100{area:340=Kargath}|r
    >>Cruza {area:3=Badlands} hasta {area:340=Kargath}, la fortaleza de la Horda construida en los acantilados del extremo oeste de la zona: su maestro de vuelo está al pie de la fortaleza.
    .goto 1418,4,44.73
    .fp Kargath,21 >>Aprende la ruta de vuelo: {area:340=Kargath}
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Vuela a Grom'gol|r
    >>Si vienes de {zone:2548=Riverglades}: el maestro de vuelo de {area:340=Kargath} está al pie de la fortaleza.
    .fly Grom'gol, >>Vuela a Grom'gol
step
    .se zone,8
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100Vuela a Grom'gol|r
    .fly Grom'gol, >>Vuela a Grom'gol
step
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.15,27.54
    .accept 586 >>Acepta Hablando con Gan'zulah - |cMC_FRIENDLY_Caldera en ebullición|r |cff9a9a9a(Caldera en ebullición: Hablando con Gan'zulah)|r
    .req nivel=30;pre=584
step
    #completewith cauldron
    .se level,>=,44
    .se onquest,586
    .se !complete,586
    .se onquest,209+598
    .goto 1434,45.56,38.64,40,0
    .goto 1434,47.4,39,15,0
    .goto 1434,45.7,43.3,40,0
    .complete -209,1 >>Recoge |cMC_LOOT_Colmillo Machacacráneos|r
    .goto 1434,45.56,38.64,40,0
    .goto 1434,47.01,39.95,40,0
    .complete -598,1 >>Recoge |cMC_LOOT_Collar de hueso partido|r
step
    >>|cffffd100Zul'Mamwe|r
    >>Ve al este, a las ruinas Partecráneos al este de la mina de la Compañía Ventura. Los cazadores de cabezas, rabiosos y cazadores recorren las ruinas. Ana'thek el Cruel (45) lleva la Armadura rota para Hablando con Gan'zulah: recorre las ruinas del suroeste con dos guardias y a veces está en una pequeña cueva allí. Atrae primero a los guardias.
    .goto 1434,45.2,40,40,0
    .goto 1434,45.7,43.3,40,0
    .complete -586,1 >>Mata |cMC_ENEMY_Cazador Machacacráneos|r |cff9a9a9a(Cazador Machacacráneos da vueltas por aquí: búscalo dentro del círculo del mapa)|r
    .goto 1434,47.8,43,30,0
    .goto 1434,46.1,44.7,15,0
    .goto 1434,43.6,45.6,15,0
    .complete -586,2 >>Mata |cMC_ENEMY_Rebanacabezas Machacacráneos|r
    .goto 1434,47.9,43.7,32,0
    .goto 1434,47,44.5,32,0
    .goto 1434,44.42,44.72,29,0
    .complete -586,3 >>Mata |cMC_ENEMY_Rabioso Machacacráneos|r
    .goto 1434,44.3,45
    .complete -586,4 >>Recoge |cMC_LOOT_Armadura de Ana'thek rota|r (Ana'thek el Cruel)
step
    #label cauldron
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>Vuelve al oeste a Grom'gol.
    .goto 1434,32.15,27.54
    .turnin -586 >>Entrega Hablando con Gan'zulah - |cMC_FRIENDLY_Caldera en ebullición|r
    .goto 1434,32.15,27.54
    .accept 588 >>Acepta El destino de Yenniku - |cMC_FRIENDLY_Caldera en ebullición|r |cff9a9a9a(Caldera en ebullición otra vez: el destino de Yenniku)|r
    .req nivel=30;todas=585+586
    .goto 1434,32.18,27.72
    .turnin -588 >>Entrega El destino de Yenniku - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 589 >>Acepta Los cristales canto - |cMC_FRIENDLY_Kin'weelay|r |cff9a9a9a(Kin'weelay: los basiliscos toman el sol junto al camino del sur, de camino a {area:35=Booty Bay})|r
    .req nivel=30;pre=588
step
    .se complete,598
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -598 >>Entrega Collares de huesos partidos - |cMC_FRIENDLY_Kin'weelay|r
step
    >>|cffffd100Basiliscos Quijahierro|r
    >>Ve al sur por el camino hacia {area:35=Booty Bay}; los basiliscos toman el sol en las rocas al este, en plena selva. Sus fragmentos caen a menudo.
    .goto 1434,43.4,46.3,40,0
    .goto 1434,42.4,47.6,40,0
    .goto 1434,43.8,48.4,38,0
    .goto 1434,42.7,49,32,0
    .complete -589,1 >>Recoge |cMC_LOOT_Fragmento azul pulsante|r (Basilisco Quijahierro) |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100Fantasmas piratas y campamentos de Zanzil|r
    .goto 1434,40,58.24
    .complete -609,3 >>Recoge |cMC_LOOT_Anillo enorme de Chucky|r (Chucky "Diezdedos")
    .goto 1434,35.26,51.27
    .complete -609,1 >>Recoge |cMC_LOOT_Pie deforme de Maury|r (Maury "Patón" Wilkins)
    .goto 1434,34.92,51.84
    .complete -609,2 >>Recoge |cMC_LOOT_Telescopio dorado de Jon-Jon|r (Jon-Jon el Cuervo)
    .goto 1434,34.73,51.59,40,0
    .goto 1434,38.8,57.1,40,0
    .goto 1434,39.2,58.7,40,0
    .goto 1434,40.2,57.9,40,0
    .goto 1434,40.5,59.1,40,0
    .goto 1434,41.54,56.94,27,0
    .complete -621,1 >>Recoge |cMC_LOOT_Mezcla de Zanzil|r (Jon-Jon el Cuervo, Médico brujo Zanzil, Naga Zanzil)
step
    .se onquest,348
    .se group
    >>|cffffd100Médico brujo Unbagwa|r
    >>Al oeste, en Vallebruma: Médico brujo Unbagwa está entre los gorilas. Cualquier gorila puede soltar un colmillo: entrégale diez y quédate a su lado; invoca tres oleadas de gorilas y luego a Mokk el Salvaje. Cuidado: las tres oleadas de gorilas llegan una tras otra con poco respiro, y luego Mokk el Salvaje. Empieza con la salud y el maná al máximo y quédate cerca de Unbagwa. A algunas clases les cuesta en solitario: con un amigo es fácil.
    .goto 1434,32.4,58.6,40,0
    .goto 1434,33.7,63.3,40,0
    .goto 1434,31.6,67,40,0
    .goto 1434,37.8,61.3,40,0
    .goto 1434,41.2,77.7,40,0
    .goto 1434,39.4,86.3,40,0
    .goto 1434,44.9,36.9,40,0
    .goto 1434,47.9,37.6,40,0
    .collect 2799,10 >>Recoge |cMC_LOOT_Colmillo de gorila|r (10)
    .goto 1434,35.19,60.47
    .turnin -349 >>Entrega La fiebre de Tuercespina - |cMC_FRIENDLY_Médico brujo Unbagwa|r
    .goto 1434,35.05,60.88
    .complete -348,1 >>Recoge |cMC_LOOT_Corazón de Mokk|r (Mokk el Salvaje)
step
    .se level,>=,43
    .se onquest,573+617
    >>|cffffd100{area:1577=The Cape of Stranglethorn}: mátalos según te los encuentres|r
    .goto 1434,27.9,62,18,0
    .goto 1434,26.8,60.5,40,0
    .goto 1434,28,64,38,0
    .goto 1434,26.6,63,40,0
    .goto 1434,25.1,61.1,38,0
    .goto 1434,25.3,59.3,35,0
    .goto 1434,24.5,63.4,40,0
    .complete -617,1 >>Recoge |cMC_LOOT_Junco akiris|r (Expedicionario naga)
    .goto 1434,27.9,62,18,0
    .goto 1434,26.8,60.5,40,0
    .goto 1434,28,64,38,0
    .goto 1434,26.6,63,40,0
    .goto 1434,25.1,61.1,38,0
    .goto 1434,25.3,59.3,35,0
    .goto 1434,24.5,63.4,40,0
    .complete -573,1 >>Mata |cMC_ENEMY_Expedicionario naga|r
    .goto 1434,28.9,61.96
    .complete -573,2 >>Recoge |cMC_LOOT_Agua de manantial sagrado|r (El manantial sagrado)
step
    .se level,>=,42
    .se onquest,604+576+587
    >>|cffffd100{area:43=Wild Shore}|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -604,1 >>Mata |cMC_ENEMY_Espadachín Velasangre|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -576,1 >>Recoge |cMC_LOOT_Ojo de Dizzy|r
    .goto 1434,32.98,77.25,28,0
    .goto 1434,31.95,79.47,25,0
    .goto 1434,30.96,81.07,25,0
    .goto 1434,28.23,82.4,26,0
    .goto 1434,26.67,82.84,26,0
    .complete -587,1 >>Recoge |cMC_LOOT_Barril de tabaco|r
step
    .se level,>=,42
    .se onquest,604
    .goto 1434,29.51,80.84,22,0
    .goto 1434,27.7,83,22,0
    .goto 1434,27.11,82.77,26,0
    .goto 1434,26.96,82.5,22,0
    .complete -604,2 >>Recoge |cMC_LOOT_Cartas Velasangre|r (Carta de navegación de los Velasangre)
    .goto 1434,29.51,80.84,22,0
    .goto 1434,27.7,83,22,0
    .goto 1434,27.11,82.77,26,0
    .goto 1434,26.96,82.5,22,0
    .complete -604,3 >>Recoge |cMC_LOOT_Pedido Velasangre|r (Pedidos de los Velasangre)
step
    .se complete,576
    >>|cffffd100Dizzy el Tuerto|r
    .goto 1434,28.52,75.87
    .turnin -576 >>Entrega ¡Ojo! - |cMC_FRIENDLY_Dizzy el Tuerto|r
step
    .se complete,617
    >>|cffffd100Corsario Bloads|r
    .goto 1434,27.37,76.96
    .turnin -617 >>Entrega Tallos de juncos akiris - |cMC_FRIENDLY_Corsario Bloads|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>En {area:35=Booty Bay}: Corsario Bloads en los muelles, Loquillo Pinchabujas dentro de la posada, MacKinley, Kebok y Krazek arriba.
    .goto 1434,27.05,77.15
    .turnin -621 >>Entrega El secreto de Zanzil - |cMC_FRIENDLY_Loquillo Pinchabujas|r
    .goto 1434,27.71,77.1
    .turnin -609 >>Entrega El vudú debido - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r
step
    .se complete,348
    >>|cffffd100Fin Fizqueta|r
    .goto 1434,27.62,76.71
    .turnin -348 >>Entrega La fiebre de Tuercespina - |cMC_FRIENDLY_Fin Fizqueta|r
step
    .se !onquest,348
    .se !turnedin,348
    .pular feralas,!onquest,209+348+573+576+587+604+609+617+621+624+728+1137+1183+1426+1430+2872+95033+95296
    >>¿Por debajo de 40 en tu primera visita a {area:35=Booty Bay}? Whiskey el Delgado, en la posada, y MacKinley «Lobo de Mar», en el piso de arriba, ya tienen misiones para ti.
    .goto 1434,27.07,77.36
    .accept 580 >>Acepta El grog de Whiskey Slim - |cMC_FRIENDLY_Whiskey el Delgado|r
    .req nivel=40
    .goto 1434,27.71,77.1
    .accept 2872 >>Acepta La deuda de Stoley - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r
    .req nivel=40;fechada=2873
step
    .se !onquest,348
    .se !turnedin,348
    .se group
    >>|cffffd100Fin Fizqueta|r
    >>Misión de grupo: La fiebre de Tuercespina termina con Médico brujo Unbagwa en el Valle del Velo de Bruma. Dale diez colmillos de gorila y llama a tres oleadas de gorilas (41-42), una tras otra, y luego a Mokk el Salvaje (44). En las grabaciones de los jugadores, 12 de las 27 personas que la empezaron murieron allí. Acéptala si vas con un amigo o dos.
    .goto 1434,27.62,76.71
    .accept 348 >>Acepta La fiebre de Tuercespina - |cMC_FRIENDLY_Fin Fizqueta|r |cff9a9a9a(Fin Fizqueta, junto a la posada: La fiebre de Tuercespina)|r
    .req nivel=40
step
    .se onquest,348
    .se group
    .se !complete,348
    >>|cffffd100Médico brujo Unbagwa|r
    .goto 1434,31.6,67,40,0
    .goto 1434,33.7,63.3,40,0
    .goto 1434,32.4,58.6,40,0
    .goto 1434,37.8,61.3,40,0
    .goto 1434,41.2,77.7,40,0
    .goto 1434,39.4,86.3,40,0
    .goto 1434,44.9,36.9,40,0
    .goto 1434,47.9,37.6,40,0
    .collect 2799,10 >>Recoge |cMC_LOOT_Colmillo de gorila|r (10)
    .goto 1434,35.19,60.47
    .turnin -349 >>Entrega La fiebre de Tuercespina - |cMC_FRIENDLY_Médico brujo Unbagwa|r
    .goto 1434,35.05,60.88
    .complete -348,1 >>Recoge |cMC_LOOT_Corazón de Mokk|r (Mokk el Salvaje)
step
    .se complete,348
    >>|cffffd100Fin Fizqueta|r
    .goto 1434,27.62,76.71
    .turnin -348 >>Entrega La fiebre de Tuercespina - |cMC_FRIENDLY_Fin Fizqueta|r
step
    .se complete,209
    >>|cffffd100Kebok|r
    .goto 1434,26.96,77.23
    .turnin -209 >>Entrega Colmillos de Machacacráneos - |cMC_FRIENDLY_Kebok|r
step
    >>|cffffd100Krazek|r
    .goto 1434,26.93,77.2
    .accept 2864 >>Acepta Tran'rek - |cMC_FRIENDLY_Krazek|r |cff9a9a9a(Krazek, arriba: para Tran'rek en {area:976=Gadgetzan}, más adelante en esta guía)|r
    .req nivel=40;fechada=2865
step
    .se complete,587
    >>|cffffd100Deeg|r
    .goto 1434,26.93,77.34
    .turnin -587 >>Entrega Tabaco rapé - |cMC_FRIENDLY_Deeg|r
step
    .se complete,604
    >>|cffffd100Maestro de flota Cuernomarino|r
    .goto 1434,27.1,76.89
    .turnin -604 >>Entrega Bucaneros Velasangre - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r
step
    .se level,>=,42
    .se onquest,604+576+587
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,1 >>Mata |cMC_ENEMY_Espadachín Velasangre|r
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,2 >>Recoge |cMC_LOOT_Cartas Velasangre|r (Carta de navegación de los Velasangre)
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -604,3 >>Recoge |cMC_LOOT_Pedido Velasangre|r (Pedidos de los Velasangre)
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -576,1 >>Recoge |cMC_LOOT_Ojo de Dizzy|r
    .goto 1434,26.67,82.84,26,0
    .goto 1434,27.11,82.77,24,0
    .goto 1434,27.7,83,25,0
    .complete -587,1 >>Recoge |cMC_LOOT_Barril de tabaco|r
step
    .se complete,576
    >>|cffffd100Dizzy el Tuerto|r
    .goto 1434,28.52,75.87
    .turnin -576 >>Entrega ¡Ojo! - |cMC_FRIENDLY_Dizzy el Tuerto|r
step
    .se complete,587
    >>|cffffd100Deeg|r
    .goto 1434,26.93,77.34
    .turnin -587 >>Entrega Tabaco rapé - |cMC_FRIENDLY_Deeg|r
step
    .se complete,604
    >>|cffffd100Maestro de flota Cuernomarino|r
    .goto 1434,27.1,76.89
    .turnin -604 >>Entrega Bucaneros Velasangre - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r
step
    >>|cffffd100Vuela a Grom'gol|r
    .fly Grom'gol, >>Vuela a Grom'gol
step
    .se complete,589
    .se complete,573
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    .goto 1434,32.18,27.72
    .turnin -589 >>Entrega Los cristales canto - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.08,29.15
    .turnin -573 >>Entrega El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
step
    .se complete,589
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -589 >>Entrega Los cristales canto - |cMC_FRIENDLY_Kin'weelay|r
step
    .se complete,573
    >>|cffffd100Clarividente Mok'thardin|r
    .goto 1434,32.08,29.15
    .turnin -573 >>Entrega El encantamiento de Mok'thardin - |cMC_FRIENDLY_Clarividente Mok'thardin|r
step
    .se taxi,56
    >>|cffffd100Vuela a {area:75=Stonard}|r
    .fly Stonard,75 >>Vuela a {area:75=Stonard}
step
    .se !taxi,56
    >>|cffffd100A {area:75=Stonard}|r
    .goto 1435,45.99,54.74
    .fp Stonard,56 >>Aprende la ruta de vuelo: {area:75=Stonard}
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,44.82,56.89
    .accept 698 >>Acepta Falta de suministros - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, dentro)|r
    .req nivel=35
    .goto 1435,44.82,56.89
    .accept 1430 >>Acepta Carne fresca - |cMC_FRIENDLY_Dar|r |cff9a9a9a(Dar, dentro)|r
    .req nivel=35
    .goto 1435,47.82,54.85
    .accept 1424 >>Acepta Charca de Lágrimas - |cMC_FRIENDLY_Fel'zerul|r
    .req nivel=38
step
    .se onquest,624
    >>|cffffd100Un viejo pergamino|r
    >>Cabalga hacia el oeste por el camino; el pergamino está a la orilla del agua, en el extremo oeste del pantano.
    .goto 1435,22.88,48.39
    .turnin -624 >>Entrega El enigma de Cortello - |cMC_FRIENDLY_Un viejo pergamino|r
step
    >>|cffffd100Crocoliscos Denteserra|r
    .goto 1435,50.4,41.5,40,0
    .goto 1435,56.5,37.3,40,0
    .goto 1435,62,31.5,40,0
    .goto 1435,55.8,48.7,40,0
    .goto 1435,54.9,56.2,40,0
    .goto 1435,70.9,17.2,40,0
    .goto 1435,80.14,19.71,40,0
    .goto 1435,82.8,12.3,40,0
    .complete -698,1 >>Recoge |cMC_LOOT_Costillar de Denteserra sin preparar|r (Crocolisco Denteserra, Sacudidor Denteserra)
step
    >>|cffffd100Charca de Lágrimas|r
    >>Vuelve al este pasando {area:75=Stonard}: los artefactos Atal'ai están en el agua y en las orillas de Charca de Lágrimas.
    .goto 1435,62.44,53.12,15,0
    .goto 1435,65.4,53.5,40,0
    .goto 1435,61.5,57.9,15,0
    .goto 1435,67.5,47.3,40,0
    .goto 1435,67.5,59.8,40,0
    .goto 1435,66.6,43.4,40,0
    .goto 1435,70.7,46.2,40,0
    .goto 1435,71.7,59.89,40,0
    .complete -1424,1 >>Recoge |cMC_LOOT_Artefacto Atal'ai|r (Artefacto de Atal'ai)
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.11,80.8
    .turnin -698 >>Entrega Falta de suministros - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.11,80.8
    .accept 699 >>Acepta Falta de suministros - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=698
step
    >>|cffffd100{area:2403=The Forbidding Sea}: mátalos según te los encuentres|r
    .goto 1435,82.48,98.02,34,0
    .goto 1435,75.7,99.1,40,0
    .goto 1435,88.84,93.7,40,0
    .goto 1435,94.92,97.01,40,0
    .goto 1435,84.7,64.1,40,0
    .goto 1435,86.7,56.2,40,0
    .goto 1435,86.21,36.42,40,0
    .goto 1435,86.2,20,40,0
    .complete -699,1 >>Recoge |cMC_LOOT_Garra de pargos denteserra|r (Sacudidor Denteserra)
    .goto 1435,91.6,96,40,0
    .goto 1435,90.58,87.77,40,0
    .goto 1435,93.9,81.4,40,0
    .goto 1435,95.3,78.5,40,0
    .goto 1435,98.4,78.2,40,0
    .goto 1435,93.8,70.6,40,0
    .goto 1435,97.1,66.4,40,0
    .goto 1435,95.9,60.4,40,0
    .complete -1430,1 >>Recoge |cMC_LOOT_Pata de reptador monstruoso|r (Reptador monstruoso) |cff9a9a9a(Bajo el agua)|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,81.42,80.85
    .turnin -699 >>Entrega Falta de suministros - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,81.42,80.85
    .accept 1422 >>Acepta La amenaza marítima - |cMC_FRIENDLY_Tok'Kar|r
    .req nivel=35;pre=699
    .goto 1435,83.54,80.47
    .turnin -1422 >>Entrega La amenaza marítima - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1426 >>Acepta La amenaza marítima - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1422
step
    >>|cffffd100Múrlocs de Juncobruma|r
    >>Los Múrlocs del pantano viven en la playa al sur del puesto; los Vomitatintas están en la orilla al este y los Comecarnes más al oeste, alrededor de las chozas de la orilla oeste.
    .goto 1435,85.6,85.9,40,0
    .goto 1435,83.1,93.9,15,0
    .complete -1426,1 >>Mata |cMC_ENEMY_Múrloc del pantano|r
    .goto 1435,71.8,97.6,40,0
    .goto 1435,63.5,89.6,40,0
    .goto 1435,62,83.3,40,0
    .goto 1435,66.4,83.1,40,0
    .goto 1435,66.1,77.6,40,0
    .goto 1435,84.05,89.46,27,0
    .goto 1435,88.1,78.2,40,0
    .goto 1435,93.32,64.1,40,0
    .complete -1426,3 >>Mata |cMC_ENEMY_Comecarnes del pantano|r |cff9a9a9a(Bajo tierra)|r
    .goto 1435,68.9,96.9,40,0
    .goto 1435,65,87.2,40,0
    .goto 1435,64.2,80.9,40,0
    .goto 1435,67.1,75.8,40,0
    .goto 1435,82.6,91.4,40,0
    .goto 1435,85.1,87.7,40,0
    .goto 1435,87.2,82.2,40,0
    .goto 1435,88.32,78.11,39,0
    .complete -1426,2 >>Mata |cMC_ENEMY_Vomitatintas del pantano|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,83.54,80.47
    .turnin -1426 >>Entrega La amenaza marítima - |cMC_FRIENDLY_Katar|r
    .goto 1435,83.54,80.47
    .accept 1427 >>Acepta La amenaza marítima - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1426
    .goto 1435,81.42,80.85
    .turnin -1427 >>Entrega La amenaza marítima - |cMC_FRIENDLY_Tok'Kar|r
    .goto 1435,83.54,80.47
    .accept 1428 >>Acepta La amenaza continua - |cMC_FRIENDLY_Katar|r
    .req nivel=35;pre=1427
step
    >>|cffffd100La amenaza continua|r
    .goto 1435,87.2,82.2,40,0
    .goto 1435,89.6,77.4,40,0
    .goto 1435,91.77,69.87,39,0
    .goto 1435,95,60.7,40,0
    .goto 1435,95.1,52.3,40,0
    .goto 1435,85.1,87.7,40,0
    .goto 1435,82.6,91.4,40,0
    .goto 1435,68.9,96.9,40,0
    .complete -1428,1 >>Mata |cMC_ENEMY_Vomitatintas del pantano|r
    .goto 1435,71.8,97.6,40,0
    .goto 1435,63.5,89.6,40,0
    .goto 1435,66.4,83.1,40,0
    .goto 1435,62,83.3,40,0
    .goto 1435,66.1,77.6,40,0
    .complete -1428,2 >>Mata |cMC_ENEMY_Comecarnes del pantano|r
    .goto 1435,61.9,86.2,40,0
    .goto 1435,63.2,80.4,40,0
    .goto 1435,88.37,77.91,31,0
    .goto 1435,94.43,61,22,0
    .goto 1435,94.54,50.95,23,0
    .goto 1435,94.2,30.5,40,0
    .complete -1428,3 >>Mata |cMC_ENEMY_Oráculo del pantano|r
step
    >>|cffffd100{area:1978=Misty Reed Post}|r
    .goto 1435,83.54,80.47
    .turnin -1428 >>Entrega La amenaza continua - |cMC_FRIENDLY_Katar|r
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,48.04,55.06
    .turnin -1424 >>Entrega Charca de Lágrimas - |cMC_FRIENDLY_Fel'zerul|r
    .goto 1435,48.04,55.06
    .accept 1429 >>Acepta El exiliado Atal'ai - |cMC_FRIENDLY_Fel'zerul|r
    .req nivel=38;pre=1424
    .goto 1435,44.82,56.89
    .turnin -1430 >>Entrega Carne fresca - |cMC_FRIENDLY_Dar|r
step
    >>|cffffd100Vuela a {area:1497=Undercity}|r
    .fly Undercity,1497 >>Vuela a {area:1497=Undercity}
step
    >>|cffffd100Boticaria Zinge|r
    .goto 1458,49.86,68.19
    .accept 232 >>Acepta Una recado para la boticaria Zinge - |cMC_FRIENDLY_Boticaria Zinge|r
    .req nivel=38
    .goto 1458,58.26,55.28
    .turnin -232 >>Entrega Una recado para la boticaria Zinge
    .goto 1458,58.26,55.28
    .accept 238 >>Acepta Una recado para la boticaria Zinge
    .req nivel=38;pre=232
    .goto 1458,54.09,54.37
    .turnin -728 >>Entrega Ir a Entrañas a buscar el "Compendio" de Yagyin - |cMC_FRIENDLY_Vigilante Bel'dugur|r
    .goto 1458,49.69,67.63
    .turnin -238 >>Entrega Una recado para la boticaria Zinge - |cMC_FRIENDLY_Boticaria Zinge|r
    .goto 1458,49.69,67.63
    .accept 243 >>Acepta In situ - |cMC_FRIENDLY_Boticaria Zinge|r
    .req nivel=38;pre=238
    .goto 1458,58.26,55.28
    .collect 8523,1 >>Recoge |cMC_LOOT_Equipo de prueba de campo|r (1)
step
    >>|cffffd100{zone:1458=Undercity}|r
    .goto 1458,73.09,33.29
    .accept 2995 >>Acepta Líneas de comunicación - |cMC_FRIENDLY_Oran Contorpiente|r |cff9a9a9a(Oran Contorpiente, Barrio Real)|r
    .req nivel=42
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,49.03,18.27 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,48.26,15.51 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,84.78,71.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step << Undead Warrior/Undead Paladin/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Undead Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    >>Caballos esqueléticos: Zacarías Posta, junto a Velma Warnam en {area:159=Brill}.
step
    >>|cffffd100Zepelín a {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,51.5,45.6,20
step << Hunter/Shaman/Warlock
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,38.68,36.64 << Hunter/Shaman
    .goto 1454,66.91,19.95 << Hunter/Shaman
    .trainer >>Entrena tus hechizos de clase << Hunter/Shaman
    .goto 1454,48.35,45.64 << Warlock
    .accept 3631 >>Acepta Invoca un malignoecus - |cMC_FRIENDLY_Zevrost|r |cff9a9a9a(Zevrost, Circo de las Sombras)|r << Warlock
    .req nivel=40;fechada=4487+4488+4489 << Warlock
step << Orc Warrior/Orc Paladin/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Orc Druid/Skyborne Warrior/Skyborne Paladin/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage/Skyborne Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    >>Equitación requiere nivel 40 y cuesta 100 de oro; al aprenderla recibes una montura. Kildar entrena a los orcos en Valle del Honor, junto a la perrera de Ogunaro Correlobo.
    >>Lobos: Ogunaro Correlobo, junto a Kildar. << Orc
    >>Equitación y Zancavendavales: Genn Buentiempo, en {area:17684=Fairweather Stables}, en {area:16638=Valanaar}, en la Isla de Zephras. << Skyborne
step
    >>|cffffd100Belgrom Destrozarroca|r
    .goto 1454,74.96,33.87
    .accept 2981 >>Acepta Una amenaza en Feralas - |cMC_FRIENDLY_Belgrom Destrozarroca|r
    .req nivel=38;fechada=2975
step << Troll Warrior/Troll Paladin/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Troll Druid
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    >>Montar requiere nivel 40 y cuesta 100 de oro; al aprenderlo recibes una montura. Cada raza lo aprende con el instructor de su propia raza: el tuyo es Xar'Ti en {area:367=Sen'jin Village}, a poca distancia al sur de {zone:1454=Orgrimmar} por el camino de {zone:1411=Durotar}, con los raptores de Zjolnir (20 de oro cada uno) a su lado. Luego vuelve al maestro de vuelo de {zone:1454=Orgrimmar}.
    >>Raptores: Zjolnir, junto a Xar'Ti, en {area:367=Sen'jin Village}.
step << Paladin/Druid
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    #label tauren-riding
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Paladin/Druid
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Tu instructor está en {zone:1456=Thunder Bluff}: Turak Runatótem (druidas) en {area:1639=Elder Rise}, Alodan el Esperanzado (paladines).
    .goto 1456,76.88,27.24 << Druid
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Entrena tus hechizos de clase
step << Tauren
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100{zone:1412=Mulgore}|r
    .goto 1412,46.8,62,20
step << Tauren
    #completewith next
    .se level,>=,40
    .se !skill,762,1,Riding
    >>|cffffd100Equitación a nivel 40|r
    >>Equitación requiere nivel 40 y cuesta 100 de oro; al aprenderla recibes una montura. Cada raza la aprende del instructor de su raza: el tuyo es Kar Tormensón, en {area:222=Bloodhoof Village}, con los kodos de Harb Garrapezuña (20 de oro cada uno) a su lado. Después vuelve a subir al maestro de vuelo de {zone:1456=Thunder Bluff}.
    >>Kodos: Harb Garrapezuña, junto a Kar Tormensón, en {area:222=Bloodhoof Village}.
step << Paladin/Druid
    .se !taxi,40
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Paladin/Druid
    .se taxi,40
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    .se !taxi,40
    .se done,tauren-riding
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage/Tauren Warlock
    .se taxi,40
    .se done,tauren-riding
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step << Warlock
    >>|cffffd100{area:392=Ratchet}, por el Corcel vil|r
    >>Vuela de {zone:1454=Orgrimmar} a {area:392=Ratchet}; Strahad Farsan está en la colina sobre los muelles.
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
    .goto 1413,62.58,35.31
    .turnin -3631 >>Entrega Invoca un malignoecus - |cMC_FRIENDLY_Strahad Farsan|r
    .goto 1413,62.58,35.31
    .accept 4490 >>Acepta Invoca un malignoecus - |cMC_FRIENDLY_Strahad Farsan|r
    .req nivel=40;pre=3631+4487+4488+4489
    .goto 1413,62.58,35.31
    .turnin -4490 >>Entrega Invoca un malignoecus - |cMC_FRIENDLY_Strahad Farsan|r
step << Warlock
    .se !taxi,40
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Warlock
    .se taxi,40
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Skyborne Warrior/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage
    .se !taxi,40
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Orc Warrior/Orc Hunter/Orc Rogue/Orc Priest/Orc Shaman/Orc Mage/Troll Warrior/Troll Hunter/Troll Rogue/Troll Priest/Troll Shaman/Troll Mage/Undead Warrior/Undead Hunter/Undead Rogue/Undead Priest/Undead Shaman/Undead Mage/Skyborne Warrior/Skyborne Hunter/Skyborne Rogue/Skyborne Priest/Skyborne Shaman/Skyborne Mage
    .se taxi,40
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage
    .se !taxi,40
    .se !done,tauren-riding
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step << Tauren Warrior/Tauren Hunter/Tauren Rogue/Tauren Priest/Tauren Shaman/Tauren Mage
    .se taxi,40
    .se !done,tauren-riding
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step
    .se taxi,40
    >>|cffffd100{area:976=Gadgetzan}|r
    >>Al llegar volando: primero las misiones de {area:976=Gadgetzan}, junto al maestro de vuelo; luego {area:2240=Mirage Raceway} está a poca distancia al norte, cruzando la frontera de {zone:1446=Tanaris}.
    .goto 1446,50.18,27.49
    .accept 992 >>Acepta Un estudio de agua de Gadgetzan - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .req nivel=38
    .goto 1446,51.5,26.73
    .turnin -2864 >>Entrega Tran'rek
    .goto 1446,52.31,28.36
    .accept 1690 >>Acepta Justicia para bandidos - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .req nivel=40
    .goto 1446,52.31,28.36
    .turnin -243 >>Entrega In situ - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,52.31,28.36
    .accept 379 >>Acepta Aplacar esa sed - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .req nivel=38;pre=243
    .goto 1446,52.41,28.44
    .accept 1707 >>Acepta Cazador de bolsas de agua - |cMC_FRIENDLY_Grifoperador Llantalunket|r
    .req nivel=40
step
    >>|cffffd100{area:2240=Mirage Raceway}|r
    >>Si llegaste volando a {area:976=Gadgetzan}: el circuito de carreras está a poca distancia a caballo al norte, cruzando la frontera de {zone:1446=Tanaris}. El camino de {area:484=Freewind Post} a {zone:1446=Tanaris} pasa por {area:2240=Mirage Raceway} en {area:439=Shimmering Flats}: Fizzle Pernolatón está en el campamento de los gnomos junto a la pista, Pozík y Zamek junto al campamento de los goblins.
    .goto 1441,77.95,77.15
    .turnin -1137 >>Entrega Noticias para Fizzle - |cMC_FRIENDLY_Fizzle Pernolatón|r
    .goto 1441,80.05,75.86
    .turnin -1183 >>Entrega Apoyo al goblin - |cMC_FRIENDLY_Pozík|r
    .goto 1441,80.05,75.86
    .accept 1186 >>Acepta El piloto nº18 - |cMC_FRIENDLY_Pozík|r
    .req nivel=29;pre=1183
    .goto 1441,80.21,76.14
    .turnin -1186 >>Entrega El piloto nº18 - |cMC_FRIENDLY_Razzeric|r
    .goto 1441,80.05,75.86
    .accept 1190 >>Acepta Mantener la velocidad - |cMC_FRIENDLY_Pozík|r
    .req nivel=29;pre=1137
    .goto 1441,79.71,77.03
    .turnin -1191 >>Entrega La distracción de Zamek - |cMC_FRIENDLY_Zamek|r
    .goto 1441,77.22,77.43
    .turnin -1190 >>Entrega Mantener la velocidad - |cMC_FRIENDLY_Planes vigilados de Rizzle|r
    .goto 1441,77.22,77.43
    .accept 1194 >>Acepta Los esquemas de Rizzle - |cMC_FRIENDLY_Planes vigilados de Rizzle|r
    .req nivel=29;pre=1190
    .goto 1441,80.05,75.86
    .turnin -1194 >>Entrega Los esquemas de Rizzle - |cMC_FRIENDLY_Pozík|r
step
    .se !taxi,40
    >>|cffffd100A {area:976=Gadgetzan}|r
    .goto 1446,50.2,27.5,20
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>{area:976=Gadgetzan} es el pueblo goblin amurallado justo pasada la frontera de {zone:1446=Tanaris}.
    .goto 1446,51.57,25.35
    .fp Gadgetzan,40 >>Aprende la ruta de vuelo: {area:976=Gadgetzan} - |cMC_FRIENDLY_Bulkrek Puñofuria|r
    .goto 1446,50.18,27.49
    .accept 992 >>Acepta Un estudio de agua de Gadgetzan - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .req nivel=38
    .goto 1446,51.5,26.73
    .turnin -2864 >>Entrega Tran'rek
    .goto 1446,52.31,28.36
    .accept 1690 >>Acepta Justicia para bandidos - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .req nivel=40
    .goto 1446,52.31,28.36
    .turnin -243 >>Entrega In situ - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,52.31,28.36
    .accept 379 >>Acepta Aplacar esa sed - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .req nivel=38;pre=243
    .goto 1446,52.41,28.44
    .accept 1707 >>Acepta Cazador de bolsas de agua - |cMC_FRIENDLY_Grifoperador Llantalunket|r
    .req nivel=40
step
    >>|cffffd100{area:1937=Noonshade Ruins}: mátalos según te los encuentres|r
    .goto 1446,59.6,23.7,40,0
    .goto 1446,60.5,22.9,40,0
    .goto 1446,60.7,24.1,40,0
    .goto 1446,63.8,29.4,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.3,33.3,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,60.7,32.8,40,0
    .complete -1707,1 >>Recoge |cMC_LOOT_Faltriquera de agua de Deambulador|r (Ladrón Deambulador, Mago oscuro Deambulador, Bandido Deambulador)
    .goto 1446,59.6,23.7,40,0
    .goto 1446,60.5,22.9,40,0
    .goto 1446,60.7,24.1,40,0
    .goto 1446,63.8,29.4,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.3,33.3,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,60.7,32.8,40,0
    .complete -379,1 >>Recoge |cMC_LOOT_Faltriquera de agua de Deambulador|r (Ladrón Deambulador, Mago oscuro Deambulador, Bandido Deambulador)
    .goto 1446,60.1,23.6,40,0
    .goto 1446,63.9,29.3,40,0
    .goto 1446,63.2,30.8,40,0
    .goto 1446,63.4,33.1,40,0
    .goto 1446,65.2,33.1,40,0
    .complete -1690,2 >>Mata |cMC_ENEMY_Ladrón Deambulador|r
    .goto 1446,60.3,23.61,40,0
    .goto 1446,63.5,30,40,0
    .goto 1446,65.4,32.4,40,0
    .goto 1446,63.2,33.7,40,0
    .complete -1690,1 >>Mata |cMC_ENEMY_Bandido Deambulador|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -1690 >>Entrega Justicia para bandidos - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,52.31,28.36
    .accept 1691 >>Acepta Más justicia para bandidos - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .req nivel=40;pre=1690
    .goto 1446,52.41,28.44
    .turnin -1707 >>Entrega Cazador de bolsas de agua - |cMC_FRIENDLY_Grifoperador Llantalunket|r
    .goto 1446,52.31,28.36
    .turnin -379 >>Entrega Aplacar esa sed - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    >>Cabalga hacia el noreste hasta Puerto Bonvapor, el puerto goblin de la costa.
    .goto 1446,66.5,22.33
    .accept 8365 >>Acepta ¡Sombreros de pirata da babor! - |cMC_FRIENDLY_Modista Jonti|r
    .req nivel=40
    .goto 1446,66.77,22.32
    .accept 2781 >>Acepta SE BUSCA: Caliph Escorpijón - |cMC_FRIENDLY_Cartel de Se busca|r
    .req nivel=39
    .goto 1446,66.77,22.32
    .accept 2875 >>Acepta SE BUSCA: Andre Barbafuego - |cMC_FRIENDLY_Cartel de Se busca|r
    .req nivel=40
    .goto 1446,66.98,23.85
    .accept 8366 >>Acepta Mamporros en el Mar del Sur - |cMC_FRIENDLY_Jefe de seguridad Silvaina|r |cff9a9a9a(Jefe de seguridad Silvaina, dentro)|r
    .req nivel=40
    .goto 1446,67.04,23.93
    .turnin -2872 >>Entrega La deuda de Stoley - |cMC_FRIENDLY_Stoley|r
    .goto 1446,67.04,23.93
    .accept 2873 >>Acepta el Cargamento de Stoley - |cMC_FRIENDLY_Stoley|r
    .req nivel=40
    .goto 1446,66.91,22.36
    .accept 3520 >>Acepta Los espíritus de los estriadores - |cMC_FRIENDLY_Yeh'kinya|r
    .req nivel=40
    .goto 1446,67.52,23.11
    .turnin -95296 >>Entrega Shipping and Handling - |cMC_FRIENDLY_Wharfmaster Steamfizzle|r
step
    >>|cffffd100{area:1336=Lost Rigger Cove}: mátalos según te los encuentres|r
    .goto 1446,71.1,43.1,40,0
    .goto 1446,72.3,44.4,39,0
    .goto 1446,71.4,45.8,40,0
    .goto 1446,73.6,46.2,40,0
    .goto 1446,72.1,47.9,40,0
    .goto 1446,73.4,48.3,17,0
    .complete -8366,1 >>Mata |cMC_ENEMY_Pirata del Mar del Sur|r
    .goto 1446,71.1,43.1,40,0
    .goto 1446,72.2,44.6,40,0
    .goto 1446,71.6,46.6,40,0
    .goto 1446,73.4,46.2,40,0
    .goto 1446,73,48,40,0
    .goto 1446,74.5,47.4,40,0
    .complete -8365,1 >>Recoge |cMC_LOOT_Sombrero pirata de los Mares del Sur|r (Pirata del Mar del Sur, Aventurero del Mar del Sur, Filibustero del Mar del Sur)
    .goto 1446,71.1,43.3,15,0
    .goto 1446,72,44.6,28,0
    .goto 1446,71.3,46.6,40,0
    .goto 1446,73,45.2,24,0
    .goto 1446,72.4,48,36,0
    .goto 1446,73.4,47,29,0
    .goto 1446,75.9,45.3,22,0
    .complete -8366,2 >>Mata |cMC_ENEMY_Filibustero del Mar del Sur|r
    .goto 1446,72.7,47.3,40,0
    .goto 1446,75.4,45.6,40,0
    .complete -8366,4 >>Mata |cMC_ENEMY_Aventurero del Mar del Sur|r
    .goto 1446,72.1,46.7
    .complete -2873,1 >>Recoge |cMC_LOOT_Envío de Stoley|r (Cargamento robado) |cff9a9a9a(Piso de arriba)|r
    .goto 1446,72.94,47.83
    .complete -8366,3 >>Mata |cMC_ENEMY_Portuario del Mar del Sur|r
    .goto 1446,73.4,47.1
    .complete -2875,1 >>Recoge |cMC_LOOT_Cabeza de Barbafuego|r (Andre Barbafuego)
step
    >>|cffffd100{area:985=Waterspring Field}: mátalos según te los encuentres|r
    >>Los magos de las sombras, pícaros y asesinos acampan al sureste de {area:976=Gadgetzan}. Al sureste de Gadgetzan, los pícaros Deambulador acampan en las dunas; Caliph Escorpijón está en el campamento del este. Cuidado: los pícaros Deambulador mantienen Acechar fuera de combate, así que pícaros ocultos pueden unirse a una pelea que empieces en un campamento. Cuidado: dos pícaros Deambulador en sigilo lo acompañan a donde vaya.
    .goto 1446,65.2,39.6,40,0
    .goto 1446,63.8,40.6,40,0
    .goto 1446,63.7,37.9,40,0
    .goto 1446,65.6,36.6,40,0
    .goto 1446,60.9,39.1,40,0
    .goto 1446,61.9,35,40,0
    .goto 1446,63.39,33.01,40,0
    .goto 1446,59.9,37.2,40,0
    .complete -1691,3 >>Mata |cMC_ENEMY_Mago oscuro Deambulador|r
    .goto 1446,64.2,40,40,0
    .goto 1446,65.4,37.1,40,0
    .goto 1446,60.7,32.8,40,0
    .goto 1446,59.5,37.5,40,0
    .goto 1446,59,40,40,0
    .complete -1691,2 >>Mata |cMC_ENEMY_Asesino Deambulador|r
    .goto 1446,64,39.5,40,0
    .goto 1446,63.5,38,40,0
    .goto 1446,61.7,38.2,40,0
    .goto 1446,60.6,39.2,40,0
    .goto 1446,60.1,37,40,0
    .goto 1446,58.6,36.7,40,0
    .goto 1446,59,38.9,40,0
    .goto 1446,61.8,35,40,0
    .complete -1691,1 >>Mata |cMC_ENEMY_Pícaro Deambulador|r
    .goto 1446,62.65,36.04,40,0
    .goto 1446,59.73,38.17,40,0
    .complete -2781,1 >>Recoge |cMC_LOOT_Cabeza del Califa Escorpijón|r (Caliph Escorpijón)
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    >>Vuelve al noreste, al puerto: Stoley, Modista Jonti y el Jefe de seguridad reciben lo que te dio {area:1336=Lost Rigger Cove}. {area:976=Gadgetzan} está al oeste.
    .goto 1446,66.5,22.33
    .turnin -8365 >>Entrega ¡Sombreros de pirata da babor! - |cMC_FRIENDLY_Modista Jonti|r
    .goto 1446,67.04,23.93
    .turnin -2873 >>Entrega el Cargamento de Stoley - |cMC_FRIENDLY_Stoley|r
    .goto 1446,67.04,23.93
    .accept 2874 >>Acepta Un envío para MacKinley - |cMC_FRIENDLY_Stoley|r |cff9a9a9a(para {area:35=Booty Bay}, hacia el nivel 51 (40-50/06))|r
    .req nivel=40;pre=2873
    .goto 1446,66.98,23.85
    .turnin -2875 >>Entrega SE BUSCA: Andre Barbafuego - |cMC_FRIENDLY_Jefe de seguridad Silvaina|r
    .goto 1446,66.98,23.85
    .turnin -2876 >>Entrega El registro náutico - |cMC_FRIENDLY_Jefe de seguridad Silvaina|r
    .goto 1446,66.98,23.85
    .turnin -8366 >>Entrega Mamporros en el Mar del Sur - |cMC_FRIENDLY_Jefe de seguridad Silvaina|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -2781 >>Entrega SE BUSCA: Caliph Escorpijón - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,52.31,28.36
    .turnin -1691 >>Entrega Más justicia para bandidos - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,51.41,28.74
    .vendor >>Vende la basura
step
    >>|cffffd100Vuela a {area:484=Freewind Post}|r
    .fly Freewind Post,484 >>Vuela a {area:484=Freewind Post}
step
    #label feralas
    >>|cffffd100{zone:1444=Feralas}|r
    .goto 1444,75.7,44.3,20
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.38,44.32
    .fp Camp Mojache,42 >>Aprende la ruta de vuelo: {area:1099=Camp Mojache}
    .goto 1444,75.64,44.28
    .accept 2987 >>Acepta El cobalto Gordunni - |cMC_FRIENDLY_Orwin Cacharrejos|r
    .req nivel=38
    .goto 1444,74.73,45.26
    .home 1099 >>Fija tu Piedra de hogar: {area:1099=Camp Mojache}
    .goto 1444,74.25,44.63
    .turnin -2981 >>Entrega Una amenaza en Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,74.25,44.63
    .accept 2975 >>Acepta Los ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38
    .goto 1444,74.35,43.63
    .turnin -95033 >>Entrega On the Other Side - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3121 >>Acepta Una extraña petición - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40
    .goto 1444,74.39,42.92
    .accept 2822 >>Acepta La marca de la calidad - |cMC_FRIENDLY_Jangdor Zanco Veloz|r |cff9a9a9a(Jangdor Zanco Veloz, dentro)|r
    .req nivel=40
    .goto 1444,74.87,42.54
    .accept 2862 >>Acepta En guerra con los Zarpaleña - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .req nivel=39
    .goto 1444,75.94,42.77
    .accept 2973 >>Acepta Una capa nueva - |cMC_FRIENDLY_Krueg Machacacráneos|r
    .req nivel=38
step
    >>|cffffd100{area:1103=Gordunni Outpost}|r
    .goto 1444,74.25,29.09,8,0
    .goto 1444,74.3,28.78,8,0
    .goto 1444,74.48,30.06,8,0
    .goto 1444,74.65,30.33,8,0
    .goto 1444,74.72,26.63,8,0
    .goto 1444,74.87,24.97,8,0
    .goto 1444,75.07,25.27,8,0
    .goto 1444,75.08,32.44,8,0
    .complete -2987,1 >>Recoge |cMC_LOOT_Cobalto Gordunni|r (Túmulo de tierra de Gordunni)
    .goto 1444,74.5,30.2
    .complete -2987,1 >>Usa |cMC_LOOT_Pala de Orwin|r
    .use 9466
    .goto 1444,75.2,29.6,40,0
    .goto 1444,74.6,28.4,40,0
    .goto 1444,74.8,26,40,0
    .goto 1444,76.6,29.8,40,0
    .goto 1444,75.3,32.8,40,0
    .goto 1444,75.4,34.5,40,0
    .goto 1444,79.4,34.9,40,0
    .goto 1444,81,35.2,40,0
    .complete -2975,1 >>Mata |cMC_ENEMY_Ogro Gordunni|r
    .goto 1444,75,28.9,40,0
    .goto 1444,76.2,29.8,40,0
    .goto 1444,75.61,33.91,40,0
    .goto 1444,79.74,34.8,40,0
    .complete -2975,2 >>Mata |cMC_ENEMY_Mago ogro Gordunni|r
    .goto 1444,75.1,29.4,40,0
    .goto 1444,74.7,27.7,40,0
    .goto 1444,75.1,25.7,40,0
    .goto 1444,76.6,33.4,40,0
    .goto 1444,77.5,34.8,40,0
    .goto 1444,78.6,33.7,40,0
    .goto 1444,80.1,34.6,40,0
    .goto 1444,61.6,54.9,40,0
    .complete -2975,3 >>Mata |cMC_ENEMY_Tosco Gordunni|r
    .goto 1444,74.5,27.95,8,0
    .goto 1444,75.11,29.64,8,0
    .goto 1444,75.16,28.71,8,0
    .goto 1444,80.51,34.33,8,0
    .goto 1444,80.81,35,8,0
    .collect 9370,1 >>Recoge |cMC_LOOT_Pergamino Gordunni|r (1)
    .accept 2978 >>Acepta El pergamino Gordunni
    .req nivel=38;item=9370
step
    >>|cffffd100Campamento Zarpaleña del norte|r
    >>Los gnolls Zarpaleña acampan en las colinas justo al noroeste de Mojache; cualquiera puede soltar una crin. Cuidado: todos los gnolls Zarpaleña salvo el Alfa huyen a pedir ayuda al 15 % de salud, lo que puede atraer más gnolls al combate.
    .goto 1444,72.9,35.9,40,0
    .goto 1444,73.2,37.2,40,0
    .goto 1444,72.2,37.3,40,0
    .goto 1444,72.7,39.3,40,0
    .goto 1444,69.7,51,40,0
    .goto 1444,71.5,54.5,40,0
    .goto 1444,71.8,56.6,40,0
    .goto 1444,73.1,56.6,40,0
    .complete -2862,1 >>Recoge |cMC_LOOT_Crin de gnoll Zarpaleña|r (Bastardo Zarpaleña, Trampero Zarpaleña, Místico Zarpaleña)
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.87,42.54
    .turnin -2862 >>Entrega En guerra con los Zarpaleña - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .goto 1444,74.87,42.54
    .accept 2863 >>Acepta Ataca a los Alfas - |cMC_FRIENDLY_Hadoken Zanco Veloz|r |cff9a9a9a(Ataca a los Alfas: dentro de una hora)|r
    .req nivel=39;pre=2862
    .goto 1444,75.09,43.75
    .turnin -2975 >>Entrega Los ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .turnin -2978 >>Entrega El pergamino Gordunni - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .accept 2979 >>Acepta Una ceremonia oscura - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38;pre=2978
    .goto 1444,75.09,43.75
    .accept 2980 >>Acepta Los ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .req nivel=38;pre=2975
    .goto 1444,75.64,44.28
    .turnin -2987 >>Entrega El cobalto Gordunni - |cMC_FRIENDLY_Orwin Cacharrejos|r
step
    >>|cffffd100{zone:1444=Feralas}: mata a estos según te los encuentres|r
    >>Los duendes dardo revolotean sobre la arboleda justo al oeste de Mojache; casi todos sueltan un ala. Los Alfas Zarpaleña dirigen los campamentos al suroeste: mátalos antes de una hora. Cuidado: la mayoría de los Alfas están en pequeños campamentos de tiendas con 2-4 gnolls más que se unen al combate, y otros gnolls patrullan entre los campamentos.
    .goto 1444,69.7,46.8,40,0
    .goto 1444,69.4,48.2,15,0
    .goto 1444,68.4,48.5,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,64.7,48.4,37,0
    .complete -2973,1 >>Recoge |cMC_LOOT_Ala de duende dardo iridiscente|r (Duende dardo, Duende lanzadardos capturado)
    .goto 1444,65.94,52.29,40,0
    .goto 1444,68.98,55.25,40,0
    .goto 1444,72.4,56.2,40,0
    .goto 1444,75.43,56.69,28,0
    .goto 1444,77.3,56.8,40,0
    .complete -2863,1 >>Mata |cMC_ENEMY_Alfa Zarpaleña|r
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.94,42.77
    .turnin -2973 >>Entrega Una capa nueva - |cMC_FRIENDLY_Krueg Machacacráneos|r
    .goto 1444,75.94,42.77
    .accept 2974 >>Acepta Un descubrimiento siniestro - |cMC_FRIENDLY_Krueg Machacacráneos|r
    .req nivel=38;pre=2973
    .goto 1444,74.87,42.54
    .turnin -2863 >>Entrega Ataca a los Alfas - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .goto 1444,74.87,42.54
    .accept 2902 >>Acepta Investiga a los Zarpaleña - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .req nivel=39;pre=2863
step
    >>|cffffd100Campamento Tótem Siniestro|r
    >>Los tauren Tótem Siniestro acampan junto a la arboleda de los duendes dardo; asaltantes, naturalistas y chamanes llevan cuernos. Cuidado: Namida Grimtotem (nivel 43, élite) está en el campamento: atrae a los asaltantes y chamanes lejos de ella.
    .goto 1444,69.1,40,40,0
    .goto 1444,68.9,38.4,40,0
    .goto 1444,69.7,38.6,40,0
    .goto 1444,67.08,38.96,25,0
    .goto 1444,66.8,46.3,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,68.63,46.87,39,0
    .complete -2974,1 >>Recoge |cMC_LOOT_Cuerno de Tótem Siniestro|r (Chamán Tótem Siniestro, Asaltante Tótem Siniestro, Naturalista Tótem Siniestro)
step
    >>|cffffd100Mapa de batalla Zarpaleña|r
    >>El mapa de batalla está en el campamento Zarpaleña al sur de Mojache.
    .goto 1444,71.56,55.92
    .turnin -2902 >>Entrega Investiga a los Zarpaleña - |cMC_FRIENDLY_Mapa de batalla de los Zarpaleña|r
    .goto 1444,71.56,55.92
    .accept 2903 >>Acepta Los planes de batalla de los Zarpaleña - |cMC_FRIENDLY_Mapa de batalla de los Zarpaleña|r
    .req nivel=39;pre=2902
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,75.94,42.77
    .turnin -2974 >>Entrega Un descubrimiento siniestro - |cMC_FRIENDLY_Krueg Machacacráneos|r
    .goto 1444,75.94,42.77
    .accept 2976 >>Acepta Un descubrimiento siniestro - |cMC_FRIENDLY_Krueg Machacacráneos|r
    .req nivel=37;pre=2974
    .goto 1444,74.87,42.54
    .turnin -2903 >>Entrega Los planes de batalla de los Zarpaleña - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .goto 1444,74.87,42.54
    .accept 7730 >>Acepta Infestación de Zukk'ash - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .req nivel=39;pre=2903
    .goto 1444,74.87,42.54
    .accept 7731 >>Acepta Aguijolatigador - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .req nivel=39;pre=2903
step
    >>|cffffd100{area:1101=The Writhing Deep}|r
    >>La colmena Zukk'ash excava en las colinas al sureste del campamento; Aguijolatigador espera en su cámara más profunda. Cuidado: Aguijolatigador es de nivel 47: limpia la colmena a su alrededor y atráelo solo, con la salud al máximo.
    .goto 1444,76.2,59.8,32,0
    .goto 1444,75.5,61.5,35,0
    .goto 1444,74.6,60.1,40,0
    .goto 1444,77.2,61.8,22,0
    .goto 1444,75.7,62.9,15,0
    .goto 1444,77.3,63.2,40,0
    .goto 1444,73.8,62.1,40,0
    .goto 1444,74.3,63.4,40,0
    .complete -7730,1 >>Recoge |cMC_LOOT_Caparazón Zukk'ash|r (Trabajador Zukk'ash, Avispa Zukk'ash, Aguijolatigador)
    .goto 1444,75.41,60.82,34,0
    .goto 1444,76.86,61.5,25,0
    .goto 1444,73.49,63.22,25,0
    .complete -7731,1 >>Recoge |cMC_LOOT_Glándulas de Aguijolatigador|r (Aguijolatigador)
step
    >>|cffffd100{area:2522=Ruins of Isildien}: mátalos según te los encuentres|r
    >>Cabalga hacia el oeste desde la colmena hasta las ruinas de ogros bajo {area:1105=Feral Scar Vale}. Están llenas de chamanes, brujos y destructores; los Señores de la Magia del extremo sur llevan el orbe. Cuidado: los Señores de la Magia (45-46) y los chamanes lanzan hechizos a distancia y las ruinas están abarrotadas: atráelos de uno en uno desde el borde.
    .goto 1444,61.3,55.1,40,0
    .goto 1444,59.7,56.6,40,0
    .goto 1444,60.9,58,40,0
    .goto 1444,59.9,62.9,40,0
    .goto 1444,58.38,65.77,40,0
    .complete -2980,3 >>Mata |cMC_ENEMY_Aplastador Gordunni|r |cff9a9a9a(Aplastador Gordunni da vueltas por {area:2522=Ruins of Isildien}: búscalo dentro del círculo del mapa)|r
    .goto 1444,61.07,55.94,40,0
    .goto 1444,59.84,65.82,40,0
    .goto 1444,59.2,69.7,40,0
    .goto 1444,58.4,72.3,40,0
    .goto 1444,61,71.8,40,0
    .complete -2980,2 >>Mata |cMC_ENEMY_Brujo Gordunni|r
    .goto 1444,60.2,64,40,0
    .goto 1444,60.1,66.3,40,0
    .goto 1444,61,67.9,15,0
    .goto 1444,58.7,68.7,40,0
    .goto 1444,63.4,68.8,40,0
    .goto 1444,61.4,73,40,0
    .complete -2980,1 >>Mata |cMC_ENEMY_Chamán Gordunni|r
    .goto 1444,60.62,68.19,40,0
    .goto 1444,59.29,68.09,29,0
    .goto 1444,60.8,70.4,40,0
    .goto 1444,62.6,68.8,36,0
    .goto 1444,58.1,71,40,0
    .complete -2979,1 >>Recoge |cMC_LOOT_Orbe Gordunni|r (Señor de la magia Gordunni)
step
    >>|cffffd100Yetis de {area:1105=Feral Scar Vale}|r
    >>Al noroeste de las ruinas, los yetis tienen su guarida en {area:1105=Feral Scar Vale}; cualquier yeti de ahí puede soltar un pellejo grueso.
    .goto 1444,55.9,56.8,40,0
    .goto 1444,54.9,56,40,0
    .goto 1444,55.4,54.4,32,0
    .goto 1444,53.2,55.9,38,0
    .goto 1444,52.3,60.2,40,0
    .goto 1444,52.1,57.9,40,0
    .goto 1444,50.9,59,40,0
    .complete -2822,1 >>Recoge |cMC_LOOT_Pellejo de yeti grueso|r (Yeti Cicatriz Feral, Cicatriz Feral iracundo, Fierescara descomunal)
step
    >>|cffffd100Robot mensajero OOX-22/FE|r
    >>Solo con la baliza de socorro: cualquier bestia, gnoll u ogro de {zone:1444=Feralas} puede soltarla, más o menos una vez cada cien; úsala para empezar la misión. El robot está en una pequeña cueva en el lado norte de {area:1105=Feral Scar Vale}, justo al noroeste de las ruinas. Escóltalo hasta el muelle de {area:1108=Forgotten Coast}; yetis y gorilas te emboscan en el camino. Su recompensa espera en {area:35=Booty Bay} para una visita posterior.
    .goto 1444,53.29,55.78
    .turnin -2766 >>Entrega ¡Encuentra a OOX-22/FE! - |cMC_FRIENDLY_Robot mensajero OOX-22/FE|r
    .req pronta=1
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.87,42.54
    .turnin -7730 >>Entrega Infestación de Zukk'ash - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .goto 1444,74.87,42.54
    .turnin -7731 >>Entrega Aguijolatigador - |cMC_FRIENDLY_Hadoken Zanco Veloz|r
    .goto 1444,74.39,42.92
    .turnin -2822 >>Entrega La marca de la calidad - |cMC_FRIENDLY_Jangdor Zanco Veloz|r
    .goto 1444,74.39,42.92
    .accept 7734 >>Acepta Calidad mejorada - |cMC_FRIENDLY_Jangdor Zanco Veloz|r |cff9a9a9a(los yetis Cicatriz de Ira, en la próxima visita a {zone:1444=Feralas})|r
    .req nivel=40;pre=2822
    .goto 1444,74.87,42.54
    .accept 7732 >>Acepta El informe Zukk'ash - |cMC_FRIENDLY_Hadoken Zanco Veloz|r |cff9a9a9a(Hadoken Zanco Veloz: para Zilzibin Tambor Sabio en {zone:1454=Orgrimmar})|r
    .req nivel=39;todas=7730+7731
    .goto 1444,75.09,43.75
    .turnin -2980 >>Entrega Los ogros de Feralas - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .turnin -2979 >>Entrega Una ceremonia oscura - |cMC_FRIENDLY_Rok Orhan|r
    .goto 1444,75.09,43.75
    .accept 3002 >>Acepta El orbe Gordunni - |cMC_FRIENDLY_Rok Orhan|r |cff9a9a9a(para {zone:1454=Orgrimmar}, después de {zone:2652=Shen'dralas})|r
    .req nivel=38;pre=2979
    >>{zone:2652=Shen'dralas} es lo siguiente, cabalgando al norte desde {area:1099=Camp Mojache} hasta {zone:1443=Desolace}: guarda tus entregas de {zone:1454=Orgrimmar} (Neeru, Zilzibin, Belgrom Destrozarroca, Uthel'nay) para el vuelo hasta allí después.
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:40-50/shendralas
#levels 45-47
#name 45-47 {zone:2652=Shen'dralas}
#group Magrão Community
#next P:horde/40-50/03-feralas

step
    .se zone,357
    >>|cffffd100Al norte hacia {area:405=Desolace}|r
    >>Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} está al sur de {area:405=Desolace}, pasando por {area:2657=Valley of Bones}, y no tiene ruta de vuelo propia. Desde {area:1099=Camp Mojache} cabalga hacia el noroeste por el camino que pasa junto a {area:2577=Dire Maul} y sigue al norte hasta {area:405=Desolace}: el camino sale por el borde sur de {area:405=Desolace}.
    .goto 1443,43,96,20
step
    .se !zone,16651
    .se !zone,405
    .se !zone,357
    >>|cffffd100Vuela a {area:2408=Shadowprey Village}|r
    >>Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} está al sur de {area:405=Desolace}, pasando por {area:2657=Valley of Bones}, y no tiene ruta de vuelo propia. Sus misiones son para los niveles 41-45. Si vienes de los Reinos del Este, toma antes el zepelín hasta {zone:1454=Orgrimmar} (desde Grom'gol o desde {zone:1458=Undercity}).
    .fly Shadowprey Village,2408 >>Vuela a {area:2408=Shadowprey Village}
step << skip
    .se !zone,16651
    .se !zone,405
    >>|cffffd100Vuela a {area:608=Nijel's Point}|r
    >>Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {zone:2652=Shen'dralas}. {zone:2652=Shen'dralas} está al sur de {area:405=Desolace}, pasando por {area:2657=Valley of Bones}, y no tiene ruta de vuelo propia. Sus misiones son para los niveles 41-45. Si vienes de los Reinos del Este, toma antes el barco de {area:150=Menethil Harbor} a Theramore.
    .fly Nijel's Point,608 >>Vuela a {area:608=Nijel's Point}
step
    .se !zone,16651
    >>|cffffd100Hacia {area:2657=Valley of Bones}|r
    >>Cabalga hacia el este por el borde sur de {area:405=Desolace} (desde {area:2408=Shadowprey Village}: pasando {area:606=Gelkis Village}): allí {area:2657=Valley of Bones} se abre hacia {area:16651=Shen'dralas}.
    .goto 2652,21.2,22.4
step << skip
    .se !zone,16651
    >>|cffffd100Hacia {area:2657=Valley of Bones}|r
    >>Cabalga hacia el sur desde {area:608=Nijel's Point} por el camino del este de {area:405=Desolace} hasta {area:604=Magram Village}: justo pasado su borde oeste, el sendero sube hacia {area:2657=Valley of Bones} y {area:16651=Shen'dralas}.
    .goto 2652,33,5.8
step
    >>|cffffd100{area:2657=Valley of Bones}: Tattered Journal|r
    .goto 2652,27.3,23.95,8,0
    .goto 2652,26.59,27.52,8,0
    .collect 260347,1 >>Recoge |cMC_LOOT_Diario ajado|r (1)
    .accept 93644 >>Acepta Tattered Journal
    .req item=260347
step
    >>|cffffd100El pilón occidental|r
    .goto 2652,43.44,34.08
    .accept 92914 >>Acepta Strange Pylons
    .req nivel=35
step
    >>|cffffd100{area:16677=Bristleback Retreat}: el pilón oriental|r
    >>Ve al este por el camino del valle hasta los jabaespines de {area:16677=Bristleback Retreat}: el segundo pilón está en el extremo este de su campamento. Un Devoracadáveres (nivel 45, élite) recorre este camino: déjalo pasar. Los Erizapúas (niveles 42-43) atacan nada más verte; Kog'thug the Brave (nivel 43, élite) y sus guardaespaldas ocupan el lado sur del campamento.
    .goto 2652,73.2,23.2,20
step
    >>|cffffd100El templo de {zone:2652=Shen'dralas}: el tercer pilón|r
    >>Ve al sur hasta el templo Shen'dralar en el corazón de la zona, manteniéndote al oeste de los guardaespaldas de Kog'thug: el tercer pilón está dentro. Los guardias del templo son neutrales: déjalos en paz.
    .goto 2652,47.6,76.7
    .complete -92914 >>Completa Strange Pylons
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    >>Al noroeste del templo, ve al campamento de Mordent Evenshade en el mirador, junto al sanador espiritual: Tattered Journal es suyo y quiere saber de los pilones.
    .goto 2652,34.94,46.85
    .turnin -93644 >>Entrega Tattered Journal - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,34.94,46.85
    .turnin -92914 >>Entrega Strange Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,34.94,46.85
    .accept 96010 >>Acepta Fragments of the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=35;pre=92914
step
    >>|cffffd100Al norte hacia {area:405=Desolace}|r
    >>Mordent Evenshade quiere que recuperes un fragmento y un trozo de los pilones de las dos aldeas centauro de {area:405=Desolace}: {area:604=Magram Village} está justo pasada la salida norte del valle. Cuidado: si has matado centauros Magram o Gelkis, los guardias de ese clan pueden atacarte al entrar en su aldea.
    .goto 1443,64,80.4
step
    >>|cffffd100{area:604=Magram Village}|r
    .goto 1443,68.1,79.2
    .complete -96010,1 >>Recoge |cMC_LOOT_Fragmento de pilón|r (Pylon Fragment)
step
    >>|cffffd100{area:606=Gelkis Village}|r
    >>Hacia el oeste por el borde sur de {area:405=Desolace} hasta {area:606=Gelkis Village}: el Trozo de pilón está en su extremo sur, vigilado por Guardianes Gelkis (niveles 39-41).
    .goto 1443,36.1,85.6
    .complete -96010,2 >>Recoge |cMC_LOOT_Trozo de pilón|r (Pylon Shard)
step
    >>|cffffd100De vuelta a {area:2657=Valley of Bones}|r
    >>De nuevo hacia el este por el borde sur de {area:405=Desolace}: {area:2657=Valley of Bones} se abre a {area:16651=Shen'dralas}.
    .goto 2652,21.2,22.4
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    .goto 2652,35.07,46.23
    .turnin -96010 >>Entrega Fragments of the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.07,46.23
    .accept 96018 >>Acepta Powering the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=35;pre=96010
step
    >>|cffffd100El templo: el Tamiz de maná|r
    >>Mordent Evenshade te envía a por el Tamiz de maná, guardado dentro del templo junto a Historian Biraxas. Powering the Pylons te pide reunir maná con el Tamiz antes de reparar los pilones: con él en las bolsas puedes usar las Fallas de maná inestables, las chispas de maná flotantes a lo largo del camino al norte.
    .goto 2652,45.9,78.2
    .collect 255662,1 >>Recoge |cMC_LOOT_Tamiz de maná|r (1)
step
    .se onquest,96018
    .se !done,western-pylon-repaired
    .goto 2652,46.32,42.94
    .collect 255667,4 >>Recoge |cMC_LOOT_Cristal de maná fusionado|r (4)
step
    #label western-pylon-approach
    .goto 2652,43.9,37,20
step
    #label western-pylon-repaired
    >>|cffffd100El pilón occidental: repáralo|r
    .goto 2652,43.97,35.59,8,0
    .goto 2652,43.89,35.64,8,0
    .complete -96018,2 >>Usa |cMC_LOOT_Montón de piezas de pilón|r
    .use 271882
step
    .se onquest,96018
    .se !complete,96018
    .goto 2652,46.1,35.4,40,0
    .goto 2652,37.9,46.9,40,0
    .goto 2652,37,59.4,40,0
    .goto 2652,42.9,60.8,40,0
    .goto 2652,46,52.5,40,0
    .goto 2652,54,49.4,40,0
    .goto 2652,55.1,62.7,40,0
    .goto 2652,63.7,57.4,40,0
    .collect 255667,4 >>Recoge |cMC_LOOT_Cristal de maná fusionado|r (4)
step
    >>|cffffd100{area:16677=Bristleback Retreat}: repara el pilón oriental|r
    .goto 2652,73.4,23.91
    .complete -96018,3 >>Usa |cMC_LOOT_Montón de piezas de pilón|r
    .use 271882
step
    >>|cffffd100{area:16678=Evenshade's Overlook}|r
    >>Vuelve al oeste por el camino del valle y luego al sur hasta Mordent Evenshade. A Brief History Lesson te pide escucharle: habla con él otra vez y entrégala.
    .goto 2652,35.21,46.57
    .turnin -96018 >>Entrega Powering the Pylons - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.21,46.57
    .accept 93016 >>Acepta A Brief History Lesson - |cMC_FRIENDLY_Mordent Evenshade|r
    .req pre=96018
    .goto 2652,35.21,46.57
    .complete -93016,1 >>Habla con |cMC_FRIENDLY_Mordent Evenshade|r |cff9a9a9a(Mordent Evenshade: escúchale)|r
    .goto 2652,35.21,46.57
    .turnin -93016 >>Entrega A Brief History Lesson - |cMC_FRIENDLY_Mordent Evenshade|r
    .goto 2652,35.21,46.57
    .accept 93394 >>Acepta Meeting the Magister - |cMC_FRIENDLY_Mordent Evenshade|r
    .req nivel=37;pre=93016
step
    .se has,259461,1
    .se turnedin,93016
    >>|cffffd100Liranne|r
    >>Un merodeador soltó un Partially Digested Collar: Liranne, al norte del templo, sabe de quién era.
    .accept 93568 >>Acepta Partially Digested Collar
    .req item=259461
    .goto 2652,47.27,65.72
    .turnin -93568 >>Entrega Partially Digested Collar - |cMC_FRIENDLY_Liranne|r
step
    >>|cffffd100El templo: Magister Kirandis|r
    >>Magister Kirandis espera dentro del templo. Después, Mithera, en el lado este del templo, tiene trabajo en Forlorn Gardens.
    .goto 2652,47.29,76.4
    .turnin -93394 >>Entrega Meeting the Magister - |cMC_FRIENDLY_Magister Kirandis|r
    .goto 2652,53.05,76.07
    .accept 93341 >>Acepta Forlorn Gardens - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93394
step
    >>|cffffd100Forlorn Gardens: el pedestal|r
    >>Al este del templo, Forlorn Gardens se han vuelto salvajes y sus plantas atacan nada más verte. Examina el pedestal del extremo sur de los jardines.
    .goto 2652,70.3,79.7
    .complete -93341 >>Completa Forlorn Gardens
step
    >>|cffffd100Mithera|r
    .goto 2652,53.49,76.1
    .turnin -93341 >>Entrega Forlorn Gardens - |cMC_FRIENDLY_Mithera|r
    .goto 2652,53.49,76.1
    .accept 93362 >>Acepta What They've Done to My Peonies - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93341
    .goto 2652,53.49,76.1
    .accept 93594 >>Acepta Word of the Woods - |cMC_FRIENDLY_Mithera|r
    .req nivel=35;pre=93341
step
    >>|cffffd100Forlorn Gardens|r
    >>Las Rosas alborotadoras y los Tulipanes terribles crecen por todos los jardines; las Caléndulas malévolas se quedan en la parte norte. Woodwyrd, el antárbol del centro de los jardines, tiene su propio encargo, que requiere agua de {area:2100=Maraudon}, una mazmorra: esta guía lo deja. Los Shen'dralar que deambulan por los jardines son neutrales, como los guardias del templo: déjalos en paz y aparta las flores de ellos para atraerlas.
    .goto 2652,64.73,74.47
    .complete -93362,1 >>Mata |cMC_ENEMY_Rowdy Rose|r
    .goto 2652,65.5,73.6,40,0
    .goto 2652,61.9,77.7,40,0
    .goto 2652,68.5,78.1,40,0
    .goto 2652,67.8,69.7,40,0
    .goto 2652,71.3,73.1,40,0
    .goto 2652,66.8,64.3,40,0
    .complete -93362,2 >>Mata |cMC_ENEMY_Terrible Tulip|r
    .goto 2652,66.55,68.17,38,0
    .goto 2652,65.6,60.5,40,0
    .complete -93362,3 >>Mata |cMC_ENEMY_Malevolent Marigold|r
    .goto 2652,69.34,71.6
    .turnin -93594 >>Entrega Word of the Woods - |cMC_FRIENDLY_Woodwyrd|r
step
    >>|cffffd100Mithera|r
    >>Historian Biraxas, dentro del templo, tiene una tarea para ti ahora que conoces a Magister Kirandis: el corazón de un Decrepit Pylon Protector (42-43, no élite), un poco más arriba por el camino al norte.
    .goto 2652,53.49,76.1
    .turnin -93362 >>Entrega What They've Done to My Peonies - |cMC_FRIENDLY_Mithera|r
    .goto 2652,46.07,78.03
    .accept 99257 >>Acepta A Heart of Crystal - |cMC_FRIENDLY_Historian Biraxas|r
    .req nivel=35;pre=93394
step
    >>|cffffd100A Heart of Crystal|r
    .goto 2652,43.97,35.59,8,0
    .goto 2652,43.89,35.64,8,0
    .complete -99257,1 >>Recoge |cMC_LOOT_Corazón de cristal agotado|r
step
    >>|cffffd100Historian Biraxas|r
    .goto 2652,46.07,78.03
    .turnin -99257 >>Entrega A Heart of Crystal - |cMC_FRIENDLY_Historian Biraxas|r
step
    .se group
    .se turnedin,99257
    >>|cffffd100Mana Mania|r
    .goto 2652,46.07,78.03
    .accept 99258 >>Acepta Mana Mania - |cMC_FRIENDLY_Historian Biraxas|r
    .req nivel=35;pre=99257
    .goto 2652,53.1,83,40,0
    .goto 2652,58.1,79,40,0
    .goto 2652,63.6,71.4,40,0
    .goto 2652,64.4,56.6,40,0
    .goto 2652,54.2,50.6,40,0
    .goto 2652,45.69,55.69,15,0
    .goto 2652,42.9,45.6,40,0
    .goto 2652,37.92,52.79,15,0
    .complete -99258,1 >>Mata |cMC_ENEMY_Nascent Pylon Protector|r
    .goto 2652,46.07,78.03
    .turnin -99258 >>Entrega Mana Mania - |cMC_FRIENDLY_Historian Biraxas|r
step
    >>|cffffd100{area:2408=Shadowprey Village}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step << skip
    #completewith next
    >>|cffffd100De vuelta a tu ruta|r
    >>{zone:2652=Shen'dralas} terminado. Tu guía de {zone:1444=Feralas} continúa desde aquí: vuelve al norte por {area:2657=Valley of Bones}, al oeste por el borde sur de {area:405=Desolace} y al sur hacia {zone:1444=Feralas}, hasta el muelle de {area:1108=Forgotten Coast}, donde el barco cruza a {area:1116=Feathermoon Stronghold}.
]===])

MagraoRegisterGuide("es", [===[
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
    >>Desde el maestro de vuelo: el Circo de las Sombras, luego la Calle Mayor y después el Valle del Honor.
    .goto 1454,49.46,50.4
    .turnin -3121 >>Entrega Una extraña petición - |cMC_FRIENDLY_Neeru Hojafuego|r
    .goto 1454,49.61,50.41
    .accept 3122 >>Acepta Regresa junto al médico brujo Uzer'i - |cMC_FRIENDLY_Neeru Hojafuego|r
    .req nivel=40;pre=3121
    .goto 1454,56.26,46.8
    .turnin -7732 >>Entrega El informe Zukk'ash - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
    .goto 1454,59.24,36.99
    .accept 649 >>Acepta Recupera el calimocho - |cMC_FRIENDLY_Dran Droffers|r |cff9a9a9a(Dran Droffers, La Calle Mayor)|r
    .req nivel=42
    .goto 1454,59.36,36.84
    .turnin -649 >>Entrega Recupera el calimocho
    .goto 1454,59.36,36.84
    .accept 650 >>Acepta Recupera el calimocho
    .req nivel=42;pre=649
    .goto 1454,74.9,34.28
    .turnin -2976 >>Entrega Un descubrimiento siniestro - |cMC_FRIENDLY_Belgrom Destrozarroca|r
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,3002
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,39.1,86.19
    .turnin -3002 >>Entrega El orbe Gordunni - |cMC_FRIENDLY_Uthel'nay|r
step << Paladin/Druid
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Paladin/Druid
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,76.88,27.24 << Druid
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Entrena tus hechizos de clase
step << Paladin/Druid
    .se onquest,3122
    >>|cffffd100Vuela a {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Vuela a {area:1099=Camp Mojache}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se onquest,3122
    >>|cffffd100Vuela a {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Vuela a {area:1099=Camp Mojache}
step
    .se onquest,3122
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.4,43.49
    .turnin -3122 >>Entrega Regresa junto al médico brujo Uzer'i - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3123 >>Acepta Probar la vasija - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3122
    .goto 1444,74.35,43.63
    .accept 3128 >>Acepta Materiales naturales - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3122
step
    .se !zone,357
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Vuela a {area:496=Brackenwall Village}|r
    .fly Brackenwall Village,496 >>Vuela a {area:496=Brackenwall Village}
step
    .se zone,357
    .pular brackenwall,!onquest,625+1261+2976+3002+3121+7732
    >>|cffffd100Vuela a {area:496=Brackenwall Village}|r
    .fly Brackenwall Village,496 >>Vuela a {area:496=Brackenwall Village}
step
    #label brackenwall
    >>|cffffd100{area:496=Brackenwall Village}|r
    .goto 1445,36.19,31.49
    .accept 1166 >>Acepta Las pertenencias del Señor Supremo Mok'Morokk - |cMC_FRIENDLY_Señor Supremo Mok'Morkk|r
    .req nivel=38
    .goto 1445,37.27,31.38
    .accept 1168 >>Acepta El ejército de los dragones negros - |cMC_FRIENDLY_Tharg|r
    .req nivel=38
    .goto 1445,37.07,32.98
    .accept 1169 >>Acepta Identifica a los cachorros - |cMC_FRIENDLY_Draz'Zilb|r |cff9a9a9a(Draz'Zilb, bajo tierra)|r
    .req nivel=38
step
    .se onquest,625
    >>|cffffd100{zone:1445=Dustwallow Marsh}|r
    .goto 1445,31.1,66.1,20
step
    .se onquest,625
    >>|cffffd100Pergamino enmohecido|r
    .goto 1445,31.05,66.04
    .turnin -625 >>Entrega El enigma de Cortello - |cMC_FRIENDLY_Pergamino enmohecido|r
step
    >>|cffffd100Barroñuela|r
    >>Al sureste desde Pergamino enmohecido hasta Barroñuela, el campamento goblin en el borde oeste de {area:511=Wyrmbog}: Drazzit Dripvalve y Gizzix Grimegurgle están juntos en el campamento. Sus dragonantes, escamas y Cola de vermis vienen en la misma vuelta por {area:511=Wyrmbog} que las misiones de Murohelecho.
    .goto 1445,40.91,75.67
    .accept 98205 >>Acepta Whelps are the Worst! - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .req nivel=39
    .goto 1445,40.91,75.67
    .accept 98215 >>Acepta Dragon Scales, Post Burnt Tails - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .req nivel=39
    .goto 1445,40.91,75.67
    .accept 98231 >>Acepta Active Ingredient - |cMC_FRIENDLY_Gizzix Grimegurgle|r
    .req nivel=39
step
    >>|cffffd100{area:510=The Dragonmurk}: mátalos según te los encuentres|r
    >>Al este por {area:511=Wyrmbog}: los exploradores Crin de Fuego y colas de ceniza recorren su borde norte con las crías y dragonantes abrasadores; los rompescamas guardan las cuevas de dragones más al sureste. El rapé, el grog y la caja fuerte de Mok'Morokk están en los campamentos de dracónidos. Cola de vermis crece en la ciénaga justo al este de Barroñuela.
    .goto 1445,42.4,75.2,40,0
    .goto 1445,45,75.2,40,0
    .goto 1445,43.2,81.2,40,0
    .goto 1445,48,81.8,40,0
    .goto 1445,51,71.6,40,0
    .goto 1445,49.2,69,40,0
    .goto 1445,45,67.7,40,0
    .goto 1445,44.9,65,40,0
    .complete -1168,2 >>Mata |cMC_ENEMY_Ceniazote Pirocabello|r
    .goto 1445,37.85,68.23,40,0
    .goto 1445,49.7,75,40,0
    .goto 1445,53.6,72.5,40,0
    .goto 1445,57,77.4,40,0
    .goto 1445,54.4,83,40,0
    .complete -1168,3 >>Mata |cMC_ENEMY_Horrocrusto Pirocabello|r
    .goto 1445,37.8,68,40,0
    .goto 1445,39.1,66.2,40,0
    .goto 1445,39.4,64.7,40,0
    .goto 1445,40.6,66,40,0
    .goto 1445,44.1,65.2,40,0
    .goto 1445,45.7,66.1,40,0
    .goto 1445,44.8,67.8,40,0
    .goto 1445,47.8,66.6,40,0
    .complete -1168,1 >>Mata |cMC_ENEMY_Explorador Pirocabello|r
    .goto 1445,36.6,69.6
    .complete -1166,3 >>Recoge |cMC_LOOT_Caja fuerte de Mok'Morokk|r (Caja fuerte de Mok'Morokk) |cff9a9a9a(Bajo tierra)|r
    .goto 1445,37.6,74.1,40,0
    .goto 1445,40.36,70.5,40,0
    .goto 1445,41.3,73.6,40,0
    .goto 1445,41.6,75.2,40,0
    .goto 1445,42.2,76.8,40,0
    .goto 1445,41.8,79.3,40,0
    .goto 1445,42.8,81.3,40,0
    .goto 1445,44.3,81.5,40,0
    .complete -1169,1 >>Recoge |cMC_LOOT_Lengua abrasadora|r (Cría abrasadora, Trampedor abrasador)
    .goto 1445,37.6,74.1,40,0
    .goto 1445,40.2,70.6,40,0
    .goto 1445,39.8,68.9,40,0
    .goto 1445,42.98,68.96,24,0
    .goto 1445,45,68.7,40,0
    .goto 1445,46.3,67.4,40,0
    .goto 1445,47.7,66.7,40,0
    .goto 1445,49.3,69.4,40,0
    .complete -1169,2 >>Recoge |cMC_LOOT_Corazón abrasador|r (Cría abrasadora, Trampedor abrasador)
    .goto 1445,38.7,65.6
    .complete -1166,2 >>Recoge |cMC_LOOT_Grog de Mok'Morokk|r (Grog de Mok'Morokk)
    .goto 1445,44.5,66
    .complete -1166,1 >>Recoge |cMC_LOOT_Barril de tabaco de Mok'Morokk|r (Barril de tabaco Mok'Morokk)
    .goto 1445,46,81.35,40,0
    .goto 1445,47.83,78.5,23,0
    .goto 1445,47.83,81.96,33,0
    .goto 1445,44.36,77.82,22,0
    .complete -98231,1 >>Recoge |cMC_LOOT_Cola de vermis|r (Wyrmtail)
    .goto 1445,44.6,78.2,40,0
    .goto 1445,42.1,77.4,40,0
    .goto 1445,41.8,79.7,40,0
    .goto 1445,42.7,81.9,40,0
    .goto 1445,46.4,83.4,40,0
    .goto 1445,48.3,81,40,0
    .goto 1445,49.8,72.2,40,0
    .goto 1445,51.7,67.8,40,0
    .complete -98205,1 >>Mata |cMC_ENEMY_Trampedor abrasador|r
    .goto 1445,44.9,78.7,40,0
    .goto 1445,46.49,77.3,16,0
    .goto 1445,48.4,78.4,40,0
    .goto 1445,45.96,83.3,38,0
    .goto 1445,42,79.7,40,0
    .goto 1445,41.7,77,40,0
    .goto 1445,42.4,75.2,40,0
    .goto 1445,41.8,70.4,40,0
    .complete -98205,2 >>Mata |cMC_ENEMY_Cría abrasadora|r
    .goto 1445,44.83,75.81,35,0
    .goto 1445,42.3,76,40,0
    .goto 1445,41.7,73.6,40,0
    .goto 1445,41.9,79,40,0
    .goto 1445,44.21,80.84,40,0
    .goto 1445,48.4,80.8,40,0
    .goto 1445,49.7,72.2,40,0
    .goto 1445,51.7,67.8,40,0
    .complete -98215,1 >>Recoge |cMC_LOOT_Escama de dragón oscura mudada|r (Trampedor abrasador)
step
    >>|cffffd100Barroñuela|r
    >>Vuelve a Barroñuela antes de cabalgar al norte.
    .goto 1445,40.91,75.67
    .turnin -98205 >>Entrega Whelps are the Worst! - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .goto 1445,40.91,75.67
    .turnin -98215 >>Entrega Dragon Scales, Post Burnt Tails - |cMC_FRIENDLY_Drazzit Dripvalve|r
    .goto 1445,40.91,75.67
    .turnin -98231 >>Entrega Active Ingredient - |cMC_FRIENDLY_Gizzix Grimegurgle|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Vuelve cabalgando al norte, a Murohelecho.
    .goto 1445,37.07,32.98
    .turnin -1169 >>Entrega Identifica a los cachorros - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,37.07,32.98
    .accept 1170 >>Acepta Los hijos de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .req nivel=38;pre=1169
    .goto 1445,37.27,31.38
    .turnin -1168 >>Entrega El ejército de los dragones negros - |cMC_FRIENDLY_Tharg|r
    .goto 1445,36.19,31.49
    .turnin -1170 >>Entrega Los hijos de Onyxia - |cMC_FRIENDLY_Señor Supremo Mok'Morkk|r
    .goto 1445,36.19,31.49
    .accept 1171 >>Acepta Los hijos de Onyxia - |cMC_FRIENDLY_Señor Supremo Mok'Morkk|r
    .req nivel=38;pre=1170
    .goto 1445,36.19,31.49
    .turnin -1166 >>Entrega Las pertenencias del Señor Supremo Mok'Morokk - |cMC_FRIENDLY_Señor Supremo Mok'Morkk|r
    .goto 1445,37.07,32.98
    .turnin -1171 >>Entrega Los hijos de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,37.07,32.98
    .accept 1172 >>Acepta Los hijos de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .req nivel=38;pre=1171
step
    >>|cffffd100Huevos de Onyxia|r
    >>Los Huevos de Onyxia están en las cuevas de dragones del sureste de {area:511=Wyrmbog}, guardados por los Horrocrustos; destroza cinco.
    .goto 1445,48.38,75.96,8,0
    .goto 1445,48.46,73.62,8,0
    .goto 1445,52.26,83.92,8,0
    .goto 1445,53.56,72.51,8,0
    .goto 1445,56.01,81.9,8,0
    .goto 1445,56.65,75.41,8,0
    .complete -1172,1 >>Interactúa con |cMC_PICK_Huevo de Onyxia|r
step
    .se onquest,1261
    .goto 1445,54.2,64
    .complete -1261,1 >>Recoge |cMC_LOOT_Colgante enjoyado|r (Escarbador Valvafango, Pinzador Valvafango, Tenazario Valvafango)
step
    .se !group
    .se level,<,45.37
    >>|cffffd100Nivel 45.37|r
    >>El desafío de Señor Supremo Mok'Morkk, de vuelta en Murohelecho, requiere un grupo de tres. Si vas solo, mata Exploradores Pirocabello aquí, en el borde norte de {area:511=Wyrmbog}, hasta el nivel 45.37 antes de volver cabalgando al norte, para no tener que bajar otra vez a por ello. O bien, con un grupo, haz en su lugar la mazmorra de {area:978=Zul'Farrak}.
    .goto 1445,37.8,68,40,0
    .goto 1445,40.6,66,40,0
    .goto 1445,44.1,65.2,40,0
    .goto 1445,47.8,66.6,40,0
    .goto 1445,50.7,71.8,40,0
    .goto 1445,47,77.8,40,0
    .goto 1445,44.9,75.1,40,0
    .goto 1445,41.6,73.2,40,0
    .xp 45.37 >>Alcanza el nivel 45 |cff9a9a9a(mata Explorador Pirocabello)|r
step
    >>|cffffd100{area:496=Brackenwall Village}|r
    >>Vuelve cabalgando al norte, a Murohelecho.
    .goto 1445,37.07,32.98
    .turnin -1172 >>Entrega Los hijos de Onyxia - |cMC_FRIENDLY_Draz'Zilb|r
    .goto 1445,35.21,30.55
    .turnin -1261 >>Entrega Las declaraciones de Marg - |cMC_FRIENDLY_Nazeer Picasangre|r
    .goto 1445,35.21,30.55
    .accept 1262 >>Acepta Informa a Zor - |cMC_FRIENDLY_Nazeer Picasangre|r
    .req nivel=30;pre=1261
step
    .se group
    >>|cffffd100Desafiar al Señor Supremo Mok'Morokk|r
    .goto 1445,36.19,31.49
    .accept 1173 >>Acepta Desafiar al Señor Supremo Mok'Morokk - |cMC_FRIENDLY_Señor Supremo Mok'Morkk|r
    .req nivel=38;pre=1172
    .complete -1173 >>Completa Desafiar al Señor Supremo Mok'Morokk
    .goto 1445,37.07,32.98
    .turnin -1173 >>Entrega Desafiar al Señor Supremo Mok'Morokk - |cMC_FRIENDLY_Draz'Zilb|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/40-50/04-tanaris
#levels 47-49
#name 47-49 {zone:1446=Tanaris} & {zone:1427=Searing Gorge}
#group Magrão Community
#next P:horde/40-50/05-the-hinterlands

step
    .se zone,15
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step
    .se !zone,15
    .se !zone,440
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>El vuelo aterriza junto a Tran'rek. Toma las misiones del pueblo antes de cabalgar al oeste hasta {area:979=Sandsorrow Watch}.
    .goto 1446,51.5,26.73
    .accept 3362 >>Acepta El Valle Cardizal - |cMC_FRIENDLY_Tran'rek|r |cff9a9a9a(Tran'rek, junto al maestro de jinetes del viento)|r
    .req nivel=45
    .goto 1446,52.74,27.44
    .accept 5863 >>Acepta El Territorio Machacaduna - |cMC_FRIENDLY_Andi Lynn|r
    .req nivel=44
    .goto 1446,52.31,28.36
    .turnin -243 >>Entrega In situ - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,52.31,28.36
    .accept 379 >>Acepta Aplacar esa sed - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .req nivel=38;pre=243
    .goto 1446,52.43,27.92
    .home 976 >>Fija tu Piedra de hogar: {area:976=Gadgetzan}
    .goto 1446,51.74,28.61
    .accept 2605 >>Acepta El goblin sediento - |cMC_FRIENDLY_Marin Tragonublo|r
    .req nivel=44
step
    .se !onquest,992
    .se !turnedin,992
    >>|cffffd100Perito jefe Picoflojo|r
    >>Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen.
    .goto 1446,50.18,27.49
    .accept 992 >>Acepta Un estudio de agua de Gadgetzan - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .req nivel=38
step
    >>|cffffd100{zone:1446=Tanaris}|r
    .goto 1446,39,29,20
step
    >>|cffffd100{area:979=Sandsorrow Watch}|r
    >>Al oeste de Gadgetzan, usa la Pipeta de muestras abierta junto a la charca del campamento trol.
    .goto 1446,39,29.2
    .complete -992,1 >>Usa |cMC_LOOT_Pipeta de muestras abierta|r
    .use 8584
    .goto 1446,39,29.2
    .complete -992,1 >>Recoge |cMC_LOOT_Pipeta de muestras cerrada|r (Abrevadero de Vigía Penas de Arena)
step
    >>|cffffd100Perito jefe Picoflojo|r
    >>De vuelta al este, con Fizzledowser, en el lado oeste de {area:976=Gadgetzan}; Marvon Buscarroblones está al sur desde ahí.
    .goto 1446,50.18,27.49
    .turnin -992 >>Entrega Un estudio de agua de Gadgetzan - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .goto 1446,50.18,27.49
    .accept 82 >>Acepta Investigación en la Guarida Ponzoñosa - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .req nivel=39;pre=992
step
    >>|cffffd100Marvon Buscarroblones|r
    >>Ve al oeste por el camino del sur; Marvon Buscarroblones acampa junto a las ruinas de {area:1938=Broken Pillar}. Ponte su Detector de Gahz'rilo: muestra los adornos enterrados, aquí y alrededor de {area:983=Dunemaul Compound}.
    .goto 1446,52.65,45.87
    .accept 3161 >>Acepta Gahz'rilo - |cMC_FRIENDLY_Marvon Buscarroblones|r
    .req nivel=43
step
    >>|cffffd100Adornos de Gahz'rilo|r
    .goto 1446,52.3,45.3
    .complete -3161,1 >>Recoge |cMC_LOOT_Adorno de Gahz'rilo|r (Gahz'rilo)
step
    >>|cffffd100{area:982=The Noxious Lair}|r
    >>Al oeste, los insectos Centipaar pululan alrededor de sus colmenas; cualquiera suelta las piezas. Cuidado: los Enjambristas Centipaar lanzan Enjambre silítido dentro y fuera de combate, lo que atrae pequeños añadidos que te interrumpen. Los Atracadunas son de nivel 49-50: ve a por los Obreros y los Tuneleros.
    .goto 1446,35.2,43.1,40,0
    .goto 1446,35.6,44.8,15,0
    .goto 1446,33.7,42.1,40,0
    .goto 1446,34.6,45.4,19,0
    .goto 1446,36.1,39.5,15,0
    .goto 1446,34.3,40,40,0
    .goto 1446,33.2,45,20,0
    .goto 1446,34,46.6,37,0
    .complete -82,1 >>Recoge |cMC_LOOT_Trozos de insecto centipaar|r (Trabajador Centipaar, Tunelador Centipaar, Atracador Centipaar)
step
    >>|cffffd100El Territorio Machacaduna|r
    .goto 1446,38.8,52.2,40,0
    .goto 1446,40.6,51.4,40,0
    .goto 1446,40.3,54.3,40,0
    .goto 1446,40.7,57.3,40,0
    .goto 1446,42.7,55.4,40,0
    .goto 1446,42.4,53.1,40,0
    .goto 1446,37.9,57.6,40,0
    .goto 1446,41,71.2,40,0
    .complete -5863,1 >>Mata |cMC_ENEMY_Tosco Machacaduna|r
    .goto 1446,39.9,51.2,40,0
    .goto 1446,38.6,53,40,0
    .goto 1446,40.3,54.2,40,0
    .goto 1446,42.2,53.3,40,0
    .goto 1446,40.6,57.2,40,0
    .goto 1446,38.2,57.3,40,0
    .goto 1446,38.1,59.4,40,0
    .goto 1446,45.9,65.5,40,0
    .complete -5863,2 >>Mata |cMC_ENEMY_Déspota Machacaduna|r
    .goto 1446,41.5,57.8
    .complete -5863,3 >>Mata |cMC_ENEMY_Gor'marok el Devastador|r |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100El Valle Cardizal: mata estos al encontrarlos|r
    .goto 1446,29.2,66.1,40,0
    .goto 1446,28.57,64.02,30,0
    .goto 1446,30.7,67.3,15,0
    .goto 1446,27.9,68.5,37,0
    .complete -2605,1 >>Recoge |cMC_LOOT_Glándula cargada de rocío|r (Colector de rocío Cardizal)
step
    >>|cffffd100Tooga|r
    >>Tooga, una tortuguita, deambula por el borde oeste de El Valle Cardizal entre varios puntos: la flecha va de uno a otro hasta que la encuentres. Deja en paz a los Cardos (48-50).
    .goto 1446,28.59,67.38
    .accept 1560 >>Acepta La misión de Tooga - |cMC_FRIENDLY_Tooga|r
    .req nivel=40
step
    >>|cffffd100Escolta de Tooga|r
    >>Acompaña a Tooga todo el camino hasta su esposa Thorta en {area:977=Steamwheedle Port}, al noreste cruzando el desierto: quédate cerca, ve despacio por él y rechaza lo que le ataque. No montes ni uses la piedra de hogar fuera de su alcance. Yeh'kinya también está en el puerto.
    .goto 1446,66.58,25.67
    .complete -1560 >>Completa La misión de Tooga
step
    >>|cffffd100{area:977=Steamwheedle Port}|r
    .goto 1446,66.48,25.73
    .turnin -1560 >>Entrega La misión de Tooga - |cMC_FRIENDLY_Thorta|r
step
    .se complete,3520
    >>|cffffd100Yeh'kinya|r
    .goto 1446,66.91,22.36
    .turnin -3520 >>Entrega Los espíritus de los estriadores - |cMC_FRIENDLY_Yeh'kinya|r
step
    >>|cffffd100Aplacar esa sed|r
    >>Cuidado: los hechiceros de las sombras (nivel 42-43) invocan a un abisario fuera de combate y atacan con Inmolar y {spell:686=Shadow Bolt}. Los pícaros pueden desarmarte, los rufianes se mueven en Sigilo, y los asesinos usan Ejecutar cuando estás al 20% de vida o menos.
    .goto 1446,60,23.4
    .complete -379,1 >>Recoge |cMC_LOOT_Faltriquera de agua de Deambulador|r (Ladrón Deambulador, Bandido Deambulador)
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -379 >>Entrega Aplacar esa sed - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    >>Guarda la Fuente de energía modelo 4711-FTZ que te dio Bilgewhizzle: inicia Recogida de muestras en Tanaris, con un temporizador de dos horas, así que úsala al volver al norte desde la colmena de Patagolpe.
step
    .se complete,5863
    >>|cffffd100Andi Lynn|r
    .goto 1446,52.74,27.44
    .turnin -5863 >>Entrega El Territorio Machacaduna - |cMC_FRIENDLY_Andi Lynn|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,51.74,28.61
    .turnin -2605 >>Entrega El goblin sediento - |cMC_FRIENDLY_Marin Tragonublo|r
    .goto 1446,51.74,28.61
    .accept 2606 >>Acepta Un buen sabor - |cMC_FRIENDLY_Marin Tragonublo|r
    .req nivel=44;pre=2605
    .goto 1446,51.02,26.91
    .turnin -2606 >>Entrega Un buen sabor - |cMC_FRIENDLY_Roxio|r
    .goto 1446,51.02,26.91
    .accept 2641 >>Acepta El ingrediente secreto de Roxio - |cMC_FRIENDLY_Roxio|r |cff9a9a9a(el Tragano violeta crece en {zone:1425=Hinterlands}, hacia el nivel 48)|r
    .req nivel=44;pre=2606
    .goto 1446,50.88,26.96
    .turnin -82 >>Entrega Investigación en la Guarida Ponzoñosa - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .goto 1446,50.18,27.49
    .accept 10 >>Acepta La redención de Patagolpe - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .req nivel=39;pre=82
step
    >>|cffffd100Marvon Buscarroblones|r
    .goto 1446,52.65,45.87
    .turnin -3161 >>Entrega Gahz'rilo - |cMC_FRIENDLY_Marvon Buscarroblones|r
step
    >>|cffffd100Equipo de análisis de Patagolpe|r
    >>Más al sur, el equipo del aperador junior Scrimshank está en la entrada de una colmena Centipaar. Cuidado: un bicho guarda el equipo. Muchos bichos patrullan los túneles, algunos de nivel 50, así que las peleas a menudo arrastran refuerzos extra.
    .goto 1446,56,71.2
    .complete -10,1 >>Recoge |cMC_LOOT_Equipo de análisis de Patagolpe|r (Equipo de análisis de Scrimshank) |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100OOX-17/TN|r
    >>Solo con el localizador de emergencia: OOX-17/TN está al sureste de la colmena de Patagolpe. Escóltalo al norte hasta {area:977=Steamwheedle Port}; su recompensa te espera con Oglethorpe Obnoticus en {area:35=Booty Bay}. Cuidado: la escolta tiene dos emboscadas. Tres escórpidos de nivel 47 atacan cerca del inicio. Cerca del final, junto a la playa, atacan tres humanos Vagayermo: un mago y dos asesinos, de nivel 44 más o menos.
    .goto 1446,60.16,64.66
    .turnin -351 >>Entrega ¡Encontrar a OOX-17/TN! - |cMC_FRIENDLY_Robot mensajero OOX-17/TN|r
    .req pronta=1
step
    >>|cffffd100Recogida de muestras en Tanaris|r
    >>De vuelta al norte, justo al sur de {area:976=Gadgetzan}, usa Fuente de poder modelo 4711-FTZ ahora: empieza el temporizador de dos horas. Las hienas Zarpampolla (Hiena Llagapata), los basiliscos Pielvidrio (Basilisco Cristaldermo) y los cazadores escórpidos (Cazador escórpido) comparten las dunas de aquí. Cada uno puede soltar una muestra sin probar: úsala y o pasa como aceptable o se pierde. Sigue matando hasta tener ocho de cada.
    .accept 654 >>Acepta Recogida de muestras en Tanaris |cff9a9a9a(Usa la Fuente de poder modelo 4711-FTZ)|r
    .req nivel=38;pre=379;item=8524
    .goto 1446,52.6,32.2
    .complete -654,2 >>Recoge |cMC_LOOT_Muestra de hiena aceptable|r
    .goto 1446,51.73,36.65,40,0
    .goto 1446,53.55,39.9,37,0
    .complete -654,1 >>Recoge |cMC_LOOT_Muestra de basilisco aceptable|r
    .goto 1446,49.86,34.47,37,0
    .goto 1446,47.4,40.17,40,0
    .complete -654,3 >>Recoge |cMC_LOOT_Muestra de escórpido aceptable|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.31,28.36
    .turnin -654 >>Entrega Recogida de muestras en Tanaris - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r
    .goto 1446,52.31,28.36
    .accept 864 >>Acepta Regresa junto a la boticaria Zinge - |cMC_FRIENDLY_Ingeniero jefe Pasaquillas|r |cff9a9a9a(para Boticaria Zinge en {zone:1458=Undercity}, sobre el nivel 52)|r
    .req nivel=38;pre=654
    .goto 1446,50.18,27.49
    .turnin -10 >>Entrega La redención de Patagolpe - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .goto 1446,50.18,27.49
    .accept 110 >>Acepta Análisis de trozos de insecto - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .req nivel=39;pre=10
    .goto 1446,50.88,26.96
    .turnin -110 >>Entrega Análisis de trozos de insecto - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .accept 113 >>Acepta Análisis de trozos de insecto - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .req nivel=39;pre=110
    .goto 1446,50.18,27.49
    .turnin -113 >>Entrega Análisis de trozos de insecto - |cMC_FRIENDLY_Perito jefe Picoflojo|r
    .goto 1446,50.18,27.49
    .accept 32 >>Acepta La sublevación de los silítidos - |cMC_FRIENDLY_Perito jefe Picoflojo|r |cff9a9a9a(para Zilzibin Tambor Sabio en {zone:1454=Orgrimmar}, hacia el nivel 50)|r
    .req nivel=39;pre=113
step
    >>|cffffd100Barco a {area:16727=Powderfuse Port}|r
    .goto 1446,67.6,23.1,20
step
    >>|cffffd100Hacia {zone:1427=Searing Gorge}|r
    .goto 1427,76.6,56.7,20
step
    >>|cffffd100{zone:1427=Searing Gorge}|r
    .goto 1427,65.6,62.2,20
step
    >>|cffffd100{area:247=Grimesilt Dig Site}|r
    .goto 1427,65.68,62.08
    .accept 4449 >>Acepta Atrapado - |cMC_FRIENDLY_Banco de madera|r |cff9a9a9a(el Banco de madera)|r
    .req nivel=43
    .goto 1427,62.86,60.81,32,0
    .goto 1427,69.37,34.02,25,0
    .complete -4449,1 >>Mata |cMC_ENEMY_Geólogo Hierro Negro|r
    .goto 1427,62.54,60.7,27,0
    .goto 1427,64.06,50.91,15,0
    .goto 1427,66,45.1,40,0
    .goto 1427,69.1,33.4,40,0
    .goto 1427,47.2,43.7,40,0
    .goto 1427,40.8,42.7,40,0
    .goto 1427,35.6,42,40,0
    .goto 1427,37,31.6,40,0
    .complete -4449,2 >>Recoge |cMC_LOOT_Paño de seda|r (Geólogo Hierro Negro, Acerador Hierro Negro, Vigilante Hierro Negro)
    .goto 1427,65.4,61.95
    .turnin -4449 >>Entrega Atrapado - |cMC_FRIENDLY_Banco de madera|r
step
    >>|cffffd100{zone:1427=Searing Gorge}|r
    .goto 1427,37.7,26.5,20
step
    >>|cffffd100{area:1446=Thorium Point}|r
    >>Cabalga al noroeste cruzando la garganta; {area:1446=Thorium Point} es el campamento con andamios del noroeste.
    .goto 1427,34.94,30.53
    .fp Thorium Point,75 >>Aprende la ruta de vuelo: {area:1446=Thorium Point}
    .goto 1427,37.51,26.77
    .accept 7728 >>Acepta OBJETOS ROBADOS: Tobera y espejo espía - |cMC_FRIENDLY_Se busca/Desaparecido/Objetos perdidos|r |cff9a9a9a(El tablón Se busca/Desaparecido/Objetos perdidos)|r
    .req nivel=45
    .goto 1427,37.51,26.77
    .accept 7729 >>Acepta OPORTUNIDAD LABORAL: Acabar con la competencia - |cMC_FRIENDLY_Se busca/Desaparecido/Objetos perdidos|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7723 >>Acepta ¡Malditos dedos gordos! - |cMC_FRIENDLY_Hansel Manospesadas|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7724 >>Acepta Amenaza abrasadora - |cMC_FRIENDLY_Hansel Manospesadas|r
    .req nivel=45
    .goto 1427,38.33,27.69
    .accept 7727 >>Acepta ¿Incendosaurio? Loqueseasaurio más bien - |cMC_FRIENDLY_Hansel Manospesadas|r
    .req nivel=45
    .goto 1427,38.58,28.26
    .accept 7722 >>Acepta La receta del fluido ardiente - |cMC_FRIENDLY_Maestro herrero Cremación|r
    .req nivel=45
step
    >>|cffffd100los esclavistas y gólems de {area:246=The Cauldron}|r
    >>Cabalga al sur desde {area:1446=Thorium Point} hacia La Caldera: los Capataces y Esclavistas Hierro Negro arrean a los esclavos por los caminos, y los Gólems de guerra pesados patrullan el fondo bajo Kalaran Espada del Viento. Cuidado: los gólems más grandes son de nivel 49: atráelos de uno en uno.
    .goto 1427,38,32,15,0
    .goto 1427,37.5,39.6,15,0
    .goto 1427,43.4,33.4,40,0
    .goto 1427,43.3,28.2,15,0
    .goto 1427,39.8,44.5,30,0
    .goto 1427,44.9,39.7,40,0
    .goto 1427,34.8,45.4,40,0
    .goto 1427,49.2,39.6,15,0
    .complete -7729,1 >>Mata |cMC_ENEMY_Capataz Hierro Negro|r
    .goto 1427,42.4,31.4,40,0
    .goto 1427,45.3,26.1,40,0
    .goto 1427,39.4,41.2,40,0
    .goto 1427,40.9,52.9,40,0
    .goto 1427,35.3,58.5,40,0
    .goto 1427,47.7,46.9,40,0
    .goto 1427,58.1,42,40,0
    .complete -7729,2 >>Mata |cMC_ENEMY_Esclavista Hierro Negro|r
    .goto 1427,43.1,42,40,0
    .goto 1427,48.3,38.7,40,0
    .goto 1427,41.78,54.76,24,0
    .goto 1427,35.4,47.8,40,0
    .goto 1427,33.9,43.4,40,0
    .goto 1427,45.9,55.7,15,0
    .goto 1427,51.7,59.3,15,0
    .goto 1427,43.2,63.6,37,0
    .complete -7723,1 >>Mata |cMC_ENEMY_Gólem de guerra pesado|r
step
    >>|cffffd100Kalaran Espada del Viento|r
    >>Kalaran Espada del Viento está solo al sur de {area:1446=Thorium Point}, al borde de La Caldera. Escucha su historia.
    .goto 1427,39.13,38.99
    .accept 3441 >>Acepta Castigo divino - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40
step
    >>|cffffd100Castigo divino|r
    .goto 1427,39.1,39
    .complete -3441,1 >>Habla con |cMC_FRIENDLY_Kalaran Espada del Viento|r
step
    >>|cffffd100Kalaran Espada del Viento|r
    .goto 1427,39.13,38.99
    .turnin -3441 >>Entrega Castigo divino - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .goto 1427,39.13,38.99
    .accept 3442 >>Acepta La llama pura - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3441
step
    >>|cffffd100{zone:1427=Searing Gorge}: mata a estos según te los encuentres|r
    >>Los Gólems de guerra pesados patrullan La Caldera bajo Kalaran Espada del Viento y sueltan el aceite; los Elementales de magma y los Elementales llameantes que vagan entre ellos sueltan los corazones. Los Capataces y Esclavistas Hierro Negro arrean a los esclavos por los caminos; un Esclavista puede soltar la Llave del excusado de Grimesilt: guárdala. Las Lavarañas superiores recorren las mesetas y las charcas de lava del suroeste de la garganta.
    .goto 1427,41.6,37.7,40,0
    .goto 1427,50.6,38,40,0
    .goto 1427,52.6,47.8,40,0
    .goto 1427,54.3,54.4,40,0
    .goto 1427,51.81,63.62,29,0
    .goto 1427,46.2,61.8,40,0
    .goto 1427,40.2,57.09,26,0
    .goto 1427,47.7,49.6,40,0
    .complete -3442,1 >>Recoge |cMC_LOOT_Corazón de llama|r (Elemental llameante, Elemental de magma, Elemental inferno)
    .goto 1427,44.6,40.3,40,0
    .goto 1427,37.3,42.3,40,0
    .goto 1427,38.3,48,40,0
    .goto 1427,33.8,48.6,40,0
    .goto 1427,32.5,45.9,40,0
    .goto 1427,24.3,53.9,40,0
    .goto 1427,30.3,62.1,40,0
    .goto 1427,36.4,61.1,40,0
    .complete -3442,2 >>Recoge |cMC_LOOT_Aceite gólem|r (Elemental de magma, Golen de guerra templado, Gólem de guerra pesado)
    .goto 1427,37.13,34.78,24,0
    .goto 1427,31.6,40.3,40,0
    .goto 1427,28.5,44,40,0
    .goto 1427,27.1,50,40,0
    .goto 1427,28.9,55.9,40,0
    .goto 1427,30.2,61.9,40,0
    .goto 1427,30.9,69.4,40,0
    .goto 1427,27,68,40,0
    .complete -7724,1 >>Mata |cMC_ENEMY_Lavaraña superior|r
    .goto 1427,45.4,23.2,40,0
    .goto 1427,49.5,25.3,30,0
    .goto 1427,50.8,31.9,40,0
    .goto 1427,50.8,38.2,24,0
    .complete -7727,1 >>Mata |cMC_ENEMY_Incendosaurio|r |cff9a9a9a(Bajo tierra)|r
    .goto 1427,40.45,35.57,8,0
    .goto 1427,40.55,35.91,8,0
    .complete -7722,1 >>Recoge |cMC_LOOT_Diseños secretos: flujo ígneo|r (Planes secretos: fluido ardiente) |cff9a9a9a(Bajo tierra: los planos, en la cornisa superior de {area:1443=The Slag Pit})|r
step
    >>|cffffd100Kalaran Espada del Viento|r
    .goto 1427,38.93,38.71
    .turnin -3442 >>Entrega La llama pura - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .goto 1427,38.93,38.71
    .accept 3443 >>Acepta Forjar el mango - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3442
step
    >>|cffffd100{area:1446=Thorium Point}|r
    >>Cabalga de vuelta al norte hasta {area:1446=Thorium Point}, justo pasado Kalaran Espada del Viento.
    .goto 1427,38.76,27.65
    .turnin -7729 >>Entrega OPORTUNIDAD LABORAL: Acabar con la competencia - |cMC_FRIENDLY_Capataz Scrange|r
    .goto 1427,38.8,27.78
    .turnin -7727 >>Entrega ¿Incendosaurio? Loqueseasaurio más bien - |cMC_FRIENDLY_Hansel Manospesadas|r
    .goto 1427,38.8,27.78
    .turnin -7724 >>Entrega Amenaza abrasadora - |cMC_FRIENDLY_Hansel Manospesadas|r
    .goto 1427,38.8,27.78
    .turnin -7723 >>Entrega ¡Malditos dedos gordos! - |cMC_FRIENDLY_Hansel Manospesadas|r
    .goto 1427,38.58,28.26
    .turnin -7722 >>Entrega La receta del fluido ardiente - |cMC_FRIENDLY_Maestro herrero Cremación|r
step
    >>|cffffd100Los hornos de los Vapoherreros|r
    >>Los Vapoherreros Hierro Negro trabajan en los hornos del centro de La Caldera; la mitad lleva una Daga bañada en torio y uno de cada diez la Tobera de herrería. Los esclavos, Esclavistas y Capataces también llevan dagas.
    .goto 1427,40.2,23.6,40,0
    .goto 1427,44.8,24.4,40,0
    .goto 1427,45.9,28.8,40,0
    .goto 1427,44.1,38.6,40,0
    .goto 1427,48.4,42.3,40,0
    .goto 1427,40.3,43.6,40,0
    .goto 1427,39,38.1,40,0
    .goto 1427,37.8,31.7,40,0
    .complete -3443,1 >>Recoge |cMC_LOOT_Daga bañada en torio|r (Trabajador esclavo, Secuestrador Hierro Negro, Capataz Hierro Negro)
    .goto 1427,39.1,49.7,34,0
    .goto 1427,43,51.7,15,0
    .complete -7728,1 >>Recoge |cMC_LOOT_Tobera de herrería|r (Vapoherrero Hierro Negro)
step
    >>|cffffd100Kalaran Espada del Viento|r
    .goto 1427,38.97,39.29
    .turnin -3443 >>Entrega Forjar el mango - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .goto 1427,38.97,39.29
    .accept 3452 >>Acepta El soporte para la llama - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3443
    >>Su siguiente encargo pide el Símbolo de Ragnaros de fieles élite: déjalo.
step
    >>|cffffd100Vigías Hierro Negro|r
    >>Los Vigías Hierro Negro vigilan las crestas alrededor de las torres de guardia al sur de La Caldera; uno de cada diez, más o menos, lleva el Telescopio de vigía.
    .goto 1427,32.64,55.09,31,0
    .goto 1427,36.97,61.03,25,0
    .goto 1427,44.16,62.33,33,0
    .goto 1427,52.55,58.39,29,0
    .complete -7728,2 >>Recoge |cMC_LOOT_Telescopio de vigía|r (Vigía Hierro Negro)
step
    >>|cffffd100La llave de la libertad|r
    >>Solo con la Llave del excusado de Grimesilt: vuelve al este hasta el Banco de madera de la excavación.
    .goto 1427,65.29,62.24
    .turnin -4451 >>Entrega La llave de la libertad - |cMC_FRIENDLY_Banco de madera|r
    .req pronta=1
step
    >>|cffffd100{area:1446=Thorium Point}|r
    .goto 1427,38.76,27.65
    .turnin -7728 >>Entrega OBJETOS ROBADOS: Tobera y espejo espía - |cMC_FRIENDLY_Capataz Scrange|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/40-50/05-the-hinterlands
#levels 49-50
#name 49-50 {zone:1425=The Hinterlands} & {zone:1435=Swamp of Sorrows}
#group Magrão Community
#next P:horde/40-50/06-azshara

step
    >>|cffffd100Vuela a {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Vuela a {area:272=Tarren Mill}
step
    >>|cffffd100{zone:1425=The Hinterlands}|r
    .goto 1425,26.7,48.6,20
step
    >>|cffffd100Campamento de Gilveradin Cazasol|r
    >>Ve al noreste desde {area:272=Tarren Mill} hasta {zone:1425=The Hinterlands} y sigue el camino hacia el este; Gilveradin Cazasol acampa en la colina al sur de {area:350=Quel'Danil Lodge} de los elfos.
    .goto 1425,26.63,48.45
    .turnin -650 >>Entrega Recupera el calimocho - |cMC_FRIENDLY_Gilveradin Cazasol|r
    .goto 1425,26.63,48.45
    .accept 77 >>Acepta Una situación peliaguda - |cMC_FRIENDLY_Gilveradin Cazasol|r
    .req nivel=42;pre=650
step
    >>|cffffd100Vallealto|r
    >>Los elfos de Vallealto acampan alrededor de {area:350=Quel'Danil Lodge}. Quema el informe, las notas y los archivos de sus campamentos. Rin'ji está preso dentro del refugio: sácalo de allí y rechaza la emboscada por el camino. Cuidado: grupos de unos tres elfos emboscan la escolta, normalmente dos veces.
    .goto 1425,30.63,47.03
    .accept 2742 >>Acepta ¡Capturaron a Rin'ji! - |cMC_FRIENDLY_Rin'ji|r
    .req nivel=42
    .complete -2742 >>Completa ¡Capturaron a Rin'ji!
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    >>Sigue los caminos hacia el este a través de {zone:1425=The Hinterlands} hasta el poblado trol de la costa este.
    .goto 1425,77.24,79.92
    .accept 7839 >>Acepta Los vándalos de Vilrama - |cMC_FRIENDLY_Herrero Esco|r
    .req nivel=44
    .goto 1425,78.01,81.39
    .home 3317 >>Fija tu Piedra de hogar: {area:3317=Revantusk Village}
    .goto 1425,78.01,81.39
    .accept 7840 >>Acepta Lard perdió su comida - |cMC_FRIENDLY_Lard|r
    .req nivel=44
    .goto 1425,81.61,81.89
    .fp Revantusk Village,76 >>Aprende la ruta de vuelo: {area:3317=Revantusk Village}
    .goto 1425,80.44,81.55
    .accept 7815 >>Acepta Los quijafortes - |cMC_FRIENDLY_Katoom el Pescador|r
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7830 >>Acepta Vengar a los Caídos - |cMC_FRIENDLY_Cazador Markhor|r
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7829 >>Acepta Cazar a los salvajes - |cMC_FRIENDLY_Cazador Markhor|r
    .req nivel=44
    .goto 1425,79.06,79.62
    .accept 7828 >>Acepta Acechar a los acechadores - |cMC_FRIENDLY_Cazador Markhor|r
    .req nivel=44
    .goto 1425,79.24,79.12
    .accept 7841 >>Acepta Un mensaje para los Martillo Salvaje - |cMC_FRIENDLY_Otho Moji'ko|r
    .req nivel=44
    .goto 1425,78.74,78.39
    .accept 7844 >>Acepta Unos primos caníbales - |cMC_FRIENDLY_Místico Yayo'jin|r
    .req nivel=44
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,80.26,81.3
    .accept 7816 >>Acepta Gammerita - |cMC_FRIENDLY_Katoom el Pescador|r
    .req nivel=44
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,79.06,79.62
    .accept 7849 >>Acepta Una separación angustiosa - |cMC_FRIENDLY_Cazador Markhor|r
    .req nivel=46
    .goto 1425,78.11,81.21
    .accept 7845 >>Acepta El secuestro del anciano Cuernorroto - |cMC_FRIENDLY_Primigenia Cuernorroto|r
    .req nivel=46
    .goto 1425,78.11,81.21
    .accept 7850 >>Acepta Vasijas oscuras - |cMC_FRIENDLY_Primigenia Cuernorroto|r
    .req nivel=46
step
    >>|cffffd100{area:307=The Overlook Cliffs}: mátalos según te los encuentres|r
    >>Las tortugas grandes se arrastran por las playas al norte del poblado, y las botellas de oporto de Whiskey el Delgado están en las mismas playas, desde el poblado hasta {area:307=The Overlook Cliffs}: recógelas sobre la marcha. Un quijaforte puede soltar, rara vez, la baliza de socorro de OOX-09/HL: guárdala. Cuidado: los Quijafortes Aguasalada más grandes son de nivel 50: atráelos de uno en uno.
    .goto 1425,76.8,85.2,40,0
    .goto 1425,80.6,77.3,40,0
    .goto 1425,80.7,69.4,40,0
    .goto 1425,79.8,65.8,40,0
    .goto 1425,77.5,64.9,40,0
    .goto 1425,77.8,69.3,40,0
    .goto 1425,75.1,70.1,40,0
    .goto 1425,78.7,60.8,40,0
    .complete -7815,1 >>Mata |cMC_ENEMY_Quijaforte Aguasalada|r
step
    .se group
    >>|cffffd100{area:307=The Overlook Cliffs}: mátalos según te los encuentres|r
    >>Son enemigos élite: se recomienda ir en grupo, busca a gente con quien hacerlo. Gammerita es élite de nivel 48: la mayoría de las clases puede con ella en solitario a nivel 50, pero quizá necesites ayuda. Sáltatela si vas solo: la ruta te hace recuperar la experiencia matando. Gammerita recorre la orilla bajo {area:307=The Overlook Cliffs}, desde la flecha hacia el sur hasta 75,66 aprox.
    .goto 1425,80.4,58.2
    .complete -7816,1 >>Recoge |cMC_LOOT_Cebo más preciado de Katoom|r (Gammerita)
step
    >>|cffffd100El secreto de Rin'ji|r
    >>El secreto está en {area:307=The Overlook Cliffs}, sobre la playa.
    .goto 1425,86.24,59.1
    .turnin -2742 >>Entrega ¡Capturaron a Rin'ji! - |cMC_FRIENDLY_El secreto de Rin'ji|r
    .goto 1425,86.24,59.1
    .accept 2782 >>Acepta El secreto de Rin'ji - |cMC_FRIENDLY_El secreto de Rin'ji|r |cff9a9a9a(para Oran Contorpiente en {zone:1458=Undercity}, hacia el nivel 50)|r
    .req nivel=42;pre=2742
step
    >>|cffffd100El almuerzo de Lard|r
    >>Al norte por la costa, la cesta de merienda de Lard está en el islote; la vigila un Secuestrador Vilrama.
    .goto 1425,84.5,41.2
    .complete -7840,1 >>Recoge |cMC_LOOT_Almuerzo de Lard|r (Secuestrador Vilrama)
step
    .se onquest,626
    >>|cffffd100El enigma de Cortello|r
    .goto 1425,80.76,46.76
    .turnin -626 >>Entrega El enigma de Cortello - |cMC_FRIENDLY_El tesoro de Cortello|r
step
    >>|cffffd100{area:1917=Shaol'watha}: mátalos según te los encuentres|r
    .goto 1425,78.1,52.2,40,0
    .goto 1425,75.02,53.97,15,0
    .goto 1425,73.1,52,40,0
    .goto 1425,75.6,48.7,40,0
    .goto 1425,73.22,57.16,40,0
    .goto 1425,71.8,57.3,40,0
    .goto 1425,71.7,62.3,40,0
    .goto 1425,67.4,59.6,40,0
    .complete -7828,1 >>Mata |cMC_ENEMY_Acechador melenargenta|r
    .goto 1425,53.28,38.83,8,0
    .goto 1425,57.4,42.46,8,0
    .goto 1425,66.32,44.79,8,0
    .goto 1425,70.99,48.55,8,0
    .goto 1425,72.54,53.01,8,0
    .complete -7839,1 >>Recoge |cMC_LOOT_Herramientas perdidas de Esco|r (Las herramientas perdidas de Esco)
    .goto 1425,71.1,47.8,40,0
    .goto 1425,66.3,44.1,40,0
    .goto 1425,52.98,39.77,40,0
    .goto 1425,50.1,64.9,40,0
    .goto 1425,45.7,63.6,40,0
    .goto 1425,44.9,67.6,40,0
    .goto 1425,47,69.8,40,0
    .complete -7844,1 >>Mata |cMC_ENEMY_Arrancacabelleras Vilrama|r
    .goto 1425,70.93,48.3,19,0
    .goto 1425,66.04,44.57,17,0
    .goto 1425,53.1,38.9,18,0
    .goto 1425,49.2,63.7,40,0
    .goto 1425,47.5,65.5,40,0
    .goto 1425,47.1,67.6,40,0
    .goto 1425,48.7,68.2,40,0
    .goto 1425,45.3,66.8,40,0
    .complete -7844,2 >>Mata |cMC_ENEMY_Veritas Vilrama|r
    .goto 1425,71.2,49.8,40,0
    .goto 1425,65,44.7,40,0
    .goto 1425,63.9,47.4,40,0
    .goto 1425,61.5,47.4,40,0
    .goto 1425,63.43,51.95,15,0
    .goto 1425,60.5,54.2,40,0
    .goto 1425,66,57.4,40,0
    .goto 1425,66.6,68.4,40,0
    .complete -7830,1 >>Recoge |cMC_LOOT_Penacho de Señor del Cielo|r (Señor del Cielo Picovaja)
    .goto 1425,63.3,50.6,40,0
    .goto 1425,63.5,47.1,40,0
    .goto 1425,61.6,46.4,40,0
    .goto 1425,62.1,42.6,40,0
    .goto 1425,58.8,48.9,40,0
    .goto 1425,58.8,53.1,40,0
    .goto 1425,61.6,55.3,40,0
    .goto 1425,64.6,53.9,40,0
    .complete -7829,1 >>Mata |cMC_ENEMY_Lechubestia salvaje|r
step
    >>|cffffd100{area:351=Skulk Rock}|r
    >>Las cajas de Calimocho dulce de las Tierras del Interior están alrededor del campamento abandonado de la Horda en {area:351=Skulk Rock}, entre los mocos.
    .goto 1425,45.44,41.03,8,0
    .goto 1425,45.61,41.34,8,0
    .goto 1425,45.79,38.48,8,0
    .goto 1425,45.88,38.19,8,0
    .goto 1425,47.04,40.31,8,0
    .goto 1425,47.29,37.75,8,0
    .goto 1425,47.48,37.99,8,0
    .goto 1425,56.43,44.02,8,0
    .complete -77,1 >>Recoge |cMC_LOOT_Calimocho dulce de las Tierras del Interior|r (Cajón de provisiones de la Horda)
step
    >>|cffffd100Lechúcico muisek|r
    .goto 1425,62.6,41.8,40,0
    .goto 1425,65.8,50,40,0
    .goto 1425,71.2,49.8,40,0
    .goto 1425,62.1,56.4,40,0
    .goto 1425,54.6,51.6,40,0
    .goto 1425,52.6,40,40,0
    .goto 1425,45.1,51.8,40,0
    .goto 1425,25.8,47.9,40,0
    .collect 4589,10 >>Recoge |cMC_LOOT_Pluma elegante larga|r (10)
step
    >>|cffffd100{area:355=The Altar of Zul}: mátalos según te los encuentres|r
    >>Al suroeste del lago, los adivinos Vilrama ocupan {area:355=The Altar of Zul}, el templo trol al sur de las colinas centrales. Qiaga y Morta'gya el Vigilante (élite, 50) están en la cima: mata a los adivinos de los escalones inferiores. Al suroeste, los Aulladores Crinpladas recorren las colinas al este de los poblados Secacorteza.
    .goto 1425,66.3,44.1,40,0
    .goto 1425,71.1,47.8,40,0
    .goto 1425,52.98,39.77,40,0
    .goto 1425,50.1,64.9,40,0
    .goto 1425,45.7,63.6,40,0
    .goto 1425,44.9,67.6,40,0
    .goto 1425,47,69.8,40,0
    .complete -7844,1 >>Mata |cMC_ENEMY_Arrancacabelleras Vilrama|r
    .goto 1425,66.04,44.57,17,0
    .goto 1425,70.93,48.3,19,0
    .goto 1425,53.1,38.9,18,0
    .goto 1425,49.2,63.7,40,0
    .goto 1425,47.5,65.5,40,0
    .goto 1425,47.1,67.6,40,0
    .goto 1425,48.7,68.2,40,0
    .goto 1425,45.3,66.8,40,0
    .complete -7844,2 >>Mata |cMC_ENEMY_Veritas Vilrama|r
    .goto 1425,51.1,40.6,40,0
    .goto 1425,46.09,50.44,40,0
    .goto 1425,42.6,47.16,35,0
    .goto 1425,39.9,50.6,40,0
    .goto 1425,42,54.4,40,0
    .goto 1425,43.3,62.3,40,0
    .goto 1425,41.3,67.1,40,0
    .goto 1425,39.1,62.7,40,0
    .complete -7828,2 >>Mata |cMC_ENEMY_Aullador Melenargenta|r
step
    >>|cffffd100OOX-09/HL|r
    .goto 1425,49.32,37.67
    .turnin -485 >>Entrega ¡Encuentra a OOX-09/HL! - |cMC_FRIENDLY_Robot mensajero OOX-09/TI|r
    .req pronta=1
step
    >>|cffffd100Campamento de Gilveradin Cazasol|r
    .goto 1425,26.63,48.45
    .turnin -77 >>Entrega Una situación peliaguda - |cMC_FRIENDLY_Gilveradin Cazasol|r
    .goto 1425,26.63,48.45
    .accept 81 >>Acepta Entrega el calimocho - |cMC_FRIENDLY_Gilveradin Cazasol|r |cff9a9a9a(para Dran Droffers en {zone:1454=Orgrimmar}, hacia el nivel 50)|r
    .req nivel=42;pre=77
step
    >>|cffffd100Vallealto|r
    >>Vuelve al oeste a {area:350=Quel'Danil Lodge}; los forestales y tiradores están cerca del refugio, y los exploradores y avanzadas, en las laderas al sur.
    .goto 1425,31.2,49.5,40,0
    .goto 1425,33.2,49.2,26,0
    .goto 1425,33.2,44.7,33,0
    .complete -7841,1 >>Mata |cMC_ENEMY_Explorador Vallealto|r
    .goto 1425,30,51.4,40,0
    .goto 1425,33.1,51,39,0
    .goto 1425,33.68,54.16,22,0
    .goto 1425,33.7,48.1,25,0
    .goto 1425,33.7,43.3,36,0
    .complete -7841,2 >>Mata |cMC_ENEMY_Avanzada Vallealto|r
    .goto 1425,30.9,48,40,0
    .goto 1425,28.6,45.7,15,0
    .goto 1425,30.2,43.4,17,0
    .complete -7841,3 >>Mata |cMC_ENEMY_Forestal Vallealto|r
    .goto 1425,29.1,47.9,40,0
    .goto 1425,31.6,47.5,37,0
    .goto 1425,31.9,43.1,21,0
    .complete -7841,4 >>Mata |cMC_ENEMY_Tirador Vallealto|r
step
    .se group
    >>|cffffd100{area:354=Jintha'Alor}|r
    >>La calavera del cazador Malkhor está en un montón bajo las ruinas Vilrama, y sus huesos, en otro montón al pie de {area:354=Jintha'Alor}. Las vasijas de sangre contaminada están en las terrazas inferiores, y Cuernorroto mayor está preso en la cima. Los trols de dentro son élite: no te separes de tu grupo y no te salgas de los senderos.
    .goto 1425,58.6,64.8
    .complete -7849,1 >>Recoge |cMC_LOOT_Calavera del cazador Malkhor|r (Montón de cráneos)
    .goto 1425,59.57,77.82
    .turnin -7845 >>Entrega El secuestro del anciano Cuernorroto - |cMC_FRIENDLY_Cuernorroto mayor|r
    >>Su siguiente encargo, que continúa en {area:355=The Altar of Zul}, es para grupo.
    .goto 1425,61.96,75.16,8,0
    .goto 1425,62.18,75.57,8,0
    .complete -7849,2 >>Recoge |cMC_LOOT_Huesos del cazador Malkhor|r (Montón de huesos)
    .goto 1425,63.62,73.5,27,0
    .goto 1425,64.9,72.8,40,0
    .goto 1425,62.06,70.25,31,0
    .goto 1425,63.91,78.16,40,0
    .goto 1425,63.3,68.3,40,0
    .goto 1425,66.6,70.3,40,0
    .goto 1425,64.8,66.7,40,0
    .goto 1425,60.6,66.69,40,0
    .complete -7850,1 >>Recoge |cMC_LOOT_Vasija de sangre corrupta|r (Vasija de sangre contaminada)
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,77.24,79.92
    .turnin -7839 >>Entrega Los vándalos de Vilrama - |cMC_FRIENDLY_Herrero Esco|r
    .goto 1425,78.01,81.39
    .turnin -7840 >>Entrega Lard perdió su comida - |cMC_FRIENDLY_Lard|r
    .goto 1425,80.26,81.3
    .turnin -7815 >>Entrega Los quijafortes - |cMC_FRIENDLY_Katoom el Pescador|r
    .goto 1425,79.06,79.62
    .turnin -7830 >>Entrega Vengar a los Caídos - |cMC_FRIENDLY_Cazador Markhor|r
    .goto 1425,79.06,79.62
    .turnin -7829 >>Entrega Cazar a los salvajes - |cMC_FRIENDLY_Cazador Markhor|r
    .goto 1425,79.06,79.62
    .turnin -7828 >>Entrega Acechar a los acechadores - |cMC_FRIENDLY_Cazador Markhor|r
    .goto 1425,79.24,79.12
    .turnin -7841 >>Entrega Un mensaje para los Martillo Salvaje - |cMC_FRIENDLY_Otho Moji'ko|r
    .goto 1425,79.24,79.12
    .accept 7842 >>Acepta Un nuevo mensaje para los Martillo Salvaje - |cMC_FRIENDLY_Otho Moji'ko|r
    .req nivel=44;pre=7841
    .goto 1425,78.74,78.39
    .turnin -7844 >>Entrega Unos primos caníbales - |cMC_FRIENDLY_Místico Yayo'jin|r
    .goto 1425,79.24,79.12
    .turnin -7842 >>Entrega Un nuevo mensaje para los Martillo Salvaje - |cMC_FRIENDLY_Otho Moji'ko|r
    .goto 1425,79.24,79.12
    .accept 7843 >>Acepta Un mensaje final para los Martillo Salvaje - |cMC_FRIENDLY_Otho Moji'ko|r
    .req nivel=44;pre=7842
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,78.11,81.21
    .turnin -7850 >>Entrega Vasijas oscuras - |cMC_FRIENDLY_Primigenia Cuernorroto|r
    .goto 1425,79.06,79.62
    .turnin -7849 >>Entrega Una separación angustiosa - |cMC_FRIENDLY_Cazador Markhor|r
step
    .se group
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,80.26,81.3
    .turnin -7816 >>Entrega Gammerita - |cMC_FRIENDLY_Katoom el Pescador|r
step
    .se level,<,49.02
    .goto 1425,77.8,69.3,40,0
    .goto 1425,79.8,65.8,40,0
    .goto 1425,78.7,60.8,40,0
    .goto 1425,81.6,60.5,40,0
    .goto 1425,82.2,55,40,0
    .goto 1425,85.1,55,40,0
    .goto 1425,82.8,48.2,40,0
    .goto 1425,85.3,41.9,40,0
    .xp 49.02 >>Alcanza el nivel 49 |cff9a9a9a(mata Quijaforte Aguasalada)|r
step
    >>|cffffd100El exiliado Atal'ai|r
    >>De nuevo al suroeste, el exiliado se esconde junto a las ruinas de {area:353=Shadra'Alor}.
    .goto 1425,33.64,75.16
    .turnin -1429 >>Entrega El exiliado Atal'ai - |cMC_FRIENDLY_Exiliado Atal'ai|r
    .goto 1425,33.64,75.16
    .accept 1444 >>Acepta Vuelve con Fel'Zerul - |cMC_FRIENDLY_Exiliado Atal'ai|r
    .req nivel=38;pre=1429
step
    .se onquest,2932
    >>|cffffd100Un macabro mensaje|r
    >>Al sur del refugio, los trols Secacorteza ocupan sus poblados. Todos llevan un cráneo: con veinte, usa Pico de Nimboya para hacer el Pico cargado de Nimboya y clávalo dentro del poblado.
    .goto 1425,22.8,56.9,40,0
    .goto 1425,24.6,59.1,40,0
    .goto 1425,25.5,66.2,40,0
    .goto 1425,30.4,60.6,40,0
    .goto 1425,29.4,57.7,40,0
    .goto 1425,32.1,58.1,40,0
    .goto 1425,36.1,64.6,40,0
    .goto 1425,40,66.1,40,0
    .collect 9320,20 >>Recoge |cMC_LOOT_Cráneo Secacorteza|r (20)
step
    >>|cffffd100{area:348=Aerie Peak}|r
    >>Ve hasta el extremo oeste, a {area:348=Aerie Peak}, la ciudad de los Martillo Salvaje, y deja el mensaje junto al pozo del centro. La ciudad está llena de guardias de la Alianza: entra, déjalo y sal.
    .complete -7843 >>Completa Un mensaje final para los Martillo Salvaje
step
    >>|cffffd100{area:3317=Revantusk Village}|r
    .goto 1425,79.24,79.12
    .turnin -7843 >>Entrega Un mensaje final para los Martillo Salvaje - |cMC_FRIENDLY_Otho Moji'ko|r
step
    .se taxi,56
    >>|cffffd100Vuela a {area:75=Stonard}|r
    .fly Stonard,75 >>Vuela a {area:75=Stonard}
step
    .se !taxi,56
    >>|cffffd100A {area:75=Stonard}|r
    >>Aún no tienes la ruta de vuelo a {area:75=Stonard}: la flecha toma el camino más rápido (con el vuelo a Grom'gol y el camino por {zone:1431=Duskwood} y {zone:1430=Deadwind Pass}). Aprende la ruta de vuelo de {area:75=Stonard} al llegar.
    .goto 1435,45.99,54.74
    .fp Stonard,56 >>Aprende la ruta de vuelo: {area:75=Stonard}
step
    >>|cffffd100Fel'zerul|r
    .goto 1435,47.82,54.85
    .turnin -1444 >>Entrega Vuelve con Fel'Zerul - |cMC_FRIENDLY_Fel'zerul|r
step
    >>|cffffd100Héroe caído de la Horda|r
    .goto 1435,34.29,65.78
    .accept 2784 >>Acepta Pérdida de honor - |cMC_FRIENDLY_Héroe caído de la Horda|r
    .req nivel=45
step
    >>|cffffd100Pérdida de honor|r
    .goto 1435,34.3,66.1
    .complete -2784,1 >>Habla con |cMC_FRIENDLY_Héroe caído de la Horda|r
step
    >>|cffffd100Héroe caído de la Horda|r
    .goto 1435,34.38,66.08
    .turnin -2784 >>Entrega Pérdida de honor - |cMC_FRIENDLY_Héroe caído de la Horda|r
    .goto 1435,34.38,66.08
    .accept 2621 >>Acepta El deshonrado - |cMC_FRIENDLY_Héroe caído de la Horda|r
    .req nivel=45;pre=2784
step
    >>|cffffd100Los magos sangrientos|r
    >>Sal de {area:75=Stonard} hacia el oeste y ve al sur por el cañón hasta {zone:1419=Blasted Lands}; los dos magos sangrientos están junto al camino, nada más entrar.
    .goto 1419,50.49,14.23
    .accept 2583 >>Acepta La vitalidad del jabalí - |cMC_FRIENDLY_Mago sangriento Drazial|r
    .req nivel=45
    .goto 1419,50.53,14.37
    .accept 2585 >>Acepta El golpe decisivo - |cMC_FRIENDLY_Mago sangriento Drazial|r
    .req nivel=45
    .goto 1419,50.53,14.37
    .accept 2581 >>Acepta Papadas de hiena risita - |cMC_FRIENDLY_Mago sangriento Drazial|r
    .req nivel=45
    .goto 1419,50.56,14.24
    .accept 2601 >>Acepta El bocado de basilisco - |cMC_FRIENDLY_Mago sangriento Lynnore|r
    .req nivel=45
    .goto 1419,50.56,14.24
    .accept 2603 >>Acepta El vigor del buitre - |cMC_FRIENDLY_Mago sangriento Lynnore|r
    .req nivel=45
step
    >>|cffffd100{area:1440=Serpent's Coil}: mátalos según te los encuentres|r
    >>Las cinco misiones piden las mismas partes: reúnelas todas de una pasada. Al oeste del camino, los buitres Destripador negro, las Hienas risitas hambrientas, los Aguijoneros Scorpok y los basiliscos Ojo de la Muerte comparten las colinas. Al este del camino, los jabalíes Crin de Ceniza y los Gruñidores hozan en las laderas junto a los basiliscos Piedrarroja. Aléjate de los Jabalíes infernales de nivel 52, más al sur.
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.51,28.83,18,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.1,28.6,40,0
    .goto 1419,59.7,36.2,40,0
    .complete -2581,3 >>Recoge |cMC_LOOT_Pinza de scorpok|r (Aguijonero Scorpok)
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.4,28.5,40,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.25,28.63,31,0
    .goto 1419,59.7,36.2,40,0
    .complete -2583,2 >>Recoge |cMC_LOOT_Pinza de scorpok|r (Aguijonero Scorpok)
    .goto 1419,49.3,18,40,0
    .goto 1419,46.9,17.5,40,0
    .goto 1419,45.1,20.9,40,0
    .goto 1419,44.2,25.6,40,0
    .goto 1419,44.4,28.5,40,0
    .goto 1419,48.4,22.5,40,0
    .goto 1419,51.62,28.65,30,0
    .goto 1419,59.54,35.15,16,0
    .complete -2585,1 >>Recoge |cMC_LOOT_Pinza de scorpok|r (Aguijonero Scorpok)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,45.22,24.51,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,61.95,26.58,23,0
    .goto 1419,55.68,36.24,21,0
    .goto 1419,55.13,43.88,26,0
    .goto 1419,60.4,42.1,40,0
    .complete -2601,2 >>Recoge |cMC_LOOT_Molleja de buitre|r (Destripador negro)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,61.97,26.47,23,0
    .goto 1419,55.68,36.24,21,0
    .goto 1419,55.11,43.72,26,0
    .goto 1419,60.4,42.1,40,0
    .complete -2585,2 >>Recoge |cMC_LOOT_Molleja de buitre|r (Destripador negro)
    .goto 1419,50.3,18,40,0
    .goto 1419,46.4,19,40,0
    .goto 1419,45.06,24.57,40,0
    .goto 1419,57.6,28.4,40,0
    .goto 1419,62.03,26.91,25,0
    .goto 1419,56.18,36.58,38,0
    .goto 1419,55.14,44.03,22,0
    .goto 1419,60.4,42.1,40,0
    .complete -2603,1 >>Recoge |cMC_LOOT_Molleja de buitre|r (Destripador negro)
    .goto 1419,48.3,17.8,40,0
    .goto 1419,45.8,17.5,40,0
    .goto 1419,46.6,20.7,40,0
    .goto 1419,48.2,24,40,0
    .goto 1419,51.46,28.47,26,0
    .goto 1419,49.5,36.6,40,0
    .goto 1419,52,39,40,0
    .goto 1419,54.9,42.6,40,0
    .complete -2581,1 >>Recoge |cMC_LOOT_Papada de hiena risitas|r (Hiena risitas hambrienta, Devastatia, Hiena risitas)
    .goto 1419,48.3,17.8,40,0
    .goto 1419,45.8,17.5,40,0
    .goto 1419,46.6,20.7,40,0
    .goto 1419,48.2,24,40,0
    .goto 1419,43.9,25.6,40,0
    .goto 1419,46,35.7,40,0
    .goto 1419,49.5,36.6,40,0
    .goto 1419,52,39,40,0
    .complete -2603,2 >>Recoge |cMC_LOOT_Papada de hiena risitas|r (Hiena risitas hambrienta, Devastatia, Hiena risitas)
    .goto 1419,49.3,20.5,40,0
    .goto 1419,45.8,19.6,40,0
    .goto 1419,44.5,27.1,40,0
    .goto 1419,47.62,36.17,40,0
    .goto 1419,51.7,39.36,40,0
    .goto 1419,55,29.1,40,0
    .goto 1419,61.3,28.1,40,0
    .goto 1419,60.2,37,40,0
    .complete -2601,1 >>Recoge |cMC_LOOT_Cerebro de basilisco|r (Ojo de la Muerte, Basilisco Rocarroja, Vitropiel Rocarroja)
    .goto 1419,49.3,20.5,40,0
    .goto 1419,45.8,19.6,40,0
    .goto 1419,44.5,27.1,40,0
    .goto 1419,56.84,32.05,40,0
    .goto 1419,60.85,29.01,20,0
    .goto 1419,60.2,37,40,0
    .goto 1419,59.6,42.9,40,0
    .goto 1419,64.1,52.5,40,0
    .complete -2583,3 >>Recoge |cMC_LOOT_Cerebro de basilisco|r (Ojo de la Muerte, Basilisco Rocarroja, Vitropiel Rocarroja)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.7,29.5,40,0
    .goto 1419,56.6,33.7,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,62.4,28.3,40,0
    .goto 1419,59.3,27,40,0
    .goto 1419,53.42,38.66,25,0
    .goto 1419,51.3,37.3,40,0
    .complete -2583,1 >>Recoge |cMC_LOOT_Pulmón aplastado de jabalí|r (Gruñón, Jabalí Cenicrín, Jabinferno)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.31,30.11,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,61.19,27.85,39,0
    .goto 1419,51.3,37.3,40,0
    .goto 1419,48.2,36.8,40,0
    .goto 1419,45.9,39.8,40,0
    .goto 1419,45.2,35.3,40,0
    .complete -2585,3 >>Recoge |cMC_LOOT_Pulmón aplastado de jabalí|r (Gruñón, Jabalí Cenicrín, Jabinferno)
    .goto 1419,52.9,28.3,40,0
    .goto 1419,56.7,29.5,40,0
    .goto 1419,56.6,33.7,40,0
    .goto 1419,59.3,36,40,0
    .goto 1419,59.3,27,40,0
    .goto 1419,61.78,27.78,30,0
    .goto 1419,51.3,37.3,40,0
    .goto 1419,54.8,43.2,40,0
    .complete -2581,2 >>Recoge |cMC_LOOT_Pulmón aplastado de jabalí|r (Gruñón, Jabalí Cenicrín, Jabinferno)
step
    >>|cffffd100Los magos sangrientos|r
    >>Vuelve al norte con los magos sangrientos.
    .goto 1419,50.56,14.24
    .turnin -2601 >>Entrega El bocado de basilisco - |cMC_FRIENDLY_Mago sangriento Lynnore|r
    .goto 1419,50.56,14.24
    .turnin -2603 >>Entrega El vigor del buitre - |cMC_FRIENDLY_Mago sangriento Lynnore|r
    >>Sus misiones siguientes piden otra vez las mismas partes a cambio de un objeto de mejora y no dan experiencia: déjalas.
    .goto 1419,50.53,14.37
    .turnin -2583 >>Entrega La vitalidad del jabalí - |cMC_FRIENDLY_Mago sangriento Drazial|r
    .goto 1419,50.53,14.37
    .turnin -2585 >>Entrega El golpe decisivo - |cMC_FRIENDLY_Mago sangriento Drazial|r
    .goto 1419,50.53,14.37
    .turnin -2581 >>Entrega Papadas de hiena risita - |cMC_FRIENDLY_Mago sangriento Drazial|r
step
    >>|cffffd100{area:75=Stonard}|r
    .goto 1435,47.79,54.98
    .turnin -2621 >>Entrega El deshonrado - |cMC_FRIENDLY_Comandante de envíos Ruag|r
    .goto 1435,47.79,54.98
    .accept 2622 >>Acepta Las órdenes perdidas - |cMC_FRIENDLY_Comandante de envíos Ruag|r
    .req nivel=45;pre=2621
    .goto 1435,44.97,57.19
    .turnin -2622 >>Entrega Las órdenes perdidas - |cMC_FRIENDLY_Bengor|r
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Vuela a {area:35=Booty Bay}|r
    .fly Booty Bay,35 >>Vuela a {area:35=Booty Bay}
step
    >>|cffffd100{area:35=Booty Bay}|r
    >>El vuelo desde {area:75=Stonard} aterriza en la plataforma superior de {area:35=Booty Bay}. Oglethorpe Obnoticus tiene su taller en el anillo superior de la bahía.
    .goto 1434,28.3,76.28
    .turnin -2767 >>Entrega ¡Escolta a OOX-22/FE! - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -836 >>Entrega ¡Rescata a OOX-09/HL! - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -648 >>Entrega ¡Rescatar a OOX-17/TN! - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,28.3,76.28
    .turnin -3721 >>Entrega Tu propio OOX - |cMC_FRIENDLY_Oglethorpe Obnoticus|r
    .req pronta=1
    .goto 1434,27.71,77.1
    .turnin -2874 >>Entrega Un envío para MacKinley - |cMC_FRIENDLY_MacKinley "Lobo de Mar"|r
    .goto 1434,27.1,76.89
    .accept 608 >>Acepta Bucaneros Velasangre - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r |cff9a9a9a(Maestro de flota Cuernomarino, en el balcón del mismo edificio)|r
    .req nivel=37;pre=604
step
    .se complete,580
    >>|cffffd100Whiskey el Delgado|r
    >>Whiskey el Delgado está sentado en la posada de {area:35=Booty Bay}.
    .goto 1434,27.07,77.36
    .turnin -580 >>Entrega El grog de Whiskey Slim - |cMC_FRIENDLY_Whiskey el Delgado|r
step
    >>|cffffd100Los barcos Velasangre|r
    >>Al sur de Bahía del Botín, tres barcos de los Maresangre están frente al {area:43=Wild Shore}: Capitán Aguasmansas, Capitán Sinquilla y Maestro de Flota Firallon están cada uno en una cubierta con sus tripulaciones. Nada hasta ahí y trabaja de barco en barco.
    .goto 1434,32.9,88.2
    .complete -608,1 >>Mata |cMC_ENEMY_Capitán Aguasmansas|r
    .goto 1434,29.3,88.3
    .complete -608,2 >>Mata |cMC_ENEMY_Capitán Sinquilla|r
    .goto 1434,30.6,90.6
    .complete -608,3 >>Mata |cMC_ENEMY_Maestro de Flota Firallon|r
step
    >>|cffffd100{area:35=Booty Bay}|r
    .goto 1434,27.1,76.89
    .turnin -608 >>Entrega Bucaneros Velasangre - |cMC_FRIENDLY_Maestro de flota Cuernomarino|r
step
    .se group
    >>|cffffd100Fajín con monogramas|r
    >>Son enemigos de élite: se anima a ir en grupo, busca gente con quien hacerlo. El La banda con monograma necesita un grupo de 2. Sáltatelo si estás solo: la ruta te hace picar la experiencia de vuelta.
    .goto 1434,23.3,72.1
    .collect 3985,1 >>Recoge |cMC_LOOT_Fajín con monogramas|r (1)
    .accept 8552 >>Acepta La banda con monograma
    .req nivel=40;item=3985
step
    .se group
    >>|cffffd100Capitán Hecklebury Smotts|r
    .goto 1434,26.64,73.56
    .turnin -8552 >>Entrega La banda con monograma - |cMC_FRIENDLY_Capitán Hecklebury Smotts|r
    .goto 1434,26.64,73.56
    .accept 8553 >>Acepta El aflanje del capitán - |cMC_FRIENDLY_Capitán Hecklebury Smotts|r
    .req nivel=40;pre=8552;fechada=615
step
    .se group
    >>|cffffd100Tardo|r
    .goto 1434,26.68,73.7
    .turnin -8553 >>Entrega El aflanje del capitán - |cMC_FRIENDLY_Tardo|r
step
    .se onquest,594
    >>|cffffd100Princesa Pooh-Bah|r
    .goto 1434,38.48,80.64
    .turnin -594 >>Entrega Mensaje en una botella - |cMC_FRIENDLY_Princesa Pooh-Bah|r
step
    >>|cffffd100Vuela a Grom'gol|r
    .fly Grom'gol, >>Vuela a Grom'gol
step
    .se complete,2932
    >>|cffffd100{area:117=Grom'gol Base Camp}|r
    >>El vuelo aterriza en {area:117=Grom'gol Base Camp}; Nimboya está junto al Caldera en ebullición.
    .goto 1434,32.1,27.75
    .turnin -2932 >>Entrega Un macabro mensaje - |cMC_FRIENDLY_Nimboya|r
step
    .se group
    >>|cffffd100De vuelta a Grom'gol|r
    .goto 1434,32.18,27.72
    .accept 591 >>Acepta El Ojo de la Mente - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=589
step
    .se group
    >>|cffffd100El Ojo de la Mente|r
    >>Son enemigos de élite: se anima a ir en grupo, busca gente con quien hacerlo. Mai'Zoth (47, élite) necesita un grupo de 2. Sáltatelo si estás solo: la ruta te hace picar la experiencia de vuelta. Cuidado: dos guardias élite lanzadores, de nivel 45 alrededor, están con Mai'Zoth y se unen a la pelea junto con él.
    .goto 1434,52.9,27.6
    .complete -591,1 >>Recoge |cMC_LOOT_Ojo de la mente|r (Mai'Zoth) |cff9a9a9a(Bajo tierra)|r
step
    .se group
    >>|cffffd100Kin'weelay|r
    .goto 1434,32.18,27.72
    .turnin -591 >>Entrega El Ojo de la Mente - |cMC_FRIENDLY_Kin'weelay|r
    .goto 1434,32.18,27.72
    .accept 592 >>Acepta Salvar a Yenniku - |cMC_FRIENDLY_Kin'weelay|r
    .req nivel=30;pre=591
step
    .se group
    >>|cffffd100Salvar a Yenniku|r
    .goto 1434,39,58.4
    .complete -592,1 >>Usa |cMC_LOOT_Gema de alma|r |cff9a9a9a(mientras esté vivo: la gema se llena; no lo mates)|r
    .use 3912
step
    .se group
    >>|cffffd100Nimboya|r
    .goto 1434,32.1,27.75
    .turnin -592 >>Entrega Salvar a Yenniku - |cMC_FRIENDLY_Nimboya|r
step
    >>|cffffd100Zepelín a {zone:1454=Orgrimmar}|r
    .goto 1434,31.4,29.9,20
step
    .se onquest,32
    >>|cffffd100Zilzibin Tambor Sabio|r
    >>De camino por {zone:1454=Orgrimmar} hacia el maestro de vuelo, entra en La Calada: Zilzibin Tambor Sabio recoge el informe de insectos de {zone:1446=Tanaris}.
    .goto 1454,56.34,46.64
    .turnin -32 >>Entrega La sublevación de los silítidos - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
step
    .se level,>=,50
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Tambor Sabio|r
    .goto 1454,56.26,46.8
    .accept 4494 >>Acepta La marcha de los silítidos - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
    .req nivel=50;pre=32+7732
step
    .se onquest,81
    >>|cffffd100Dran Droffers|r
    >>La tienda de los Droffers está a pocos pasos más adentro de La Calada.
    .goto 1454,59.24,36.99
    .turnin -81 >>Entrega Entrega el calimocho - |cMC_FRIENDLY_Dran Droffers|r
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,55.75,33.96
    .accept 4300 >>Acepta Armas con filo de hueso - |cMC_FRIENDLY_Jes'rimon|r
    .req nivel=48
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,1262
    >>|cffffd100Zor Árbol Solitario|r
    .goto 1454,38.98,38.26
    .turnin -1262 >>Entrega Informa a Zor - |cMC_FRIENDLY_Zor Árbol Solitario|r
    .goto 1454,38.98,38.26
    .turnin -7541 >>Entrega Un servicio para la Horda - |cMC_FRIENDLY_Zor Árbol Solitario|r
step
    >>|cffffd100{zone:1447=Azshara}|r
    .goto 1447,11.4,78.2,20
step
    >>|cffffd100Entra en {zone:1447=Azshara}|r
    >>Cabalga hacia el este por el camino desde el Puesto del Hachazo. Loh'atu espera en {area:1235=Shadowsong Shrine}, junto al camino, a pocos pasos al oeste de {area:3137=Talrendis Point}, de la Alianza: llega desde el oeste y evita a los Centinelas de Azshara y a Jarrodenus (élite).
    .goto 1447,11.29,78.07
    .accept 5535 >>Acepta Agitación espiritual - |cMC_FRIENDLY_Loh'atu|r
    .req nivel=45
    .goto 1447,11.29,78.07
    .accept 5536 >>Acepta Una tierra llena de odio - |cMC_FRIENDLY_Loh'atu|r
    .req nivel=45
step
    >>|cffffd100{area:1236=Haldarr Encampment}: mátalos según te los encuentres|r
    >>Las apariciones de Altonato rondan las ruinas justo al norte del santuario; los sátiros Haldarr acampan un poco más al norte.
    .goto 1447,14,72.9,31,0
    .goto 1447,16.7,71.2,16,0
    .goto 1447,17.9,70,15,0
    .goto 1447,17.2,67.5,37,0
    .complete -5535,2 >>Mata |cMC_ENEMY_Exanimato Altonato|r |cff9a9a9a(Exanimato Altonato da vueltas por {area:1235=Shadowsong Shrine}: mira dentro del círculo del mapa)|r
    .goto 1447,14.4,72.5,37,0
    .goto 1447,16.2,73.2,24,0
    .goto 1447,17,69.4,40,0
    .goto 1447,17.5,66.8,38,0
    .complete -5535,1 >>Mata |cMC_ENEMY_Aparecida Altonato|r
    .goto 1447,19.1,64,15,0
    .goto 1447,20,60.9,39,0
    .complete -5536,3 >>Mata |cMC_ENEMY_Jurapenas Haldarr|r
    .goto 1447,19.7,63.8,15,0
    .goto 1447,19.8,62,26,0
    .goto 1447,20.9,59.9,15,0
    .complete -5536,2 >>Mata |cMC_ENEMY_Tramposo Haldarr|r
    .goto 1447,20.4,63.7,15,0
    .goto 1447,19.6,61.9,37,0
    .goto 1447,21,61,27,0
    .complete -5536,1 >>Mata |cMC_ENEMY_Sátiro Haldarr|r
step
    >>|cffffd100Loh'atu|r
    >>Vuelve con Loh'atu al santuario; mantente al oeste de los guardias de {area:3137=Talrendis Point}.
    .goto 1447,11.29,78.07
    .turnin -5535 >>Entrega Agitación espiritual - |cMC_FRIENDLY_Loh'atu|r
    .goto 1447,11.29,78.07
    .turnin -5536 >>Entrega Una tierra llena de odio - |cMC_FRIENDLY_Loh'atu|r
step
    >>|cffffd100{area:1237=Valormok}|r
    >>Sigue el camino hacia el norte hasta {area:1237=Valormok}, el campamento de la Horda.
    .goto 1447,21.91,49.67
    .fp Valormok,44 >>Aprende la ruta de vuelo: {area:1237=Valormok}
step
    .se available,4494,50,32+7732,,
    .se level,>=,50
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    .se zone,1637
    .se level,>=,50
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Tambor Sabio|r
    .goto 1454,56.34,46.64
    .accept 4494 >>Acepta La marcha de los silítidos - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
    .req nivel=50;pre=32+7732
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se zone,1637
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step
    .se zone,16
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Vuela a {zone:1456=Thunder Bluff}; está de camino a {area:1099=Camp Mojache}. ¿Aún no tienes esa ruta de vuelo? Vuela a {area:378=Camp Taurajo} y cabalga al oeste por {zone:1412=Mulgore}. Hamuul y Magatha están en {area:1639=Elder Rise}; los druidas y paladines entrenan aquí (Turak Runatótem, Alodan el Esperanzado).
    .goto 1456,45.73,64.43
    .accept 3762 >>Acepta Ayuda al archidruida Tótem de Runa - |cMC_FRIENDLY_Tabernera Pala|r |cff9a9a9a(Tabernera Pala, en la posada: para Hamuul)|r
    .req nivel=47;fechada=3761+936+3784
    .goto 1456,78.08,29.02
    .turnin -3762 >>Entrega Ayuda al archidruida Tótem de Runa - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .goto 1456,78.08,29.02
    .accept 3761 >>Acepta Tierra de Un'Goro - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .req nivel=47
step
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    .goto 1456,76.89,29.93 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Entrena tus hechizos de clase << Paladin/Druid
    >>Tierra de Un'Goro se recoge en la siguiente guía.
step
    >>|cffffd100Vuela a {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Vuela a {area:1099=Camp Mojache}
step
    .se complete,3123
    >>|cffffd100Médico brujo Uzer'i|r
    .goto 1444,74.4,43.49
    .turnin -3123 >>Entrega Probar la vasija - |cMC_FRIENDLY_Médico brujo Uzer'i|r
step
    >>|cffffd100{area:1099=Camp Mojache}|r
    .goto 1444,74.73,45.26
    .home 1099 >>Fija tu Piedra de hogar: {area:1099=Camp Mojache}
    .goto 1444,74.35,43.63
    .accept 3124 >>Acepta Hipogrifos muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3123
    .goto 1444,74.35,43.63
    .accept 3128 >>Acepta Materiales naturales - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3122
    .goto 1444,74.35,43.63
    .accept 3380 >>Acepta El Templo Sumergido - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=46
    .goto 1444,76.11,43.7
    .accept 4120 >>Acepta La fuerza de la corrupción - |cMC_FRIENDLY_Talo Pezuñahendida|r |cff9a9a9a(Talo Pezuñahendida: los osos están en {zone:1448=Felwood})|r
    .req nivel=47
    .goto 1444,76.11,43.7
    .accept 3063 >>Acepta Vengarse de las Nortearroyo - |cMC_FRIENDLY_Talo Pezuñahendida|r
    .req nivel=45
step
    .se group
    >>|cffffd100Talo Pezuñahendida|r
    .goto 1444,76.11,43.7
    .accept 3062 >>Acepta Negro corazón - |cMC_FRIENDLY_Talo Pezuñahendida|r
    .req nivel=45
step
    >>|cffffd100Hipogrifos Plumavieja|r
    .goto 1444,58,62.8,40,0
    .goto 1444,56.7,62.2,40,0
    .goto 1444,55.7,63.5,40,0
    .goto 1444,55.5,65.4,40,0
    .goto 1444,54.1,65.2,40,0
    .goto 1444,54,67.9,40,0
    .goto 1444,55.5,69.1,40,0
    .goto 1444,55.4,71.6,40,0
    .complete -3124,1 >>Recoge |cMC_LOOT_Muisek hipogrifo|r (Hipogrifo Plumavieja, Alacervo Plumavieja, Tormento Rozapluma)
    .goto 1444,58,62.8
    .complete -3124,1 >>Usa |cMC_LOOT_Vasija de muisek hipogrifo|r
    .use 9619
    .goto 1444,57.64,62.66,34,0
    .goto 1444,56.7,62.2,40,0
    .goto 1444,56.9,64,40,0
    .goto 1444,57,65.8,40,0
    .goto 1444,55.5,65.4,40,0
    .goto 1444,55.5,66.8,40,0
    .goto 1444,55.36,67.59,37,0
    .goto 1444,54,67.9,40,0
    .complete -3128,3 >>Recoge |cMC_LOOT_Tendón resistente|r (Hipogrifo Plumavieja, Alacervo Plumavieja, Tormento Rozapluma)
    .goto 1444,57.79,62.51,26,0
    .goto 1444,56.2,63.6,40,0
    .goto 1444,55.5,61.8,40,0
    .goto 1444,54.9,65.4,40,0
    .goto 1444,56.5,65.9,40,0
    .goto 1444,55.6,68.3,40,0
    .goto 1444,53.9,67.9,40,0
    .goto 1444,53.9,71,40,0
    .complete -3128,4 >>Recoge |cMC_LOOT_Fragmentos metálicos|r (Hipogrifo Plumavieja, Alacervo Plumavieja, Patriarca Rozapluma)
step
    .se available,2741,42,,,
    >>|cffffd100Nidos de hipogrifo|r
    >>Los nidos de hipogrifo están en las colinas al sur, alrededor de {area:2522=Ruins of Isildien}; cada uno contiene un huevo para Huevomático.
    .goto 1444,53.64,74.33,8,0
    .goto 1444,55.91,76.03,8,0
    .goto 1444,56.61,75.94,8,0
    .goto 1444,56.7,76.65,8,0
    .goto 1444,57.01,78.22,8,0
    .goto 1444,57.31,77.35,8,0
    .goto 1444,57.98,76.3,8,0
    .goto 1444,58.27,76.71,8,0
    .collect 8564,1 >>Recoge |cMC_LOOT_Huevo de hipogrifo|r (1)
step
    >>|cffffd100Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .turnin -3124 >>Entrega Hipogrifos muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3125 >>Acepta Dragones feéricos muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3124
step
    >>|cffffd100Duendes dardo|r
    .goto 1444,69.7,46.8,40,0
    .goto 1444,69.5,45,40,0
    .goto 1444,68.9,48.7,40,0
    .goto 1444,68.4,44.5,40,0
    .goto 1444,67.7,47.8,40,0
    .goto 1444,66,47.7,40,0
    .goto 1444,64.7,48.4,40,0
    .complete -3125,1 >>Recoge |cMC_LOOT_Dragón feérico muisek|r (Duende dardo, Duende dragón)
    .goto 1444,70.2,46.6
    .complete -3125,1 >>Usa |cMC_LOOT_Vasija de dragón feérico muisek|r
    .use 9620
    .goto 1444,69.7,46.8,40,0
    .goto 1444,68.5,48.4,40,0
    .goto 1444,66.3,47.4,40,0
    .goto 1444,64.7,48.4,40,0
    .goto 1444,68.9,44.7,40,0
    .goto 1444,50.7,33.8,40,0
    .goto 1444,43.8,22.4,40,0
    .goto 1444,39.9,22.2,40,0
    .complete -3128,2 >>Recoge |cMC_LOOT_Minerales taraceados|r (Duende dardo, Duende dragón, Duende lanzadardos capturado)
step
    >>|cffffd100Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .turnin -3125 >>Entrega Dragones feéricos muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3126 >>Acepta Antárboles muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3125
step
    >>|cffffd100Caminabosques deambulantes|r
    .goto 1444,73.9,38.8,15,0
    .goto 1444,73.5,54.6,15,0
    .goto 1444,54,47.2,15,0
    .goto 1444,57.4,73.3,15,0
    .goto 1444,44,23,15,0
    .complete -3126,1 >>Recoge |cMC_LOOT_Miniatura treant|r (Caminabosques deambulante)
    .goto 1444,73.9,38.8
    .complete -3126,1 >>Usa |cMC_LOOT_Recipiente de miniatura treant|r
    .use 9606
    .goto 1444,73.9,38.8,15,0
    .goto 1444,73.5,54.6,15,0
    .goto 1444,54,47.2,15,0
    .goto 1444,57.4,73.3,15,0
    .goto 1444,44,23,15,0
    .complete -3128,1 >>Recoge |cMC_LOOT_Tronco astillado|r (Caminabosques deambulante)
step
    >>|cffffd100Médico brujo Uzer'i|r
    .goto 1444,74.44,43.34
    .turnin -3126 >>Entrega Antárboles muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.44,43.34
    .accept 3127 >>Acepta Gigantes de montaña muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;pre=3126
    .goto 1444,74.44,43.34
    .turnin -3128 >>Entrega Materiales naturales - |cMC_FRIENDLY_Médico brujo Uzer'i|r
step
    >>|cffffd100Zorbin Ventipnotizador|r
    .goto 1444,44.74,43.38
    .accept 7003 >>Acepta Gigantes reducidos - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .req nivel=45
    .goto 1444,44.74,43.38
    .accept 7721 >>Acepta Combustible para el Ultra-reductor - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .req nivel=45
step
    .goto 1444,44.94,48.6,40,0
    .goto 1444,44.95,47.23,40,0
    .goto 1444,44.37,50.38,24,0
    .goto 1444,45.4,52,40,0
    .goto 1444,48.2,50,40,0
    .goto 1444,47.1,53.1,40,0
    .goto 1444,49.2,52.4,40,0
    .goto 1444,46.5,56.2,40,0
    .complete -7721,1 >>Recoge |cMC_LOOT_Núcleo elemental de Agua|r (Rocío marino, Elemental marino) |cff9a9a9a(Núcleo elemental de Agua, de los Rocíos marinos)|r
    .goto 1444,44.12,49.08
    .complete -7003,1 >>Usa |cMC_LOOT_Ultra-reductor de Zorbin|r |cff9a9a9a(Ultra-reductor de Zorbin, sobre los Zancaolas y Zancaprofundas del agua)|r
    .use 18904
    .goto 1444,44.1,49.6,40,0
    .goto 1444,44.63,46.75,39,0
    .goto 1444,42.42,46.86,18,0
    .goto 1444,43.1,53,40,0
    .goto 1444,45.2,52.9,40,0
    .goto 1444,46.3,57.9,40,0
    .goto 1444,46.5,59.6,40,0
    .goto 1444,46.8,62.2,40,0
    .complete -7003,1 >>Recoge |cMC_LOOT_Resíduo de reducción|r (Zancahonda machacado, Zancacostas machacado, Caminatierras machacado)
step
    >>|cffffd100Zorbin Ventipnotizador|r
    .goto 1444,44.74,43.38
    .turnin -7003 >>Entrega Gigantes reducidos - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .goto 1444,44.74,43.38
    .turnin -7721 >>Entrega Combustible para el Ultra-reductor - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .goto 1444,44.74,43.38
    .accept 7725 >>Acepta Encoge más gigantes - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .req nivel=45;pre=7003
    .goto 1444,44.74,43.38
    .accept 7726 >>Acepta Más combustible para el Ultra-reductor - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .req nivel=45;pre=7721
step
    .goto 1444,39.9,22.2
    .complete -3127,1 >>Recoge |cMC_LOOT_Muisek gigante de montaña|r (Caminatierras machacado, Gigante del Acantilado machacado)
    .goto 1444,39.9,22.2
    .complete -3127,1 >>Usa |cMC_LOOT_Vasija de muisek gigante de montaña|r
    .use 9621
    .goto 1444,37.7,33.3,40,0
    .goto 1444,34.6,34.6,40,0
    .goto 1444,40.4,37.5,40,0
    .goto 1444,44.2,39.1,40,0
    .goto 1444,44.6,49.1,40,0
    .goto 1444,47.1,53.1,40,0
    .goto 1444,49.2,52.4,40,0
    .goto 1444,46.5,56.2,40,0
    .complete -7726,1 >>Recoge |cMC_LOOT_Núcleo elemental de Agua|r (Rocío marino, Elemental marino)
    .goto 1444,38,34.7,40,0
    .goto 1444,36.4,36.1,40,0
    .goto 1444,34.5,34,40,0
    .goto 1444,40.2,38.7,40,0
    .goto 1444,42.5,46.9,40,0
    .goto 1444,44.3,46.6,40,0
    .goto 1444,44.1,49.6,40,0
    .goto 1444,45.2,52.9,40,0
    .complete -7725,1 >>Recoge |cMC_LOOT_Resíduo de reducción|r (Asaltaolas machacado, Zancacostas machacado, Caminatierras machacado)
    .goto 1444,44.3,46.6
    .complete -7725,1 >>Usa |cMC_LOOT_Ultra-reductor de Zorbin|r
    .use 18904
step
    >>|cffffd100Zorbin Ventipnotizador|r
    .goto 1444,44.74,43.38
    .turnin -7725 >>Entrega Encoge más gigantes - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
    .goto 1444,44.74,43.38
    .turnin -7726 >>Entrega Más combustible para el Ultra-reductor - |cMC_FRIENDLY_Zorbin Ventipnotizador|r
step
    >>|cffffd100Arpías Nortearroyo|r
    >>Las arpías Fuenteboreal anidan en las crestas del extremo noroeste, pasadas las colinas de los gigantes. Las Clamavientos curan, así que mátalas primero y atráelas de una en una.
    .goto 1444,39.17,15.28,40,0
    .goto 1444,40.06,13.14,28,0
    .goto 1444,38.57,11.66,40,0
    .complete -3063,1 >>Mata |cMC_ENEMY_Arpía Nortearroyo|r
    .goto 1444,37.44,15.62,8,0
    .goto 1444,38.18,12.08,8,0
    .goto 1444,38.57,16.13,8,0
    .goto 1444,39.74,10.42,8,0
    .goto 1444,41.55,14.39,8,0
    .goto 1444,42.07,12.53,8,0
    .complete -3063,2 >>Mata |cMC_ENEMY_Malapluma Nortearroyo|r
    .goto 1444,39.04,13.83,40,0
    .goto 1444,39.64,10.47,22,0
    .complete -3063,3 >>Mata |cMC_ENEMY_Destripadora Nortearroyo|r
    .goto 1444,38.6,13.5,40,0
    .goto 1444,39.7,14.2,21,0
    .goto 1444,39.2,15.5,15,0
    .goto 1444,39.4,11.6,27,0
    .complete -3063,4 >>Mata |cMC_ENEMY_Clamaviento Nortearroyo|r
step
    .se group
    >>|cffffd100Edana Garraodio|r
    .goto 1444,40.5,8.6
    .complete -3062,1 >>Recoge |cMC_LOOT_Corazón oscuro de Edana|r (Edana Garraodio)
step
    >>|cffffd100Yetis Estigmodio|r
    .goto 1444,52.4,30.3,40,0
    .goto 1444,52.9,31.9,27,0
    .goto 1444,54.74,32.54,40,0
    .complete -7734,1 >>Recoge |cMC_LOOT_Pellejo de yeti de Cicatriz de ira|r (Yeti Estigmodio, Cicatriz Feral acechante, Estigmodio feroz)
step
    >>|cffffd100De vuelta a {area:1099=Camp Mojache}|r
    .goto 1444,74.35,43.63
    .turnin -3127 >>Entrega Gigantes de montaña muisek - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.35,43.63
    .accept 3129 >>Acepta Armas del espíritu - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .req nivel=40;todas=3127+3128
    .goto 1444,74.35,43.63
    .turnin -3129 >>Entrega Armas del espíritu - |cMC_FRIENDLY_Médico brujo Uzer'i|r
    .goto 1444,74.39,42.92
    .turnin -7734 >>Entrega Calidad mejorada - |cMC_FRIENDLY_Jangdor Zanco Veloz|r
    .goto 1444,74.39,42.92
    .turnin -7738 >>Entrega Pellejo de yeti perfecto - |cMC_FRIENDLY_Jangdor Zanco Veloz|r
    .req pronta=1
    .goto 1444,76.11,43.7
    .turnin -3063 >>Entrega Vengarse de las Nortearroyo - |cMC_FRIENDLY_Talo Pezuñahendida|r
step
    .se onquest,3062
    >>|cffffd100Talo Pezuñahendida|r
    .goto 1444,76.11,43.7
    .turnin -3062 >>Entrega Negro corazón - |cMC_FRIENDLY_Talo Pezuñahendida|r
step
    >>|cffffd100Vuela a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step
    .se onquest,4494
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,50.88,26.96
    .turnin -4494 >>Entrega La marcha de los silítidos - |cMC_FRIENDLY_Alquimista Morterozugg|r
step
    .se available,4496,50,4493+4494,,
    >>|cffffd100Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Acepta Que jungla tan chunga - |cMC_FRIENDLY_Alquimista Morterozugg|r |cff9a9a9a(Alquimista Morterozugg, dentro)|r
    .req nivel=50;pre=4493+4494
step
    .se complete,2641
    >>|cffffd100Roxio|r
    .goto 1446,51.02,26.91
    .turnin -2641 >>Entrega El ingrediente secreto de Roxio - |cMC_FRIENDLY_Roxio|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    >>La casa de subastas de {area:976=Gadgetzan} es la última antes de Un'Goro. Allí Memo 01 (En busca de Memo 01) pide un Envoltura de mitril, un objeto de Engineering, antes de su escolta: compra uno aquí si quieres esa cadena.
    .goto 1446,51.02,26.91
    .accept 2661 >>Acepta Un envío para Marin - |cMC_FRIENDLY_Roxio|r
    .req nivel=44;pre=2641
    .goto 1446,51.5,26.73
    .accept 4504 >>Acepta Superpegajoso - |cMC_FRIENDLY_Tran'rek|r |cff9a9a9a(Tran'rek, junto al maestro de jinetes del viento)|r
    .req nivel=48
    .goto 1446,52.43,27.92
    .home 976 >>Fija tu Piedra de hogar: {area:976=Gadgetzan}
step
    .se has,8564,1
    >>|cffffd100Huevomático|r
    .goto 1446,52.34,26.97
    .turnin -2741 >>Entrega El Superhuevomático - |cMC_FRIENDLY_Huevomático|r
step
    >>|cffffd100Marin Tragonublo|r
    .goto 1446,51.74,28.61
    .turnin -2661 >>Entrega Un envío para Marin - |cMC_FRIENDLY_Marin Tragonublo|r
    .goto 1446,51.74,28.61
    .accept 2662 >>Acepta El elixir de Tragonublo - |cMC_FRIENDLY_Marin Tragonublo|r
    .req nivel=44;pre=2661
    .goto 1446,51.74,28.61
    .turnin -2662 >>Entrega El elixir de Tragonublo - |cMC_FRIENDLY_Marin Tragonublo|r
    >>Las muestras de Morterozugg vienen de {zone:1449=Un'Goro Crater}.
step
    >>|cffffd100Marvon Buscarroblones|r
    >>Cabalga hacia el sur por el camino hasta {area:1938=Broken Pillar}; Marvon Buscarroblones acampa al lado. Desde aquí, el camino hacia el oeste baja a {zone:1449=Un'Goro Crater}, donde empieza la siguiente guía.
    .goto 1446,52.65,45.87
    .turnin -3380 >>Entrega El Templo Sumergido - |cMC_FRIENDLY_Marvon Buscarroblones|r
    .goto 1446,52.65,45.87
    .accept 3444 >>Acepta El Círculo de Piedras - |cMC_FRIENDLY_Marvon Buscarroblones|r
    .req nivel=46;pre=3380+3445
    >>Guarda El Círculo de Piedras: el cofre de Marvon Buscarroblones se abre en una visita posterior.
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Hacia {zone:1449=Un'Goro Crater}|r
    >>Desde {area:1938=Broken Pillar} cabalga hacia el oeste hasta la larga rampa que baja serpenteando a {zone:1449=Un'Goro Crater}; después sigue la pared norte del cráter hasta {area:541=Marshal's Refuge}, un campamento en las cuevas del acantilado. Aquí todos son neutrales.
    .goto 1449,45.13,5.89
    .fp Marshal's Refuge,79 >>Aprende la ruta de vuelo: {area:541=Marshal's Refuge}
    .goto 1449,41.83,2.57
    .accept 4284 >>Acepta Cristales de poder - |cMC_FRIENDLY_J.D. Collie|r |cff9a9a9a(J.D. Collie, al fondo de la cueva; bajo tierra)|r
    .req nivel=47
    .goto 1449,43.43,7.54
    .accept 3882 >>Acepta Choca esos huesos - |cMC_FRIENDLY_Chispik Nilminer|r
    .req nivel=49
    .goto 1449,43.78,7.35
    .accept 3883 >>Acepta Ecología alienígena
    .req nivel=48
    .goto 1449,43.82,7.24
    .accept 3881 >>Acepta Expedición Salvación
    .req nivel=48
    .goto 1449,45.54,8.56
    .accept 4145 >>Acepta Larion y Muigin - |cMC_FRIENDLY_Larion|r
    .req nivel=47
    .goto 1449,43.54,8.28
    .accept 4501 >>Acepta Cuidado con los pterrordáctilos - |cMC_FRIENDLY_Cuidado con Pterrordax|r |cff9a9a9a(el cartel de madera junto a Spraggle Habitus, al lado del maestro de vuelo: los Pterrordáctilo demenciado (51-54) se hacen en la ruta de los pilones)|r
    .req nivel=49
step
    >>|cffffd100Fuera del refugio|r
    .goto 1449,44.2,11.39
    .accept 4503 >>Acepta El aparato volador de Shizzle - |cMC_FRIENDLY_Shizzle|r |cff9a9a9a(Shizzle, en la entrada del refugio)|r
    .req nivel=49
    .goto 1449,46.23,13.44
    .accept 4243 >>Acepta Buscando a Memo 01 - |cMC_FRIENDLY_Karna Tripirrem|r |cff9a9a9a(Karna Tripirrem, justo fuera)|r
    .req nivel=48
    >>A partir de aquí recoge cada Power Crystal (azul, verde, rojo, amarillo) y cada montón de Tierra de Un'Goro que encuentres: 20 para Hamuul y 5 más para Morterozugg si llevas Que jungla tan chunga.
step
    >>|cffffd100{area:538=Lakkari Tar Pits}|r
    >>Los pozos de alquitrán están justo al sur del refugio. Las Bestias Tar, los Rondadores Tar y los Trepadores Tar sueltan el Alquitrán muy pegajoso. Cuidado: los Rondadores llegan a nivel 54 y los Señores Tar están entre ellos: ve a por las Bestias Tar (50-51) y los Trepadores (51-52).
    .goto 1449,46.7,16.4,40,0
    .goto 1449,44.2,17.8,40,0
    .goto 1449,42.8,20.9,40,0
    .goto 1449,47.9,20.7,40,0
    .goto 1449,49.3,18.3,40,0
    .goto 1449,50.5,24.5,40,0
    .goto 1449,53.13,26.1,40,0
    .goto 1449,54.6,23.7,40,0
    .complete -4504,1 >>Recoge |cMC_LOOT_Alquitrán muy pegajoso|r (Señor Tar, Bestia Tar, Rondador Tar)
step
    >>|cffffd100Pterrordáctilo|r
    >>Los Pterrordáctilo (50-52) vuelan sobre el este del cráter, desde las laderas bajo el refugio hacia el sur; sus escamas palmeadas son para Shizzle, y el cartel de Spraggle Habitus pide diez. Deja los Pterrordáctilo demenciado del oeste para la ruta de los pilones.
    .goto 1449,50.56,10.59,15,0
    .goto 1449,56.8,11.7,40,0
    .goto 1449,57.2,8.5,40,0
    .goto 1449,66.37,29.23,40,0
    .goto 1449,67.94,33.74,40,0
    .goto 1449,72.64,31.7,34,0
    .goto 1449,70.82,27.12,30,0
    .goto 1449,79.12,40.3,40,0
    .complete -4503,2 >>Recoge |cMC_LOOT_Escama de pterrordax de telaraña|r (Pterrordáctilo, Pterrordáctilo volantón, Pterrordáctilo demenciado)
    .goto 1449,50.51,11.09,23,0
    .goto 1449,56.8,11.7,40,0
    .goto 1449,57.2,8.5,40,0
    .goto 1449,57.3,87.4,40,0
    .goto 1449,56.9,90.7,40,0
    .goto 1449,50.5,88.69,20,0
    .goto 1449,43.6,87.1,40,0
    .goto 1449,43.6,91.3,40,0
    .complete -4501,1 >>Mata |cMC_ENEMY_Pterrordáctilo|r
step
    >>|cffffd100Cristales de poder y tierra|r
    >>Los grupos de cristales están por todo el cráter, muchos alrededor de {area:537=Fire Plume Ridge}. Coge unos cuantos de más de cada color para los pilones.
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,62.1,40.4,40,0
    .goto 1449,74.7,29.7,40,0
    .goto 1449,80.7,61.2,40,0
    .goto 1449,69.5,69.5,40,0
    .goto 1449,62,85.2,40,0
    .goto 1449,45.7,92.5,40,0
    .complete -4284,1 >>Recoge |cMC_LOOT_Cristal de poder rojo|r (Cristal de poder rojo)
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.5,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .goto 1449,62.1,40.5,40,0
    .goto 1449,74.7,29.6,40,0
    .complete -4284,2 >>Recoge |cMC_LOOT_Cristal de poder amarillo|r (Cristal de poder amarillo)
    .goto 1449,54.1,18.1,40,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .goto 1449,62.05,40.53,15,0
    .goto 1449,74.8,29.6,40,0
    .complete -4284,3 >>Recoge |cMC_LOOT_Cristal de poder verde|r (Cristal de poder verde)
    .goto 1449,54.14,18.22,15,0
    .goto 1449,56.05,18.56,15,0
    .goto 1449,51.58,13.63,15,0
    .goto 1449,45.4,38.6,40,0
    .goto 1449,33.8,44.4,40,0
    .goto 1449,20.7,50,40,0
    .goto 1449,37.8,66.4,40,0
    .goto 1449,56.2,60.6,40,0
    .complete -4284,4 >>Recoge |cMC_LOOT_Cristal de poder azul|r (Cristal de poder azul)
step
    >>|cffffd100{area:538=Lakkari Tar Pits}: mátalos según te los encuentres|r
    >>Cabalga hacia el suroeste hasta {area:537=Fire Plume Ridge}, el volcán del centro del cráter. Los Despellejadores Sangrepétalo crecen al pie. Al sur de las aguas termales hay Huesos de dinosaurio en el suelo entre los Stegodons, y también los sueltan los Diemetradones cercanos, que llevan además las escamas que quiere Shizzle.
    .goto 1449,53.03,14.43,40,0
    .goto 1449,56.16,16.35,32,0
    .goto 1449,57.93,20.36,40,0
    .goto 1449,51.93,20.63,28,0
    .goto 1449,46.5,21.35,38,0
    .goto 1449,53.36,30.44,21,0
    .goto 1449,56.51,30.32,40,0
    .goto 1449,50.8,34.5,40,0
    .complete -4145,3 >>Mata |cMC_ENEMY_Despellejador Sangrepétalo|r
    .goto 1449,36.26,65.16
    .complete -3882,1 >>Recoge |cMC_LOOT_Hueso de dinosaurio|r (Hueso de dinosaurio)
    .goto 1449,34.9,62.8,40,0
    .goto 1449,43.93,61.75,15,0
    .goto 1449,46.75,63.81,17,0
    .goto 1449,50.87,62.59,34,0
    .goto 1449,50.3,71.27,23,0
    .goto 1449,56.48,71.7,40,0
    .goto 1449,57.2,80.4,40,0
    .goto 1449,60.1,62.1,40,0
    .complete -4503,1 >>Recoge |cMC_LOOT_Escama diemetradón de telaraña|r (Diemetradón viejo, Diemetradón joven, Diemetradón)
    .goto 1449,36.1,66.9,40,0
    .goto 1449,33.8,76.1,40,0
    .goto 1449,39.4,80.2,40,0
    .goto 1449,40.2,52.1,40,0
    .goto 1449,41.91,42.85,23,0
    .goto 1449,40.91,38.4,40,0
    .goto 1449,40.05,30.62,40,0
    .goto 1449,39.9,25.14,40,0
    .complete -4145,2 >>Mata |cMC_ENEMY_Trampero Sangrepétalo|r
step
    >>|cffffd100Equipo de investigación|r
    >>El equipo perdido de la expedición está en la jungla del suroeste.
    .goto 1449,38.34,65.87,8,0
    .goto 1449,38.47,66.31,8,0
    .complete -3881,2 >>Recoge |cMC_LOOT_Equipo de investigación|r (Equipo de investigación)
step
    .se onquest,4496
    >>|cffffd100{area:540=The Slithering Scar}|r
    >>Cuidado: los Trabajadores Gorishi que bajan del 45% de salud tienen un 50% de probabilidad de pedir ayuda a los aliados a menos de 25 m. Los Guardias de la colmena (54) y la Reina están dentro de la colmena: ve a por los Trabajadores y las Avispas de fuera.
    .goto 1449,46.4,73.4,40,0
    .goto 1449,44.4,76.7,40,0
    .goto 1449,47.7,76.5,40,0
    .goto 1449,44,80.8,40,0
    .goto 1449,51.6,73.1,26,0
    .goto 1449,50.9,76.9,40,0
    .complete -4496,1 >>Recoge |cMC_LOOT_Glándula secretora de olor Gorishi|r (Atracador Gorishi, Avispa Gorishi, Aguijonero Gorishi)
step
    >>|cffffd100{area:540=The Slithering Scar}|r
    .goto 1449,48.7,85.3
    .complete -3883,1 >>Usa |cMC_LOOT_Vial de raspadura sin usar|r
    .use 11132
    .goto 1449,48.7,85.3
    .complete -3883,1 >>Recoge |cMC_LOOT_Muestra de pared de colmena|r (Puesto de vigilancia de Pico Nidal)
step
    >>|cffffd100Abrecaminos Torwa|r
    >>Abrecaminos Torwa acampa en la esquina sureste del cráter.
    .goto 1449,71.51,76.01
    .accept 4290 >>Acepta La comida de Lar'korwi - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .req nivel=48
    .goto 1449,71.51,76.01
    .accept 87492 >>Acepta Uncanny Crystal - |cMC_FRIENDLY_Abrecaminos Torwa|r |cff9a9a9a(Abrecaminos Torwa: Uncanny Crystal, a poca distancia al oeste de su campamento)|r
    .req nivel=50
    .goto 1449,71.51,76.01
    .accept 4289 >>Acepta Los simios de Un'Goro - |cMC_FRIENDLY_Abrecaminos Torwa|r |cff9a9a9a(Abrecaminos Torwa: Los simios de Un'Goro, los gorilas de la meseta del noreste en la ruta de los pilones)|r
    .req nivel=47
step
    .se onquest,87494
    >>|cffffd100Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -87494 >>Entrega Microcrystal Contamination - |cMC_FRIENDLY_Abrecaminos Torwa|r
step
    >>|cffffd100Cadáver reciente de Tresadon|r
    >>Al norte de Torwa hay un Trillodón muerto junto al agua. El Cristal azul con daños está en el suelo, a poca distancia al oeste del campamento de Abrecaminos Torwa.
    .goto 1449,68.39,56.87,8,0
    .goto 1449,68.43,57.59,8,0
    .goto 1449,68.54,57.18,8,0
    .goto 1449,68.63,56.44,8,0
    .goto 1449,68.83,57.07,8,0
    .goto 1449,68.87,57.64,8,0
    .goto 1449,69.12,57.16,8,0
    .complete -4290,1 >>Recoge |cMC_LOOT_Trozo de trillanodonte muerto|r (Cadáver reciente de Tresadon)
    .goto 1449,66.3,75.2
    .complete -87492,1 >>Recoge |cMC_LOOT_Cristal azul con daños|r (Damaged Blue Crystal)
step
    >>|cffffd100Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -4290 >>Entrega La comida de Lar'korwi - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -87492 >>Entrega Uncanny Crystal - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .accept 4291 >>Acepta Una aroma irresistible para Lar'korwi - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .req nivel=48;pre=4290
step
    >>|cffffd100Amigos de Lar'korwi|r
    >>Los Amigos de Lar'korwi merodean por la jungla al noroeste de Abrecaminos Torwa.
    .goto 1449,67,73,40,0
    .goto 1449,61.72,71.35,22,0
    .goto 1449,62.42,65.91,20,0
    .goto 1449,67.3,60.61,40,0
    .goto 1449,62.5,78.5,40,0
    .goto 1449,58.38,77.8,15,0
    .complete -4291,1 >>Recoge |cMC_LOOT_Glándula de feromonas de ravasaurio|r (Amigo de Lar'korwi)
step
    >>|cffffd100Una balsa estropeada|r
    >>La balsa está en la orilla del lago del sureste; la mochila pequeña está en el agua, a su lado.
    .goto 1449,63.22,68.8
    .accept 3844 >>Acepta Un secreto bien guardado - |cMC_FRIENDLY_Una balsa estropeada|r
    .req nivel=47
    .goto 1449,63,69.04
    .turnin -3844 >>Entrega Un secreto bien guardado - |cMC_FRIENDLY_Un paquetito|r
    .goto 1449,63,69.04
    .accept 3845 >>Acepta Un secreto bien guardado - |cMC_FRIENDLY_Un paquetito|r
    .req nivel=47;pre=3844
    .goto 1449,63.1,69.1
    .complete -3845,1 >>Recoge |cMC_LOOT_Brújula grande|r
    .goto 1449,63.1,69.1
    .complete -3845,2 >>Recoge |cMC_LOOT_Pliego de mapa enrollado|r
    .goto 1449,63.1,69.1
    .complete -3845,3 >>Recoge |cMC_LOOT_Llave con cabeza de león|r
step
    >>|cffffd100Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -4291 >>Entrega Una aroma irresistible para Lar'korwi - |cMC_FRIENDLY_Abrecaminos Torwa|r
step
    >>|cffffd100Latigadores y Trilladores|r
    >>Cabalga hacia el norte por el lado este. La jungla está llena de Latigadores y Trilladores pétalo de sangre.
    .goto 1449,75.1,48.6,40,0
    .goto 1449,72.3,39.2,40,0
    .goto 1449,67.78,33.35,40,0
    .goto 1449,65.35,35.65,40,0
    .goto 1449,65.82,29.31,40,0
    .goto 1449,61.1,27.6,40,0
    .goto 1449,57.77,36.44,40,0
    .goto 1449,60.4,40.1,40,0
    .complete -4145,4 >>Mata |cMC_ENEMY_Trillador Sangrepétalo|r
step
    >>|cffffd100{zone:1449=Un'Goro Crater}: mata a estos según te los encuentres|r
    >>El cajón de la expedición está en un campamento abandonado de la jungla oriental.
    .goto 1449,74.5,44.1,40,0
    .goto 1449,74.3,37.5,40,0
    .goto 1449,68.8,33.85,40,0
    .goto 1449,64.68,30.64,40,0
    .goto 1449,67.43,25.35,32,0
    .goto 1449,69.42,22.64,40,0
    .goto 1449,61.1,38.8,40,0
    .goto 1449,56.5,35.67,40,0
    .complete -4145,1 >>Mata |cMC_ENEMY_Azotador Sangrepétalo|r
    .goto 1449,68.5,36.5
    .complete -3881,1 >>Recoge |cMC_LOOT_Cajón de alimentos|r (Cajón de comestibles)
step
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,44.12,11.68
    .turnin -4503 >>Entrega El aparato volador de Shizzle - |cMC_FRIENDLY_Shizzle|r
    .goto 1449,45.48,8.88
    .turnin -4145 >>Entrega Larion y Muigin - |cMC_FRIENDLY_Larion|r
    .goto 1449,45.48,8.88
    .accept 4147 >>Acepta El taller de Marvon - |cMC_FRIENDLY_Larion|r
    .req nivel=47;pre=4145
    .goto 1449,44.77,8.02
    .turnin -3845 >>Entrega Un secreto bien guardado - |cMC_FRIENDLY_Linken|r
    .goto 1449,44.77,8.02
    .accept 3908 >>Acepta Un secreto bien guardado - |cMC_FRIENDLY_Linken|r
    .req nivel=47;pre=3845
    .goto 1449,43.82,7.24
    .turnin -3881 >>Entrega Expedición Salvación
    .goto 1449,43.82,7.24
    .turnin -3884 >>Entrega Diario de Williden
    .req pronta=1
    .goto 1449,43.78,7.35
    .turnin -3883 >>Entrega Ecología alienígena
    .goto 1449,43.43,7.54
    .turnin -3882 >>Entrega Choca esos huesos - |cMC_FRIENDLY_Chispik Nilminer|r
    .goto 1449,41.83,2.57
    .turnin -4284 >>Entrega Cristales de poder - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .accept 4285 >>Acepta La Torre del Norte - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=4284
    .goto 1449,41.83,2.57
    .accept 4287 >>Acepta La Torre del Este - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=4284
    .goto 1449,41.83,2.57
    .accept 4288 >>Acepta La Torre del Oeste - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=4284
    .goto 1449,43.57,8.33
    .accept 4492 >>Acepta ¡Perdido! - |cMC_FRIENDLY_Spraggle Habitus|r
    .req nivel=50
    >>Guarda El taller de Marvon, de Larion, y la carta de Linken para guías posteriores.
step
    >>|cffffd100Pilón del norte|r
    >>El pilón está en la ladera al este del refugio.
    .goto 1449,56.52,12.54
    .complete -4285,1 >>Interactúa con |cMC_PICK_Torreta de cristal norte|r
step
    >>|cffffd100Gorilas|r
    >>Los gorilas viven en la meseta del noreste: Abrecaminos Torwa quiere dos pieles de cada tipo, y los Atronadores (52-53) son los más grandes. No entres en la cueva más profunda: allí vive U'cha.
    .goto 1449,67.52,16.75
    .turnin -4243 >>Entrega Buscando a Memo 01 - |cMC_FRIENDLY_Memo 01|r
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.6,19.7,15,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,1 >>Recoge |cMC_LOOT_Pelambre de gorila de Un'Goro|r (Gorila de Un'Goro)
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,2 >>Recoge |cMC_LOOT_Pelambre de vapuleador de Un'Goro|r (Vapuleador de Un'Goro)
    .goto 1449,68.5,16.9,40,0
    .goto 1449,67.9,14.9,40,0
    .goto 1449,65.5,15.9,40,0
    .goto 1449,62.2,17.4,40,0
    .complete -4289,3 >>Recoge |cMC_LOOT_Pelambre de Tronador de Un'Goro|r (Tronador de Un'Goro)
    >>Después Memo 01 pide una Envoltura de mitril, un objeto de Engineering. Omítela salvo que tengas una.
step
    >>|cffffd100{zone:1449=Un'Goro Crater}: mata a estos según te los encuentres|r
    >>Cuidado: los trabajadores Gorishi pueden pedir ayuda en 25 metros cuando bajan del 45% de vida; los silíticos lanzan {spell:8137=Silithid Pox} y los túnelers y el guardia del panal usan {spell:14120=Tunneler Acid}.
    .goto 1449,69.4,21.8,40,0
    .goto 1449,59.7,34.7,40,0
    .goto 1449,57.4,36.6,40,0
    .goto 1449,50.3,47.7,40,0
    .goto 1449,39.9,38.1,40,0
    .goto 1449,33.1,22.4,40,0
    .goto 1449,49.7,15.9,40,0
    .goto 1449,40.8,59.7,40,0
    .complete -4496,2 >>Recoge |cMC_LOOT_Tierra de Un'Goro|r (Trillador Sangrepétalo, Guardia de la colmena Gorishi, Trabajador Gorishi)
step
    >>|cffffd100Pilón del este|r
    >>Baja por el lado este del cráter hasta el pilón de los acantilados orientales.
    .goto 1449,77.16,49.98
    .complete -4287,1 >>Interactúa con |cMC_PICK_Torre de cristal Este|r
step
    >>|cffffd100Abrecaminos Torwa|r
    >>El campamento de Abrecaminos Torwa está en la esquina sureste, a poca distancia de {area:1942=The Marshlands}.
    .goto 1449,71.51,76.01
    .turnin -4289 >>Entrega Los simios de Un'Goro - |cMC_FRIENDLY_Abrecaminos Torwa|r
step
    .se onquest,87494
    >>|cffffd100Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -87494 >>Entrega Microcrystal Contamination - |cMC_FRIENDLY_Abrecaminos Torwa|r
step
    >>|cffffd100Pilón del oeste|r
    >>Cruza el sur del cráter hasta el pilón de los acantilados occidentales.
    .goto 1449,23.86,59.19
    .complete -4288,1 >>Interactúa con |cMC_PICK_Torreta de cristal oeste|r
step
    >>|cffffd100Pterrordáctilo demenciado: mátalos según te los encuentres|r
    >>Los Pterrordáctilo demenciado vuelan sobre los acantilados del oeste, alrededor del pilón. Cuidado: los más grandes son de nivel 54; atráelos de uno en uno.
    .goto 1449,21.3,60,40,0
    .goto 1449,23.8,59.8,40,0
    .goto 1449,27.7,55,40,0
    .goto 1449,28.5,46.9,40,0
    .goto 1449,32.5,42.7,40,0
    .goto 1449,34.4,44.9,40,0
    .goto 1449,34.6,39.7,40,0
    .goto 1449,32.6,37.2,40,0
    .complete -4501,2 >>Mata |cMC_ENEMY_Pterrordáctilo demenciado|r
step
    >>|cffffd100Krakle|r
    >>El goblin Krakle está en {area:543=Golakka Hot Springs}, justo al este del pilón.
    .goto 1449,30.83,50.54
    .accept 974 >>Acepta Busca la fuente - |cMC_FRIENDLY_Krakle|r
    .req nivel=51
step
    >>|cffffd100Termómetro de Krakle|r
    .goto 1449,49.7,45.6
    .complete -974 >>Completa Busca la fuente
step
    >>|cffffd100Krakle|r
    .goto 1449,30.94,50.25
    .turnin -974 >>Entrega Busca la fuente - |cMC_FRIENDLY_Krakle|r
    .goto 1449,30.94,50.25
    .accept 980 >>Acepta Nuevos manantiales - |cMC_FRIENDLY_Krakle|r
    .req nivel=51;pre=974
    >>Krakle te envía con Donova Cubilnevado en {zone:1452=Winterspring}: guárdala.
step
    >>|cffffd100Ringo|r
    .goto 1449,51.84,49.92
    .turnin -4492 >>Entrega ¡Perdido! - |cMC_FRIENDLY_Ringo|r
    .goto 1449,51.84,49.92
    .accept 4491 >>Acepta Un poco de ayuda de mis amigos - |cMC_FRIENDLY_Ringo|r
    .req nivel=50;pre=4492
step
    >>|cffffd100Escolta a Ringo|r
    .complete -4491 >>Completa Un poco de ayuda de mis amigos
step
    >>|cffffd100J.D. Collie|r
    .goto 1449,43.57,8.33
    .turnin -4491 >>Entrega Un poco de ayuda de mis amigos - |cMC_FRIENDLY_Spraggle Habitus|r
    .goto 1449,43.57,8.33
    .turnin -4501 >>Entrega Cuidado con los pterrordáctilos - |cMC_FRIENDLY_Spraggle Habitus|r
    .goto 1449,41.83,2.57
    .turnin -4285 >>Entrega La Torre del Norte - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .turnin -4287 >>Entrega La Torre del Este - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .turnin -4288 >>Entrega La Torre del Oeste - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .accept 4321 >>Acepta Entender el significado - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;todas=4285+4287+4288
    .goto 1449,41.83,2.57
    .turnin -4321 >>Entrega Entender el significado - |cMC_FRIENDLY_J.D. Collie|r
step
    >>|cffffd100A {area:976=Gadgetzan}|r
    .goto 1446,52.5,27.9,20
step
    .se complete,5863
    >>|cffffd100Andi Lynn|r
    >>La piedra de hogar te deja en {area:976=Gadgetzan}: Andi Lynn recibe {area:983=Dunemaul Compound}.
    .goto 1446,52.74,27.44
    .turnin -5863 >>Entrega El Territorio Machacaduna - |cMC_FRIENDLY_Andi Lynn|r
step
    .se complete,3362
    >>|cffffd100Tran'rek|r
    >>Tran'rek está junto al maestro de jinetes del viento.
    .goto 1446,51.5,26.73
    .turnin -3362 >>Entrega El Valle Cardizal - |cMC_FRIENDLY_Tran'rek|r
step
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,51.5,26.73
    .turnin -4504 >>Entrega Superpegajoso - |cMC_FRIENDLY_Tran'rek|r
step
    .se onquest,4496
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,50.88,26.96
    .turnin -4496 >>Entrega Que jungla tan chunga - |cMC_FRIENDLY_Alquimista Morterozugg|r
step << Hunter/Shaman
    >>|cffffd100{area:1637=Orgrimmar}|r
    >>Vuela a {area:1637=Orgrimmar} y entrena antes del barco a {area:16727=Powderfuse Port}: la parada en {zone:1458=Undercity} más adelante en esta guía no tiene instructor de cazador ni de chamán.
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
    .goto 1454,38.68,36.64 << Shaman
    .goto 1454,66.91,19.95 << Hunter
    .trainer >>Entrena tus hechizos de clase
step << Hunter/Shaman
    >>|cffffd100Vuelve a {area:976=Gadgetzan}|r
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step
    >>|cffffd100Barco a {area:16727=Powderfuse Port}|r
    .goto 1446,67,23.91
    .accept 4324 >>Acepta Yuka Llavenrosca - |cMC_FRIENDLY_Yorba Llavenrosca|r |cff9a9a9a(Yorba Llavenrosca, en el muelle: para el Yuka Llavenrosca en {area:251=Flame Crest}, más tarde en esta guía)|r
    .req nivel=48;fechada=4136
step
    >>|cffffd100{zone:1418=Badlands}|r
    >>Sal del {zone:2548=Riverglades} a pie hacia el noroeste, al norte de {area:16685=Twilight's Shroud}, hacia el {zone:1418=Badlands}.
    .goto 1418,3.4,48.1,20
step
    >>|cffffd100{area:340=Kargath}|r
    >>{area:340=Kargath} está construido en los acantilados del borde oeste de {zone:1418=Badlands}.
    .goto 1418,3.5,48
    .accept 3821 >>Acepta Roca Machacamiedo - |cMC_FRIENDLY_Thal'trak Colmorgullo|r
    .req nivel=48
step
    .se group
    >>|cffffd100Truenozón|r
    .goto 1418,3.25,48.23
    .accept 3906 >>Acepta La discordia de las llamas - |cMC_FRIENDLY_Truenozón|r
    .req nivel=48
step
    .se turnedin,3443
    .se level,>=,52
    >>|cffffd100Hacia {zone:1427=Searing Gorge}|r
    .goto 1427,39.1,39,20
step
    .se level,>=,52
    >>|cffffd100Kalaran Espada del Viento|r
    .goto 1427,39.13,38.99
    .accept 3452 >>Acepta El soporte para la llama - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3443
step
    .se onquest,3452
    .se level,>=,52
    >>|cffffd100El soporte para la llama|r
    .goto 1427,23.5,36.5
    .complete -3452,1 >>Recoge |cMC_LOOT_Símbolo de Ragnaros|r (Chamán Oscuro Crepuscular, Guardia de Fuego Crepuscular)
step
    >>|cffffd100Kalaran Espada del Viento|r
    .goto 1427,38.82,39.03
    .turnin -3452 >>Entrega El soporte para la llama - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .goto 1427,38.82,39.03
    .accept 3453 >>Acepta La Antorcha de Reprensión - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3452
step
    .se onquest,3453
    >>|cffffd100La Antorcha de Reprensión|r
    >>Escucha la historia de Kalaran Espada del Viento una vez más.
    .goto 1427,39.1,39
    .complete -3453,1 >>Habla con |cMC_FRIENDLY_Kalaran Espada del Viento|r
step
    >>|cffffd100Kalaran Espada del Viento|r
    >>La Antorcha de Reprensión está en el suelo a los pies de Kalaran Espada del Viento; Escudero Maltrake está a su lado.
    .goto 1427,39.13,38.99
    .turnin -3453 >>Entrega La Antorcha de Reprensión - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .goto 1427,39.13,38.99
    .accept 3454 >>Acepta La Antorcha de Reprensión - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3453
    .goto 1427,39.02,39.21
    .turnin -3454 >>Entrega La Antorcha de Reprensión - |cMC_FRIENDLY_Antorcha de retribución|r
    .goto 1427,38.97,39.29
    .accept 3462 >>Acepta Escudero Maltrake - |cMC_FRIENDLY_Kalaran Espada del Viento|r
    .req nivel=40;pre=3454
    .goto 1427,39.09,39.26
    .turnin -3462 >>Entrega Escudero Maltrake - |cMC_FRIENDLY_Escudero Maltrake|r
    .goto 1427,39.09,39.26
    .accept 3463 >>Acepta ¡Préndelas fuego! - |cMC_FRIENDLY_Escudero Maltrake|r
    .req nivel=40;pre=3462
step
    >>|cffffd100Braseros de centinela|r
    .goto 1427,33.3,54.5
    .complete -3463,4 >>Interactúa con |cMC_PICK_Blandón de centinela|r
    .goto 1427,35.7,60.7
    .complete -3463,1 >>Interactúa con |cMC_PICK_Blandón de centinela|r
    .goto 1427,44,60.9
    .complete -3463,2 >>Interactúa con |cMC_PICK_Blandón de centinela|r
    .goto 1427,50.1,54.8
    .complete -3463,3 >>Interactúa con |cMC_PICK_Blandón de centinela|r
step
    >>|cffffd100Escudero Maltrake|r
    .goto 1427,39.4,38.95
    .turnin -3463 >>Entrega ¡Préndelas fuego! - |cMC_FRIENDLY_Escudero Maltrake|r
    .goto 1427,39.02,38.68
    .accept 3481 >>Acepta Abalarios... - |cMC_FRIENDLY_Tesoro del Vuelo Negro|r
    .req nivel=40;pre=3463
    .goto 1427,39.02,38.68
    .turnin -3481 >>Entrega Abalarios... - |cMC_FRIENDLY_Tesoro del Vuelo Negro|r
step
    .se !taxi,70
    .goto 1427,34.8,83,20
step
    .se onquest,3906
    >>|cffffd100Maestro Supremo Pyron|r
    .goto 1427,25.4,80.1
    .complete -3906,1 >>Mata |cMC_ENEMY_Maestro Supremo Pyron|r
step
    >>|cffffd100{area:251=Flame Crest}|r
    >>La montaña te deja salir junto a {area:252=Blackrock Stronghold}, lleno de orcos de nivel 55-57. Sigue el camino hacia el este por los acantilados del norte hasta el campamento de la Horda en {area:251=Flame Crest}.
    .goto 1428,65.56,24.21
    .fp Flame Crest,70 >>Aprende la ruta de vuelo: {area:251=Flame Crest}
    .goto 1428,65.22,24.05
    .accept 4296 >>Acepta La tablilla de los Siete - |cMC_FRIENDLY_Maxwort Suprandor|r
    .req nivel=50
    .goto 1428,65.17,23.97
    .accept 4726 >>Acepta Esencia de cría - |cMC_FRIENDLY_Tinkee Vaporio|r
    .req nivel=50
    .goto 1428,65.92,22.02
    .turnin -4324 >>Entrega Yuka Llavenrosca - |cMC_FRIENDLY_Yuka Llavenrosca|r
step
    >>|cffffd100Sha'ni Colminilludo|r
    >>Sigue los acantilados hacia el sur hasta Roca Machacamiedo, la colina de los ogros Pirontraña. Los restos de Sha'ni Colminilludo están al pie.
    .goto 1428,79.91,45.38
    .turnin -3821 >>Entrega Roca Machacamiedo - |cMC_FRIENDLY_Sha'ni Colminilludo|r
step
    .se level,>=,53
    >>|cffffd100Sha'ni Colminilludo|r
    >>Solo a partir del nivel 53: su siguiente encargo es Krom'Grul (54), que recorre las cuevas de Roca Machacamiedo entre ogros de nivel 50-53.
    .goto 1428,79.91,45.38
    .accept 3822 >>Acepta Krom'Grul - |cMC_FRIENDLY_Sha'ni Colminilludo|r
    .req nivel=48;pre=3821
step
    .se onquest,3822
    >>|cffffd100Krom'Grul|r
    >>Krom'Grul recorre las cuevas y túneles de mina de Roca Machacamiedo; si no está, limpia los ogros de las entradas hasta que vuelva.
    .goto 1428,79.66,47.43
    .complete -3822,1 >>Recoge |cMC_LOOT_Aro de Sha'ni|r (Krom'Grul) |cff9a9a9a(Bajo tierra)|r
step
    .se turnedin,3481
    >>|cffffd100Cyrus Therepentio|r
    .goto 1428,94.89,31.6
    .accept 4022 >>Acepta Un sabor a llamarada - |cMC_FRIENDLY_Cyrus Therepentio|r |cff9a9a9a(Bajo tierra)|r
    .req nivel=52;pre=3481;fechada=4023
    .goto 1428,94.4,31.8
    .complete -4022,1 >>Recoge |cMC_LOOT_Muda de piel de vuelo negro|r (Draco Negro demenciado) |cff9a9a9a(Muda de piel de vuelo negro, del tesoro)|r
    .goto 1428,95.1,31.6
    .complete -4022,2 >>Habla con |cMC_FRIENDLY_Cyrus Therepentio|r
    .goto 1428,95.22,31.64
    .turnin -4022 >>Entrega Un sabor a llamarada - |cMC_FRIENDLY_Cyrus Therepentio|r
step
    >>|cffffd100{area:250=Ruins of Thaurissan}: mátalos según te los encuentres|r
    .goto 1428,80.23,28.97,40,0
    .goto 1428,85.6,32.2,40,0
    .goto 1428,89.3,32.1,40,0
    .goto 1428,91.8,31.9,40,0
    .goto 1428,91.9,36.9,40,0
    .complete -4726,1 >>Recoge |cMC_LOOT_Esencia de cría|r (Esencia de cría)
    .goto 1428,81,28
    .complete -4726,1 >>Usa |cMC_LOOT_Draco-Incarcinatrix 900|r
    .use 12284
    .goto 1428,54.1,40.8
    .complete -4296,1 >>Recoge |cMC_LOOT_Trascripción de tablilla|r (Tablilla de los Siete)
step
    >>|cffffd100{area:251=Flame Crest}|r
    >>Vuelve al noreste, a {area:251=Flame Crest}.
    .goto 1428,65.22,24.05
    .turnin -4296 >>Entrega La tablilla de los Siete - |cMC_FRIENDLY_Maxwort Suprandor|r
    .goto 1428,65.17,23.97
    .turnin -4726 >>Entrega Esencia de cría - |cMC_FRIENDLY_Tinkee Vaporio|r
    .goto 1428,65.17,23.97
    .accept 4808 >>Acepta Felnok Acerovera - |cMC_FRIENDLY_Tinkee Vaporio|r
    .req nivel=50;pre=4726
    >>Guarda la carta de Tinkee Vaporio: Felnok Acerovera está en {area:2255=Everlook}, {zone:1452=Winterspring}.
step
    >>|cffffd100{area:340=Kargath}|r
    .fly Kargath,340 >>Vuela a {area:340=Kargath}
step
    .se onquest,3822
    >>|cffffd100Thal'trak Colmorgullo|r
    .goto 1418,3.37,48.08
    .turnin -3822 >>Entrega Krom'Grul - |cMC_FRIENDLY_Thal'trak Colmorgullo|r
step
    .se complete,3906
    >>|cffffd100Truenozón|r
    .goto 1418,3.25,48.23
    .turnin -3906 >>Entrega La discordia de las llamas - |cMC_FRIENDLY_Truenozón|r
step
    >>|cffffd100Vuela a {area:1497=Undercity}|r
    .fly Undercity,1497 >>Vuela a {area:1497=Undercity}
step
    >>|cffffd100Presagista Balthazad|r
    .goto 1458,67.01,42.74
    .accept 5094 >>Acepta Un llamamiento a las armas: las Tierras de la Peste - |cMC_FRIENDLY_Presagista Balthazad|r |cff9a9a9a(Presagista Balthazad, Barrio del Comercio, junto al maestro de murciélagos)|r
    .req nivel=50;fechada=5096+5093+5095
step
    >>|cffffd100Oran Contorpiente|r
    >>Oran Contorpiente está en Barrio de la Magia.
    .goto 1458,73.09,33.29
    .turnin -2782 >>Entrega El secreto de Rin'ji - |cMC_FRIENDLY_Oran Contorpiente|r
    .goto 1458,73.09,33.29
    .turnin -8273 >>Entrega La gratitud Oran - |cMC_FRIENDLY_Oran Contorpiente|r
step
    .se complete,2995
    >>|cffffd100Oran Contorpiente|r
    >>Oran Contorpiente está en Barrio de la Magia.
    .goto 1458,73.09,33.29
    .turnin -2995 >>Entrega Líneas de comunicación - |cMC_FRIENDLY_Oran Contorpiente|r
step
    >>|cffffd100{zone:1458=Undercity}|r
    .goto 1458,48.89,70.94
    .accept 3568 >>Acepta La filtración de la Corrupción - |cMC_FRIENDLY_Químico Cuely|r
    .req nivel=45
    .goto 1458,49.8,68.65
    .turnin -864 >>Entrega Regresa junto a la boticaria Zinge - |cMC_FRIENDLY_Boticaria Zinge|r
    .goto 1458,47.49,19.26 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,83.91,72.08 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.08,17.04 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,47.36,15.24 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.07,14.36 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .goto 1458,85.92,15.46 << Warrior/Paladin/Rogue/Priest/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Paladin/Rogue/Priest/Mage/Warlock
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83.3,72.3,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Sal de {zone:1458=Undercity} y cabalga hacia el este por el camino a través de {zone:1420=Tirisfal Glades} hasta {area:152=The Bulwark}, el fuerte de los Renegados en la frontera.
    >>Equípate Comisión de El Alba Argenta: las piedras de la Plaga solo caen mientras lo llevas.
    .goto 1420,83.04,68.88
    .turnin -5094 >>Entrega Un llamamiento a las armas: las Tierras de la Peste - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .goto 1420,83.04,68.88
    .accept 5096 >>Acepta Distracción Escarlata - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .req nivel=50
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Recoge |cMC_LOOT_Llama en una botella|r (1) |cff9a9a9a(Llama en una botella, de Caja de bombas incendiarias junto a Derrington: Distracción Escarlata, hecha a la vuelta)|r
    .goto 1420,83.11,68.58
    .turnin -5405 >>Entrega Comisión de El Alba Argenta - |cMC_FRIENDLY_Oficial Argenta Garush|r
step
    >>|cffffd100Janice Piedra Mácula|r
    >>Retrocede unos pasos hacia el oeste hasta la Granja Piedra Vil, la primera granja del camino; Janice Piedra Mácula espera en la casa.
    .goto 1422,38.31,54.07
    .accept 5021 >>Acepta Más vale tarde que nunca - |cMC_FRIENDLY_Janice Piedra Mácula|r |cff9a9a9a(Piso de arriba)|r
    .req nivel=50
    .goto 1422,38.69,55.33
    .turnin -5021 >>Entrega Más vale tarde que nunca - |cMC_FRIENDLY_Paquete de Janice|r
    .goto 1422,38.69,55.33
    .accept 5023 >>Acepta Más vale tarde que nunca - |cMC_FRIENDLY_Paquete de Janice|r
    .req nivel=50;pre=5021
    >>Guarda el paquete: Sobrestante real Bauhaus está en {zone:1458=Undercity}. La siguiente guía empieza con Mulgris Riohondo junto a {area:202=Writhing Haunt}, al sureste de aquí.
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/50-60/02-felwood
#levels 53-54
#name 53-54 {zone:1447=Azshara} & {zone:1448=Felwood}
#group Magrão Community
#next P:horde/50-60/03-winterspring

step
    >>|cffffd100Mulgris Riohondo|r
    >>Acampa junto a {area:202=Writhing Haunt}, al sureste de {area:200=Dalson's Tears}.
    .goto 1422,53.58,64.66
    .accept 4984 >>Acepta La naturaleza también sufre - |cMC_FRIENDLY_Mulgris Riohondo|r |cff9a9a9a(Dentro)|r
    .req nivel=51
step
    >>|cffffd100Lobos malsanos|r
    >>Los lobos deambulan por los campos entre Andorhal, {area:200=Dalson's Tears} y {area:202=Writhing Haunt}. Termínalos en el camino de vuelta al este. Cuidado: los más grandes son de nivel 54; atráelos de uno en uno.
    .goto 1422,50.7,63.9,40,0
    .goto 1422,51.7,60.8,40,0
    .goto 1422,51.3,57.97,26,0
    .goto 1422,46.02,59.04,37,0
    .goto 1422,42.91,56.77,23,0
    .goto 1422,45.3,48.9,40,0
    .goto 1422,44.6,46.1,40,0
    .goto 1422,47.3,47.2,40,0
    .complete -4984,1 >>Mata |cMC_ENEMY_Lobo malsano|r
step
    >>|cffffd100Granja de {area:200=Dalson's Tears}|r
    >>El diario está en la granja, el armario dentro y la letrina detrás. Un Esqueleto deambulante lleva la llave de la letrina; Granjero Dalson aparece al abrir la letrina y lleva la llave del armario.
    .goto 1422,47.74,50.73
    .turnin -5058 >>Entrega El diario de la señorita Dalson - |cMC_FRIENDLY_Diario de la señora Dalson|r
    .goto 1422,47.7,49.9
    .collect 12738,1 >>Recoge |cMC_LOOT_Llave del excusado de Dalson|r (1)
    .goto 1422,48.1,49.7
    .collect 12739,1 >>Recoge |cMC_LOOT_Llave del armario de Dalson|r (1)
    .goto 1422,47.98,49.61
    .turnin -5059 >>Entrega Encierro - |cMC_FRIENDLY_Baños|r
    .goto 1422,47.34,49.69
    .turnin -5060 >>Entrega Encierro - |cMC_FRIENDLY_Armario cerrado|r
step
    >>|cffffd100Mulgris Riohondo|r
    .goto 1422,53.56,64.51
    .turnin -4984 >>Entrega La naturaleza también sufre - |cMC_FRIENDLY_Mulgris Riohondo|r
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83.2,68.5,20
step
    .se !onquest,5096
    .se !turnedin,5096
    >>|cffffd100Sumo ejecutor Derrington|r
    >>Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen.
    .goto 1420,83.04,68.88
    .accept 5096 >>Acepta Distracción Escarlata - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .req nivel=50
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Recoge |cMC_LOOT_Llama en una botella|r (1) |cff9a9a9a(Llama en una botella, de Caja de bombas incendiarias junto a Derrington)|r
step
    .se onquest,5096
    .se !has,12814,1
    .se !complete,5096
    >>|cffffd100Caja de bombas incendiarias|r
    >>Distracción Escarlata necesita una Llama en una botella para quemar la tienda de mando: coge una de Caja de bombas incendiarias junto a Sumo ejecutor Derrington.
    .goto 1420,83.08,69.09
    .collect 12814,1 >>Recoge |cMC_LOOT_Llama en una botella|r (1) |cff9a9a9a(Llama en una botella, de Caja de bombas incendiarias)|r
step
    .se !turnedin,5096
    >>|cffffd100Campamento avanzado Escarlata|r
    >>Desde {area:152=Bulwark}, sigue el camino al este hacia {zone:1422=Western Plaguelands}. Las tiendas de la Cruzada Escarlata están justo pasada la granja de Piedramácula, entre {area:199=Felstone Field} y {area:200=Dalson's Tears}. Quema la tienda de mando con Llama en una botella y planta el estandarte de la Plaga.
    .complete -5096 >>Completa Distracción Escarlata
step
    >>|cffffd100{area:152=Bulwark}|r
    >>Cabalga al suroeste pasando la granja de Piedramácula y sigue el camino al oeste de vuelta a {area:152=Bulwark}.
    .goto 1420,83.11,68.58
    .turnin -5407 >>Entrega Piedras de la Plaga del invasor - |cMC_FRIENDLY_Oficial Argenta Garush|r
    .req pronta=1
    .goto 1420,83.11,68.58
    .turnin -5408 >>Entrega Piedras de la Plaga del esbirro - |cMC_FRIENDLY_Oficial Argenta Garush|r
    .req pronta=1
    .goto 1420,83.04,68.88
    .turnin -5096 >>Entrega Distracción Escarlata - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .goto 1420,83.04,68.88
    .accept 5098 >>Acepta Todas las atalayas - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .req nivel=50;pre=5096
    .goto 1420,83.04,68.88
    .accept 5228 >>Acepta Los calderos de la Plaga - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .req nivel=50;pre=5096
    .goto 1420,82.95,71.84
    .turnin -5228 >>Entrega Los calderos de la Plaga - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .goto 1420,82.95,71.84
    .accept 5229 >>Acepta Objetivo: Campo de Piedra Mácula - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .req nivel=50;pre=5228
    >>Las atalayas de Derrington y el caldero de Vandis se hacen en una visita posterior: guárdalas.
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,61.8,59.2,20
step << Paladin
    .se level,>=,54
    >>|cffffd100Instructor de paladines|r
    .goto 1420,60.15,52.6 << Paladin
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Shari Fontana en {zone:1420=Tirisfal Glades}; {zone:1454=Orgrimmar} no tiene instructor de paladines)|r << Paladin
step
    >>|cffffd100Zepelín a {zone:1454=Orgrimmar}|r
    .goto 1420,60.7,58.9,20
step
    >>|cffffd100{zone:1454=Orgrimmar}|r
    .goto 1454,51.5,45.6,20
step
    .se complete,4300
    >>|cffffd100Jes'rimon|r
    .goto 1454,55.49,34.12
    .turnin -4300 >>Entrega Armas con filo de hueso - |cMC_FRIENDLY_Jes'rimon|r
step
    >>|cffffd100Vuela a {area:1237=Valormok}|r
    .fly Valormok,1237 >>Vuela a {area:1237=Valormok}
step
    >>|cffffd100{area:1237=Valormok}|r
    .goto 1447,22.43,51.46
    .accept 3517 >>Acepta El robo de conocimientos - |cMC_FRIENDLY_Jediga|r
    .req nivel=45
    .goto 1447,22.27,51.55
    .accept 3505 >>Acepta Traición - |cMC_FRIENDLY_Ag'tor Puñosangre|r
    .req nivel=44
    .goto 1447,22.4,51.88
    .accept 91568 >>Acepta Long Walks on the Beach - |cMC_FRIENDLY_Izvi Gildfizz|r
    .req nivel=45
    .goto 1447,22.4,51.88
    .accept 91569 >>Acepta Blue Gold - |cMC_FRIENDLY_Izvi Gildfizz|r |cff9a9a9a(Izvi Gildfizz: Blue Gold, una varita de los arcanistas elfos de sangre)|r
    .req nivel=45
step
    >>|cffffd100{area:1221=Ruins of Eldarath}: mátalos según te los encuentres|r
    >>Cabalga al este hasta las ruinas de la costa. Las cuatro tablillas están entre las ruinas, custodiadas por nagas Látigo de Ira (52-55): atráelos de uno en uno.
    .goto 1447,34.2,57.8,8,0
    .goto 1447,34.65,55.61,8,0
    .goto 1447,34.78,51.35,8,0
    .goto 1447,35.7,56.51,8,0
    .goto 1447,35.9,59,8,0
    .goto 1447,36.11,59.86,8,0
    .goto 1447,36.2,52.6,8,0
    .goto 1447,36.4,53.94,8,0
    .complete -3517,3 >>Recoge |cMC_LOOT_Tablilla de Markri|r (Tablilla de Markri)
    .goto 1447,34.1,50.5,8,0
    .goto 1447,34.3,55.2,8,0
    .goto 1447,35.15,55.98,8,0
    .goto 1447,35.19,58.02,8,0
    .goto 1447,35.79,56.43,8,0
    .goto 1447,35.9,59,8,0
    .goto 1447,35.93,53.58,8,0
    .goto 1447,36,57.6,8,0
    .complete -3517,1 >>Recoge |cMC_LOOT_Tablilla de Beth'Amara|r (Tablilla de Beth'Amara)
    .goto 1447,34.59,55.64,8,0
    .goto 1447,34.62,57.08,8,0
    .goto 1447,35.6,55.9,8,0
    .goto 1447,35.9,53.5,8,0
    .goto 1447,36.1,59.9,8,0
    .goto 1447,36.44,53.91,8,0
    .goto 1447,36.74,56.33,8,0
    .goto 1447,36.9,49.6,8,0
    .complete -3517,4 >>Recoge |cMC_LOOT_Tablilla de Sael'hai|r (Tablilla de Sael'hai)
    .goto 1447,34,59.9,8,0
    .goto 1447,34.8,53.3,8,0
    .goto 1447,35.4,58.5,8,0
    .goto 1447,35.5,52.3,8,0
    .goto 1447,35.6,49.6,8,0
    .goto 1447,35.79,55.27,8,0
    .goto 1447,35.9,51.2,8,0
    .goto 1447,36,56.9,8,0
    .complete -3517,2 >>Recoge |cMC_LOOT_Tablilla de Jin'yael|r (Tablilla de Jin'yael)
step
    >>|cffffd100Excavadores Makrinni|r
    .goto 1447,44.08,56.25,8,0
    .goto 1447,44.2,58.01,8,0
    .goto 1447,44.25,52.88,8,0
    .goto 1447,44.69,48.85,8,0
    .goto 1447,44.78,61.9,8,0
    .goto 1447,44.87,47.33,8,0
    .goto 1447,45.47,54.03,8,0
    .goto 1447,45.55,45.45,8,0
    .complete -91568,1 >>Recoge |cMC_LOOT_Fragmento de tesoro de los Altonato|r (Loose Sand)
step
    >>|cffffd100Ekkal|r
    >>Sigue al noreste cruzando el centro de {zone:1447=Azshara}: Ekkal acampa junto al camino.
    .goto 1447,41.9,38.87
    .accept 86746 >>Acepta The Legashi Threat - |cMC_FRIENDLY_Ekkal|r |cff9a9a9a(Ekkal: The Legashi Threat, los sátiros al norte del campamento de los elfos de sangre)|r
step
    >>|cffffd100Kim'jael|r
    >>Cabalga al noreste hasta el campamento del goblin en los acantilados sobre {area:1227=Bay of Storms}, justo al norte de los elfos de sangre.
    .goto 1447,53.37,21.8
    .accept 3601 >>Acepta ¡Kim'jael, claro! - |cMC_FRIENDLY_Kim'jael|r
    .req nivel=47
step
    >>|cffffd100{area:1220=Thalassian Base Camp}|r
    >>Los elfos de sangre acampan en los acantilados del noreste, junto a {area:1227=Bay of Storms}. Las cuatro piezas de equipo de Kim'jael están en las cajas alrededor del campamento; los Arcanistas elfos de sangre llevan la varita de Izvi Gildfizz. Cuidado: un Blackmaw Thrall, élite de nivel 55-57, está en el borde oeste del campamento: enfréntate a los elfos de sangre desde su lado este.
    .goto 1447,55.9,27.3,40,0
    .goto 1447,57,25.9,25,0
    .goto 1447,56.3,29.8,38,0
    .goto 1447,58.3,28,25,0
    .goto 1447,58.8,29.3,40,0
    .complete -3505,1 >>Mata |cMC_ENEMY_Reivindicador elfo de sangre|r
    .goto 1447,56.2,29.9
    .complete -3505,2 >>Mata |cMC_ENEMY_Perito elfo de sangre|r
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,1 >>Recoge |cMC_LOOT_Brújula de Kim'Jael|r (Equipo de Kim'jael)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,2 >>Recoge |cMC_LOOT_Mira de Kim'Jael|r (Equipo de Kim'jael)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,4 >>Recoge |cMC_LOOT_Cachivache de Kim'Jael|r (Equipo de Kim'jael)
    .goto 1447,55.92,29.36,8,0
    .goto 1447,55.99,30.16,8,0
    .goto 1447,56.19,29.73,8,0
    .goto 1447,56.2,28.81,8,0
    .goto 1447,56.4,28.4,8,0
    .goto 1447,56.48,29.92,8,0
    .goto 1447,56.5,28.79,8,0
    .goto 1447,56.64,29.63,8,0
    .complete -3601,3 >>Recoge |cMC_LOOT_Pollo relleno de Kim'Jael|r (Equipo de Kim'jael)
    .goto 1447,65.9,26.1,40,0
    .goto 1447,67.3,28.7,40,0
    .goto 1447,68.2,27,40,0
    .goto 1447,70,28.4,40,0
    .goto 1447,69.7,30.5,40,0
    .goto 1447,71.2,30.7,40,0
    .complete -91569,1 >>Recoge |cMC_LOOT_Varita succionadora de maná|r (Blood Elf Arcanist) |cff9a9a9a(Varita succionadora de maná, de los Arcanistas elfos de sangre)|r
step
    >>|cffffd100Campamento de Magus Rimtori|r
    >>El campamento de Rimtori está en el extremo este del campamento base. Lee el Tomo de invocación Kaldorei que hay allí: en Forever, el Tomo Sin'dorei de al lado pide entonces los sellos de los tres oficiales del campamento.
    .goto 1447,59.53,31.47
    .complete -3505 >>Completa Traición
    .goto 1447,59.51,31.3
    .turnin -3505 >>Entrega Traición - |cMC_FRIENDLY_Tomo de invocación Kaldorei|r
    .goto 1447,59.44,31.36
    .accept 91497 >>Acepta Seals of the Sin'dorei - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r
    .req nivel=44;pre=3505
step
    >>|cffffd100Seals of the Sin'dorei|r
    >>Cada uno de los tres oficiales del campamento (53) lleva un sello: Lieutenant Suncrest en el centro del campamento, Ranger Lydrea en su extremo este y Magister Hawkhelm, que patrulla su mitad oeste: enfréntate a él en el lado este de su recorrido, donde apunta la Flecha. Cuidado: el Blackmaw Thrall, élite de nivel 55-57, está en el borde oeste del campamento, cerca del extremo del recorrido de Hawkhelm: espera a que Hawkhelm vuelva al este.
    .goto 1447,65.1,26.7,40,0
    .goto 1447,67.01,29.42,20,0
    .complete -91497,1 >>Recoge |cMC_LOOT_Sello del celador|r (Lieutenant Suncrest) |cff9a9a9a(Sello del celador, de Lieutenant Suncrest)|r
    .goto 1447,57.9,29.4,16,0
    .goto 1447,56.75,27.29,20,0
    .complete -91497,2 >>Recoge |cMC_LOOT_Sello del guerrero|r (Magister Hawkhelm) |cff9a9a9a(Sello del guerrero, de Magister Hawkhelm)|r
    .goto 1447,69.4,30,40,0
    .goto 1447,69.7,28.2,38,0
    .goto 1447,70.8,31.1,40,0
    .goto 1447,71.4,29.4,40,0
    .complete -91497,3 >>Recoge |cMC_LOOT_Sello del forestal|r (Ranger Lydrea) |cff9a9a9a(Sello del forestal, de Ranger Lydrea)|r
step
    >>|cffffd100Magus Rimtori|r
    .goto 1447,59.44,31.36
    .turnin -91497 >>Entrega Seals of the Sin'dorei - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r
    .goto 1447,59.44,31.36
    .accept 91500 >>Acepta An Explosive Gambit - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(An Explosive Gambit)|r
    .req nivel=44;pre=91497
    .goto 1447,59.51,31.37
    .complete -91500,1 >>Recoge |cMC_LOOT_Cabeza de Maga Rimtori|r (Magus Rimtori)
    .goto 1447,59.44,31.36
    .accept 91538 >>Acepta Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Sin'dorei Tome of Summoning|r |cff9a9a9a(Sin'dorei Tome of Summoning: para Jediga en {area:1237=Valormok})|r
    .req nivel=44;pre=91497
step
    >>|cffffd100Los sátiros Legashi|r
    .goto 1447,57.69,21.6
    .complete -86746,1 >>Mata |cMC_ENEMY_Sátiro Legashi|r
    .goto 1447,57.68,21.15
    .complete -86746,2 >>Mata |cMC_ENEMY_Pícaro Legashi|r
    .goto 1447,57.71,21
    .complete -86746,3 >>Mata |cMC_ENEMY_Clamainferno Legashi|r
step
    >>|cffffd100Kim'jael|r
    >>Vuelve al noroeste con Kim'jael.
    .goto 1447,53.37,21.8
    .turnin -3601 >>Entrega ¡Kim'jael, claro! - |cMC_FRIENDLY_Kim'jael|r
    .goto 1447,53.37,21.8
    .accept 5534 >>Acepta El equipamiento "perdido" de Kim'jael - |cMC_FRIENDLY_Kim'jael|r
    .req nivel=47;pre=3601
step
    >>Ve al sur hasta el borde norte de {area:1221=Ruins of Eldarath}. Las Sirenas y los Mirmidones Látigo de Ira (50-52) de allí llevan la runa de Kim'jael; no cae a menudo, así que recorre el borde hasta que salga.
    .goto 1447,47.5,44.5
    .complete -5534,1 >>Recoge |cMC_LOOT_Algunas runas|r (Sirena Látigo de Ira, Mirmidón Látigo de Ira)
step
    >>|cffffd100Kim'jael|r
    >>Vuelve al norte con Kim'jael con la runa y luego ve al suroeste por el camino.
    .goto 1447,53.37,21.8
    .turnin -5534 >>Entrega El equipamiento "perdido" de Kim'jael - |cMC_FRIENDLY_Kim'jael|r
step
    >>|cffffd100Ekkal|r
    >>Al suroeste por el camino: Ekkal recibe los sátiros.
    .goto 1447,41.9,38.87
    .turnin -86746 >>Entrega The Legashi Threat - |cMC_FRIENDLY_Ekkal|r
step
    >>|cffffd100Ag'tor Puñosangre|r
    >>Vuelve al oeste a {area:1237=Valormok}.
    .goto 1447,22.27,51.55
    .turnin -91500 >>Entrega An Explosive Gambit - |cMC_FRIENDLY_Ag'tor Puñosangre|r
    .goto 1447,22.27,51.55
    .accept 91531 >>Acepta Revenge Exacted - |cMC_FRIENDLY_Ag'tor Puñosangre|r |cff9a9a9a(Ag'tor Puñosangre: Revenge Exacted, para Belgrom Destrozarroca en {zone:1454=Orgrimmar})|r
    .req nivel=44;pre=91500
    .goto 1447,22.43,51.46
    .turnin -3517 >>Entrega El robo de conocimientos - |cMC_FRIENDLY_Jediga|r
    .goto 1447,22.43,51.46
    .turnin -91538 >>Entrega Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Jediga|r
    .goto 1447,22.43,51.46
    .accept 91547 >>Acepta Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Jediga|r |cff9a9a9a(Jediga: el tomo se entrega a Zevrost en {zone:1454=Orgrimmar})|r
    .req nivel=44;pre=91538
    .goto 1447,22.4,51.88
    .turnin -91568 >>Entrega Long Walks on the Beach - |cMC_FRIENDLY_Izvi Gildfizz|r
    .goto 1447,22.4,51.88
    .turnin -91569 >>Entrega Blue Gold - |cMC_FRIENDLY_Izvi Gildfizz|r
    .goto 1447,22.43,51.46
    .accept 3541 >>Acepta Entrega a Jes'rimon - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3542 >>Acepta Entrega a Andron Gant - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3561 >>Acepta Entrega al archimago Xylem - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
    .goto 1447,22.43,51.46
    .accept 3518 >>Acepta Entrega a Magatha - |cMC_FRIENDLY_Jediga|r
    .req nivel=45;pre=3517
step
    >>|cffffd100Sanath Lim-yo|r
    .goto 1447,28.1,50.1,20
step
    >>|cffffd100Archimago Xylem|r
    >>El aprendiz de lo alto de la torre te manda de vuelta abajo.
    .goto 1447,29.27,40.26
    .turnin -3561 >>Entrega Entrega al archimago Xylem - |cMC_FRIENDLY_Archimago Xylem|r
    .goto 1447,29.27,40.26
    .accept 3565 >>Acepta El pago de Xylem a Jediga - |cMC_FRIENDLY_Archimago Xylem|r
    .req nivel=45;pre=3561
step
    >>|cffffd100Jediga|r
    .goto 1447,22.43,51.46
    .turnin -3565 >>Entrega El pago de Xylem a Jediga - |cMC_FRIENDLY_Jediga|r
step
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    >>|cffffd100Belgrom Destrozarroca|r
    .goto 1454,75.11,34.13
    .turnin -91531 >>Entrega Revenge Exacted - |cMC_FRIENDLY_Belgrom Destrozarroca|r
    .goto 1454,48.35,45.64
    .turnin -91547 >>Entrega Sin'dorei Tome of Summoning - |cMC_FRIENDLY_Zevrost|r
    .goto 1454,55.49,34.12
    .turnin -3541 >>Entrega Entrega a Jes'rimon - |cMC_FRIENDLY_Jes'rimon|r
    .goto 1454,55.49,34.12
    .accept 3563 >>Acepta El pago de Jes'rimon a Jediga - |cMC_FRIENDLY_Jes'rimon|r
    .req nivel=45;pre=3541
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,54
    >>|cffffd100Instructor de clase|r
    .goto 1454,48.35,45.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Druid
    .se level,>=,54
    >>|cffffd100Instructor de druidas|r
    .goto 1456,76.88,27.24 << Druid
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Sheal Runatótem en {zone:1412=Mulgore}; {zone:1454=Orgrimmar} no tiene instructor de druidas)|r << Druid
step
    >>|cffffd100Vuela a {area:1237=Valormok}|r
    .fly Valormok,1237 >>Vuela a {area:1237=Valormok}
step
    >>|cffffd100Jediga|r
    .goto 1447,22.43,51.46
    .turnin -3563 >>Entrega El pago de Jes'rimon a Jediga - |cMC_FRIENDLY_Jediga|r
step
    >>|cffffd100Vuela a {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Vuela a {area:431=Splintertree Post}
step
    >>|cffffd100{zone:1448=Felwood}|r
    .goto 1448,50.9,81.6,20
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    >>El campamento de los druidas está justo pasada la frontera.
    .goto 1448,50.87,81.6
    .accept 5156 >>Acepta Investigación acerca de la corrupción - |cMC_FRIENDLY_Taronn Plumarroja|r
    .req nivel=48
    .goto 1448,51.07,81.81
    .accept 86577 >>Acepta A Sampling of Putrescence - |cMC_FRIENDLY_Kelek Guardacielo|r |cff9a9a9a(Kelek Guardacielo, junto a Taronn Plumarroja: A Sampling of Putrescence, los órganos de los osos y lobos de {zone:1448=Felwood})|r
    .req nivel=48
    .goto 1448,51.03,82.18
    .accept 5155 >>Acepta Las fuerzas de Jaedenar - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .req nivel=48
    .goto 1448,50.88,84.83
    .accept 8460 >>Acepta Aliado a los Fauces de Madera - |cMC_FRIENDLY_Grazle|r |cff9a9a9a(Grazle, en el borde sur del campamento)|r
    .req nivel=45
    .goto 1448,46.73,83.18
    .accept 4102 >>Acepta Limpiar Frondavil - |cMC_FRIENDLY_Maybess Brisafluvial|r |cff9a9a9a(Maybess Brisafluvial, en el lado oeste del campamento)|r
    .req nivel=48
step
    >>|cffffd100{area:1761=Deadwood Village}|r
    >>La aldea de los furbolgs Deadwood está justo al sur del Santuario. Cada muerte de Deadwood también sube tu reputación de {area:1769=Timbermaw Hold}; guarda las plumas de tocado.
    .goto 1448,48.7,91,40,0
    .goto 1448,49.2,88.6,35,0
    .goto 1448,48.3,93.5,40,0
    .complete -8460,1 >>Mata |cMC_ENEMY_Guerrero Muertobosque|r
    .goto 1448,46.4,89.6,40,0
    .goto 1448,48.3,89.2,40,0
    .goto 1448,48.5,92,40,0
    .complete -8460,3 >>Mata |cMC_ENEMY_Jardinero Muertobosque|r
    .goto 1448,46.3,89.4,21,0
    .goto 1448,48.3,89.5,15,0
    .goto 1448,47.4,93.4,15,0
    .goto 1448,49.2,91.7,15,0
    .complete -8460,2 >>Mata |cMC_ENEMY_Abrecaminos Muertobosque|r
step
    >>|cffffd100Sur de {area:1763=Jaedenar}|r
    .goto 1448,38.7,60.8,40,0
    .goto 1448,36.5,61.9,15,0
    .goto 1448,35.1,60.3,40,0
    .complete -5155,1 >>Mata |cMC_ENEMY_Can Jaedenar|r
    .goto 1448,38.5,60.4,40,0
    .goto 1448,36.7,61.8,40,0
    .goto 1448,38.5,57.7,15,0
    .goto 1448,35.5,59.7,40,0
    .complete -5155,2 >>Mata |cMC_ENEMY_Guardián Jaedenar|r
    .goto 1448,38.2,61.2,40,0
    .goto 1448,35.9,61.4,30,0
    .complete -5155,3 >>Mata |cMC_ENEMY_Adepto Jaedenar|r
    .goto 1448,38.3,61.7,40,0
    .goto 1448,35.6,60.9,40,0
    .complete -5155,4 >>Mata |cMC_ENEMY_Cultor Jaedenar|r
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    .goto 1448,51.03,82.18
    .turnin -5155 >>Entrega Las fuerzas de Jaedenar - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .goto 1448,51.03,82.18
    .accept 5157 >>Acepta Una muestra de agua corrupta - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .req nivel=48;pre=5155
    .goto 1448,50.88,84.83
    .turnin -8460 >>Entrega Aliado a los Fauces de Madera - |cMC_FRIENDLY_Grazle|r
    .goto 1448,50.88,84.83
    .accept 8462 >>Acepta Habla con Nafien - |cMC_FRIENDLY_Grazle|r
    .req nivel=45;pre=8460
    .goto 1448,50.88,84.83
    .turnin -8466 >>Entrega Plumas para Grazle - |cMC_FRIENDLY_Grazle|r
    .req pronta=1
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>El campamento de la Horda justo al norte de {area:1763=Jaedenar}.
    .goto 1448,34.4,53.92
    .fp Bloodvenom Post,48 >>Aprende la ruta de vuelo: Bloodvenom Post
    .goto 1448,34.71,52.72
    .accept 6162 >>Acepta La última batalla de un esposo
    .req nivel=46
    .goto 1448,34.68,52.76
    .accept 4521 >>Acepta Guardianes salvajes - |cMC_FRIENDLY_Trull Fallarruina|r |cff9a9a9a(Trull Fallarruina: las lechubestias están en {zone:1452=Winterspring})|r
    .req nivel=52
    .goto 1448,34.22,52.29
    .accept 4505 >>Acepta El pozo de la corrupción - |cMC_FRIENDLY_Winna Hazzard|r
    .req nivel=49
step
    >>|cffffd100Statue of Malorne|r
    >>Statue of Malorne está justo al sur del valle, junto al camino del norte: su chuchería inicia una misión para Winna Hazzard en {area:1997=Bloodvenom Post}.
    .goto 1448,42,47.3
    .accept 86612 >>Acepta Stag Lord's Bauble - |cMC_FRIENDLY_Statue of Malorne|r
    .req nivel=48
step
    >>|cffffd100Nafien|r
    >>El camino acaba en Nafien, fuera del túnel de {area:1769=Timbermaw Hold}, en el extremo noreste.
    .goto 1448,64.7,8.12
    .turnin -8462 >>Entrega Habla con Nafien - |cMC_FRIENDLY_Nafien|r
    .goto 1448,64.7,8.12
    .accept 8461 >>Acepta Los Muertobosque del Norte - |cMC_FRIENDLY_Nafien|r
    .req nivel=45
step
    >>|cffffd100{area:1762=Felpaw Village}|r
    .goto 1448,63.7,6.1,15,0
    .goto 1448,61.1,6.8,40,0
    .goto 1448,62.4,9.6,40,0
    .complete -8461,1 >>Mata |cMC_ENEMY_Vigía del cubil Muertobosque|r
    .goto 1448,63.1,8.2,35,0
    .goto 1448,61.1,8.4,26,0
    .goto 1448,63.1,10.8,37,0
    .goto 1448,60.3,5.91,21,0
    .complete -8461,2 >>Mata |cMC_ENEMY_Vengador Muertobosque|r
    .goto 1448,63,6.7,40,0
    .goto 1448,63.6,9.1,15,0
    .goto 1448,60.3,7.4,40,0
    .goto 1448,62.2,10.8,40,0
    .goto 1448,63,12.5,39,0
    .complete -8461,3 >>Mata |cMC_ENEMY_Chamán Muertobosque|r
step
    >>|cffffd100Nafien|r
    .goto 1448,64.7,8.12
    .turnin -8461 >>Entrega Los Muertobosque del Norte - |cMC_FRIENDLY_Nafien|r
    .goto 1448,64.7,8.12
    .accept 8465 >>Acepta Habla con Salfa - |cMC_FRIENDLY_Nafien|r
    .req nivel=45;pre=8461
    .goto 1448,64.7,8.12
    .turnin -8467 >>Entrega Plumas para Nafien - |cMC_FRIENDLY_Nafien|r
    .req pronta=1
    >>Guarda Habla con Salfa para {zone:1452=Winterspring}.
step
    .se onquest,8470
    .se rep,576,4
    >>|cffffd100{area:1769=Timbermaw Hold}|r
    .goto 1448,65.41,2.76
    .turnin -8470 >>Entrega El tótem ritual de los Muertobosque - |cMC_FRIENDLY_Kernda|r
    .req pronta=1
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/50-60/03-winterspring
#levels 53-54
#name 53-54 {zone:1452=Winterspring} & {zone:1448=Felwood}
#group Magrão Community
#next P:horde/50-60/04-azshara

step
    >>|cffffd100Hacia {zone:1452=Winterspring}|r
    .goto 1452,28,34.6,20
step
    >>|cffffd100Salfa|r
    >>Salfa está justo en la salida a {zone:1452=Winterspring} del túnel de {area:1769=Timbermaw Hold}, por donde sales.
    .goto 1452,27.71,34.48
    .turnin -8465 >>Entrega Habla con Salfa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Donova Cubilnevado|r
    >>Cabalga al sur desde el túnel: Donova Cubilnevado acampa entre las pozas humeantes de {area:2246=Frostfire Hot Springs}, al oeste del valle.
    .goto 1452,31.2,45.13
    .turnin -3908 >>Entrega Un secreto bien guardado - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .accept 3909 >>Acepta El Elixir de Videre - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=47;pre=3908
    .goto 1452,31.2,45.13
    .accept 5082 >>Acepta La amenaza de los Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=52
    .goto 1452,31.2,45.13
    .turnin -980 >>Entrega Nuevos manantiales - |cMC_FRIENDLY_Donova Cubilnevado|r
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,60.7,38.2,20
step
    >>|cffffd100{area:2255=Everlook}|r
    >>{area:2255=Everlook} es el pueblo goblin del lado este del valle, pasadas las colinas de los lechúcicos.
    .goto 1452,60.43,36.31
    .fp Everlook,53 >>Aprende la ruta de vuelo: {area:2255=Everlook}
    >>Las misiones de Gregor llevan a otras zonas: guárdalas.
    .goto 1452,60.88,37.69
    .accept 3783 >>Acepta Yeti... ¿ya hemos llegado? - |cMC_FRIENDLY_Umi Risitas|r
    .req nivel=52
    .goto 1452,61.3,38.9
    .accept 6029 >>Acepta El informe Vista Eterna - |cMC_FRIENDLY_Gregor Pedragris|r |cff9a9a9a(Gregor Pedragris, dentro)|r
    .req nivel=50
    .goto 1452,61.3,38.9
    .accept 6030 >>Acepta El duque Nicolas Zverenhoff - |cMC_FRIENDLY_Gregor Pedragris|r
    .req nivel=50
    .goto 1452,61.56,38.57
    .turnin -4808 >>Entrega Felnok Acerovera - |cMC_FRIENDLY_Felnok Acerovera|r
    .goto 1452,61.56,38.57
    .accept 4809 >>Acepta Cuernos de quimera venfresco - |cMC_FRIENDLY_Felnok Acerovera|r
    .req nivel=50;pre=4808
step
    >>|cffffd100Yetis Cardo Nevado|r
    .goto 1452,64.9,40.2,40,0
    .goto 1452,67.7,46.3,40,0
    .goto 1452,71.5,40.2,40,0
    .goto 1452,57.8,29,40,0
    .goto 1452,55.67,30.04,40,0
    .goto 1452,53.39,35.89,15,0
    .goto 1452,52.05,37.39,28,0
    .goto 1452,50.8,40.1,40,0
    .complete -3783,1 >>Recoge |cMC_LOOT_Pelaje de yeti grueso|r (Yeti Cardo Nevado, Cardo Nevado huido, Matriarca Cardo Nevado)
step
    >>|cffffd100Quimeras venfresco|r
    .goto 1452,60.4,41.8,40,0
    .goto 1452,57.36,39.99,22,0
    .goto 1452,55.84,37.31,17,0
    .goto 1452,55.6,47.3,40,0
    .goto 1452,48.5,42.9,40,0
    .goto 1452,46.35,38.54,18,0
    .goto 1452,44.89,41.95,15,0
    .goto 1452,43.9,35.6,40,0
    .complete -4809,1 >>Recoge |cMC_LOOT_Cuerno de quimera Orvallo|r (Quimera Viento Gélido, Volantón Viento Gélido)
step
    >>|cffffd100{area:2255=Everlook}|r
    .goto 1452,60.88,37.69
    .turnin -3783 >>Entrega Yeti... ¿ya hemos llegado? - |cMC_FRIENDLY_Umi Risitas|r
    .goto 1452,60.88,37.69
    .accept 977 >>Acepta Yeti... ¿ya hemos llegado? - |cMC_FRIENDLY_Umi Risitas|r
    .req nivel=52;pre=3783
    .goto 1452,61.56,38.57
    .turnin -4809 >>Entrega Cuernos de quimera venfresco - |cMC_FRIENDLY_Felnok Acerovera|r
    >>Las matriarcas y patriarcas que llevan los cuernos de Umi son de nivel 56-58: déjalos para esa parada posterior.
step
    >>|cffffd100Lechubestias enfurecidas|r
    .goto 1452,59.7,36.8,40,0
    .goto 1452,58.4,34.5,40,0
    .goto 1452,58.17,32.76,28,0
    .goto 1452,60.2,33,40,0
    .goto 1452,62.2,31.8,40,0
    .goto 1452,60.9,29.9,40,0
    .goto 1452,59.1,28,40,0
    .goto 1452,56.27,29.81,40,0
    .complete -4521,1 >>Mata |cMC_ENEMY_Lechubestia enfurecida|r
step
    >>|cffffd100{area:2246=Frostfire Hot Springs}: mátalos según te los encuentres|r
    .goto 1452,42.4,42.8,40,0
    .goto 1452,42.2,44.4,40,0
    .goto 1452,40.8,43.1,40,0
    .goto 1452,39.23,43.13,23,0
    .goto 1452,34.7,37,40,0
    .goto 1452,33.3,37,40,0
    .goto 1452,30.9,35.7,40,0
    .complete -5082,1 >>Mata |cMC_ENEMY_Abrecaminos Nevada|r
    .goto 1452,41.4,42.7,40,0
    .goto 1452,39.9,43,40,0
    .goto 1452,39.6,44.3,40,0
    .goto 1452,32.84,36.99,40,0
    .goto 1452,30.1,36.4,40,0
    .complete -5082,3 >>Mata |cMC_ENEMY_Totémico Nevada|r
    .goto 1452,41.6,42.6,40,0
    .goto 1452,40,43.23,40,0
    .goto 1452,32.87,36.99,40,0
    .goto 1452,30.5,36.3,40,0
    .goto 1452,66.5,34.9,40,0
    .goto 1452,67.6,35.9,40,0
    .goto 1452,68.3,34.7,40,0
    .complete -5082,2 >>Mata |cMC_ENEMY_Vigilante del cubil Nevada|r
    .goto 1452,44.76,42.61,40,0
    .goto 1452,45.78,46.31,18,0
    .goto 1452,48.2,46.4,40,0
    .goto 1452,49.77,40.57,32,0
    .goto 1452,51.4,38.45,16,0
    .goto 1452,54.55,37.2,18,0
    .goto 1452,47.87,35.58,39,0
    .goto 1452,45.15,38.22,40,0
    .complete -4521,2 >>Mata |cMC_ENEMY_Lechubestia pulgosa|r
    .goto 1452,42.4,42.8,40,0
    .goto 1452,39.6,43.5,40,0
    .goto 1452,34.7,37,40,0
    .goto 1452,32.8,37.3,40,0
    .goto 1452,31.4,36.3,40,0
    .goto 1452,27.9,34.5,40,0
    .goto 1452,65.5,37.8,40,0
    .goto 1452,67.3,39.5,40,0
    .collect 12771,1 >>Recoge |cMC_LOOT_Frasco vacío de piroagua|r (1) |cff9a9a9a(Frasco vacío de piroagua: unos diez de los que lo llevan; sigue matándolos hasta que caiga)|r
    .accept 5083 >>Acepta Piroagua Nevada
    .req nivel=52;item=12771
step
    >>|cffffd100Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .turnin -5082 >>Entrega La amenaza de los Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .turnin -5083 >>Entrega Piroagua Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .accept 5084 >>Acepta Sucumbir a la corrupción - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=52;pre=5083
    >>Sucumbir a la corrupción se entrega en el Caldera de Muertobosque de {zone:1448=Felwood}, en un viaje posterior.
step
    >>|cffffd100Vuela a {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Vuela a {area:431=Splintertree Post}
step
    >>|cffffd100Señor supremo Ror|r
    .goto 1448,48.2,94.3
    .complete -6162,1 >>Recoge |cMC_LOOT_Garra de Señor Supremo Ror|r (Señor supremo Ror)
step
    .se complete,5156
    >>|cffffd100Taronn Plumarroja|r
    .goto 1448,50.87,81.6
    .turnin -5156 >>Entrega Investigación acerca de la corrupción - |cMC_FRIENDLY_Taronn Plumarroja|r
step
    .se complete,5157
    >>|cffffd100Greta Pezuñamusgo|r
    .goto 1448,51.03,82.18
    .turnin -5157 >>Entrega Una muestra de agua corrupta - |cMC_FRIENDLY_Greta Pezuñamusgo|r
step
    .se complete,4102
    >>|cffffd100Maybess Brisafluvial|r
    .goto 1448,46.73,83.18
    .turnin -4102 >>Entrega Limpiar Frondavil - |cMC_FRIENDLY_Maybess Brisafluvial|r
step
    .se complete,86577
    >>|cffffd100Kelek Guardacielo|r
    .goto 1448,51.07,81.81
    .turnin -86577 >>Entrega A Sampling of Putrescence - |cMC_FRIENDLY_Kelek Guardacielo|r
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    .goto 1448,51.03,82.18
    .accept 5158 >>Acepta Buscando ayuda espiritual - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .req nivel=48;pre=5157
step
    >>|cffffd100La poza de la luna Fuego de Jade|r
    .goto 1448,32.3,66.6
    .complete -4505,1 >>Usa |cMC_LOOT_Frasquito endurecido|r
    .use 12566
    .goto 1448,32.3,66.6
    .complete -4505,1 >>Recoge |cMC_LOOT_Frasquito lleno|r (La Poza de la Luna corrupta)
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    .goto 1448,34.71,52.72
    .turnin -6162 >>Entrega La última batalla de un esposo
    .goto 1448,34.22,52.29
    .turnin -4505 >>Entrega El pozo de la corrupción - |cMC_FRIENDLY_Winna Hazzard|r
    .goto 1448,34.22,52.29
    .turnin -86612 >>Entrega Stag Lord's Bauble - |cMC_FRIENDLY_Winna Hazzard|r
    .goto 1448,34.22,52.29
    .accept 4506 >>Acepta Dientes de sable corruptos - |cMC_FRIENDLY_Winna Hazzard|r
    .req nivel=49;pre=4505
    .goto 1448,34.68,52.76
    .turnin -4521 >>Entrega Guardianes salvajes - |cMC_FRIENDLY_Trull Fallarruina|r
    .goto 1448,34.68,52.76
    .accept 4741 >>Acepta Guardianes salvajes - |cMC_FRIENDLY_Trull Fallarruina|r
    .req nivel=52;pre=4521
step
    >>|cffffd100El gatito de Winna Hazzard|r
    .goto 1448,32.3,66.6
    .complete -4506,1 >>Usa |cMC_LOOT_Transportador de gatitos de Winna|r |cff9a9a9a(Transportador de gatitos de Winna, en la poza de la luna Fuego de Jade)|r
    .use 12565
    .goto 1448,34.26,52.32
    .complete -4506 >>Completa Dientes de sable corruptos |cff9a9a9a(Lleva Dientes de sable corrupto a Winna Hazzard en {area:1997=Bloodvenom Post} y haz clic en él para entregárselo.)|r
step
    >>|cffffd100Winna Hazzard|r
    .goto 1448,34.22,52.29
    .turnin -4506 >>Entrega Dientes de sable corruptos - |cMC_FRIENDLY_Winna Hazzard|r
step
    >>|cffffd100Vuela a {area:1099=Camp Mojache}|r
    .fly Camp Mojache,1099 >>Vuela a {area:1099=Camp Mojache}
step
    .se complete,4120
    >>|cffffd100Talo Pezuñahendida|r
    .goto 1444,76.11,43.7
    .turnin -4120 >>Entrega La fuerza de la corrupción - |cMC_FRIENDLY_Talo Pezuñahendida|r
step
    .se onquest,3909
    >>|cffffd100Raíz del mal|r
    .goto 1444,44.5,10.2
    .collect 11242,1 >>Recoge |cMC_LOOT_Raíz del mal|r (1)
step
    .se has,11242,1
    >>|cffffd100El Elixir de Videre|r
    >>Vuelve al sur con Gregan Vomitabrebaje. Guarda el elixir y no lo bebas todavía: te mata, y así es como conocerás más tarde a Gaeriyan junto a {area:976=Gadgetzan}.
    .goto 1444,45.06,25.51
    .turnin -4041 >>Entrega El Elixir de Videre - |cMC_FRIENDLY_Gregan Vomitabrebaje|r
step
    >>|cffffd100{zone:1443=Desolace}|r
    .goto 1443,21.6,74,20
step
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step
    >>|cffffd100Asaltaviento Correbrisa|r
    .goto 1456,45.95,56.39
    .accept 1000 >>Acepta La nueva frontera - |cMC_FRIENDLY_Asaltaviento Correbrisa|r
    .req nivel=54;fechada=1004+1018
    .goto 1456,43.23,43.24
    .turnin -7820 >>Entrega Un donativo de lana - |cMC_FRIENDLY_Rumstag Zangenio|r
    .req pronta=1
    .goto 1456,43.23,43.24
    .turnin -7821 >>Entrega Un donativo de seda - |cMC_FRIENDLY_Rumstag Zangenio|r
    .req pronta=1
    .goto 1456,43.23,43.24
    .turnin -7822 >>Entrega Un donativo de tejido mágico - |cMC_FRIENDLY_Rumstag Zangenio|r
    .req pronta=1
step
    .se complete,3761
    >>|cffffd100Ghede|r
    >>Ghede está en {area:1639=Elder Rise}.
    .goto 1456,77.13,22.4
    .turnin -3761 >>Entrega Tierra de Un'Goro - |cMC_FRIENDLY_Ghede|r
step
    >>|cffffd100{area:1639=Elder Rise}|r
    .goto 1456,78.46,28.19
    .accept 3782 >>Acepta Investigar la mañagrana - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .req nivel=47;pre=3761
    .goto 1456,78.46,28.19
    .turnin -1000 >>Entrega La nueva frontera - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .goto 1456,78.46,28.19
    .accept 1123 >>Acepta Rabine Saturna - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .req nivel=54;pre=1000+1004+1018
    .goto 1456,76.88,27.24 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Turak Runatótem en {area:1639=Elder Rise}; Alodan el Esperanzado)|r << Paladin/Druid
    >>Rabine Saturna espera en {zone:1450=Moonglade}: guárdala para más tarde.
step
    >>|cffffd100Bashana Runatótem|r
    .goto 1456,71.09,33.82
    .turnin -3782 >>Entrega Investigar la mañagrana - |cMC_FRIENDLY_Bashana Runatótem|r
    .goto 1456,71.09,33.82
    .turnin -3786 >>Entrega Investigar la mañagrana - |cMC_FRIENDLY_Bashana Runatótem|r
    .req pronta=1
step
    .se has,11040,10
    >>|cffffd100Bashana Runatótem|r
    .goto 1456,71.09,33.82
    .turnin -3804 >>Entrega Mañagrana para Cima del Trueno - |cMC_FRIENDLY_Bashana Runatótem|r
step
    .se onquest,3518
    >>|cffffd100Magatha Tótem Siniestro|r
    .goto 1456,70.19,31.09
    .turnin -3518 >>Entrega Entrega a Magatha - |cMC_FRIENDLY_Magatha Tótem Siniestro|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/50-60/04-azshara
#levels 54-55
#name 54-55 {zone:1413=The Barrens} & {zone:1422=Western Plaguelands}
#group Magrão Community
#next P:horde/50-60/05-eastern-plaguelands

step
    >>|cffffd100Vuela a {area:392=Ratchet}|r
    .fly Ratchet,392 >>Vuela a {area:392=Ratchet}
step
    >>|cffffd100Liv Rizzlefix|r
    >>El taller de Liv está en el extremo norte de los muelles de {area:392=Ratchet}; Cofre de Marvon está dentro.
    .goto 1413,62.44,38.74
    .turnin -4147 >>Entrega El taller de Marvon - |cMC_FRIENDLY_Liv Rizzlefix|r
step
    >>|cffffd100Islen Vident'aqua|r
    .goto 1413,65.77,43.76
    .turnin -5158 >>Entrega Buscando ayuda espiritual - |cMC_FRIENDLY_Islen Vident'aqua|r
    .goto 1413,65.77,43.76
    .accept 5159 >>Acepta El agua purificada vuelve a Frondavil - |cMC_FRIENDLY_Islen Vident'aqua|r
    .req nivel=48;pre=5158
    >>El agua purificada se entrega en {area:2479=Emerald Sanctuary}, en {zone:1448=Felwood}: guárdala para más adelante.
step
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step
    .se complete,4300
    >>|cffffd100Jes'rimon|r
    .goto 1454,55.52,33.98
    .turnin -4300 >>Entrega Armas con filo de hueso - |cMC_FRIENDLY_Jes'rimon|r
step
    >>|cffffd100{area:1637=Orgrimmar}|r
    .goto 1454,54.06,68.16
    .home 1637 >>Fija tu Piedra de hogar: {area:1637=Orgrimmar}
    .goto 1454,47.77,65.91
    .accept 8276 >>Acepta La reconquista de Silithus - |cMC_FRIENDLY_Emisario Cenarion Pezuñanegra|r
    .req nivel=54;fechada=8280+8275
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    .se onquest,32
    >>|cffffd100Zilzibin Tambor Sabio|r
    >>Zilzibin Tambor Sabio trabaja en La Calle Mayor.
    .goto 1454,56.26,46.8
    .turnin -32 >>Entrega La sublevación de los silítidos - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
step
    .se available,4494,50,32+7732,,
    >>|cffffd100Zilzibin Tambor Sabio|r
    .goto 1454,56.26,46.8
    .accept 4494 >>Acepta La marcha de los silítidos - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
    .req nivel=50;pre=32+7732
step
    >>|cffffd100Vehena|r
    >>En el Valle de los Espíritus. Cada donación toma sesenta lana, seda o paño de mago de tus bolsas: entrega lo que lleves, sáltate el resto.
    .goto 1454,37.93,87.43
    .turnin -7833 >>Entrega Un donativo de lana - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
    .goto 1454,37.93,87.43
    .turnin -7834 >>Entrega Un donativo de seda - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
    .goto 1454,37.93,87.43
    .turnin -7835 >>Entrega Un donativo de tejido mágico - |cMC_FRIENDLY_Vehena|r
    .req pronta=1
step
    >>|cffffd100Rashona Straglash|r
    >>En Valle del Honor.
    .goto 1454,63.29,51.12
    .turnin -7826 >>Entrega Un donativo de lana - |cMC_FRIENDLY_Rashona Straglash|r
    .req pronta=1
    .goto 1454,63.29,51.12
    .turnin -7827 >>Entrega Un donativo de seda - |cMC_FRIENDLY_Rashona Straglash|r
    .req pronta=1
    .goto 1454,63.29,51.12
    .turnin -7831 >>Entrega Un donativo de tejido mágico - |cMC_FRIENDLY_Rashona Straglash|r
    .req pronta=1
    >>Ambas donaciones de Paño rúnico se entregan más tarde en la ruta: guarda sesenta Paño rúnico para cada una si las quieres.
step << Paladin
    .se level,>=,56
    >>|cffffd100Instructor de paladines|r
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Alodan el Esperanzado en {zone:1456=Thunder Bluff}; {zone:1454=Orgrimmar} no tiene instructor de paladines)|r << Paladin
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,56
    >>|cffffd100{zone:1454=Orgrimmar}|r
    >>Vuela a {zone:1454=Orgrimmar} y entrena.
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.9,85.56 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step
    >>|cffffd100Hacia {zone:1411=Durotar}|r
    .goto 1411,45.5,12.3,20
step
    >>|cffffd100Zepelín a {zone:1458=Undercity}|r
    .goto 1411,50.8,13.5,20
step
    .se complete,3568
    >>|cffffd100Químico Cuely|r
    >>Químico Cuely trabaja en el Apothecarium.
    .goto 1458,48.68,71.45
    .turnin -3568 >>Entrega La filtración de la Corrupción - |cMC_FRIENDLY_Químico Cuely|r
step
    >>|cffffd100Químico Cuely|r
    >>Químico Cuely y Thersa Son del Viento trabajan en el Apotecarium.
    .goto 1458,48.6,71.38
    .accept 3569 >>Acepta La filtración de la corrupción - |cMC_FRIENDLY_Químico Cuely|r
    .req nivel=45;pre=3568
    .goto 1458,49.04,70.8
    .turnin -3569 >>Entrega La filtración de la corrupción - |cMC_FRIENDLY_Thersa Son del Viento|r
    .goto 1458,48.89,70.94
    .turnin -3570 >>Entrega La filtración de la Corrupción - |cMC_FRIENDLY_Químico Cuely|r
step
    >>|cffffd100Andron Gant|r
    .goto 1458,54.6,75.73
    .turnin -3542 >>Entrega Entrega a Andron Gant - |cMC_FRIENDLY_Andron Gant|r
step
    >>|cffffd100Entrañas|r
    >>Lady Sylvanas está en Barrio Real.
    .goto 1458,58.05,91.79
    .accept 5961 >>Acepta Campeón de la Reina alma en pena - |cMC_FRIENDLY_Lady Sylvanas Brisaveloz|r
    .req nivel=54
step
    >>|cffffd100Barrio Real|r
    .goto 1458,69.49,43.78
    .turnin -5023 >>Entrega Más vale tarde que nunca - |cMC_FRIENDLY_Sobrestante real Bauhaus|r
step
    .se available,5049,50,5023,,
    >>|cffffd100Sobrestante real Bauhaus|r
    .goto 1458,69.49,43.78
    .accept 5049 >>Acepta La depre de Jeremiah - |cMC_FRIENDLY_Sobrestante real Bauhaus|r
    .req nivel=50;pre=5023
step
    .se onquest,5049
    >>|cffffd100Jeremiah Payson|r
    .goto 1458,67.65,43.66
    .turnin -5049 >>Entrega La depre de Jeremiah - |cMC_FRIENDLY_Jeremiah Payson|r
step
    .se available,5050,50,5048+5049,,
    >>|cffffd100Jeremiah Payson|r
    .goto 1458,67.65,43.66
    .accept 5050 >>Acepta Talismán de la buena suerte - |cMC_FRIENDLY_Jeremiah Payson|r
    .req nivel=50;pre=5048+5049
    >>Talismán de la buena suerte se entrega a Janice Piedra Mácula en {zone:1422=Western Plaguelands}: guárdala.
step
    >>|cffffd100Barrio Real|r
    .goto 1458,73.04,33.32
    .turnin -79095 >>Entrega Manual de metafísica del boticario
    .req pronta=1
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Cabalga al este desde el {zone:1458=Undercity} por la carretera; el {area:152=The Bulwark} guarda el camino hacia el {zone:1422=Western Plaguelands}.
    .goto 1420,83.11,68.58
    .turnin -6029 >>Entrega El informe Vista Eterna - |cMC_FRIENDLY_Oficial Argenta Garush|r
    .goto 1420,83.18,72.33
    .accept 5901 >>Acepta Una Peste en la Cruzada - |cMC_FRIENDLY_Mickey Levine|r |cff9a9a9a(Mickey Levine: las termitas están en {area:2627=Terrordale}, en la siguiente guía)|r
    .req nivel=48
step
    >>|cffffd100{zone:1422=Western Plaguelands}|r
    .goto 1422,36.9,57.4,20
step
    >>|cffffd100{area:199=Felstone Field}|r
    .goto 1422,36.9,57.4
    .complete -5229,1 >>Recoge |cMC_LOOT_Llave del caldero del campo de piedras máculas|r (Señor de la caldera Garravil)
    .goto 1422,37.3,57.22
    .turnin -5229 >>Entrega Objetivo: Campo de Piedra Mácula - |cMC_FRIENDLY_Caldera de la Plaga|r
    .goto 1422,37.3,57.22
    .accept 5230 >>Acepta El regreso a El Baluarte - |cMC_FRIENDLY_Caldera de la Plaga|r
    .req nivel=50;pre=5229
step
    .se onquest,5050
    >>|cffffd100Janice Piedra Mácula|r
    .goto 1422,38.31,54.07
    .turnin -5050 >>Entrega Talismán de la buena suerte - |cMC_FRIENDLY_Janice Piedra Mácula|r
step
    .se available,5051,50,5050,,
    >>|cffffd100Janice Piedra Mácula|r
    .goto 1422,38.31,54.07
    .accept 5051 >>Acepta Dos mitades hacen una - |cMC_FRIENDLY_Janice Piedra Mácula|r |cff9a9a9a(Piso de arriba)|r
    .req nivel=50;pre=5050
step
    .se onquest,5051
    >>|cffffd100La otra mitad del talismán de buena suerte|r
    .goto 1422,38.4,55.4
    .collect 12722,1 >>Recoge |cMC_LOOT_La otra mitad del talismán de buena suerte|r (1)
    .complete -5051 >>Completa Dos mitades hacen una
    .goto 1422,38.31,54.07
    .turnin -5051 >>Entrega Dos mitades hacen una - |cMC_FRIENDLY_Janice Piedra Mácula|r
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:horde/50-60/05-eastern-plaguelands
#levels 55-56
#name 55-56 Tierras de la Peste del Oeste, {zone:1423=Eastern Plaguelands} & {zone:1448=Felwood}
#group Magrão Community
#next P:50-60/mount-hyjal

step
    >>|cffffd100{area:152=The Bulwark}|r
    .goto 1420,82.95,71.84
    .turnin -5230 >>Entrega El regreso a El Baluarte - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .goto 1420,82.95,71.84
    .accept 5231 >>Acepta Objetivo: Lamento de Dalson - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .req nivel=50;pre=5230
    .goto 1420,83.18,72.33
    .accept 5901 >>Acepta Una Peste en la Cruzada - |cMC_FRIENDLY_Mickey Levine|r
    .req nivel=48
step
    >>|cffffd100{area:200=Dalson's Tears}|r
    .goto 1422,46.11,52.61
    .complete -5231,1 >>Recoge |cMC_LOOT_Llave del caldero de las lágrimas de Dalson|r (Señor de la caldera Molevolus)
    .goto 1422,46.02,51.95
    .turnin -5231 >>Entrega Objetivo: Lamento de Dalson - |cMC_FRIENDLY_Caldera de la Plaga|r
step
    >>|cffffd100El regreso a El Baluarte|r
    .goto 1422,46.02,51.95
    .accept 5232 >>Acepta El regreso a El Baluarte - |cMC_FRIENDLY_Caldera de la Plaga|r
    .req nivel=50;pre=5231
step
    >>|cffffd100Atalayas y silos de Andorhal|r
    >>Cabalga al suroeste hacia Andorhal. Cromi espera en la posada en ruinas del lado oeste del pueblo. Ponte en la puerta de cada una de las cuatro torres con Antorcha de aviso para marcarla; mantente en los bordes del pueblo. Usa Temporal Displacer junto a cada silo de grano del norte del pueblo, uno tras otro, para sacar a los parásitos temporales (Parásito temporal, 55-57): lucha con ellos de uno en uno y deja ir a los más grandes.
    .goto 1422,39.42,66.82
    .accept 4971 >>Acepta Una cuestión de tiempo - |cMC_FRIENDLY_Cromi|r |cff9a9a9a(Cromi, en el piso de arriba)|r
    .req nivel=53
    .goto 1422,42.3,66.2
    .complete -5098,2 >>Usa |cMC_LOOT_Antorcha de aviso|r
    .use 12815
    .goto 1422,42.33,66.24
    .complete -5098,2 >>Mata |cMC_ENEMY_Torre dos de Andorhal|r
    .goto 1422,45.15,62.28,8,0
    .goto 1422,46.38,62.33,8,0
    .goto 1422,47.83,63.45,8,0
    .goto 1422,48.45,62.81,8,0
    .complete -4971,1 >>Usa |cMC_LOOT_Temporal Displacer|r
    .use 12627
    .goto 1422,45.15,62.28,8,0
    .goto 1422,46.38,62.33,8,0
    .goto 1422,47.83,63.45,8,0
    .goto 1422,48.45,62.81,8,0
    .complete -4971,1 >>Mata |cMC_ENEMY_Parásito temporal|r
    .goto 1422,44.3,63.25
    .complete -5098,3 >>Mata |cMC_ENEMY_Torre tres de Andorhal|r
    .goto 1422,46.62,71.05
    .complete -5098,4 >>Mata |cMC_ENEMY_Torre cuatro de Andorhal|r
    .goto 1422,40.05,71.6
    .complete -5098,1 >>Mata |cMC_ENEMY_Torre uno de Andorhal|r
step
    >>|cffffd100Cromi|r
    .goto 1422,39.42,66.82
    .turnin -4971 >>Entrega Una cuestión de tiempo - |cMC_FRIENDLY_Cromi|r
    .goto 1422,39.42,66.82
    .accept 4972 >>Acepta Contar el tiempo - |cMC_FRIENDLY_Cromi|r
    .req nivel=53;pre=4971
step
    >>|cffffd100Contar el tiempo|r
    .goto 1422,38.27,69.63,8,0
    .goto 1422,38.82,68.1,8,0
    .goto 1422,40.2,68.05,8,0
    .goto 1422,40.23,66.56,8,0
    .goto 1422,40.75,67.12,8,0
    .goto 1422,41.27,69.78,8,0
    .goto 1422,41.75,73.39,8,0
    .goto 1422,41.88,72.3,8,0
    .complete -4972,1 >>Recoge |cMC_LOOT_Reloj de Andorhal|r (Arcón pequeño)
step
    >>|cffffd100Cromi|r
    .goto 1422,39.42,66.82
    .turnin -4972 >>Entrega Contar el tiempo - |cMC_FRIENDLY_Cromi|r
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Al oeste, hasta {area:152=The Bulwark}.
    .goto 1420,82.95,71.84
    .turnin -5232 >>Entrega El regreso a El Baluarte - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .goto 1420,82.95,71.84
    .accept 5233 >>Acepta Objetivo: El Tormento - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .req nivel=50;pre=5232
    .goto 1420,83.04,68.88
    .turnin -5098 >>Entrega Todas las atalayas - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
step
    .se level,>=,55
    >>|cffffd100Boticario Dithers|r
    .goto 1420,83.04,68.88
    .accept 838 >>Acepta Scholomance - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .req nivel=55;pre=5098
    .goto 1420,83.18,69.27
    .turnin -838 >>Entrega Scholomance - |cMC_FRIENDLY_Boticario Dithers|r
    .goto 1420,83.18,69.27
    .accept 964 >>Acepta Fragmentos esqueléticos - |cMC_FRIENDLY_Boticario Dithers|r
    .req nivel=55;pre=838
step
    .se onquest,964
    >>|cffffd100Fragmentos esqueléticos|r
    .goto 1422,37.4,55.1
    .complete -964,1 >>Recoge |cMC_LOOT_Fragmentos esqueléticos|r
step
    >>|cffffd100Objetivo: El Tormento|r
    .goto 1422,52.9,66.1
    .complete -5233,1 >>Recoge |cMC_LOOT_Llave de caldero rondado del Tormento|r (Señor de la caldera Razarch)
    .goto 1422,52.84,65.83
    .turnin -5233 >>Entrega Objetivo: El Tormento - |cMC_FRIENDLY_Caldera de la Plaga|r
    .goto 1422,52.84,65.83
    .accept 5234 >>Acepta El regreso a El Baluarte - |cMC_FRIENDLY_Caldera de la Plaga|r
    .req nivel=50;pre=5233
step
    .se !onquest,4984
    .se !turnedin,4984
    >>|cffffd100Mulgris Riohondo|r
    >>Te perdiste esto en la visita anterior de la ruta a esta zona: ahora va primero. Es rápido y abre las misiones que le siguen.
    .goto 1422,53.6,64.81
    .accept 4984 >>Acepta La naturaleza también sufre - |cMC_FRIENDLY_Mulgris Riohondo|r |cff9a9a9a(Dentro)|r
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
    .complete -4984,1 >>Mata |cMC_ENEMY_Lobo malsano|r
step
    .se !turnedin,4984
    >>|cffffd100Mulgris Riohondo|r
    .goto 1422,53.56,64.51
    .turnin -4984 >>Entrega La naturaleza también sufre - |cMC_FRIENDLY_Mulgris Riohondo|r
step
    >>|cffffd100Mulgris Riohondo|r
    .goto 1422,53.56,64.51
    .accept 4985 >>Acepta La naturaleza también sufre - |cMC_FRIENDLY_Mulgris Riohondo|r |cff9a9a9a(Dentro)|r
    .req nivel=51;pre=4984
step
    >>|cffffd100Griseznos malsanos|r
    .goto 1422,55.5,64.1,40,0
    .goto 1422,54.2,61.8,40,0
    .goto 1422,53,59.2,40,0
    .goto 1422,52.2,54.3,40,0
    .goto 1422,53.5,50.2,40,0
    .goto 1422,55.9,50.6,40,0
    .goto 1422,56.5,53,40,0
    .goto 1422,60,53.9,40,0
    .complete -4985,1 >>Mata |cMC_ENEMY_Oso pardo malsano|r
step
    >>|cffffd100Mulgris Riohondo|r
    .goto 1422,53.6,64.81
    .turnin -4985 >>Entrega La naturaleza también sufre - |cMC_FRIENDLY_Mulgris Riohondo|r
step
    >>|cffffd100Hacia {zone:1423=Eastern Plaguelands}|r
    .goto 1423,8.8,66.2,20
step
    >>|cffffd100Tirión Vadín|r
    >>Ve al este por el camino hasta {zone:1423=Eastern Plaguelands}. Tirión Vadín vive en una casita junto a {area:2619=Thondroril River}, justo al norte del camino en la frontera; sus tres cacerías están en la zona de esta guía.
    .goto 1423,5.04,35.71
    .accept 5542 >>Acepta Perros demoníacos - |cMC_FRIENDLY_Tirión Vadín|r
    .req nivel=52
    .goto 1423,5.04,35.71
    .accept 5543 >>Acepta Cielos sangrientos - |cMC_FRIENDLY_Tirión Vadín|r
    .req nivel=52
    .goto 1423,5.04,35.71
    .accept 5544 >>Acepta Gusanos carroñeros - |cMC_FRIENDLY_Tirión Vadín|r
    .req nivel=52
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}|r
    .goto 1423,71,52,20
step
    >>|cffffd100{area:2268=Light's Hope Chapel}|r
    >>Sigue el camino hacia el este desde {zone:1422=Western Plaguelands}, cruza el río y atraviesa todas {zone:1423=Eastern Plaguelands} hasta la capilla de El Alba Argenta, en el extremo este.
    .goto 1423,70.46,47.63
    .fp Light's Hope Chapel,68 >>Aprende la ruta de vuelo: {area:2268=Light's Hope Chapel}
    .goto 1423,71.8,48.52 << Mage
    .home 2268 >>Fija tu Piedra de hogar: {area:2268=Light's Hope Chapel} << Mage
    .goto 1423,69.94,53.52
    .accept 6021 >>Acepta Zaeldarr el Marginado - |cMC_FRIENDLY_Custodio Alen|r
    .req nivel=50
    .goto 1423,71.54,49.96
    .turnin -6030 >>Entrega El duque Nicolas Zverenhoff - |cMC_FRIENDLY_Duque Nicholas Zverenhoff|r
step
    >>|cffffd100Pamela Rutagrana|r
    >>El fantasma de Pamela Rutagrana está en las ruinas de {area:2262=Darrowshire}, al suroeste.
    .goto 1423,31.09,77.99
    .accept 5149 >>Acepta La muñeca de Pamela - |cMC_FRIENDLY_Pamela Rutagrana|r
    .req nivel=50
step
    >>|cffffd100La muñeca de Pamela|r
    >>La cabeza de la muñeca y sus dos costados están en las casas alrededor de Pamela Rutagrana; únelos desde tus bolsas.
    .goto 1423,32.58,79.56,8,0
    .goto 1423,33.95,77.35,8,0
    .goto 1423,33.96,79.47,8,0
    .collect 12886,1 >>Recoge |cMC_LOOT_Cabeza de la muñeca de Pamela|r (1) |cff9a9a9a(Dentro)|r
    .goto 1423,32.72,79.12,8,0
    .goto 1423,33.89,79.61,8,0
    .goto 1423,33.95,77.35,8,0
    .collect 12887,1 >>Recoge |cMC_LOOT_Parte izquierda de la muñeca de Pamela|r (1)
    .goto 1423,32.62,79.57,8,0
    .goto 1423,33.05,79.65,8,0
    .goto 1423,33.88,77.39,8,0
    .goto 1423,33.89,79.51,8,0
    .collect 12888,1 >>Recoge |cMC_LOOT_Parte derecha de la muñeca de Pamela|r (1) |cff9a9a9a(Dentro)|r
    .goto 1423,38.5,91.4
    .complete -5149,1 >>Recoge |cMC_LOOT_Muñeca de Pamela|r
step
    >>|cffffd100Pamela Rutagrana|r
    .goto 1423,31.09,77.99
    .turnin -5149 >>Entrega La muñeca de Pamela - |cMC_FRIENDLY_Pamela Rutagrana|r
    .goto 1423,31.09,77.99
    .accept 5152 >>Acepta Tía Marlene - |cMC_FRIENDLY_Pamela Rutagrana|r
    .req nivel=50;pre=5149
    .goto 1423,31.09,77.99
    .accept 5241 >>Acepta Tío Carlin - |cMC_FRIENDLY_Pamela Rutagrana|r |cff9a9a9a(un mensaje para Carlin Rutagrana en {area:2268=Light's Hope Chapel})|r
    .req nivel=50;pre=5149;fechada=5211
    >>Guarda Tía Marlene: Marlene Sendaroja vive en {area:197=Sorrow Hill}, en {zone:1422=Western Plaguelands}.
step
    >>|cffffd100Zaeldarr el Marginado|r
    >>Zaeldarr acecha justo al oeste de {area:2262=Darrowshire}.
    .goto 1423,23.07,72.63
    .complete -6021,1 >>Recoge |cMC_LOOT_Cabeza de Zaeldarr|r (Zaeldarr el Marginado) |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100Vuelve a {area:2268=Light's Hope Chapel}|r
    .goto 1423,69.73,53.79
    .turnin -6021 >>Entrega Zaeldarr el Marginado - |cMC_FRIENDLY_Custodio Alen|r
    .goto 1423,71.6,49.95
    .turnin -5241 >>Entrega Tío Carlin - |cMC_FRIENDLY_Carlin Rutagrana|r
    .goto 1423,71.6,49.95
    .accept 5211 >>Acepta Los defensores de Villa Darrow - |cMC_FRIENDLY_Carlin Rutagrana|r
    .req nivel=50
    >>Los espíritus de Los defensores de Villa Darrow llegan con la parada en {area:2264=Corin's Crossing} más adelante en esta guía: guárdala.
    .goto 1423,71.54,49.96
    .turnin -5510 >>Entrega Piedras de la Plaga de un esbirro - |cMC_FRIENDLY_Duque Nicholas Zverenhoff|r
    .req pronta=1
step
    .se level,>=,55
    >>|cffffd100Custodio Alen|r
    .goto 1423,69.94,53.52
    .accept 5281 >>Acepta Espíritus inquietos - |cMC_FRIENDLY_Custodio Alen|r
    .req nivel=55
step
    >>|cffffd100Vuela a {area:272=Tarren Mill}|r
    .fly Tarren Mill,272 >>Vuela a {area:272=Tarren Mill}
step
    >>|cffffd100A {area:197=Sorrow Hill}|r
    .goto 1422,49.2,78.6,20
step
    >>|cffffd100{area:197=Sorrow Hill}|r
    >>Sube por el camino hacia el norte desde {area:272=Tarren Mill}. La casa de Marlene Sendaroja está junto al camino en {area:197=Sorrow Hill}, y el monumento de Joseph Rutagrana está en el cementerio de detrás.
    .goto 1422,49.22,78.53
    .turnin -5152 >>Entrega Tía Marlene - |cMC_FRIENDLY_Marlene Sendaroja|r
    .goto 1422,49.22,78.53
    .accept 5153 >>Acepta Un extraño historiador - |cMC_FRIENDLY_Marlene Sendaroja|r
    .req nivel=50;pre=5152
    .goto 1422,49.7,76.8
    .complete -5153,1 >>Recoge |cMC_LOOT_Alianza de Joseph|r (Monumento de Joseph Rutagrana)
step
    >>|cffffd100Cromi|r
    >>Ve al noroeste hacia Andorhal. Cromi espera en la posada en ruinas del lado oeste del pueblo; los esqueletos de dentro son de nivel 54-57, así que mantente por los bordes.
    .goto 1422,39.42,66.82
    .turnin -5153 >>Entrega Un extraño historiador - |cMC_FRIENDLY_Cromi|r
    .goto 1422,39.42,66.82
    .accept 5154 >>Acepta Las Crónicas de Villa Darrow - |cMC_FRIENDLY_Cromi|r
    .req nivel=50;pre=5153
step
    >>|cffffd100Las Crónicas de Villa Darrow|r
    >>Los Anales están entre los libros enmohecidos del ayuntamiento de Andorhal; ábrelos hasta encontrar el correcto. Cuidado: puede haber un Héroe caído, élite de nivel 58-59, en Andorhal, como en muchos otros puntos de {zone:1422=Western Plaguelands}: guarda las distancias.
    .goto 1422,43.37,69.51,8,0
    .goto 1422,43.38,69.97,8,0
    .goto 1422,43.41,68.85,8,0
    .complete -5154,1 >>Recoge |cMC_LOOT_Anales de Villa Darrow|r (Libro enmohecido)
step
    >>|cffffd100Cromi|r
    .goto 1422,39.42,66.82
    .turnin -5154 >>Entrega Las Crónicas de Villa Darrow - |cMC_FRIENDLY_Cromi|r
    .goto 1422,39.42,66.82
    .accept 5210 >>Acepta Carlin, el hermano de Joseph - |cMC_FRIENDLY_Cromi|r
    .req nivel=50;pre=5154
step
    >>|cffffd100Vuela a {area:2268=Light's Hope Chapel}|r
    >>Vuelve al sur hasta {area:272=Tarren Mill} y vuela a {area:2268=Light's Hope Chapel}.
    .fly Light's Hope Chapel,2268 >>Vuela a {area:2268=Light's Hope Chapel}
step
    >>|cffffd100{area:2268=Light's Hope Chapel}|r
    .goto 1423,71.6,49.95
    .turnin -5210 >>Entrega Carlin, el hermano de Joseph - |cMC_FRIENDLY_Carlin Rutagrana|r
    .goto 1423,71.6,49.95
    .accept 5181 >>Acepta Los villanos de Villa Darrow - |cMC_FRIENDLY_Carlin Rutagrana|r
    .req nivel=50;pre=5210
    .goto 1423,69.94,53.52
    .accept 5281 >>Acepta Espíritus inquietos - |cMC_FRIENDLY_Custodio Alen|r
    .req nivel=55
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: mata a estos según te los encuentres|r
    .goto 1423,67.3,54.2,40,0
    .goto 1423,66.3,59.5,40,0
    .goto 1423,70.3,60.4,40,0
    .goto 1423,61.8,61.6,40,0
    .goto 1423,58.23,57.66,39,0
    .goto 1423,62.3,51.3,40,0
    .goto 1423,64.3,45,40,0
    .goto 1423,56.8,48,40,0
    .complete -5542,2 >>Mata |cMC_ENEMY_Can de peste|r
    .goto 1423,61.4,69.4,40,0
    .goto 1423,55.2,62.8,40,0
    .goto 1423,42.73,65.41,40,0
    .goto 1423,38.79,64,36,0
    .goto 1423,36.7,55.2,40,0
    .goto 1423,28.27,58.98,40,0
    .goto 1423,28.58,63.65,40,0
    .goto 1423,26.8,71.2,40,0
    .complete -5542,1 >>Mata |cMC_ENEMY_Cachorro de can de peste|r
    .goto 1423,46.77,55.45
    .complete -5181,2 >>Recoge |cMC_LOOT_Espada destrozada de Marduk|r (Espada de Marduk rota)
    .goto 1423,46.72,65.8,40,0
    .goto 1423,40.58,59.48,36,0
    .goto 1423,38.26,66.03,26,0
    .goto 1423,35.77,70.82,40,0
    .goto 1423,38.5,76.3,40,0
    .goto 1423,28.2,71.7,40,0
    .goto 1423,29.86,62.57,40,0
    .goto 1423,30.7,59.3,40,0
    .complete -5543,1 >>Mata |cMC_ENEMY_Murcipeste|r
    .goto 1423,48.3,67.6,40,0
    .goto 1423,62.82,63.74,29,0
    .goto 1423,67.3,51.4,40,0
    .goto 1423,65.9,26.1,40,0
    .goto 1423,53,18.7,40,0
    .goto 1423,49.4,40.4,40,0
    .goto 1423,30.6,31.9,40,0
    .goto 1423,14.9,21.6,40,0
    .complete -5544,1 >>Recoge |cMC_LOOT_Trozo de carne de gusano carroñero|r (Larva carroñera, Devorador carroñero)
step
    >>|cffffd100Nathanos Clamañublo|r
    .goto 1423,22.23,63.51
    .accept 6022 >>Acepta Matar con un propósito - |cMC_FRIENDLY_Nathanos Clamañublo|r
    .req nivel=54
    .goto 1423,22.23,63.51
    .accept 6042 >>Acepta Los pequeños problemas de la no-vida - |cMC_FRIENDLY_Nathanos Clamañublo|r
    .req nivel=54
    .goto 1423,22.23,63.51
    .turnin -5961 >>Entrega Campeón de la Reina alma en pena - |cMC_FRIENDLY_Nathanos Clamañublo|r
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: mata a estos según te los encuentres|r
    >>Los Cachorros de can de la Peste y los Murcipestes recorren las colinas al norte de {area:2260=Marris Stead}, y las Larvas carroñeras se arrastran entre ellos; avanza hacia el norte, hacia {area:2627=Terrordale}.
    .goto 1423,20.9,60.08,27,0
    .goto 1423,18.81,63.08,32,0
    .goto 1423,16.6,59.5,40,0
    .goto 1423,18.24,55.53,40,0
    .goto 1423,13.1,54,40,0
    .goto 1423,8.21,49.14,40,0
    .goto 1423,5.79,45.79,17,0
    .goto 1423,3.9,35.2,40,0
    .complete -5542,1 >>Mata |cMC_ENEMY_Cachorro de can de peste|r
    .goto 1423,17.82,62.19,40,0
    .goto 1423,24.69,58.9,25,0
    .goto 1423,35.7,70.7,40,0
    .goto 1423,39.46,67.57,36,0
    .goto 1423,41.1,56.74,40,0
    .goto 1423,44.03,43.94,29,0
    .goto 1423,48.29,47.37,40,0
    .goto 1423,52.1,46.1,40,0
    .complete -5544,1 >>Recoge |cMC_LOOT_Trozo de carne de gusano carroñero|r (Larva carroñera, Devorador carroñero)
    .goto 1423,18.4,56.2,40,0
    .goto 1423,15,58.8,40,0
    .goto 1423,13.5,55.1,40,0
    .goto 1423,14.7,63.8,40,0
    .goto 1423,12.6,66.8,40,0
    .goto 1423,15.8,68.3,40,0
    .goto 1423,18.6,63.24,15,0
    .goto 1423,24.23,59.35,40,0
    .complete -5543,1 >>Mata |cMC_ENEMY_Murcipeste|r
step
    >>|cffffd100Egan|r
    .goto 1423,11.37,26.52
    .turnin -5281 >>Entrega Espíritus inquietos - |cMC_FRIENDLY_Egan|r
    .goto 1423,11.33,26.46
    .accept 6164 >>Acepta Libro de entradas de Augustus - |cMC_FRIENDLY_Augustus el Agraciado|r |cff9a9a9a(Augustus el Agraciado, dentro)|r
    .req nivel=50
step
    >>|cffffd100{area:2627=Terrordale}: mata a estos según te los encuentres|r
    >>El libro está en la posada en ruinas de {area:2627=Terrordale}; los no-muertos del pueblo son de nivel 54-56, así que atráelos de uno en uno. Los montículos grandes de termitas están por todas las colinas al este de {area:2627=Terrordale}. Usa la Jarra de termitas vacía en cada montículo que encuentres.
    .goto 1423,17.4,31.1
    .complete -6164,1 >>Recoge |cMC_LOOT_Libro de entradas de Augustus|r (Libro de entradas de Augustus) |cff9a9a9a(Piso de arriba)|r
    .goto 1423,15.9,26.8,40,0
    .goto 1423,20.9,23.1,40,0
    .goto 1423,22.2,17.6,40,0
    .goto 1423,17.8,16.1,40,0
    .goto 1423,28,19.1,40,0
    .goto 1423,34.6,18.1,40,0
    .goto 1423,38.5,19.2,40,0
    .goto 1423,42.2,24,40,0
    .complete -5901,1 >>Recoge |cMC_LOOT_Termitas de las Tierras de la Peste|r (Montículo grande de termitas)
step
    >>|cffffd100Augustus el Agraciado|r
    .goto 1423,11.33,26.46
    .turnin -6164 >>Entrega Libro de entradas de Augustus - |cMC_FRIENDLY_Augustus el Agraciado|r
step
    >>|cffffd100{area:2277=Plaguewood}: mátalos según te los encuentres|r
    .goto 1423,16.5,18.9,40,0
    .goto 1423,19.5,28.2,40,0
    .goto 1423,26.9,33.4,40,0
    .goto 1423,40,30.5,40,0
    .goto 1423,45.5,24.5,40,0
    .goto 1423,50.5,14.9,40,0
    .goto 1423,59.3,19.9,40,0
    .goto 1423,55.1,29.3,40,0
    .complete -5542,3 >>Mata |cMC_ENEMY_Can de peste demenciado|r
    .goto 1423,43.4,45.1,40,0
    .goto 1423,47.1,42.6,40,0
    .goto 1423,52.8,46.6,40,0
    .goto 1423,49,52.2,40,0
    .goto 1423,43.1,51.2,40,0
    .goto 1423,39.6,54.9,40,0
    .goto 1423,56.9,58.4,40,0
    .goto 1423,61,52.8,40,0
    .complete -6042,1 >>Mata |cMC_ENEMY_Murcipeste nocivo|r
    .goto 1423,45.1,33.8,40,0
    .goto 1423,48.4,25.8,40,0
    .goto 1423,54.4,30.6,40,0
    .goto 1423,56.7,21.4,40,0
    .goto 1423,49.2,15,40,0
    .goto 1423,38.5,33.5,40,0
    .goto 1423,27,33,40,0
    .goto 1423,17,29.4,40,0
    .complete -6042,2 >>Mata |cMC_ENEMY_Murcipeste monstruoso|r
step
    >>|cffffd100{zone:1423=Eastern Plaguelands}: mata a estos según te los encuentres|r
    >>El cráneo está en {area:2622=Pestilent Scar}, entre horrores apestados y monstruosidades de la Peste.
    .goto 1423,44.26,41.11
    .complete -5181,1 >>Recoge |cMC_LOOT_Cráneo de Horgus|r (Cráneo de Horgus) |cff9a9a9a(Bajo el agua)|r
step
    >>|cffffd100{area:2264=Corin's Crossing}|r
    >>Ve al sur hasta {area:2264=Corin's Crossing}, por el camino. Caña viva se echa a perder en diez minutos: mata rápido a la Plaga del pueblo y muele los siete trozos con Mano y almirez enseguida. Cuidado: los sirvientes ocultos piden ayuda en un radio de 25 m cuando bajan al 40 % de salud. Fuera de combate, además, se vuelven invisibles con {spell:10228=Greater Invisibility}.
    .goto 1423,57.27,33.65
    .complete -5211,1 >>Habla con |cMC_FRIENDLY_Espíritu de Villa Darrow|r
    .goto 1423,52.1,55.3,40,0
    .goto 1423,52.1,61.7,40,0
    .goto 1423,38,25.7,40,0
    .goto 1423,31.5,24.4,40,0
    .goto 1423,26.8,23.8,40,0
    .goto 1423,25,19.5,40,0
    .goto 1423,27.9,17.1,40,0
    .goto 1423,21.4,21,40,0
    .collect 15447,7 >>Recoge |cMC_LOOT_Caña viva|r (7)
    .complete -6022 >>Completa Matar con un propósito
step
    >>|cffffd100Carlin Rutagrana|r
    .goto 1423,71.6,49.95
    .turnin -5181 >>Entrega Los villanos de Villa Darrow - |cMC_FRIENDLY_Carlin Rutagrana|r
    .goto 1423,71.6,49.95
    .turnin -5211 >>Entrega Los defensores de Villa Darrow - |cMC_FRIENDLY_Carlin Rutagrana|r
step
    >>|cffffd100Nathanos Clamañublo|r
    .goto 1423,22.23,63.51
    .turnin -6022 >>Entrega Matar con un propósito - |cMC_FRIENDLY_Nathanos Clamañublo|r
    .goto 1423,22.23,63.51
    .turnin -6042 >>Entrega Los pequeños problemas de la no-vida - |cMC_FRIENDLY_Nathanos Clamañublo|r
step
    >>|cffffd100Tirión Vadín|r
    .goto 1423,5.04,35.71
    .turnin -5543 >>Entrega Cielos sangrientos - |cMC_FRIENDLY_Tirión Vadín|r
    .goto 1423,5.04,35.71
    .turnin -5544 >>Entrega Gusanos carroñeros - |cMC_FRIENDLY_Tirión Vadín|r
    .goto 1423,5.04,35.71
    .turnin -5542 >>Entrega Perros demoníacos - |cMC_FRIENDLY_Tirión Vadín|r
    .goto 1423,5.04,35.71
    .accept 5742 >>Acepta Redención - |cMC_FRIENDLY_Tirión Vadín|r
    .req nivel=52;todas=5542+5543+5544
    .goto 1423,5.04,35.71
    .complete -5742,1 >>Habla con |cMC_FRIENDLY_Tirión Vadín|r
    .goto 1423,5.04,35.71
    .turnin -5742 >>Entrega Redención - |cMC_FRIENDLY_Tirión Vadín|r
    .goto 1423,5.04,35.71
    .accept 5781 >>Acepta De recuerdos olvidados - |cMC_FRIENDLY_Tirión Vadín|r
    .req nivel=52;pre=5742
step
    >>|cffffd100{area:2261=Undercroft}|r
    .goto 1423,23.85,74.22
    .complete -5781,1 >>Recoge |cMC_LOOT_Martillo de Taelan|r (Mercutio Comerroña)
step
    >>|cffffd100Tirión Vadín|r
    .goto 1423,5.04,35.71
    .turnin -5781 >>Entrega De recuerdos olvidados - |cMC_FRIENDLY_Tirión Vadín|r
step
    >>|cffffd100Kirsta Sombraprofunda|r
    .goto 1422,51.83,28.1
    .accept 6004 >>Acepta Negocios inconclusos - |cMC_FRIENDLY_Kirsta Sombraprofunda|r
    .req nivel=50
step
    >>|cffffd100{zone:1420=Tirisfal Glades}|r
    .goto 1420,83,71.9,20
step
    >>|cffffd100{area:152=The Bulwark}|r
    .goto 1420,82.95,71.84
    .turnin -5234 >>Entrega El regreso a El Baluarte - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .goto 1420,82.95,71.84
    .accept 5235 >>Acepta Objetivo: Gangrena de Gahrron - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .req nivel=50;pre=5234
    .goto 1420,83.18,72.33
    .turnin -5901 >>Entrega Una Peste en la Cruzada - |cMC_FRIENDLY_Mickey Levine|r
    .goto 1420,83.18,72.33
    .accept 5902 >>Acepta Una Peste en la Cruzada - |cMC_FRIENDLY_Mickey Levine|r
    .req nivel=48;pre=5901
step
    .se complete,964
    >>|cffffd100Boticario Dithers|r
    .goto 1420,83.18,69.27
    .turnin -964 >>Entrega Fragmentos esqueléticos - |cMC_FRIENDLY_Boticario Dithers|r
step
    .se available,838,55,5098,,
    >>|cffffd100Sumo ejecutor Derrington|r
    .goto 1420,83.04,68.88
    .accept 838 >>Acepta Scholomance - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .req nivel=55;pre=5098
step
    .se onquest,838
    >>|cffffd100Boticario Dithers|r
    .goto 1420,83.18,69.27
    .turnin -838 >>Entrega Scholomance - |cMC_FRIENDLY_Boticario Dithers|r
    .goto 1420,83.18,69.27
    .accept 964 >>Acepta Fragmentos esqueléticos - |cMC_FRIENDLY_Boticario Dithers|r
    .req nivel=55;pre=838
step
    >>|cffffd100Cruzada Escarlata|r
    .goto 1422,50.4,41.2,31,0
    .goto 1422,53.2,36.9,18,0
    .goto 1422,49.2,33.8,27,0
    .goto 1422,46.4,34.4,28,0
    .complete -6004,4 >>Mata |cMC_ENEMY_Caballero Escarlata|r
    .goto 1422,51.9,44.3,40,0
    .goto 1422,47.3,51.4,40,0
    .goto 1422,40.8,52.4,40,0
    .goto 1422,38.6,56,40,0
    .complete -6004,2 >>Mata |cMC_ENEMY_Cazador Escarlata|r
    .goto 1422,51.2,40.3,15,0
    .goto 1422,49.86,41.47,33,0
    .goto 1422,53.1,37.3,24,0
    .goto 1422,57.5,35.9,15,0
    .complete -6004,3 >>Mata |cMC_ENEMY_Mago Escarlata|r
    .goto 1422,51.37,43.54,40,0
    .goto 1422,47.3,51.3,40,0
    .goto 1422,40.1,52.9,40,0
    .complete -6004,1 >>Mata |cMC_ENEMY_Médico Escarlata|r
    .goto 1422,48.31,31.91
    .turnin -5902 >>Entrega Una Peste en la Cruzada - |cMC_FRIENDLY_Barril de termitas|r
    .goto 1422,48.31,31.91
    .accept 6390 >>Acepta Una Peste en la Cruzada - |cMC_FRIENDLY_Barril de termitas|r
    .req nivel=48;pre=5902
step
    >>|cffffd100Kirsta Sombraprofunda|r
    .goto 1422,51.83,28.1
    .turnin -6004 >>Entrega Negocios inconclusos - |cMC_FRIENDLY_Kirsta Sombraprofunda|r
    .goto 1422,51.83,28.1
    .accept 6023 >>Acepta Negocios inconclusos - |cMC_FRIENDLY_Kirsta Sombraprofunda|r
    .req nivel=50;pre=6004
step
    >>|cffffd100Radley y Durgen|r
    >>Cazador Radley está al este del campamento maderero; Hidalgo Durgen custodia el camino al noreste de Kirsta Sombraprofunda, hacia {area:190=Hearthglen}. Cuidado: hay guardias en la base de la torre y otro más la rodea patrullando. Despéjalos antes de enfrentarte a Durgen para que no se unan a la pelea.
    .goto 1422,57.83,36.1
    .complete -6023,1 >>Mata |cMC_ENEMY_Cazador Radley|r
    .goto 1422,55.15,23.62
    .complete -6023,2 >>Mata |cMC_ENEMY_Hidalgo Durgen|r
step
    >>|cffffd100Kirsta Sombraprofunda|r
    .goto 1422,51.83,28.1
    .turnin -6023 >>Entrega Negocios inconclusos - |cMC_FRIENDLY_Kirsta Sombraprofunda|r
step
    >>|cffffd100Objetivo: Gangrena de Gahrron|r
    .goto 1422,62.2,59.1
    .complete -5235,1 >>Recoge |cMC_LOOT_Llave de la caldera de la Gangrena de Gahrron|r (Señor de la caldera Iralma)
    .goto 1422,62.37,58.56
    .turnin -5235 >>Entrega Objetivo: Gangrena de Gahrron - |cMC_FRIENDLY_Caldera de la Plaga|r
    .goto 1422,62.37,58.56
    .accept 5236 >>Acepta El regreso a El Baluarte - |cMC_FRIENDLY_Caldera de la Plaga|r
    .req nivel=50;pre=5235
step
    .se onquest,964
    >>|cffffd100Fragmentos esqueléticos|r
    .goto 1422,37.4,55.1
    .complete -964,1 >>Recoge |cMC_LOOT_Fragmentos esqueléticos|r
step
    >>|cffffd100{area:152=The Bulwark}|r
    >>Al oeste, hasta {area:152=The Bulwark}, por última vez.
    .goto 1420,82.95,71.84
    .turnin -5236 >>Entrega El regreso a El Baluarte - |cMC_FRIENDLY_Sacerdotisa de las Sombras Vandis|r
    .goto 1420,83.04,68.88
    .turnin -5238 >>Entrega ¡Misión cumplida! - |cMC_FRIENDLY_Sumo ejecutor Derrington|r
    .goto 1420,83.18,72.33
    .turnin -6390 >>Entrega Una Peste en la Cruzada - |cMC_FRIENDLY_Mickey Levine|r
step
    .se onquest,964
    >>|cffffd100Boticario Dithers|r
    .goto 1420,83.18,69.27
    .turnin -964 >>Entrega Fragmentos esqueléticos - |cMC_FRIENDLY_Boticario Dithers|r
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se level,>=,56
    >>|cffffd100Instructor de clase|r
    .goto 1454,47.91,46.15 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,42.77,51.38 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.25,18.6 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,79.6,31.34 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.3,85.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,35.72,86.9 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se available,1000,54,,,1004+1018
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .se zone,1637
    >>|cffffd100Vuela a {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Vuela a {area:431=Splintertree Post}
step << Paladin/Druid
    >>|cffffd100Vuela a {area:1638=Thunder Bluff}|r
    .fly Thunder Bluff,1638 >>Vuela a {area:1638=Thunder Bluff}
step << Paladin/Druid
    >>|cffffd100{zone:1456=Thunder Bluff}|r
    >>Turak Runatótem (druidas) entrena en {area:1639=Elder Rise}, Alodan el Esperanzado (paladines) también en la ciudad.
    .goto 1456,76.88,27.24 << Paladin/Druid
    .goto 1456,25.08,14.54 << Paladin/Druid
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Turak Runatótem en {area:1639=Elder Rise}; Alodan el Esperanzado)|r << Paladin/Druid
step
    .se available,1000,54,,,1004+1018
    >>|cffffd100Asaltaviento Correbrisa|r
    .goto 1456,45.95,56.39
    .accept 1000 >>Acepta La nueva frontera - |cMC_FRIENDLY_Asaltaviento Correbrisa|r
    .req nivel=54;fechada=1004+1018
step
    .se onquest,1000
    >>|cffffd100Archidruida Hamuul Runatótem|r
    .goto 1456,78.08,29.02
    .turnin -1000 >>Entrega La nueva frontera - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .goto 1456,78.08,29.02
    .accept 1123 >>Acepta Rabine Saturna - |cMC_FRIENDLY_Archidruida Hamuul Runatótem|r
    .req nivel=54;pre=1000+1004+1018
step
    .se zone,1638
    >>|cffffd100Vuela a {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Vuela a {area:431=Splintertree Post}
step
    .goto 1448,51.03,82.18
    .turnin -5159 >>Entrega El agua purificada vuelve a Frondavil - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .goto 1448,51.03,82.18
    .accept 5165 >>Acepta Sofocar las llamas de protección - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .req nivel=48;pre=5159
step
    >>|cffffd100Sofocar las llamas de protección|r
    .goto 1448,37.68,52.69
    .complete -5165,2 >>Interactúa con |cMC_PICK_Blandón de la Maldad|r |cff9a9a9a(Bajo tierra)|r
    .goto 1448,36.73,53.27
    .complete -5165,3 >>Interactúa con |cMC_PICK_Blandón del Sufrimiento|r |cff9a9a9a(Bajo tierra)|r
    .goto 1448,36.27,56.3
    .complete -5165,1 >>Interactúa con |cMC_PICK_Blandón del Dolor|r |cff9a9a9a(Bajo tierra)|r
    .goto 1448,36.48,55.19
    .complete -5165,4 >>Interactúa con |cMC_PICK_Blandón del Odio|r |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100Greta Pezuñamusgo|r
    >>Vuelve al sur, al Santuario; está cerca.
    .goto 1448,51.03,82.18
    .turnin -5165 >>Entrega Sofocar las llamas de protección - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .goto 1448,51.03,82.18
    .accept 5242 >>Acepta El golpe final - |cMC_FRIENDLY_Greta Pezuñamusgo|r
    .req nivel=48;pre=5165
step
    >>|cffffd100El golpe final|r
    .goto 1448,38.81,46.87
    .complete -5242,1 >>Mata |cMC_ENEMY_Moora|r |cff9a9a9a(Bajo tierra)|r
    .goto 1448,38.79,46.7
    .complete -5242,2 >>Mata |cMC_ENEMY_Salia|r |cff9a9a9a(Bajo tierra)|r
    .goto 1448,38.82,46.78
    .complete -5242,3 >>Recoge |cMC_LOOT_Cabeza de Lord Fel'dan de las Sombras|r (Señor de las Sombras Fel'dan) |cff9a9a9a(Bajo tierra)|r
step
    .se onquest,5202
    >>|cffffd100Arko'narin capturado|r
    .goto 1448,36.16,55.52
    .turnin -5202 >>Entrega Una extraña llave roja - |cMC_FRIENDLY_Arko'narin capturado|r
    .goto 1448,36.16,55.52
    .accept 5203 >>Acepta El rescate en Jaedenar - |cMC_FRIENDLY_Arko'narin capturado|r
    .req nivel=49;pre=5202
step
    .se onquest,5203
    >>|cffffd100El rescate en Jaedenar|r
    .goto 1448,35.5,59.1
    .complete -5203 >>Completa El rescate en Jaedenar
step
    .se available,5887,48,4102,,
    .se has,11515,6
    >>|cffffd100Maybess Brisafluvial|r
    .goto 1448,46.73,83.18
    .turnin -5887 >>Entrega Bálsamo por caza - |cMC_FRIENDLY_Maybess Brisafluvial|r
step
    >>|cffffd100Greta Pezuñamusgo|r
    .goto 1448,51.03,82.18
    .turnin -5242 >>Entrega El golpe final - |cMC_FRIENDLY_Greta Pezuñamusgo|r
step
    .se onquest,5203
    >>|cffffd100Jessir Arcolunar|r
    .goto 1448,51.28,82.06
    .turnin -5203 >>Entrega El rescate en Jaedenar - |cMC_FRIENDLY_Jessir Arcolunar|r
    .goto 1448,51.28,82.06
    .accept 5204 >>Acepta La reprensión de la Luz - |cMC_FRIENDLY_Jessir Arcolunar|r
    .req nivel=49;pre=5203
step
    >>|cffffd100Caldera de Muertobosque|r
    .goto 1448,60.14,5.84
    .turnin -5084 >>Entrega Sucumbir a la corrupción - |cMC_FRIENDLY_Caldera de Muertobosque|r
    .goto 1448,60.14,5.84
    .accept 5085 >>Acepta Baba misteriosa - |cMC_FRIENDLY_Caldera de Muertobosque|r
    .req nivel=52;pre=5084
step
    .se onquest,8471
    .se rep,576,4
    >>|cffffd100Kernda|r
    .goto 1448,65.41,2.76
    .turnin -8471 >>Entrega Tótem ritual Nevada - |cMC_FRIENDLY_Kernda|r
    .req pronta=1
step
    >>|cffffd100{zone:1450=Moonglade}|r
    .goto 1450,51.7,45.1,20
step
    >>|cffffd100Rabine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -1123 >>Entrega Rabine Saturna - |cMC_FRIENDLY_Rabine Saturna|r
    .goto 1450,51.64,44.99
    .accept 1124 >>Acepta Páramo - |cMC_FRIENDLY_Rabine Saturna|r
    .req nivel=54;pre=1123+6762
    >>Las dos misiones llevan a {zone:1451=Silithus}: guárdalas.
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,31.3,45.2,20
step
    .se complete,3909
    >>|cffffd100Donova Cubilnevado|r
    >>Desde la salida del túnel en {zone:1452=Winterspring}, cabalga al sur hasta {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -3909 >>Entrega El Elixir de Videre - |cMC_FRIENDLY_Donova Cubilnevado|r
step
    >>|cffffd100Donova Cubilnevado|r
    >>Desde la salida del túnel en {zone:1452=Winterspring}, cabalga al sur hasta {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -5085 >>Entrega Baba misteriosa - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .accept 5086 >>Acepta Horrores tóxicos - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=52;pre=5085
    .goto 1452,31.2,45.13
    .accept 3912 >>Acepta Encuentro en la tumba - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=47;pre=3909
    >>Horrores tóxicos están en {zone:1448=Felwood}, en un viaje posterior: guárdala.
step
    >>|cffffd100Cuernos de yeti prístinos|r
    >>Los cuernos de Umi, pendientes desde tu última parada en {area:2255=Everlook}: las colinas de los yetis empiezan justo al sureste de {area:2255=Everlook}. Solo las matriarcas y los patriarcas sueltan cuernos, y los patriarcas llegan al nivel 58: atráelos de uno en uno.
    .goto 1452,70.7,37.6,40,0
    .goto 1452,70.4,38.9,40,0
    .goto 1452,71.4,39.1,40,0
    .goto 1452,71.3,40.6,40,0
    .goto 1452,70,41.5,40,0
    .goto 1452,68.7,41.2,40,0
    .goto 1452,66.8,41.4,40,0
    .goto 1452,64.8,40.5,40,0
    .complete -977,1 >>Recoge |cMC_LOOT_Cuerno de yeti prístino|r (Patriarca Cardo Nevado, Matriarca Cardo Nevado) |cff9a9a9a(Bajo tierra)|r
step
    >>|cffffd100Umi Risitas|r
    .goto 1452,60.88,37.69
    .turnin -977 >>Entrega Yeti... ¿ya hemos llegado? - |cMC_FRIENDLY_Umi Risitas|r
    .goto 1452,60.88,37.69
    .accept 5163 >>Acepta Yeti... ¿ya hemos llegado? - |cMC_FRIENDLY_Umi Risitas|r
    .req nivel=52;pre=977
]===])

MagraoRegisterGuide("es", [===[
#forever
<< Horde
#key P:50-60/mount-hyjal
#levels 56-58
#name 56-58 {area:616=Mount Hyjal}
#group Magrão Community
#next P:horde/50-60/06-silithus

step
    .se !zone,616
    >>|cffffd100Hacia {area:616=Mount Hyjal}|r
    >>Nuevo en Forever: esta guía sigue lo que hicieron los jugadores en {area:616=Mount Hyjal}. {area:616=Mount Hyjal} está al sur de {zone:1452=Winterspring}.
    .fly Everlook,2255 >>Vuela a {area:2255=Everlook}
    .goto 1452,61.31,38.87
    .home 2255 >>Fija tu Piedra de hogar: {area:2255=Everlook}
    .goto 2482,85.5,73.2
step
    >>|cffffd100El camino de entrada|r
    >>Quintus Wainworth (Alianza) y Thark Gorax (Horda) esperan juntos junto al camino, un poco dentro de la zona.
    .goto 2482,79.95,70.81
    .accept 96830 >>Acepta Farsight Guided - |cMC_FRIENDLY_Thark Gorax|r |cff9a9a9a(Farsight Guided: para Ortak Lomgok en {area:16848=Elderwild}, más adelante en esta guía; consérvala)|r
step
    >>|cffffd100Loose Cog|r
    >>El engranaje está junto al sendero al suroeste del campamento, de camino a Ketharas.
    .goto 2482,75.21,77.3
    .accept 94479 >>Acepta One Person's Trash - |cMC_FRIENDLY_Loose Cog|r |cff9a9a9a(One Person's Trash)|r
step
    >>|cffffd100Ketharas|r
    >>Ketharas, el ermitaño, vive en la Morada del Ermitaño, un poco más al suroeste. Él también acepta el engranaje.
    .goto 2482,73.26,81.71
    .turnin -94479 >>Entrega One Person's Trash - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 95568 >>Acepta Seeds for a New Season - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Seeds for a New Season)|r
    .goto 2482,73.26,81.71
    .accept 95569 >>Acepta Hope for Hatchlings - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Hope for Hatchlings)|r
    .goto 2482,73.26,81.71
    .accept 96796 >>Acepta Woods Workshop - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Woods Workshop: para Kaylaena Springwhisper, en el camino)|r
    .req pre=94479
step
    >>|cffffd100Semillas y huevos de búho|r
    >>Las semillas y los huevos de búho están en las laderas entre la Morada del Ermitaño y el camino por el que entraste: busca hacia el noreste, subiendo hacia Quintus Wainworth y Thark Gorax.
    .goto 2482,74,79,30,0
    .goto 2482,77.5,75.5,30,0
    .goto 2482,79,70.5,30,0
    .goto 2482,81.5,68,30,0
    .complete -95568,1 >>Recoge |cMC_LOOT_Semilla impoluta|r (Untainted Seed)
    .goto 2482,74,79,30,0
    .goto 2482,77.5,75.5,30,0
    .goto 2482,79,70.5,30,0
    .goto 2482,81.5,68,30,0
    .complete -95569,1 >>Recoge |cMC_LOOT_Huevo de búho de Hyjal|r (Hyjal Owl Egg)
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95568 >>Entrega Seeds for a New Season - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95569 >>Entrega Hope for Hatchlings - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 93747 >>Acepta Violence Into Verdure - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Violence Into Verdure)|r
    .req nivel=54;pre=95568
    .goto 2482,73.26,81.71
    .accept 93759 >>Acepta The Bounty of Nature - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(The Bounty of Nature)|r
    .req nivel=54;todas=94479+95568+95569
step
    >>|cffffd100El taller de Kaylaena Springwhisper|r
    >>Al noroeste, a través del campo de arbustos, hasta el taller de Kaylaena Springwhisper, en la ladera que está encima. Celastrus the Bitter, un élite (nivel 57), patrulla el campo, y Sunderbark, un ancestral élite (nivel 56), está en medio: déjales espacio a ambos. Ghansurok, una quimera élite (nivel 61), ronda el propio taller: mira dónde está antes de cabalgar hasta Kaylaena Springwhisper.
    .goto 2482,60.15,62.08
    .turnin -96796 >>Entrega Woods Workshop - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.15,62.08
    .accept 92594 >>Acepta Kindling, Kinda - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Kindling, Kinda)|r
    .goto 2482,60.15,62.08
    .accept 92008 >>Acepta Premiere Parts - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Premiere Parts: para Nami en {area:2255=Everlook}; vas allí desde {area:493=Moonglade} al final de esta guía)|r
step
    >>|cffffd100El puesto avanzado de los ancestrales|r
    >>Al sur por el lado oeste del campo de arbustos hasta el puesto de los ancestros. Deja a los Tainted Shrubbery por ahora: sus Hojas verdes solo caen cuando Leaves to Ligatures de Hyacinth está en tu registro, y la guía te trae de vuelta al campo de arbustos para las hojas y las muertes de Kaylaena Springwhisper a la vez. Bluebell, la maestra de vuelo, espera junto al puesto; Hyacinth y Thylaen están con el ancestro Fraxinus.
    .goto 2482,54.95,82.8
    .fp Tainted Foothills,3242 >>Aprende la ruta de vuelo: {area:16853=Tainted Foothills} - |cMC_FRIENDLY_Bluebell|r
    .goto 2482,54.08,84.17
    .accept 91754 >>Acepta Rub Some Dirt In It - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,54.08,84.17
    .accept 91755 >>Acepta Leaves to Ligatures - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Leaves to Ligatures)|r
    .req nivel=54
step
    .se group
    >>|cffffd100Celastrus the Bitter|r
    >>Celastrus the Bitter es élite (nivel 57) y patrulla el campo de arbustos: conviene ir en grupo.
    .goto 2482,54.73,84.6
    .accept 91923 >>Acepta Celastrus the Bitter - |cMC_FRIENDLY_Thylaen|r
    .req nivel=54
step
    >>|cffffd100Tierra y venado|r
    >>La tierra no corrompida está en los campos al sur y al este del puesto avanzado; los Ciervos de Hyjal también pastan allí, y su carne es para el estofado de Ketharas. Cuidado: Sunderbark (56), un antárbol élite, recorre los campos del sureste, alrededor de 60,78: déjale espacio.
    .goto 2482,56.5,83.5,30,0
    .goto 2482,57.2,89.5,30,0
    .goto 2482,61.6,83.3,30,0
    .goto 2482,64.2,83.3,30,0
    .complete -91754,1 >>Recoge |cMC_LOOT_Tierra incólume|r (Untainted Soil)
    .goto 2482,56.5,83.5,30,0
    .goto 2482,57.2,89.5,30,0
    .goto 2482,61.6,83.3,30,0
    .goto 2482,64.2,83.3,30,0
    .complete -93759,1 >>Recoge |cMC_LOOT_Corte de venado de Hyjal|r (Hyjal Stag)
step
    .goto 2482,62.9,82.9
    .complete -93747,2 >>Usa |cMC_LOOT_Bolsa de semillas encantadas|r
    .use 269944
    .goto 2482,66.1,83.5
    .complete -93747,3 >>Usa |cMC_LOOT_Bolsa de semillas encantadas|r
    .use 269944
    .goto 2482,66.3,79.2
    .complete -93747,1 >>Usa |cMC_LOOT_Bolsa de semillas encantadas|r
    .use 269944
step
    >>|cffffd100El campo de arbustos|r
    .goto 2482,65.6,73.4,40,0
    .goto 2482,66.4,70.2,40,0
    .goto 2482,69.2,69.5,40,0
    .goto 2482,71.7,72.6,40,0
    .goto 2482,72.6,78.1,40,0
    .goto 2482,76.6,76.1,40,0
    .goto 2482,64.8,66.4,40,0
    .goto 2482,63.7,68.7,40,0
    .complete -92594,1 >>Mata |cMC_ENEMY_Tainted Shrubbery|r
    .goto 2482,65.6,73.4,40,0
    .goto 2482,66.4,70.2,40,0
    .goto 2482,69.2,69.5,40,0
    .goto 2482,71.7,72.6,40,0
    .goto 2482,72.6,78.1,40,0
    .goto 2482,76.6,76.1,40,0
    .goto 2482,64.8,66.4,40,0
    .goto 2482,63.7,68.7,40,0
    .complete -91755,1 >>Recoge |cMC_LOOT_Hojas verdes|r (Tainted Shrubbery)
    .goto 2482,57.03,74.82,8,0
    .goto 2482,58.22,78.53,8,0
    .goto 2482,59.38,69.97,8,0
    .goto 2482,59.91,73.26,8,0
    .goto 2482,63.89,70.39,8,0
    .goto 2482,74.39,76.45,8,0
    .complete -93759,2 >>Recoge |cMC_LOOT_Tubérculo de dardo escarlata|r (Scarlet Dart Tuber)
step
    .se group
    >>|cffffd100Celastrus the Bitter|r
    >>Celastrus the Bitter es élite: conviene ir en grupo. Recorre el campo de arbustos.
    .goto 2482,60.9,71,40,0
    .goto 2482,63.9,69,40,0
    .goto 2482,65.56,74.15,15,0
    .goto 2482,63.8,79.3,40,0
    .goto 2482,66.6,77.2,40,0
    .complete -91923,1 >>Recoge |cMC_LOOT_Fronda rota de Celastrus|r (Celastrus the Bitter)
step
    >>|cffffd100Ketharas|r
    >>Al sureste, de vuelta a la Morada del Ermitaño.
    .goto 2482,73.26,81.71
    .turnin -93747 >>Entrega Violence Into Verdure - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -93759 >>Entrega The Bounty of Nature - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 95611 >>Acepta Rites of Respect - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Rites of Respect)|r
    .req nivel=54;pre=93759
step
    >>|cffffd100El santuario de Ketharas|r
    >>El santuario son dos piedras erguidas al oeste de la Morada del Ermitaño, de camino de vuelta al puesto avanzado: entierra allí los restos.
    .goto 2482,66.7,84.3
    .complete -95611 >>Completa Rites of Respect
step
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -95611 >>Entrega Rites of Respect - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 90487 >>Acepta Ancient Allies - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Ancient Allies)|r
    .req todas=93747+95611
step
    >>|cffffd100El puesto avanzado de los ancestrales|r
    >>Al oeste, al puesto avanzado.
    .goto 2482,53.59,84.35
    .turnin -90487 >>Entrega Ancient Allies - |cMC_FRIENDLY_Fraxinus|r
    .goto 2482,53.9,84.43
    .turnin -91754 >>Entrega Rub Some Dirt In It - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,53.9,84.43
    .turnin -91755 >>Entrega Leaves to Ligatures - |cMC_FRIENDLY_Hyacinth|r
    .goto 2482,53.9,84.43
    .accept 91770 >>Acepta Bark Bite - |cMC_FRIENDLY_Hyacinth|r |cff9a9a9a(Bark Bite)|r
    .req todas=91754+91755
    .goto 2482,53.4,84.3
    .complete -91770 >>Completa Bark Bite |cff9a9a9a(aplica el emplasto sobre Fraxinus)|r
    .goto 2482,53.59,84.35
    .turnin -91770 >>Entrega Bark Bite - |cMC_FRIENDLY_Fraxinus|r
step
    .se onquest,91923
    >>|cffffd100Thylaen|r
    .goto 2482,54.73,84.6
    .turnin -91923 >>Entrega Celastrus the Bitter - |cMC_FRIENDLY_Thylaen|r
step
    .se turnedin,91923
    >>|cffffd100Fine Feathered Friend|r
    .goto 2482,53.59,84.35
    .accept 95766 >>Acepta Fine Feathered Friend - |cMC_FRIENDLY_Fraxinus|r |cff9a9a9a(Fine Feathered Friend)|r
    .req todas=91770+91923
step
    .se group
    >>|cffffd100The Dying Ancients|r
    >>Sunderbark es un ancestral corrompido élite (nivel 56) en medio del campo de arbustos, al este: conviene ir en grupo.
    .goto 2482,53.59,84.35
    .accept 92959 >>Acepta The Dying Ancients - |cMC_FRIENDLY_Fraxinus|r
    .req nivel=55;pre=91770
step
    .se group
    >>|cffffd100Sunderbark|r
    >>Sunderbark es élite: conviene ir en grupo.
    .goto 2482,63.1,73.8
    .complete -92959 >>Completa The Dying Ancients |cff9a9a9a(planta la semilla en sus restos)|r
step
    .se onquest,92959
    >>|cffffd100Fraxinus|r
    .goto 2482,53.59,84.35
    .turnin -92959 >>Entrega The Dying Ancients - |cMC_FRIENDLY_Fraxinus|r
step
    >>|cffffd100Los Curious Crow|r
    >>Al oeste del puesto avanzado, hacia {area:17050=Felblood Scar}: los Curious Crow se posan en su extremo sur.
    .goto 2482,48.3,86.07
    .turnin -95766 >>Entrega Fine Feathered Friend - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.3,86.07
    .accept 95317 >>Acepta Notation, Notation, Notation - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Notation, Notation, Notation)|r
    .req nivel=54
    .goto 2482,48.3,86.07
    .accept 95320 >>Acepta A Curious Question - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(A Curious Question)|r
step
    >>|cffffd100Felflick|r
    >>Al norte, hacia Felflick, un demonio encerrado en medio de la cicatriz. Se quedó en el punto marcado aquí cada vez que lo encontraron en la grabación, al sur de donde lo sitúan los datos de la misión.
    .goto 2482,49.3,77.1
    .turnin -95320 >>Entrega A Curious Question - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95318 >>Acepta Taste of Ash - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(Taste of Ash)|r
    .req pre=95320
step
    >>|cffffd100El campamento de los Cenicientos|r
    >>Los Acólitos Cenicientos controlan el campamento del norte de la cicatriz. No todos los acólitos llevan notas: sigue matándolos después de las doce bajas hasta que tengas las doce notas. Cuidado: los Limos de ceniza vil despertados (58, élite) brotan por la cicatriz: atrae a los acólitos lejos de ellos.
    .goto 2482,49.32,69.52
    .complete -95318,1 >>Mata |cMC_ENEMY_Ashen Acolyte|r
    .goto 2482,49.32,69.52
    .complete -95317,1 >>Recoge |cMC_LOOT_Notas del experimento sobre las cenizas viles|r (Ashen Acolyte)
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95318 >>Entrega Taste of Ash - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95319 >>Acepta Crystalline Collection - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(Crystalline Collection)|r
    .req nivel=54;pre=95318
step
    >>|cffffd100Cristales de baba vil|r
    >>Los cristales crecen en la cicatriz, al oeste y al sur de Felflick. El prístino apareció en el extremo sur de la cicatriz, cerca de los Curious Crow, en el punto marcado.
    .goto 2482,42.91,74.91,8,0
    .goto 2482,46.3,74.18,8,0
    .goto 2482,47.13,74.11,8,0
    .goto 2482,47.72,75.3,8,0
    .goto 2482,48.09,82.72,8,0
    .complete -95319,1 >>Recoge |cMC_LOOT_Cristal de baba vil|r (Fel-Slime Crystal)
    .goto 2482,48.1,82.7
    .complete -95319,2 >>Recoge |cMC_LOOT_Cristal de baba vil prístino|r (Pristine Fel-Slime Crystal)
step
    >>|cffffd100Los Curious Crow|r
    >>El Cuervo está justo al sur del cristal prístino.
    .goto 2482,48.24,85.6
    .turnin -95317 >>Entrega Notation, Notation, Notation - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.24,85.6
    .accept 95380 >>Acepta A Prolific Source - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(A Prolific Source)|r
    .req nivel=54;pre=95317
    .goto 2482,48.24,85.6
    .accept 96262 >>Acepta Prickly Pinecones - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Prickly Pinecones)|r
    .req nivel=54;pre=95317
step
    #completewith crow-ooze
    >>|cffffd100Limo residual por el camino|r
    >>Los Limos nocivos se arrastran por toda la mitad sur de la cicatriz, y no todos dejan limo: mata a los que te cruces a partir de aquí. Cuidado: los Limos de ceniza vil despertados (élites, 58) brotan entre los limos: déjalos en paz.
    .goto 2482,46.14,81.24,40,0
    .goto 2482,40.16,80.24,15,0
    .complete -95380,1 >>Recoge |cMC_LOOT_Moco de baba vil|r (Noxious Slime)
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95319 >>Entrega Crystalline Collection - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 95378 >>Acepta The Hydra's Head - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(The Hydra's Head)|r
    .req pre=95319
    .goto 2482,49.3,77.1
    .accept 95379 >>Acepta A Revenge So Sweet - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Revenge So Sweet)|r
    .req nivel=54;pre=95319
step
    >>|cffffd100Los brujos|r
    >>Los tres brujos y Brashann Grimdark están dentro y alrededor del campamento de los Cenicientos, en el norte de la cicatriz. Cuidado: los Limos de ceniza vil despertados (58, élite) brotan por la cicatriz: aléjate de ellos.
    .goto 2482,48.1,69.2,33,0
    .goto 2482,46.22,67.62,15,0
    .complete -95378,1 >>Recoge |cMC_LOOT_Huesos de Tyaeha Pactoscuro|r (Tyaeha Darkoath)
    .goto 2482,46.6,70.6,30,0
    .goto 2482,44.69,68.24,26,0
    .complete -95378,2 >>Recoge |cMC_LOOT_Huesos de Dazka Sombrasueño|r (Dazka Shadowsleep)
    .goto 2482,42.47,72.63
    .complete -95378,3 >>Recoge |cMC_LOOT_Huesos de Frezzlie Pompazumbido|r (Frezzlie Popwhiz)
    .goto 2482,49.49,69.6,23,0
    .goto 2482,49.6,73.5,40,0
    .complete -95379,1 >>Mata |cMC_ENEMY_Brashann Grimdark|r
step
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95378 >>Entrega The Hydra's Head - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .turnin -95379 >>Entrega A Revenge So Sweet - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 96435 >>Acepta A Fitting End - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Fitting End)|r
    .req nivel=54;pre=95378
step
    >>|cffffd100El montón de huesos|r
    >>Al oeste, al montón de huesos junto a las charcas de limo: arroja los huesos de los brujos sobre él, luego entrega la misión en el propio montón. Entregarla despierta a Awakened Fel Ash Slime, un élite (nivel 58) que pega fuerte: a menos que vayas en grupo para él, entrega la misión y aléjate al galope de inmediato.
    .goto 2482,40.8,80.3
    .complete -96435 >>Completa A Fitting End
    .goto 2482,40.63,80.27
    .turnin -96435 >>Entrega A Fitting End
step
    .se group
    >>|cffffd100Amalgamated Marrow|r
    >>El montón de huesos despierta a Awakened Fel Ash Slime, un élite (nivel 58) que pega fuerte: conviene ir en grupo.
    .goto 2482,40.63,80.27
    .accept 96255 >>Acepta Amalgamated Marrow
    .req nivel=54;pre=96435
    .goto 2482,40.71,80.36
    .complete -96255,1 >>Mata |cMC_ENEMY_Awakened Fel Ash Slime|r
step
    >>|cffffd100Piñas con púas|r
    >>Las bellotas están bajo los árboles sanos, justo al sur del montón de huesos, en el borde suroeste de la cicatriz, y unas cuantas al este del Cuervo.
    .goto 2482,39.9,83.49,8,0
    .goto 2482,39.96,83.03,8,0
    .goto 2482,39.99,84.66,8,0
    .goto 2482,41.65,86.66,8,0
    .goto 2482,42.73,87.87,8,0
    .goto 2482,51.07,86.72,8,0
    .complete -96262,1 >>Recoge |cMC_LOOT_Piña con púas|r (Prickly Pinecone)
step
    .se onquest,96255
    >>|cffffd100Felflick|r
    .goto 2482,49.3,77.1
    .turnin -96255 >>Entrega Amalgamated Marrow - |cMC_FRIENDLY_Felflick|r
    .goto 2482,49.3,77.1
    .accept 96322 >>Acepta A Revenge Now Bitter - |cMC_FRIENDLY_Felflick|r |cff9a9a9a(A Revenge Now Bitter)|r
    .req nivel=54;pre=96255
    .goto 2482,49.3,77.2
    .complete -96322 >>Completa A Revenge Now Bitter |cff9a9a9a(Felflick: decide su destino)|r
step
    .se !has,273008,8
    >>|cffffd100Termina el limo residual|r
    >>Los limos abundan más en la esquina suroeste de la cicatriz.
    .goto 2482,46.14,81.24,40,0
    .goto 2482,40.16,80.24,15,0
    .complete -95380,1 >>Recoge |cMC_LOOT_Moco de baba vil|r
step
    #label crow-ooze
    >>|cffffd100Los Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -95380 >>Entrega A Prolific Source - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96262 >>Entrega Prickly Pinecones - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .accept 95316 >>Acepta The Experimental Method - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(The Experimental Method)|r
    .req nivel=54;todas=95380+96262
step
    .se onquest,96322
    >>|cffffd100Los Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96322 >>Entrega A Revenge Now Bitter - |cMC_FRIENDLY_Curious Crow|r
step
    >>|cffffd100Las estaciones de trabajo cenicientas|r
    >>Cuatro estaciones de trabajo están en el campamento de los Cenicientos: lánzales una bellota a cada una, de sur a norte.
    .complete -95316 >>Completa The Experimental Method
step
    >>|cffffd100Los Curious Crow|r
    .goto 2482,48.24,85.6
    .turnin -95316 >>Entrega The Experimental Method - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.24,85.6
    .accept 94782 >>Acepta The Western Post - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(The Western Post: para Zet'gan en {area:16848=Elderwild}, más adelante en esta guía; consérvala)|r
    .req nivel=54;pre=95316
step
    >>|cffffd100Velician|r
    >>Al oeste, al otro lado de la ladera de la cicatriz: Velician espera solo.
    .goto 2482,36.63,78.29
    .accept 96321 >>Acepta The Dying God - |cMC_FRIENDLY_Velician|r |cff9a9a9a(The Dying God)|r
step
    >>|cffffd100Los Curious Crow|r
    .goto 2482,48.03,85.82
    .turnin -96321 >>Entrega The Dying God - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.03,85.82
    .accept 96131 >>Acepta An Oldstone But An Old Friend - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(An Oldstone But An Old Friend)|r
    .req pre=96321
step
    >>|cffffd100Ketharas|r
    >>Al este, a través de las colinas bajas, hasta la Morada del Ermitaño.
    .goto 2482,73.26,81.71
    .turnin -96131 >>Entrega An Oldstone But An Old Friend - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 92612 >>Acepta Aid from Moonglade - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Aid from Moonglade)|r
    .req pre=96131
step
    .se zone,616
    >>|cffffd100Vuela a {area:493=Moonglade}|r
    >>De vuelta al oeste, con Bluebell en el puesto avanzado de los ancestrales, y vuela a {area:493=Moonglade}. Druidas: {spell:18960=Teleport: Moonglade} es más rápido. (¿Aún no tienes la ruta de vuelo a {area:493=Moonglade}? El camino es el túnel de {area:1769=Timbermaw Hold}, desde {zone:1452=Winterspring} o {zone:1448=Felwood}.)
    .fly Moonglade,493 >>Vuela a {area:493=Moonglade}
step
    .se zone,618
    >>|cffffd100Vuela a {area:493=Moonglade}|r
    >>Vuela a {area:493=Moonglade} desde el maestro de vuelo de {area:2255=Everlook}. ¿Aún no tienes la ruta de vuelo a {area:493=Moonglade}? El camino es el túnel que atraviesa {area:1769=Timbermaw Hold}, en el extremo oeste de {zone:1452=Winterspring}.
    .fly Moonglade,493 >>Vuela a {area:493=Moonglade}
step
    >>|cffffd100Dendrite Rafagaestelar|r
    >>Al norte, hacia {area:2361=Nighthaven}: Dendrite Rafagaestelar está en el noreste del pueblo, en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.
    .goto 1450,56.11,30.53
    .turnin -92612 >>Entrega Aid from Moonglade - |cMC_FRIENDLY_Dendrite Rafagaestelar|r
    .goto 1450,56.15,30.67
    .accept 96209 >>Acepta The Ancient, Orokai - |cMC_FRIENDLY_Dendrite Rafagaestelar|r |cff9a9a9a(The Ancient, Orokai)|r
    .req pre=92612
step
    >>|cffffd100Orokai|r
    >>Al suroeste, hacia Orokai, el ancestral. Háblale de nuevo cuando estés listo y mira lo que te muestra.
    .goto 1450,41.77,43.66
    .turnin -96209 >>Entrega The Ancient, Orokai - |cMC_FRIENDLY_Orokai|r
    .goto 1450,41.77,43.66
    .accept 95006 >>Acepta Stolen Power - |cMC_FRIENDLY_Orokai|r |cff9a9a9a(Stolen Power)|r
    .req pre=96209
    .complete -95006 >>Completa Stolen Power |cff9a9a9a(Orokai: listo para ver)|r
step
    >>|cffffd100Dendrite Rafagaestelar|r
    >>Dendrite Rafagaestelar está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.
    .goto 1450,56.15,30.67
    .turnin -95006 >>Entrega Stolen Power - |cMC_FRIENDLY_Dendrite Rafagaestelar|r
    .goto 1450,56.15,30.67
    .accept 93773 >>Acepta The Pact - |cMC_FRIENDLY_Dendrite Rafagaestelar|r |cff9a9a9a(The Pact: para Ketharas)|r
    .req pre=95006
step << skip
    .se onquest,6762
    >>|cffffd100Rabine Saturna|r
    >>La casa de Rabine Saturna está en {area:2361=Nighthaven}, a un corto paseo de Dendrite Rafagaestelar: dale la carta de {zone:1457=Darnassus} de camino al maestro de vuelo.
    .goto 1450,51.64,44.99
    .turnin -6762 >>Entrega Rabine Saturna
    .goto 1450,51.64,44.99
    .accept 1124 >>Acepta Páramo |cff9a9a9a(Para Layo Estrella en {zone:1451=Silithus}, en la próxima guía: consérvala)|r
    .req nivel=54;pre=1123+6762
step << skip
    .se turnedin,6762
    .se available,1124,54,1123+6762,,
    >>|cffffd100Rabine Saturna|r
    >>La carta de {zone:1457=Darnassus} ya está con Rabine Saturna: acepta Páramo de ella, en su casa de {area:2361=Nighthaven}.
    .goto 1450,51.64,44.99
    .accept 1124 >>Acepta Páramo |cff9a9a9a(Para Layo Estrella en {zone:1451=Silithus}, en la próxima guía: consérvala)|r
    .req nivel=54;pre=1123+6762
step
    >>|cffffd100Vuela a {area:2255=Everlook}|r
    >>Al sur, al maestro de vuelo de {area:493=Moonglade} (el de la Alianza en el extremo sur del valle, el de la Horda en su extremo suroeste) y vuela a {area:2255=Everlook} por el pedido de piezas de Kaylaena Springwhisper.
    .goto 1450,32.31,66.57
    .fp Moonglade,69 >>Aprende la ruta de vuelo: {area:493=Moonglade}
    .fly Everlook,2255 >>Vuela a {area:2255=Everlook}
step
    >>|cffffd100Nami|r
    >>Nami está entre los dos maestros de vuelo de {area:2255=Everlook}. Su caja contiene células frágiles que se disipan con el tiempo y al golpearse: vuela directamente de vuelta a {area:16853=Tainted Foothills} y llévala a Kaylaena Springwhisper sin desvíos ni peleas (unos cuatro minutos en la grabación). Si se disipa de todos modos, Nami la rellena de nuevo.
    .goto 1452,61.3,36.93
    .turnin -92008 >>Entrega Premiere Parts - |cMC_FRIENDLY_Nami|r
    .goto 1452,61.3,36.93
    .accept 92009 >>Acepta Crate Expectations - |cMC_FRIENDLY_Nami|r |cff9a9a9a(Crate Expectations)|r
    .req nivel=54;pre=92008
step
    >>|cffffd100Vuela a {area:16853=Tainted Foothills}|r
    .fly Tainted Foothills,16853 >>Vuela a {area:16853=Tainted Foothills}
step
    >>|cffffd100El taller de Kaylaena Springwhisper|r
    >>Al norte, desde Bluebell hasta el taller, con la caja. Vigila a Ghansurok, la quimera élite (nivel 61) que ronda el taller.
    .goto 2482,60.08,61.72
    .complete -92009 >>Habla con |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(entrega la caja antes de que se disipe)|r
    .goto 2482,60.01,61.36
    .turnin -92009 >>Entrega Crate Expectations - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .turnin -92594 >>Entrega Kindling, Kinda - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .accept 92011 >>Acepta Rubble Rummage - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Rubble Rummage: en {area:16866=Dae'gun}, más adelante en esta guía; consérvala)|r
    .req pre=92009
step
    >>|cffffd100Ketharas|r
    >>Al sureste, a la Morada del Ermitaño.
    .goto 2482,73.26,81.71
    .turnin -93773 >>Entrega The Pact - |cMC_FRIENDLY_Ketharas|r
    .goto 2482,73.26,81.71
    .accept 96930 >>Acepta The Capricious Corvid - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(The Capricious Corvid: para los Curious Crow, más adelante en esta guía)|r
    .req pre=93773
    .goto 2482,73.26,81.71
    .accept 92171 >>Acepta Taking to New Heights - |cMC_FRIENDLY_Ketharas|r |cff9a9a9a(Taking to New Heights: para Skylord Omnuron, más adelante en esta guía)|r
    .req nivel=54;pre=93773
step
    .se onquest,96930
    >>|cffffd100Los Curious Crow|r
    >>Al oeste, a través de las colinas bajas, junto al puesto avanzado de los ancestrales, hacia los Curious Crow del extremo sur de {area:17050=Felblood Scar}.
    .goto 2482,48.3,86.07
    .turnin -96930 >>Entrega The Capricious Corvid - |cMC_FRIENDLY_Curious Crow|r
    .goto 2482,48.3,86.07
    .accept 96931 >>Acepta Heading Up the Mountain - |cMC_FRIENDLY_Curious Crow|r |cff9a9a9a(Heading Up the Mountain: para {area:17145=Cradle of Tranquility}, más adelante en esta guía)|r
    .req nivel=54;pre=96930
step << skip
    >>|cffffd100{area:17144=Malorne's Retreat}|r
    >>Al oeste, por las laderas del sur, hacia {area:17144=Malorne's Retreat}: Fenwick Togglespring, un piloto de pruebas gnomo, cuelga enredado en un árbol. Una rama resistente está justo al sur de él.
    .goto 2482,25.27,76.04
    .accept 92702 >>Acepta Branch Out - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Branch Out)|r
    .req nivel=54
    .goto 2482,24.9,77.5
    .complete -92702,1 >>Recoge |cMC_LOOT_Rama de árbol recia|r (Sturdy Tree Branch)
    .goto 2482,25.15,76.34
    .turnin -92702 >>Entrega Branch Out - |cMC_FRIENDLY_Fenwick Togglespring|r
    .goto 2482,25.15,76.34
    .accept 92064 >>Acepta Tree Free - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Tree Free)|r
    .req nivel=54;pre=92702
    .goto 2482,25.27,76.34
    .complete -92064,1 >>Mata |cMC_ENEMY_Tree Branch|r |cff9a9a9a(Tree Branch, encima de la cabeza de Fenwick)|r
    .goto 2482,25.15,76.34
    .turnin -92064 >>Entrega Tree Free - |cMC_FRIENDLY_Fenwick Togglespring|r
    .goto 2482,25.15,76.34
    .accept 96559 >>Acepta Supply Drop - |cMC_FRIENDLY_Fenwick Togglespring|r |cff9a9a9a(Supply Drop)|r
    .req nivel=54;pre=92064
step << skip
    >>|cffffd100El equipo de supervivencia de Fenwick|r
    >>Su equipo cayó justo al norte del árbol. Ábrelo, luego espera medio minuto a que se descargue su bloqueo de seguridad antes de abrirlo otra vez.
    .goto 2482,25.4,74.49
    .turnin -96559 >>Entrega Supply Drop
    .goto 2482,25.4,74.49
    .accept 93383 >>Acepta Contents Under Pressure |cff9a9a9a(Contents Under Pressure)|r
    .req nivel=54;pre=96559
    .goto 2482,25.4,74.49
    .turnin -93383 >>Entrega Contents Under Pressure
step
    >>|cffffd100Brerufa|r
    >>Al noroeste, a Barkskin Burrow, la guarida de los furbolgs en la ladera: Brerufa espera justo al norte de su entrada. Los furbolgs Barkskin aparecen como hostiles hasta que mejore tu reputación con ellos, pero ninguno atacó en la grabación: los furbolgs Deadwood de los campamentos de alrededor son los que toca combatir. Brerufa ofrece más solo una vez entregues esta primera misión.
    .goto 2482,20.55,71.74
    .accept 93952 >>Acepta Balance Through Strength - |cMC_FRIENDLY_Brerufa|r |cff9a9a9a(Balance Through Strength)|r
    .req nivel=54
step
    >>|cffffd100Los guardianes de la guarida Deadwood|r
    >>Los furbolgs Deadwood acampan en las laderas al norte y al este de Brerufa: mata a sus guardianes de la guarida.
    .goto 2482,23,69.5,30,0
    .goto 2482,22.3,66,30,0
    .goto 2482,23.8,64,30,0
    .goto 2482,25.8,74,30,0
    .complete -93952,1 >>Mata |cMC_ENEMY_Deadwood Den Guardian|r
step
    >>|cffffd100Brerufa|r
    .goto 2482,20.55,71.74
    .turnin -93952 >>Entrega Balance Through Strength - |cMC_FRIENDLY_Brerufa|r
    .goto 2482,20.55,71.74
    .accept 92111 >>Acepta Of Friend and Fur - |cMC_FRIENDLY_Brerufa|r |cff9a9a9a(Of Friend and Fur)|r
    .req pre=93952
step
    >>|cffffd100Osi Mistpaw|r
    >>Dentro de la guarida: Osi Mistpaw, al fondo.
    .goto 2482,21.04,80.1
    .turnin -92111 >>Entrega Of Friend and Fur - |cMC_FRIENDLY_Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .accept 93831 >>Acepta Sweetpaw Jam - |cMC_FRIENDLY_Osi Mistpaw|r |cff9a9a9a(Sweetpaw Jam)|r
    .req pre=92111
step
    >>|cffffd100Bayas de oso|r
    >>Las bayas de oso crecen en las laderas alrededor de la guarida: unas pocas en la colina al norte de Brerufa, la mayoría al este de la guarida. Cuidado: Grimroot, un antárbol élite (nivel 60), recorre las laderas al oeste de la guarida, alrededor de 16-20,58-66: déjale espacio.
    .goto 2482,19.4,66.5,30,0
    .goto 2482,20.3,71.2,30,0
    .goto 2482,23.5,75.5,30,0
    .goto 2482,27.5,77,30,0
    .goto 2482,31,78.9,30,0
    .goto 2482,33.4,76.7,30,0
    .goto 2482,24.8,77.5,30,0
    .complete -93831,1 >>Recoge |cMC_LOOT_Bayas de oso|r (Bear Berries)
step
    >>|cffffd100Barkskin Burrow|r
    >>De vuelta con Osi, luego con los dos ancianos al fondo de la guarida. Suma Mossmane está junto a Osi, y Thobon Sapclaw un poco al noroeste de ellos, donde lo encontró la grabación. El musgo de Suma Mossmane crece alrededor de {area:16848=Elderwild}, más adelante en esta guía; los amuletos de Thobon Sapclaw vienen de las arpías de {area:16867=Shrine of Aviana}, también más adelante en esta guía, y entonces llevas ambos aquí.
    .goto 2482,21.04,80.1
    .turnin -93831 >>Entrega Sweetpaw Jam - |cMC_FRIENDLY_Osi Mistpaw|r
    .goto 2482,21.04,80.1
    .accept 91697 >>Acepta Meet the Elders - |cMC_FRIENDLY_Osi Mistpaw|r |cff9a9a9a(Meet the Elders)|r
    .req nivel=54;pre=93831
    .goto 2482,21.63,79.32
    .complete -91697,1 >>Habla con Elder Pinespeaker
    .goto 2482,21.57,78.95
    .complete -91697,2 >>Habla con Elder Mistpaw
    .goto 2482,21.57,78.95
    .turnin -91697 >>Entrega Meet the Elders
    .goto 2482,21.57,78.95
    .accept 93826 >>Acepta Deal Dread to Deadwood |cff9a9a9a(Deal Dread to Deadwood: de vuelta aquí más adelante; consérvala)|r
    .req pre=91697
    .goto 2482,20.84,79.81
    .accept 93825 >>Acepta Barkbound Blessings - |cMC_FRIENDLY_Suma Mossmane|r
    .req nivel=54;pre=91697
    .goto 2482,20.6,78.8
    .accept 93827 >>Acepta Windswept Wards - |cMC_FRIENDLY_Thobon Sapclaw|r
    .req pre=91697
step << skip
    .se onquest,91881
    >>|cffffd100The Western Post|r
    >>Al norte, por el valle, hacia {area:16848=Elderwild}, donde el puesto de la Alianza (Sefira Everbright, Hnaz Blunderflame) y el de la Horda (Zet'gan, Ortak Lomgok) están uno junto al otro.
    .goto 2482,15.55,54.66
    .turnin -91881 >>Entrega The Western Post - |cMC_FRIENDLY_Sefira Everbright|r
step
    .se onquest,94782
    >>|cffffd100The Western Post|r
    >>Al norte, por el valle, hacia {area:16848=Elderwild}, donde el puesto de la Horda (Zet'gan, Ortak Lomgok, Kal'tinzan) y el de la Alianza están uno junto al otro.
    .goto 2482,13.89,54.87
    .turnin -94782 >>Entrega The Western Post - |cMC_FRIENDLY_Zet'gan|r
step
    .se onquest,96830
    >>|cffffd100Ortak Lomgok|r
    .goto 2482,12.9,52.72
    .turnin -96830 >>Entrega Farsight Guided - |cMC_FRIENDLY_Ortak Lomgok|r
step
    >>|cffffd100{area:16848=Elderwild}|r
    >>Los dos puestos de {area:16848=Elderwild}.
    .goto 2482,13.82,54.57
    .accept 95026 >>Acepta Blight No More - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Blight No More)|r
    .req nivel=54
    .goto 2482,13.82,54.57
    .accept 92609 >>Acepta Feathers in Flight - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Feathers in Flight)|r
    .req nivel=54
    .goto 2482,12.9,52.72
    .accept 96616 >>Acepta Herbs for the Bruised and Weary - |cMC_FRIENDLY_Ortak Lomgok|r |cff9a9a9a(Ortak Lomgok: Herbs for the Bruised and Weary, al volver de {area:16868=Mourning's Rest})|r
    .req nivel=54
step << skip
    .se level,>=,57.6
    >>|cffffd100Final Death|r
    >>El Scourge Reanimator de Final Death es de nivel 59-60: esta guía quema su montón de huesos cuando llegas a 58, en uno de sus dos pasos por {area:16868=Mourning's Rest}.
    .goto 2482,15.55,54.66
    .accept 92591 >>Acepta Final Death - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=57
step
    .se level,>=,57.85
    >>|cffffd100Final Death|r
    >>El Scourge Reanimator de Final Death es de nivel 59-60: esta guía quema su montón de huesos cuando llegas a 58, en uno de sus dos pasos por {area:16868=Mourning's Rest}.
    .goto 2482,13.89,54.87
    .accept 92592 >>Acepta Final Death - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=57
step << skip
    .se level,<,57.6
    .se group
    >>|cffffd100Final Death|r
    >>Una decisión de grupo a tu nivel: el Scourge Reanimator que acude al montón de huesos de Final Death es de nivel 59-60.
    .goto 2482,15.55,54.66
    .accept 92591 >>Acepta Final Death - |cMC_FRIENDLY_Sefira Everbright|r
    .req nivel=57
step
    .se level,<,57.85
    .se group
    >>|cffffd100Final Death|r
    >>Una decisión de grupo a tu nivel: el Scourge Reanimator que acude al montón de huesos de Final Death es de nivel 59-60.
    .goto 2482,13.89,54.87
    .accept 92592 >>Acepta Final Death - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=57
step
    >>|cffffd100Musgo de velo de luna|r
    >>El musgo para Suma Mossmane crece alrededor de {area:16848=Elderwild}: junto a los puestos y en las laderas al norte de ellos.
    .goto 2482,16,51.9,30,0
    .goto 2482,14.4,46.4,30,0
    .goto 2482,13.3,54.8,30,0
    .complete -93825,1 >>Recoge |cMC_LOOT_Musgo de velo de luna|r (Moonveil Moss)
step
    >>|cffffd100Eluneth|r
    >>Al sureste, hacia Eluneth, en la ladera sobre {area:16868=Mourning's Rest}.
    .goto 2482,18.65,61.98
    .accept 90865 >>Acepta Eyes of the Watchers - |cMC_FRIENDLY_Eluneth|r
    .req nivel=54;todas=94782
step
    >>|cffffd100Plumas de búho|r
    .goto 2482,28.91,80.98,8,0
    .goto 2482,30.63,78.88,8,0
    .goto 2482,31.61,82.92,8,0
    .goto 2482,32.8,81.1,8,0
    .goto 2482,33.24,70.51,8,0
    .goto 2482,33.78,80.03,8,0
    .goto 2482,33.85,77.87,8,0
    .goto 2482,34.14,77.79,8,0
    .complete -92609,1 >>Recoge |cMC_LOOT_Pluma de búho de Hyjal|r (Hyjal Owl Nest)
step << skip
    >>|cffffd100Unmarked Grave|r
    >>En el extremo norte de {area:16868=Mourning's Rest}: algo ha desenterrado la tumba. Los Desolladores de la Lacería que la rodean llevan lo robado.
    .goto 2482,22.45,48.74
    .accept 90702 >>Acepta Disturbed Grave - |cMC_FRIENDLY_Unmarked Grave|r |cff9a9a9a(Disturbed Grave)|r
    .req nivel=54
step
    >>|cffffd100{area:16868=Mourning's Rest}|r
    .goto 2482,21.19,58.28
    .complete -95026,1 >>Mata |cMC_ENEMY_Forgotten Soldier|r
    .goto 2482,20.99,60.14,28,0
    .goto 2482,22.7,56.9,40,0
    .goto 2482,22.8,54.4,36,0
    .goto 2482,22.6,51.6,40,0
    .goto 2482,25.6,54.3,40,0
    .goto 2482,26.5,60.5,40,0
    .complete -95026,2 >>Mata |cMC_ENEMY_Fleshflay Ravener|r
    .goto 2482,22.92,46.31,20,0
    .goto 2482,25.33,52.38,40,0
    .complete -90865,1 >>Recoge |cMC_LOOT_Ojo de vigía|r (Eternal Sentry)
step << skip
    .se onquest,92591
    .se level,>=,58
    >>|cffffd100Final Death|r
    >>Quema el montón de huesos del extremo sureste de {area:16868=Mourning's Rest} con el Antorcha de superviviente: el Scourge Reanimator que acude lleva el amuleto. Cuidado: el Scourge Reanimator es de nivel 59-60: quema el montón de huesos al final, con la salud al máximo y con las ruinas de alrededor despejadas.
    .goto 2482,28,57.7
    .complete -92591,1 >>Recoge |cMC_LOOT_Amuleto de reanimador|r (Scourge Reanimator)
step << skip
    .se onquest,92591
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    >>Una decisión de grupo por debajo del nivel 58: el Scourge Reanimator que acude al montón de huesos quemado es de nivel 59-60. Conviene ir en grupo; si vas solo, esta guía vuelve a pasar por el montón más adelante.
    .goto 2482,28,57.7
    .complete -92591,1 >>Recoge |cMC_LOOT_Amuleto de reanimador|r (Scourge Reanimator)
step
    >>|cffffd100Eluneth y el veterano|r
    .goto 2482,18.65,61.98
    .turnin -90865 >>Entrega Eyes of the Watchers - |cMC_FRIENDLY_Eluneth|r
    .goto 2482,21.6,57.5
    .accept 92100 >>Acepta Anywhere But Here - |cMC_FRIENDLY_Veteran of the Third War|r
    .req nivel=54
step
    .se onquest,96616
    >>|cffffd100Silfio de Hyjal|r
    >>Al noreste, subiendo por la ladera desde el veterano, al norte de {area:16868=Mourning's Rest}: el silfio de Ortak Lomgok crece en los prados de ahí, donde lo recogieron los jugadores de la Horda en nuestras grabaciones. Luego cabalga hacia el oeste, a {area:16848=Elderwild}. Cuidado: los Plañideras de la muerte (61, élites raros) se deslizan sobre estas laderas: aléjate de ellos.
    .goto 2482,27.4,43.8,30,0
    .goto 2482,29.6,43,30,0
    .goto 2482,30,42.5,30,0
    .goto 2482,29.7,43.8,30,0
    .complete -96616,1 >>Recoge |cMC_LOOT_Silfio de Hyjal|r (Hyjal Silphium)
step << skip
    >>|cffffd100{area:16848=Elderwild}|r
    >>Al oeste, al puesto de la Alianza.
    .goto 2482,15.59,50.2
    .turnin -95027 >>Entrega Feathers in Flight - |cMC_FRIENDLY_Hnaz Blunderflame|r
    .goto 2482,15.55,54.66
    .turnin -92449 >>Entrega Blight No More - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .turnin -90702 >>Entrega Disturbed Grave - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .accept 90750 >>Acepta More Work? - |cMC_FRIENDLY_Sefira Everbright|r
    .req pre=92449+95026
step << skip
    .se complete,92591
    >>|cffffd100Final Death|r
    .goto 2482,15.55,54.66
    .turnin -92591 >>Entrega Final Death - |cMC_FRIENDLY_Sefira Everbright|r
step << skip
    .se turnedin,92591
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,15.55,54.66
    .accept 91688 >>Acepta To the Summit of Eternity - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(To the Summit of Eternity: para Thisalee Crow, más adelante en esta guía; consérvala)|r
    .req nivel=54;todas=92449+92591
step << skip
    >>|cffffd100Daythor Brellan y Sefira Everbright|r
    >>El obrero al que se refiere Sefira Everbright es un campesino justo al norte de ella; Daythor Brellan está entre ellos.
    .goto 2482,15.1,51.5
    .complete -90750,1 >>Habla con Peasant
    .goto 2482,15.43,52.05
    .turnin -90750 >>Entrega More Work? - |cMC_FRIENDLY_Daythor Brellan|r
    .goto 2482,15.43,52.05
    .accept 95218 >>Acepta More of the Same - |cMC_FRIENDLY_Daythor Brellan|r |cff9a9a9a(More of the Same)|r
    .req nivel=54;pre=90750
    .goto 2482,15.55,54.66
    .turnin -95218 >>Entrega More of the Same - |cMC_FRIENDLY_Sefira Everbright|r
    .goto 2482,15.55,54.66
    .accept 94832 >>Acepta Belle's Ring - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(Belle's Ring)|r
    .req nivel=54;todas=95218+90702+90750
    .goto 2482,15.43,52.05
    .turnin -94832 >>Entrega Belle's Ring - |cMC_FRIENDLY_Daythor Brellan|r
step
    >>|cffffd100{area:16848=Elderwild}|r
    >>Al oeste, al puesto de la Horda: Zet'gan, luego Ortak Lomgok y Kal'tinzan junto a él.
    .goto 2482,13.82,54.57
    .turnin -95026 >>Entrega Blight No More - |cMC_FRIENDLY_Zet'gan|r
    .goto 2482,13.82,54.57
    .turnin -92609 >>Entrega Feathers in Flight - |cMC_FRIENDLY_Zet'gan|r
    .goto 2482,13.65,53.11
    .accept 91794 >>Acepta Flags of Our Forebears - |cMC_FRIENDLY_Kal'tinzan|r |cff9a9a9a(Kal'tinzan: Flags of Our Forebears: el estandarte y la heráldica están en {area:16866=Dae'gun}, más adelante en esta guía; consérvala)|r
    .req nivel=54
    .goto 2482,12.9,52.72
    .turnin -96616 >>Entrega Herbs for the Bruised and Weary - |cMC_FRIENDLY_Ortak Lomgok|r
    .goto 2482,12.9,52.72
    .accept 96622 >>Acepta A Rest Without Pain - |cMC_FRIENDLY_Ortak Lomgok|r |cff9a9a9a(A Rest Without Pain)|r
    .req nivel=54;pre=96616
step
    .se onquest,96622
    >>|cffffd100Maruke y Enho Runehoof|r
    >>El emplasto de Ortak Lomgok es para dos de los heridos del puesto: Maruke está en el extremo norte de {area:16848=Elderwild}, y Enho Runehoof justo al sur de Ortak Lomgok.
    .goto 2482,11.9,48.6
    .complete -96622,2 >>Habla con |cMC_FRIENDLY_Maruke|r
    .goto 2482,12.9,53.7
    .complete -96622,1 >>Habla con |cMC_FRIENDLY_Enho Runehoof|r
    .goto 2482,12.9,52.9
    .turnin -96622 >>Entrega A Rest Without Pain - |cMC_FRIENDLY_Ortak Lomgok|r
step
    .se group
    >>|cffffd100Head Scratcher|r
    >>Head Scratcher es élite (nivel 60 según nuestros datos): conviene ir en grupo. El cadáver de conejo de Zet'gan lo atrae al bosque junto a los campamentos Deadwood, al sureste de aquí, en el camino de vuelta de la parte 3 a Barkskin Burrow; sus garras vuelven aquí al final de esta guía.
    .goto 2482,13.82,54.57
    .accept 92446 >>Acepta Head Scratcher - |cMC_FRIENDLY_Zet'gan|r
    .req nivel=54;pre=92609
step
    >>|cffffd100El mirador|r
    >>Al oeste, al mirador sobre el valle: ahí está la vaina vieja del veterano. Entrega su misión en la vaina y acepta la siguiente en ella, luego usa la vaina de tu mochila para invocar a su espíritu y escuchar su historia.
    .goto 2482,8.75,46.48
    .turnin -92100 >>Entrega Anywhere But Here
    .goto 2482,8.75,46.48
    .accept 96550 >>Acepta Battle Recall |cff9a9a9a(Battle Recall)|r
    .req nivel=54;pre=92100
    .goto 2482,8.76,46.5
    .turnin -96550 >>Entrega Battle Recall
step
    >>|cffffd100Shalla'kal y Galvinquam Leafsyre|r
    >>Al este, pasando {area:16868=Mourning's Rest}, hacia {area:17145=Cradle of Tranquility}: Shalla'kal, el gran felino, espera junto al sendero, y Galvinquam Leafsyre descansa en las ruinas justo al sur de ella.
    .goto 2482,31.27,50.19
    .accept 93615 >>Acepta Kits and Cats - |cMC_FRIENDLY_Shalla'kal|r
    .req nivel=54
    .goto 2482,32.86,54.34
    .accept 96979 >>Acepta Sacred Refreshment - |cMC_FRIENDLY_Galvinquam Leafsyre|r
    .req nivel=56
step
    >>|cffffd100Lisbael Highfeather|r
    >>Al este, cruzando la Cuna, hacia Lisbael Highfeather.
    .goto 2482,41.96,52.11
    .accept 96145 >>Acepta Past Wing and Claw - |cMC_FRIENDLY_Lisbael Highfeather|r |cff9a9a9a(Past Wing and Claw: para Phoebe Highfeather, más adelante en esta guía; consérvala)|r
step
    .se onquest,96931
    >>|cffffd100Jereman|r
    >>Al norte, al puente viejo sobre la Cuna: toca el efigie de cuervo que hay en él y aparecerá Jereman, el dios salvaje de los cuervos.
    .goto 2482,41.65,45.92
    .turnin -96931 >>Entrega Heading Up the Mountain - |cMC_FRIENDLY_Jereman|r
    .goto 2482,41.65,45.92
    .accept 96939 >>Acepta The Balance of Life and Death - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(The Balance of Life and Death)|r
    .req pre=96931
    .goto 2482,41.65,45.92
    .accept 96978 >>Acepta Violent Venison - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(Violent Venison)|r
    .req pre=96931
step
    >>|cffffd100Las cascadas y el primer gatito|r
    >>Lena la calabaza de Galvinquam Leafsyre en las cascadas junto al puente. Solstice, una de las crías de Shalla'kal, juega justo al oeste de las cascadas: acércate a ella.
    .goto 2482,41.6,44.6
    .complete -96979 >>Completa Sacred Refreshment |cff9a9a9a(llena la calabaza)|r
    .goto 2482,38.5,47.3
    .complete -93615,1 >>Habla con |cMC_FRIENDLY_Solstice|r
step << skip
    >>|cffffd100El campamento de Johun "Punchy" Dillas|r
    >>Al norte, hacia Johun "Punchy" Dillas y sus cajas. Ahuyenta a los zorrillos de detrás de las cajas sin atacarlos.
    .goto 2482,43.93,38.21
    .accept 92015 >>Acepta Area Denial Skunks - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Area Denial Skunks)|r
    .req nivel=54
    .goto 2482,43.4,36.6
    .complete -92015 >>Completa Area Denial Skunks
    .goto 2482,43.65,36.27
    .turnin -92015 >>Entrega Area Denial Skunks - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .accept 92014 >>Acepta Fox Hole - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Fox Hole)|r
    .req nivel=54;pre=92015
step
    >>|cffffd100Brie|r
    >>Brie, la segunda cría, juega justo al oeste del campamento de Johun "Punchy" Dillas.
    .goto 2482,41.4,36.4
    .complete -93615,3 >>Habla con |cMC_FRIENDLY_Brie|r
step << skip
    >>|cffffd100Zorros|r
    .goto 2482,42.5,35
    .complete -92014,1 >>Recoge |cMC_LOOT_Cola de zorro hojalatón|r (Rustleaf Fox)
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .turnin -92014 >>Entrega Fox Hole - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .accept 96992 >>Acepta Resupply - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Resupply)|r
    .req nivel=54;pre=92014
step
    .se onquest,96978
    >>|cffffd100Kala'th|r
    >>Al oeste, cruzando la Cuna, hacia Kala'th, otro de los dioses salvajes.
    .goto 2482,28.59,43.12
    .turnin -96978 >>Entrega Violent Venison - |cMC_FRIENDLY_Kala'th|r
    .goto 2482,28.59,43.12
    .accept 93617 >>Acepta Prey and Predator - |cMC_FRIENDLY_Kala'th|r |cff9a9a9a(Prey and Predator)|r
    .req pre=96978
step << skip
    >>|cffffd100Los edificios quemados|r
    >>Los edificios quemados están en los prados al este de Kala'th: los clavos y los soportes están entre los escombros.
    .goto 2482,31.38,44.31,8,0
    .goto 2482,31.39,44.66,8,0
    .goto 2482,31.9,44.79,8,0
    .goto 2482,33.9,48.24,8,0
    .goto 2482,34.08,47.83,8,0
    .complete -96992,1 >>Recoge |cMC_LOOT_Clavo|r (Nail)
    .goto 2482,31.38,44.31,8,0
    .goto 2482,31.39,44.66,8,0
    .goto 2482,33.18,42.27,8,0
    .goto 2482,33.49,41.06,8,0
    .goto 2482,33.99,48.35,8,0
    .complete -96992,2 >>Recoge |cMC_LOOT_Ménsula metálica|r (Metal Bracket)
step
    .se onquest,93617
    >>|cffffd100Ciervos depredadores|r
    >>Los Ciervos depredadores de Hyjal merodean por los mismos prados, al este de Kala'th. Cuidado: los Vivernos espectrales de escarcha (61, élites) giran sobre los prados del oeste: no te pongas debajo de ellos.
    .goto 2482,35.16,41.81
    .complete -93617,1 >>Mata |cMC_ENEMY_Predatory Hyjal Stag|r
step
    .se onquest,93617
    >>|cffffd100Kala'th|r
    .goto 2482,28.59,43.12
    .turnin -93617 >>Entrega Prey and Predator - |cMC_FRIENDLY_Kala'th|r
step
    .se onquest,96939
    >>|cffffd100Marrosis|r
    >>Al sur, hacia Marrosis, otro dios salvaje, en el borde este de {area:16868=Mourning's Rest}.
    .goto 2482,26.99,50.17
    .turnin -96939 >>Entrega The Balance of Life and Death - |cMC_FRIENDLY_Marrosis|r
    .goto 2482,26.99,50.17
    .accept 92317 >>Acepta Stolen Life - |cMC_FRIENDLY_Marrosis|r |cff9a9a9a(Stolen Life: para Ketharas, más adelante en esta guía; consérvala)|r
    .req pre=96939
    .goto 2482,26.99,50.17
    .accept 96957 >>Acepta Bone Sweet Bone - |cMC_FRIENDLY_Marrosis|r |cff9a9a9a(Bone Sweet Bone)|r
    .req pre=96939
step
    .se onquest,96957
    >>|cffffd100Huesos y vida robada|r
    >>Los huesos blanqueados por el sol están por todo {area:16868=Mourning's Rest}; los Desolladores de la Lacería de ahí llevan el botín de vida robada. Cuidado: los Plañideras de la muerte (61, élites raros) se deslizan sobre {area:16868=Mourning's Rest}: aléjate de ellos. Los Vivernos espectrales de escarcha (61, élites) giran sobre los prados de alrededor: no te pongas debajo de ellos.
    .goto 2482,22.9,54.65,8,0
    .goto 2482,23.27,54.93,8,0
    .goto 2482,23.67,53.94,8,0
    .goto 2482,24.36,56.81,8,0
    .goto 2482,24.57,50.7,8,0
    .goto 2482,24.72,49.86,8,0
    .goto 2482,25.09,56.88,8,0
    .goto 2482,25.18,50.09,8,0
    .complete -96957,1 >>Recoge |cMC_LOOT_Hueso blanqueado por el sol|r (Sun-Bleached Bone)
    .goto 2482,26.2,52.71,40,0
    .goto 2482,22.8,54.4,36,0
    .goto 2482,23.3,47.8,40,0
    .complete -92317,1 >>Recoge |cMC_LOOT_Gota de vida robada|r (Fleshflay Ravener, Forgotten Soldier)
step
    .se onquest,92591+92592
    .se level,>=,58
    >>|cffffd100Final Death|r
    >>Quema el montón de huesos del extremo sureste de {area:16868=Mourning's Rest} con el Antorcha de superviviente: el Scourge Reanimator que acude lleva el amuleto. La entrega espera al paseo de vuelta a {area:16848=Elderwild} al final de esta guía. Cuidado: el Scourge Reanimator es de nivel 59-60: quema el montón de huesos al final, con la salud al máximo y con las ruinas de alrededor despejadas.
    .goto 2482,28,57.7
    .complete -92592,1 >>Recoge |cMC_LOOT_Amuleto de reanimador|r (Scourge Reanimator)
step << skip
    .se onquest,92591
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    >>Una decisión de grupo por debajo del nivel 58: el Scourge Reanimator que acude al montón de huesos quemado es de nivel 59-60. Conviene ir en grupo. La entrega espera al paseo de vuelta a {area:16848=Elderwild} al final de esta guía.
    .goto 2482,28,57.7
    .complete -92591,1 >>Recoge |cMC_LOOT_Amuleto de reanimador|r (Scourge Reanimator)
step
    .se onquest,92592
    .se level,<,58
    .se group
    >>|cffffd100Final Death|r
    >>Una decisión de grupo por debajo del nivel 58: el Scourge Reanimator que acude al montón de huesos quemado es de nivel 59-60. Conviene ir en grupo. Zet'gan recibe el amuleto en el paseo de vuelta a {area:16848=Elderwild} al final de esta guía.
    .goto 2482,28,57.7
    .complete -92592,1 >>Recoge |cMC_LOOT_Amuleto de reanimador|r (Scourge Reanimator)
step
    .se onquest,96957
    >>|cffffd100Marrosis|r
    .goto 2482,26.99,50.17
    .turnin -96957 >>Entrega Bone Sweet Bone - |cMC_FRIENDLY_Marrosis|r
step
    >>|cffffd100Whisperfur|r
    >>La última cría, Whisperfur, juega en el extremo sur de {area:16868=Mourning's Rest}.
    .goto 2482,27,61.9
    .complete -93615,2 >>Habla con |cMC_FRIENDLY_Whisperfur|r
step
    >>|cffffd100Shalla'kal y Galvinquam Leafsyre|r
    >>Al norte, hacia Shalla'kal, luego a Galvinquam Leafsyre en las ruinas al sur de ella.
    .goto 2482,31.35,50.48
    .turnin -93615 >>Entrega Kits and Cats - |cMC_FRIENDLY_Shalla'kal|r
    .goto 2482,32.86,54.34
    .turnin -96979 >>Entrega Sacred Refreshment - |cMC_FRIENDLY_Galvinquam Leafsyre|r
step
    >>|cffffd100Corrupted Growth|r
    >>Al este, desde la Cuna, hacia {area:16867=Shrine of Aviana}, donde anidan las arpías Alavermis: un crecimiento corrupto en la ladera oeste del santuario inicia una misión para Phoebe Highfeather.
    .goto 2482,48.38,56.37
    .accept 96296 >>Acepta Fetid Corruption - |cMC_FRIENDLY_Corrupted Growth|r |cff9a9a9a(Fetid Corruption)|r
    .goto 2482,52.6,60.3
    .complete -96296 >>Completa Fetid Corruption |cff9a9a9a(quita los nudos corruptos de los árboles justo al noroeste del santuario, en el camino)|r
step
    .se onquest,92171
    >>|cffffd100Skylord Omnuron|r
    >>Skylord Omnuron y Phoebe Highfeather están juntos en {area:16867=Shrine of Aviana}.
    .goto 2482,54.23,63.78
    .turnin -92171 >>Entrega Taking to New Heights - |cMC_FRIENDLY_Skylord Omnuron|r
    .goto 2482,54.23,63.78
    .accept 92500 >>Acepta A Bit of the Sky - |cMC_FRIENDLY_Skylord Omnuron|r |cff9a9a9a(A Bit of the Sky: para Ketharas, más adelante en esta guía)|r
    .req pre=92171
step
    .se onquest,96145
    >>|cffffd100Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .turnin -96145 >>Entrega Past Wing and Claw - |cMC_FRIENDLY_Phoebe Highfeather|r
step
    >>|cffffd100La {area:16867=Shrine of Aviana}|r
    .goto 2482,54.35,63.82
    .turnin -96296 >>Entrega Fetid Corruption - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.23,63.78
    .accept 91883 >>Acepta Spear of the Skylord - |cMC_FRIENDLY_Skylord Omnuron|r
    .req nivel=55
    .goto 2482,54.35,63.82
    .accept 92147 >>Acepta Highfeather Helper - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .accept 96252 >>Acepta Tarnished Treasures - |cMC_FRIENDLY_Phoebe Highfeather|r |cff9a9a9a(Tarnished Treasures)|r
    .req nivel=55
step
    >>|cffffd100El territorio de las arpías|r
    >>Las arpías Alavermis anidan en las laderas al noroeste del santuario. Sueltan las plumas de punta y los amuletos de Thobon Sapclaw; los brazaletes están en sus nidos, el Jewel of the Horizon en un nido de la ladera oeste, y Zarrat Wormwing, que tiene la lanza de Omnuron, está entre ellas. Los nudos corruptos crecen en los árboles justo al noroeste del santuario.
    .goto 2482,54.3,61.5,40,0
    .goto 2482,55.8,59.1,40,0
    .goto 2482,52.2,58.9,40,0
    .goto 2482,54.4,57.9,40,0
    .goto 2482,50.1,57,40,0
    .goto 2482,46.23,59.14,29,0
    .complete -92147,1 >>Recoge |cMC_LOOT_Plumas nacientes Alagusano|r (Wormwing Ambusher, Zarrat Wormwing, Wormwing Harpy)
    .goto 2482,54.4,61.3,40,0
    .goto 2482,54.8,58.1,40,0
    .goto 2482,52.1,58.7,40,0
    .goto 2482,49.8,57,40,0
    .goto 2482,46.25,59.25,40,0
    .complete -93827,1 >>Recoge |cMC_LOOT_Amuleto de arpía encantado|r (Wormwing Ambusher, Zarrat Wormwing, Wormwing Windwitch)
    .goto 2482,47.72,59.49,8,0
    .goto 2482,48.67,57.04,8,0
    .goto 2482,50.03,59.67,8,0
    .goto 2482,52.55,59.79,8,0
    .goto 2482,52.71,60.67,8,0
    .goto 2482,53.27,60.51,8,0
    .complete -96252,1 >>Recoge |cMC_LOOT_Broche Cimapluma deslustrado|r (Tarnished Highfeather Bangle)
    .goto 2482,47.7,59.4
    .complete -92500,1 >>Recoge |cMC_LOOT_La joya del horizonte|r (Jewel of the Horizon)
    .goto 2482,48.52,57.03,40,0
    .goto 2482,52.29,57.04,39,0
    .goto 2482,54.3,61.4,40,0
    .goto 2482,54.5,58.1,38,0
    .complete -91883,1 >>Recoge |cMC_LOOT_Lanza de Omnuron|r (Zarrat Wormwing)
step
    >>|cffffd100La {area:16867=Shrine of Aviana}|r
    .goto 2482,54.23,63.78
    .turnin -91883 >>Entrega Spear of the Skylord - |cMC_FRIENDLY_Skylord Omnuron|r
    .goto 2482,54.35,63.82
    .turnin -92147 >>Entrega Highfeather Helper - |cMC_FRIENDLY_Phoebe Highfeather|r
    .goto 2482,54.35,63.82
    .turnin -96252 >>Entrega Tarnished Treasures - |cMC_FRIENDLY_Phoebe Highfeather|r
step
    .se !zone,17144
    .goto 2482,36.1,75.4,20
    .goto 2482,23.9,66.5,20
step
    >>|cffffd100Los campamentos Deadwood|r
    >>Al suroeste, de vuelta hacia Barkskin Burrow: los campamentos Deadwood en las laderas al este de la guarida albergan a los Tótem y los Criaderos de fel. Un élite llamado Head Scratcher (nivel 60) puede merodear por el extremo este de los campamentos.
    .goto 2482,36.3,71.91,40,0
    .goto 2482,38.68,67.25,40,0
    .goto 2482,30.11,74.56,40,0
    .goto 2482,31.24,82.24,40,0
    .goto 2482,23.62,65.49,40,0
    .goto 2482,28.14,59.95,40,0
    .complete -93826,1 >>Mata |cMC_ENEMY_Deadwood Totemic|r
    .goto 2482,36.7,69.01,40,0
    .goto 2482,36.04,74.52,36,0
    .goto 2482,31.75,74.24,40,0
    .goto 2482,30.93,81.84,25,0
    .goto 2482,26.16,74.1,29,0
    .goto 2482,23.9,68.49,40,0
    .goto 2482,28.63,59.71,40,0
    .complete -93826,2 >>Mata |cMC_ENEMY_Deadwood Fel-Tender|r
step
    .se group
    .se onquest,92446
    >>|cffffd100Head Scratcher|r
    >>Head Scratcher es élite (nivel 60 según nuestros datos): conviene ir en grupo. Deja el cadáver de conejo de Zet'gan en el bosque del extremo este de los campamentos, donde los jugadores de la Horda lo combatieron en nuestras grabaciones, y toma sus garras.
    .goto 2482,35.4,71.3
    .complete -92446,1 >>Recoge |cMC_LOOT_Rascadores de rascador supremo|r (Head Scratcher)
step
    >>|cffffd100Barkskin Burrow|r
    >>A la guarida, a por los ancianos, Suma Mossmane y Thobon Sapclaw.
    .goto 2482,21.63,79.32
    .turnin -93826 >>Entrega Deal Dread to Deadwood
    .goto 2482,20.84,79.81
    .turnin -93825 >>Entrega Barkbound Blessings - |cMC_FRIENDLY_Suma Mossmane|r
    .goto 2482,20.6,78.8
    .turnin -93827 >>Entrega Windswept Wards - |cMC_FRIENDLY_Thobon Sapclaw|r
step
    >>|cffffd100Galvinquam Leafsyre|r
    >>Al noreste, hacia {area:17145=Cradle of Tranquility}: Galvinquam Leafsyre descansa en las ruinas al sur de Shalla'kal, en el camino.
    .goto 2482,32.86,54.34
    .accept 96991 >>Acepta Trail Assist - |cMC_FRIENDLY_Galvinquam Leafsyre|r |cff9a9a9a(Trail Assist: para Marn Euhorn en {area:16849=Summit of Eternity}, más adelante en esta guía)|r
    .req pre=96979
step
    >>|cffffd100Jereman|r
    >>Hasta el puente viejo sobre la Cuna: toca el efigie de cuervo que hay en él y Jereman aparece de nuevo.
    .goto 2482,41.65,45.92
    .accept 96964 >>Acepta A Clever Creature - |cMC_FRIENDLY_Jereman|r |cff9a9a9a(A Clever Creature: para Renalard en {area:16866=Dae'gun}, ahí delante)|r
    .req pre=96931
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    >>Al noreste, cruzando la Cuna, al campamento de Johun "Punchy" Dillas en el borde de {area:16866=Dae'gun}.
    .goto 2482,43.93,38.21
    .turnin -96992 >>Entrega Resupply - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
    .goto 2482,43.93,38.21
    .accept 92593 >>Acepta Avalanche of Corruption - |cMC_FRIENDLY_Johun "Punchy" Dillas|r |cff9a9a9a(Avalanche of Corruption)|r
    .req nivel=54;pre=96992
step
    >>|cffffd100Elaena Moonwhisper, Witherbeard y Yashiro|r
    >>Hacia {area:16866=Dae'gun}, al norte de la Cuna: las ruinas de una base de la Horda, ahora en manos de demonios. Elaena Moonwhisper y Witherbeard acampan en su borde oeste; Yashiro, un maestro de filos, espera un poco al este de ellos. Los Guardias de la perdición (élites, niveles 58-59) caminan entre los demonios: atrae con cuidado.
    .goto 2482,43.64,32.31
    .accept 92960 >>Acepta Siphoned Ephemeral Essence - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.61,32.16
    .accept 95793 >>Acepta Stemming the Demon Tide - |cMC_FRIENDLY_Witherbeard|r
    .goto 2482,49.19,32.67
    .accept 96959 >>Acepta Blademaster's Bonfires - |cMC_FRIENDLY_Yashiro|r
step
    >>|cffffd100Maerion Thaelemaches|r
    .goto 2482,63.2,25.8
    .accept 97009 >>Acepta Maerion's Misery - |cMC_FRIENDLY_Maerion Thaelemaches|r
step
    .se onquest,96964
    >>|cffffd100Renalard|r
    >>Al sureste, a través de {area:16866=Dae'gun}, hacia Renalard, el dios salvaje, en un interior de su borde sureste.
    .goto 2482,59.93,49.31
    .turnin -96964 >>Entrega A Clever Creature - |cMC_FRIENDLY_Renalard|r
    .goto 2482,59.93,49.31
    .accept 92335 >>Acepta Ashes of the Legion Ascent - |cMC_FRIENDLY_Renalard|r |cff9a9a9a(Ashes of the Legion Ascent: para Ketharas, más adelante en esta guía)|r
    .req pre=96964
    .goto 2482,59.93,49.31
    .accept 96971 >>Acepta To Outfox a Demon - |cMC_FRIENDLY_Renalard|r |cff9a9a9a(To Outfox a Demon)|r
    .req pre=96964
step
    >>|cffffd100{area:16866=Dae'gun}|r
    >>Trabaja hacia el oeste a través de {area:16866=Dae'gun}: los Centinelas de la guardia vil y los Sabuesos deshonrados están por todas partes, los sabuesos llevan la esencia y los escombros de la base de la Horda (alambre, chatarra y estiércol) cubren el lugar.
    .goto 2482,50.86,36.41
    .complete -95793,1 >>Mata |cMC_ENEMY_Felguard Sentinel|r
    .goto 2482,61.75,31.79,40,0
    .goto 2482,59.3,35.76,40,0
    .goto 2482,56.44,41.38,17,0
    .goto 2482,51.59,37.23,40,0
    .complete -92960,1 >>Recoge |cMC_LOOT_Esencia efímera|r (Defiling Hound)
    .goto 2482,50.11,37.25,8,0
    .goto 2482,51.47,37.99,8,0
    .goto 2482,53.25,34.08,8,0
    .goto 2482,56.8,44.23,8,0
    .goto 2482,61.85,41.12,8,0
    .complete -92011,1 >>Recoge |cMC_LOOT_Cable deshilachado|r (Frayed Wire)
    .goto 2482,56.47,46.25,8,0
    .goto 2482,60.12,46.59,8,0
    .goto 2482,61.98,40.34,8,0
    .goto 2482,63.81,40.3,8,0
    .complete -92011,2 >>Recoge |cMC_LOOT_Excremento calcificado|r (Calcified Excrement)
    .goto 2482,55.18,41.22,8,0
    .goto 2482,55.52,41.75,8,0
    .goto 2482,57.31,40.66,8,0
    .goto 2482,58.78,28.27,8,0
    .goto 2482,59,37.84,8,0
    .complete -92011,3 >>Recoge |cMC_LOOT_Chatarra metálica combada|r (Warped Metal Scrap)
    .goto 2482,54.8,40
    .complete -96959,2 >>Interactúa con |cMC_PICK_Southeast Bonfire|r |cff9a9a9a(enciéndela)|r
    .goto 2482,49.1,36
    .complete -96959,1 >>Interactúa con |cMC_PICK_South Bonfire|r |cff9a9a9a(enciéndela)|r
    .goto 2482,49.25,36.02,8,0
    .goto 2482,49.62,37.09,8,0
    .goto 2482,50.11,37.25,8,0
    .goto 2482,50.63,36.67,8,0
    .goto 2482,51.47,37.99,8,0
    .goto 2482,56.1,43.48,8,0
    .goto 2482,56.76,43.84,8,0
    .goto 2482,56.8,44.23,8,0
    .complete -96971,1 >>Recoge |cMC_LOOT_Suministros abandonados|r (Abandoned Supplies)
    .goto 2482,49.5,34.6
    .complete -92335,1 >>Recoge |cMC_LOOT_Cenizas de Azgalor|r (Azgalor's Ashes)
    .goto 2482,50.86,36.41
    .complete -91794,2 >>Recoge |cMC_LOOT_Pieza de heráldica de la Horda|r (Felguard Sentinel)
    .goto 2482,49.65,37.12,8,0
    .goto 2482,49.7,31.78,8,0
    .goto 2482,53.07,33.84,8,0
    .goto 2482,59.37,40.97,8,0
    .complete -91794,1 >>Recoge |cMC_LOOT_Bandera de la Horda|r (Horde Flag)
    .goto 2482,61.6,41.5
    .accept 96998 >>Acepta Tribal Colors - |cMC_FRIENDLY_Troll Remains|r |cff9a9a9a(Troll Remains: Tribal Colors, para Zet'gan en {area:16848=Elderwild}; consérvala)|r
    .req nivel=54
step
    >>|cffffd100Elaena Moonwhisper, Witherbeard y Yashiro|r
    .goto 2482,43.64,32.31
    .turnin -92960 >>Entrega Siphoned Ephemeral Essence - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.61,32.16
    .turnin -95793 >>Entrega Stemming the Demon Tide - |cMC_FRIENDLY_Witherbeard|r
    .goto 2482,49.2,32.7
    .turnin -96959 >>Entrega Blademaster's Bonfires - |cMC_FRIENDLY_Yashiro|r
step
    >>|cffffd100Drawing Down the Malevolent|r
    >>Bethra'zel the Feeble y Mazzogore son élites de nivel 60 hasta que el ojo de Elaena Moonwhisper los drena: drena a cada uno primero y luego lucha. Drenados ya no son élites y puedes con ellos solo; los jugadores de nuestras grabaciones mataron a ambos una vez drenados.
    .goto 2482,43.64,32.31
    .accept 96003 >>Acepta Drawing Down the Malevolent - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .req nivel=54;pre=92960
step << skip
    >>|cffffd100Johun "Punchy" Dillas|r
    .goto 2482,43.65,36.27
    .turnin -92593 >>Entrega Avalanche of Corruption - |cMC_FRIENDLY_Johun "Punchy" Dillas|r
step
    .se onquest,96003
    >>|cffffd100Bethra'zel the Feeble|r
    >>Al noreste, hacia Bethra'zel the Feeble. Drena a él primero: usa el ojo de Elaena Moonwhisper sobre él, y solo entonces combátelo. Sin drenar, él y Mazzogore son élites de nivel 60. Doomguard Xarkul, un élite (nivel 61), recorre esta esquina de {area:16866=Dae'gun}: aléjate de él. Cuidado: los Colosos de la Legión (60, élites raros) pisan fuerte por los campamentos de {area:16866=Dae'gun}: déjales espacio.
    .goto 2482,58.6,32.3
    .complete -96003,1 >>Mata |cMC_ENEMY_Bethra'zel the Feeble|r |cff9a9a9a(Bethra'zel the Feeble)|r
step
    .se onquest,97009
    >>|cffffd100Maerion Thaelemaches|r
    .goto 2482,63.5,31.61,25,0
    .goto 2482,60.43,31.14,40,0
    .goto 2482,56.64,41.89,29,0
    .goto 2482,53.23,41.3,37,0
    .goto 2482,49.79,43.24,30,0
    .goto 2482,51.46,35.4,40,0
    .goto 2482,51.86,31.58,19,0
    .complete -97009,1 >>Recoge |cMC_LOOT_Púa de can manáfago|r (Defiling Hound)
    .goto 2482,63.21,25.9
    .turnin -97009 >>Entrega Maerion's Misery - |cMC_FRIENDLY_Maerion Thaelemaches|r
step
    .se onquest,96003
    >>|cffffd100Mazzogore|r
    >>Al suroeste, hacia Mazzogore the Weak, en medio de {area:16866=Dae'gun}: drena a él primero con el ojo, como a Bethra'zel the Feeble, luego mátalo. Sin drenar, es un élite de nivel 60. Cuidado: los Guardias de la perdición (élites, 58-59) están a su alrededor: atráelo hacia ti.
    .goto 2482,51.85,37.92
    .complete -96003,2 >>Mata |cMC_ENEMY_Mazzogore|r |cff9a9a9a(Mazzogore the Weak)|r
step
    .se complete,96003
    >>|cffffd100Elaena Moonwhisper|r
    .goto 2482,43.64,32.31
    .turnin -96003 >>Entrega Drawing Down the Malevolent - |cMC_FRIENDLY_Elaena Moonwhisper|r
    .goto 2482,43.64,32.31
    .accept 96025 >>Acepta As the Crow Flies - |cMC_FRIENDLY_Elaena Moonwhisper|r |cff9a9a9a(As the Crow Flies: para Thisalee Crow en la Cumbre)|r
    .req pre=96003
step
    .se onquest,96971
    >>|cffffd100Renalard|r
    >>Al sureste, hacia Renalard.
    .goto 2482,59.93,49.31
    .turnin -96971 >>Entrega To Outfox a Demon - |cMC_FRIENDLY_Renalard|r
step
    >>|cffffd100El {area:16849=Summit of Eternity}|r
    >>Al este, subiendo hacia {area:16849=Summit of Eternity}, el campamento de los druidas. Fayran Elthas, la maestra de vuelo, está en su extremo norte; Marn Euhorn, Toron Rockhoof y Thisalee Crow a lo largo del sendero hacia el sur; Tiala Whitemane, en el interior, junto a Thisalee; Sebelia, el posadero, en el extremo sureste.
    .goto 2482,68.7,44.1
    .fp Summit of Eternity,559 >>Aprende la ruta de vuelo: {area:16849=Summit of Eternity} - |cMC_FRIENDLY_Fayran Elthas|r
    .goto 2482,68.28,46.7
    .turnin -96991 >>Entrega Trail Assist - |cMC_FRIENDLY_Marn Euhorn|r
    .goto 2482,70.85,51.38
    .accept 93197 >>Acepta Mending Communications - |cMC_FRIENDLY_Sebelia|r |cff9a9a9a(Sebelia: Mending Communications: para Tabernera Vizzie en {area:2255=Everlook}, al final)|r
    .goto 2482,70.85,51.38
    .home 16849 >>Fija tu Piedra de hogar: {area:16849=Summit of Eternity}
step << skip
    .se onquest,91688
    >>|cffffd100Thisalee Crow|r
    .goto 2482,68.91,50.03
    .turnin -91688 >>Entrega To the Summit of Eternity - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se onquest,96025
    >>|cffffd100As the Crow Flies|r
    >>Thisalee Crow, en la Cumbre, para el mensaje de Elaena Moonwhisper.
    .goto 2482,68.91,50.03
    .turnin -96025 >>Entrega As the Crow Flies - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se group
    >>|cffffd100Las misiones de Blackthorne de la Cumbre|r
    >>Una parada de grupo: los campamentos de Blackthorne al noreste de la Cumbre albergan Batidores, Sacerdotes y un Mensajero (60) élites tan a menudo como a los Cultistas y los Adeptos, con Ve'han Talongrasp (60, élite) en medio y Ghansurok (61, élite) en la cresta. Se anima a ir en grupo, busca gente con la que hacerlo. Sáltate estas si vas solo.
    .goto 2482,68.28,46.7
    .accept 92017 >>Acepta Cleansing Winds - |cMC_FRIENDLY_Marn Euhorn|r
    .req nivel=56
    .goto 2482,68.83,47.43
    .accept 92533 >>Acepta Twisted Tools - |cMC_FRIENDLY_Toron Rockhoof|r
    .req nivel=56
    .goto 2482,68.91,50.03
    .accept 93584 >>Acepta Cult Closure - |cMC_FRIENDLY_Thisalee Crow|r
    .goto 2482,68.79,50.56
    .accept 93407 >>Acepta A Thorn in the Paw - |cMC_FRIENDLY_Tiala Whitemane|r
step
    >>|cffffd100Vuela a {area:16853=Tainted Foothills}|r
    >>Vuela hasta Bluebell para Kaylaena Springwhisper y Ketharas.
    .fly Tainted Foothills,16853 >>Vuela a {area:16853=Tainted Foothills}
step
    >>|cffffd100El taller de Kaylaena Springwhisper|r
    >>Al norte, al taller. Gira los dos engranajes y conecta los dos terminales de la batería a ambos lados de su lanzagujas. Ghansurok, la quimera élite (nivel 61), ronda el taller: vigílalo mientras trabajas.
    .goto 2482,60.01,61.36
    .turnin -92011 >>Entrega Rubble Rummage - |cMC_FRIENDLY_Kaylaena Springwhisper|r
    .goto 2482,60.01,61.36
    .accept 92328 >>Acepta Siegecraft - |cMC_FRIENDLY_Kaylaena Springwhisper|r |cff9a9a9a(Siegecraft)|r
    .req nivel=54;pre=92011
    .goto 2482,60.6,61.2
    .complete -92328 >>Completa Siegecraft
    .goto 2482,60.01,61.36
    .turnin -92328 >>Entrega Siegecraft - |cMC_FRIENDLY_Kaylaena Springwhisper|r
step
    .se onquest,92317
    >>|cffffd100Ketharas|r
    >>Al sureste, a la Morada del Ermitaño con lo que te dieron los dioses salvajes y Omnuron.
    .goto 2482,73.26,81.71
    .turnin -92317 >>Entrega Stolen Life - |cMC_FRIENDLY_Ketharas|r
step
    .se onquest,92335
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92335 >>Entrega Ashes of the Legion Ascent - |cMC_FRIENDLY_Ketharas|r
step
    .se onquest,92500
    >>|cffffd100Ketharas|r
    .goto 2482,73.26,81.71
    .turnin -92500 >>Entrega A Bit of the Sky - |cMC_FRIENDLY_Ketharas|r
step
    .se turnedin,92317
    .se turnedin,92335
    .se turnedin,92500
    >>|cffffd100The Staff of the Mountain|r
    .goto 2482,73.26,81.71
    .accept 90647 >>Acepta The Staff of the Mountain - |cMC_FRIENDLY_Ketharas|r
    .req nivel=54;todas=92317+92335+92500
step
    .se onquest,91794+96998+92592
    >>|cffffd100De vuelta a {area:16848=Elderwild}|r
    >>Horda: cabalga hacia el oeste a través de las colinas bajas y hacia el norte por el valle hasta {area:16848=Elderwild}, unos cuatro minutos, por los estandartes de Kal'tinzan, el amuleto de Zet'gan y su vendaje de guerra, luego de vuelta a la Cumbre.
    .goto 2482,13.7,53.1
    .turnin -91794 >>Entrega Flags of Our Forebears - |cMC_FRIENDLY_Kal'tinzan|r
    .goto 2482,13.82,54.57
    .turnin -96998 >>Entrega Tribal Colors - |cMC_FRIENDLY_Zet'gan|r
step << skip
    .se complete,92591
    >>|cffffd100De vuelta a {area:16848=Elderwild}|r
    >>Alianza: el amuleto del segundo paso va para Sefira Everbright: cabalga hacia el oeste a través de las colinas bajas y hacia el norte por el valle hasta {area:16848=Elderwild}, unos cuatro minutos, luego de vuelta a la Cumbre.
    .goto 2482,15.55,54.66
    .turnin -92591 >>Entrega Final Death - |cMC_FRIENDLY_Sefira Everbright|r
step
    .se complete,92592
    >>|cffffd100Zet'gan|r
    .goto 2482,13.89,54.87
    .turnin -92592 >>Entrega Final Death - |cMC_FRIENDLY_Zet'gan|r
step << skip
    .se turnedin,92591
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,15.55,54.66
    .accept 91688 >>Acepta To the Summit of Eternity - |cMC_FRIENDLY_Sefira Everbright|r |cff9a9a9a(Sefira Everbright: para Thisalee Crow en la Cumbre, a continuación)|r
    .req nivel=54;todas=92449+92591
step
    .se turnedin,92592
    >>|cffffd100To the Summit of Eternity|r
    .goto 2482,13.89,54.87
    .accept 95248 >>Acepta To the Summit of Eternity - |cMC_FRIENDLY_Zet'gan|r |cff9a9a9a(Zet'gan: para Thisalee Crow en la Cumbre, a continuación)|r
    .req nivel=54;todas=92592+94782+95026
step
    .se onquest,92446
    >>|cffffd100Zet'gan|r
    .goto 2482,13.89,54.87
    .turnin -92446 >>Entrega Head Scratcher - |cMC_FRIENDLY_Zet'gan|r
step
    >>|cffffd100Subiendo a {area:16849=Summit of Eternity}|r
    >>De vuelta a {area:16849=Summit of Eternity}: Bluebell, en el puesto avanzado de los ancestrales, vuela hasta allí, y tu piedra de hogar está vinculada allí.
    .fly Summit of Eternity,16849 >>Vuela a {area:16849=Summit of Eternity}
step
    .se onquest,90647
    >>|cffffd100Tiala Whitemane|r
    >>En el interior de la Cumbre, junto a Thisalee Crow.
    .goto 2482,68.79,50.56
    .turnin -90647 >>Entrega The Staff of the Mountain - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .se onquest,91688+95248
    >>|cffffd100Thisalee Crow|r
    >>Thisalee Crow, junto a Tiala Whitemane en la Cumbre.
    .goto 2482,68.91,50.03
    .turnin -95248 >>Entrega To the Summit of Eternity - |cMC_FRIENDLY_Thisalee Crow|r
step
    .se group
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .accept 92169 >>Acepta Paying Back the Pact - |cMC_FRIENDLY_Tiala Whitemane|r |cff9a9a9a(Paying Back the Pact)|r
    .req nivel=54;pre=90647
step
    .se group
    .se onquest,92169
    >>|cffffd100Los campamentos de Blackthorne|r
    >>Los cultistas de Blackthorne acampan en las laderas al noreste de la Cumbre (nivel 60, con Batidores, Sacerdotes y un Mensajero élites entre ellos: atrae con cuidado). Ve'han Talongrasp, un élite (nivel 60) que los lidera, está entre ellos: déjalo en paz. Ghansurok, una quimera élite (nivel 61), también merodea por la cresta al norte de los campamentos.
    .goto 2482,75.9,35.4
    .complete -92169 >>Completa Paying Back the Pact |cff9a9a9a(Paying Back the Pact)|r
    .goto 2482,72.35,40.4
    .complete -93584,1 >>Mata |cMC_ENEMY_Blackthorne Cultist|r
    .goto 2482,71.49,37.81
    .complete -93584,2 >>Mata |cMC_ENEMY_Blackthorne Adept|r
    .goto 2482,72.35,40.4
    .complete -92533,1 >>Recoge |cMC_LOOT_Wicked Ritualist's Kris|r (Blackthorne Cultist)
    .goto 2482,71.49,37.81
    .complete -92533,2 >>Recoge |cMC_LOOT_Recoiling Gnarlybark Staff|r (Blackthorne Adept)
    .goto 2482,71.84,38.8,8,0
    .goto 2482,71.92,37.4,8,0
    .goto 2482,71.98,42.17,8,0
    .goto 2482,72.27,43.93,8,0
    .goto 2482,72.57,44.68,8,0
    .goto 2482,72.61,41.05,8,0
    .goto 2482,72.81,37.28,8,0
    .goto 2482,72.89,44.49,8,0
    .complete -93407,1 >>Recoge |cMC_LOOT_Semilla de espino|r (Thorn Bush)
    .goto 2482,70.23,47.21,19,0
    .goto 2482,76.63,46.59,28,0
    .goto 2482,80.54,45.47,30,0
    .goto 2482,82.59,41.62,34,0
    .complete -92017,1 >>Recoge |cMC_LOOT_Pluma de gran hipogrifo|r (Mountain Squallclimber)
    .goto 2482,71,50,40,0
    .goto 2482,80.3,44,40,0
    .goto 2482,83.3,27.8,40,0
    .goto 2482,71,22.5,40,0
    .goto 2482,58.5,25.8,40,0
    .goto 2482,58.2,47.8,40,0
    .goto 2482,44,53.1,40,0
    .goto 2482,39.7,38.3,40,0
    .complete -92017,2 >>Recoge |cMC_LOOT_Pelo aceitoso de quimera|r (Wildbreath Chimaerok)
step
    .se group
    .se !onquest,92169
    >>|cffffd100Los campamentos de Blackthorne|r
    >>Los cultistas de Blackthorne acampan en las laderas al noreste de la Cumbre (nivel 60, con Batidores, Sacerdotes y un Mensajero élites entre ellos: atrae con cuidado). Ve'han Talongrasp, un élite (nivel 60) que los lidera, está entre ellos: déjalo en paz. Ghansurok, una quimera élite (nivel 61), también merodea por la cresta al norte de los campamentos.
    .goto 2482,72.35,40.4
    .complete -93584,1 >>Mata |cMC_ENEMY_Blackthorne Cultist|r
    .goto 2482,71.49,37.81
    .complete -93584,2 >>Mata |cMC_ENEMY_Blackthorne Adept|r
    .goto 2482,72.35,40.4
    .complete -92533,1 >>Recoge |cMC_LOOT_Wicked Ritualist's Kris|r (Blackthorne Cultist)
    .goto 2482,71.49,37.81
    .complete -92533,2 >>Recoge |cMC_LOOT_Recoiling Gnarlybark Staff|r (Blackthorne Adept)
    .goto 2482,71.84,38.8,8,0
    .goto 2482,71.92,37.4,8,0
    .goto 2482,71.98,42.17,8,0
    .goto 2482,72.27,43.93,8,0
    .goto 2482,72.57,44.68,8,0
    .goto 2482,72.61,41.05,8,0
    .goto 2482,72.81,37.28,8,0
    .goto 2482,72.89,44.49,8,0
    .complete -93407,1 >>Recoge |cMC_LOOT_Semilla de espino|r (Thorn Bush)
    .goto 2482,70.23,47.21,19,0
    .goto 2482,76.63,46.59,28,0
    .goto 2482,80.54,45.47,30,0
    .goto 2482,82.59,41.62,34,0
    .complete -92017,1 >>Recoge |cMC_LOOT_Pluma de gran hipogrifo|r (Mountain Squallclimber)
    .goto 2482,71,50,40,0
    .goto 2482,80.3,44,40,0
    .goto 2482,83.3,27.8,40,0
    .goto 2482,71,22.5,40,0
    .goto 2482,58.5,25.8,40,0
    .goto 2482,58.2,47.8,40,0
    .goto 2482,44,53.1,40,0
    .goto 2482,39.7,38.3,40,0
    .complete -92017,2 >>Recoge |cMC_LOOT_Pelo aceitoso de quimera|r (Wildbreath Chimaerok)
step
    .se group
    .se onquest,92169
    >>|cffffd100Tiala Whitemane|r
    .goto 2482,68.79,50.56
    .turnin -92169 >>Entrega Paying Back the Pact - |cMC_FRIENDLY_Tiala Whitemane|r
step
    .se group
    >>|cffffd100El {area:16849=Summit of Eternity}|r
    .goto 2482,68.91,50.03
    .turnin -93584 >>Entrega Cult Closure - |cMC_FRIENDLY_Thisalee Crow|r
    .goto 2482,68.83,47.43
    .turnin -92533 >>Entrega Twisted Tools - |cMC_FRIENDLY_Toron Rockhoof|r
    .goto 2482,68.79,50.56
    .turnin -93407 >>Entrega A Thorn in the Paw - |cMC_FRIENDLY_Tiala Whitemane|r
    .goto 2482,68.28,46.7
    .turnin -92017 >>Entrega Cleansing Winds - |cMC_FRIENDLY_Marn Euhorn|r
step
    >>|cffffd100Vuela a {area:2255=Everlook}|r
    >>Fayran Elthas te lleva volando a {area:2255=Everlook}.
    .fly Everlook,2255 >>Vuela a {area:2255=Everlook}
step
    >>|cffffd100Tabernera Vizzie|r
    >>Tabernera Vizzie está en la posada de {area:2255=Everlook}. Tiene más correo para ti en {zone:1452=Winterspring}, fuera de esta guía.
    .goto 1452,61.31,38.87
    .turnin -93197 >>Entrega Mending Communications - |cMC_FRIENDLY_Tabernera Vizzie|r
]===])

MagraoRegisterGuide("es", [===[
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
    >>|cffffd100Tabernera Vizzie|r
    .goto 1452,61.31,38.87
    .accept 93406 >>Acepta Unfrozen Deliveries - |cMC_FRIENDLY_Tabernera Vizzie|r
    .req nivel=56;pre=93197
step
    .se zone,618
    .se taxi,40
    .fly Gadgetzan,976 >>Vuela a {area:976=Gadgetzan}
step
    .se onquest,3912
    >>|cffffd100Gaeriyan|r
    >>Bebe el Elixir de Videre en el cementerio justo al este de {area:976=Gadgetzan}: te mata, y solo como fantasma puedes ver a Gaeriyan, en una grieta rocosa de las colinas justo al norte. Habla con él allí, luego corre de vuelta a tu cuerpo y resucita: la Lápida llamativa a la que te envía está en ese cementerio.
    .goto 1446,53.96,23.34
    .turnin -3912 >>Entrega Encuentro en la tumba - |cMC_FRIENDLY_Gaeriyan|r
    .goto 1446,53.96,23.34
    .accept 3913 >>Acepta Una situación mortal - |cMC_FRIENDLY_Gaeriyan|r
    .req nivel=47;pre=3912
step
    .se turnedin,3912
    .se available,3913,47,3912,,
    >>|cffffd100Gaeriyan|r
    >>Gaeriyan ya te ha conocido: bebe Elixir de Videre en el cementerio justo al este de {area:976=Gadgetzan} y búscalo, como espíritu, en la grieta rocosa justo al norte.
    .goto 1446,53.96,23.34
    .accept 3913 >>Acepta Una situación mortal - |cMC_FRIENDLY_Gaeriyan|r
    .req nivel=47;pre=3912
step
    .se onquest,4494
    >>|cffffd100Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .turnin -4494 >>Entrega La marcha de los silítidos - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Acepta Que jungla tan chunga - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .req nivel=50;pre=4493+4494
step
    .se turnedin,4494
    .se available,4496,50,4493+4494,,
    >>|cffffd100Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .accept 4496 >>Acepta Que jungla tan chunga - |cMC_FRIENDLY_Alquimista Morterozugg|r |cff9a9a9a(Dentro)|r
    .req nivel=50;pre=4493+4494
step
    .se available,4507,50,4496,,
    >>|cffffd100Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .accept 4507 >>Acepta El señuelo atrapa a la reina - |cMC_FRIENDLY_Alquimista Morterozugg|r |cff9a9a9a(Dentro)|r
    .req nivel=50;pre=4496
step
    >>|cffffd100Gaeriyan|r
    .goto 1446,53.84,28.99
    .turnin -3913 >>Entrega Una situación mortal - |cMC_FRIENDLY_Una lápida llamativa|r
    .goto 1446,53.84,28.99
    .accept 3914 >>Acepta La Espada de Linken - |cMC_FRIENDLY_Una lápida llamativa|r
    .req nivel=47;pre=3913
    >>La Espada de Linken se entrega a Linken en el Cráter de Un'Goro: guárdala.
step
    .se complete,3444
    >>|cffffd100Marvon Buscarroblones|r
    >>Marvon Buscarroblones acampa junto al camino de {area:1336=Lost Rigger Cove}, al sur de {area:976=Gadgetzan}.
    .goto 1446,52.65,45.87
    .turnin -3444 >>Entrega El Círculo de Piedras - |cMC_FRIENDLY_Marvon Buscarroblones|r
step
    >>|cffffd100Vuela a {area:541=Marshal's Refuge}|r
    .fly Marshal's Refuge,541 >>Vuela a {area:541=Marshal's Refuge}
step
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,44.69,8.15
    .turnin -3914 >>Entrega La Espada de Linken - |cMC_FRIENDLY_Linken|r
    .goto 1449,44.77,8.02
    .accept 3941 >>Acepta La ayuda de una gnoma - |cMC_FRIENDLY_Linken|r
    .req nivel=47;pre=3914
    .goto 1449,41.83,2.57
    .turnin -3941 >>Entrega La ayuda de una gnoma - |cMC_FRIENDLY_J.D. Collie|r
    .goto 1449,41.83,2.57
    .accept 3942 >>Acepta Recuerdos de Linken - |cMC_FRIENDLY_J.D. Collie|r
    .req nivel=47;pre=3941
step
    >>|cffffd100Layo Estrella|r
    >>El paso desde Un'Goro sale en {area:3077=Valor's Rest}, el cementerio del noreste de {zone:1451=Silithus}. Layo Estrella está entre las tumbas.
    .goto 1451,81.76,18.92
    .turnin -1124 >>Entrega Páramo - |cMC_FRIENDLY_Layo Estrella|r
    .goto 1451,81.76,18.92
    .accept 1125 >>Acepta Los espíritus de Viento del Sur - |cMC_FRIENDLY_Layo Estrella|r
    .req nivel=54;pre=1124
step
    >>|cffffd100Los espíritus de Viento del Sur|r
    >>Cabalga al suroeste hasta las ruinas de {area:2738=Southwind Village}. El Relicario polvoriento para Rabine Saturna está dentro de una de las casas en ruinas.
    .goto 1451,64.1,47.6,31,0
    .goto 1451,61.9,50.2,40,0
    .goto 1451,62.6,53.8,36,0
    .goto 1451,59.8,53.7,40,0
    .goto 1451,63.3,58.4,24,0
    .goto 1451,60.4,57.5,28,0
    .complete -1125,1 >>Mata |cMC_ENEMY_Druida torturado|r
    .goto 1451,65.9,49.2,17,0
    .goto 1451,62.7,49.5,40,0
    .goto 1451,63.5,53.1,40,0
    .goto 1451,62.6,56.2,40,0
    .goto 1451,60,55,40,0
    .complete -1125,2 >>Mata |cMC_ENEMY_Centinela torturada|r
step
    >>|cffffd100Layo Estrella|r
    .goto 1451,81.76,18.92
    .turnin -1125 >>Entrega Los espíritus de Viento del Sur - |cMC_FRIENDLY_Layo Estrella|r
    .goto 1451,81.76,18.92
    .accept 1126 >>Acepta Una colmena en la torre - |cMC_FRIENDLY_Layo Estrella|r
    .req nivel=54;pre=1125
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    .goto 1451,51.89,39.16
    .home 3425 >>Fija tu Piedra de hogar: {area:3425=Cenarion Hold}
    .goto 1451,51.66,38.65
    .accept 8277 >>Acepta Veneno mortal del desierto - |cMC_FRIENDLY_Beetix Castaneo|r
    .req nivel=54
    .goto 1451,51.08,38.06
    .turnin -8276 >>Entrega La reconquista de Silithus - |cMC_FRIENDLY_Clamavientos Cuernorgullo|r
    .goto 1451,51.08,38.06
    .accept 8280 >>Acepta Asegurar las rutas de suministros - |cMC_FRIENDLY_Clamavientos Cuernorgullo|r
    .req nivel=54
    .goto 1451,49.57,37.34
    .accept 8284 >>Acepta El misterio del Crepúsculo - |cMC_FRIENDLY_Geóloga Trotuina|r
    .req nivel=54
    .goto 1451,48.72,36.73
    .fp Cenarion Hold,72 >>Aprende la ruta de vuelo: {area:3425=Cenarion Hold} - |cMC_FRIENDLY_Runk Domavientos|r
step
    .se skill,185,285,Cooking
    >>|cffffd100Calandrath|r
    .goto 1451,51.89,39.16
    .accept 8307 >>Acepta Receta del desierto - |cMC_FRIENDLY_Calandrath|r
    .req nivel=54;prof=185:285:Cooking
step
    >>|cffffd100{zone:1451=Silithus}: mata a estos según te los encuentres|r
    >>Los Artilleros de arrastre, los Escórpidos Latigosólido y los Arácnidos de arena comparten la arena justo al norte del fuerte.
    .goto 1451,53.9,32.1,40,0
    .goto 1451,54.9,28.4,40,0
    .goto 1451,57.2,23.6,40,0
    .goto 1451,63.3,22.1,40,0
    .goto 1451,67.5,31.1,40,0
    .goto 1451,72.4,37.5,40,0
    .goto 1451,67.5,47.1,40,0
    .goto 1451,60.2,41.7,40,0
    .complete -8280,1 >>Mata |cMC_ENEMY_Artillero de arrastre|r
    .goto 1451,52.8,29.7,40,0
    .goto 1451,52.9,24.4,40,0
    .goto 1451,57.4,22.5,40,0
    .goto 1451,63.9,28.1,40,0
    .goto 1451,62.5,44.3,40,0
    .goto 1451,73.1,39,40,0
    .goto 1451,76.6,29.4,40,0
    .goto 1451,57.4,11,40,0
    .complete -8277,2 >>Recoge |cMC_LOOT_Colmillo de arácnido de arena|r (Arácnido de arena)
    .goto 1451,56.5,32.2,40,0
    .goto 1451,55.3,23.4,40,0
    .goto 1451,57.9,12.3,40,0
    .goto 1451,63.9,15.6,40,0
    .goto 1451,66.5,30.9,40,0
    .goto 1451,61.1,39.8,40,0
    .goto 1451,68.1,45.2,40,0
    .goto 1451,76.2,31.8,40,0
    .complete -8277,1 >>Recoge |cMC_LOOT_Aguijoneros escórpidos Latigosólido|r (Escórpido Latigosólido)
step
    >>|cffffd100{area:2739=Twilight Base Camp}|r
    .goto 1451,19.72,22.1,8,0
    .goto 1451,19.8,9.68,8,0
    .goto 1451,20.6,7.85,8,0
    .goto 1451,20.72,10.25,8,0
    .goto 1451,21,18.08,8,0
    .goto 1451,21.46,10.81,8,0
    .goto 1451,21.48,7.57,8,0
    .goto 1451,21.78,10.33,8,0
    .complete -8284,1 >>Recoge |cMC_LOOT_Fragmento del Crepúsculo tablilla|r (Fragmento de tablilla crepuscular)
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Beetix Castaneo está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.
    .goto 1451,49.57,37.34
    .turnin -8284 >>Entrega El misterio del Crepúsculo - |cMC_FRIENDLY_Geóloga Trotuina|r
    .goto 1451,49.57,37.34
    .accept 8285 >>Acepta El desertor - |cMC_FRIENDLY_Geóloga Trotuina|r
    .req nivel=54;pre=8284
    .goto 1451,51.08,38.06
    .turnin -8280 >>Entrega Asegurar las rutas de suministros - |cMC_FRIENDLY_Clamavientos Cuernorgullo|r
    .goto 1451,51.08,38.06
    .accept 8281 >>Acepta Intensificar la seguridad - |cMC_FRIENDLY_Clamavientos Cuernorgullo|r
    .req nivel=54;pre=8280
    .goto 1451,51.66,38.65
    .turnin -8277 >>Entrega Veneno mortal del desierto - |cMC_FRIENDLY_Beetix Castaneo|r
    .goto 1451,51.66,38.65
    .accept 8278 >>Acepta La última esperanza de Noggle - |cMC_FRIENDLY_Beetix Castaneo|r
    .req nivel=54;pre=8277
step
    >>|cffffd100Una colmena en la torre|r
    >>Vuelve a Viento del Sur y sube a la torre. Al remover la colmena de la cima salen Emboscadores Colmen'Ashi; uno lleva el Objeto silítido taraceado.
    .goto 1451,60.2,52.4
    .complete -1126,1 >>Recoge |cMC_LOOT_Objeto silítido taraceado|r (Emboscador Colmen'Ashi)
step
    >>|cffffd100Ermitaño Ortell|r
    >>Cabalga al sureste hasta {area:3447=Ortell's Hideout}, bajo los acantilados de Un'Goro.
    .goto 1451,67.19,69.76
    .turnin -8285 >>Entrega El desertor - |cMC_FRIENDLY_Ermitaño Ortell|r
    .goto 1451,67.19,69.76
    .accept 8279 >>Acepta El Lexicón del Crepúsculo - |cMC_FRIENDLY_Ermitaño Ortell|r
    .req nivel=54;pre=8285
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Recoge |cMC_LOOT_Colmillo de Acecharrocas|r (Acechador de piedra) |cff9a9a9a(Colmillo de Acecharrocas de Acechador de piedra, a 130 m al suroeste)|r
step
    >>|cffffd100Trituradores y Tenazarios|r
    >>Ve al norte por las dunas del oeste; los Trituradores de arrastre y los Tnazarios Latigosólido se extienden desde aquí hasta el fuerte.
    .goto 1451,63.3,62.5,40,0
    .goto 1451,57.8,59,40,0
    .goto 1451,52.8,65,40,0
    .goto 1451,49.4,56.7,40,0
    .goto 1451,40.1,50.8,40,0
    .goto 1451,34.8,53.9,40,0
    .goto 1451,37.8,62.6,40,0
    .goto 1451,35.1,39.1,40,0
    .complete -8281,1 >>Mata |cMC_ENEMY_Triturador de arrastre|r |cff9a9a9a(Triturador de arrastre da vueltas por {area:2738=Southwind Village}: búscalo dentro del círculo del mapa)|r
    .goto 1451,63.4,68.5,40,0
    .goto 1451,67.4,79.2,40,0
    .goto 1451,48.5,68.7,40,0
    .goto 1451,43.1,73.9,40,0
    .goto 1451,41.3,81.1,40,0
    .goto 1451,37.3,87.1,40,0
    .goto 1451,44.8,91.5,40,0
    .goto 1451,35.4,74.6,40,0
    .complete -8278,1 >>Recoge |cMC_LOOT_Aguijonero de Cazador Latigosólido|r (Cazador Latigosólido)
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Recoge |cMC_LOOT_Colmillo de Acecharrocas|r (Acechador de piedra)
step
    >>|cffffd100Cazadores y Acechadores de piedra|r
    >>Los desolladores Látigo Pétreo (Cazador Latigosólido) y los acechadores de las rocas (Acechador de piedra) recorren las dunas al norte de {area:2744=Hive'Regal}, en el sureste de {zone:1451=Silithus}.
    .goto 1451,66.3,75.6,40,0
    .goto 1451,64.9,86.3,40,0
    .goto 1451,50.4,69.8,40,0
    .goto 1451,42.6,76.3,40,0
    .goto 1451,42.2,87.2,40,0
    .goto 1451,35.8,89.8,40,0
    .goto 1451,30.8,82.1,40,0
    .goto 1451,26.9,76.4,40,0
    .complete -8278,3 >>Recoge |cMC_LOOT_Colmillo de Acecharrocas|r (Acechador de piedra)
    .goto 1451,67.4,79.2,40,0
    .goto 1451,63.4,68.5,40,0
    .goto 1451,48.5,68.7,40,0
    .goto 1451,43.1,73.9,40,0
    .goto 1451,41.3,81.1,40,0
    .goto 1451,37.3,87.1,40,0
    .goto 1451,44.8,91.5,40,0
    .goto 1451,35.4,74.6,40,0
    .complete -8278,1 >>Recoge |cMC_LOOT_Aguijonero de Cazador Latigosólido|r (Cazador Latigosólido)
step
    >>|cffffd100Vanguardia Crepuscular|r
    >>Guardián Crepuscular Exeter recorre el campamento de la Vanguardia del extremo suroeste. Guarda todos los Texto crepuscular codificado que suelten los fieles: Bor Bravacrín y Ortell quieren diez cada uno más adelante.
    .goto 1451,16.09,86.37
    .complete -8279,2 >>Recoge |cMC_LOOT_Lexicón del Crepúsculo: Capítulo 2|r (Guardián Crepuscular Exeter)
step
    >>|cffffd100Aguijoneros tenazarios Latigosólido|r
    .goto 1451,34.1,66.8,40,0
    .goto 1451,40.3,66.7,40,0
    .goto 1451,42.7,58,40,0
    .goto 1451,49.6,64.2,40,0
    .goto 1451,56.5,56.1,40,0
    .goto 1451,58.8,64.5,40,0
    .goto 1451,64.8,61.4,40,0
    .goto 1451,43.4,45.1,40,0
    .complete -8278,2 >>Recoge |cMC_LOOT_Aguijoneros tenazarios Latigosólido|r (Tnazario Latigosólido)
step
    >>|cffffd100{area:3098=Twilight Post}|r
    >>Guardiana Crepuscular Mayna ocupa el campamento del oeste.
    .goto 1451,26.35,36.62
    .complete -8279,1 >>Recoge |cMC_LOOT_Lexicón del Crepúsculo: Capítulo 1|r (Guardiana Crepuscular Mayna)
step
    >>|cffffd100{area:3099=Twilight Outpost}|r
    >>Guardián Crepuscular Havunth está en el puesto al oeste de {area:3425=Cenarion Hold}. Guarda también los Textos crepusculares codificados que caigan aquí.
    .goto 1451,40.86,42.22
    .complete -8279,3 >>Recoge |cMC_LOOT_Lexicón del Crepúsculo: Capítulo 3|r (Guardián Crepuscular Havunth)
step
    .se onquest,8307
    >>|cffffd100Sandy Recetario|r
    .goto 1451,37.9,45.3
    .turnin -8307 >>Entrega Receta del desierto - |cMC_FRIENDLY_Sandy Recetario|r
    .req prof=185:285:Cooking
    .goto 1451,37.94,45.31
    .accept 8313 >>Acepta Compartir el conocimiento - |cMC_FRIENDLY_Sandy Recetario|r
    .req nivel=54;pre=8307;prof=185:285:Cooking
step
    >>|cffffd100{area:3425=Cenarion Hold}|r
    >>Beetix Castaneo y Noggle Castaneo están en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.
    .goto 1451,48.57,37.78
    .accept 8318 >>Acepta Mensajes secretos - |cMC_FRIENDLY_Bor Bravacrín|r |cff9a9a9a(Bor Bravacrín, en el lado oeste del Fuerte)|r
    .req nivel=57
    .goto 1451,49.2,34.18
    .accept 8304 >>Acepta Queridísima Natalia - |cMC_FRIENDLY_Comandante Mar'alith|r
    .req nivel=58
    .goto 1451,51.08,38.06
    .turnin -8281 >>Entrega Intensificar la seguridad - |cMC_FRIENDLY_Clamavientos Cuernorgullo|r
    .goto 1451,51.66,38.65
    .turnin -8278 >>Entrega La última esperanza de Noggle - |cMC_FRIENDLY_Beetix Castaneo|r
    .goto 1451,51.63,38.5
    .accept 8282 >>Acepta La cartera perdida de Noggle - |cMC_FRIENDLY_Noggle Castaneo|r
    .req nivel=54;pre=8278
step
    .se onquest,8313
    >>|cffffd100Calandrath|r
    .goto 1451,51.89,39.16
    .turnin -8313 >>Entrega Compartir el conocimiento - |cMC_FRIENDLY_Calandrath|r
    .req prof=185:285:Cooking
step
    .se group
    .goto 1451,51.35,38.27
    .accept 8283 >>Acepta Se busca: Pinzamorten el Terror de las arenas - |cMC_FRIENDLY_Cartel de Se busca: Pinzamorten|r
    .req nivel=54
step
    >>|cffffd100Ermitaño Ortell|r
    .goto 1451,67.19,69.76
    .turnin -8279 >>Entrega El Lexicón del Crepúsculo - |cMC_FRIENDLY_Ermitaño Ortell|r
    .goto 1451,67.19,69.76
    .accept 8287 >>Acepta Un propósito terrible - |cMC_FRIENDLY_Ermitaño Ortell|r
    .req nivel=54;pre=8279
    .goto 1451,67.19,69.76
    .accept 8323 >>Acepta El creyente verdadero - |cMC_FRIENDLY_Ermitaño Ortell|r
    .req nivel=54;pre=8279
step
    >>|cffffd100La cartera perdida de Noggle|r
    .goto 1451,44.56,91.38
    .complete -8282,1 >>Recoge |cMC_LOOT_Cartera de Noggle|r (Cartera de Noggle)
step
    .se onquest,8283
    .se group
    >>|cffffd100Pinzamorten|r
    .goto 1451,45.1,92.3
    .complete -8283,1 >>Recoge |cMC_LOOT_Pinza de Pinzamorten|r (Pinzamorten)
step
    >>|cffffd100Queridísima Natalia|r
    >>Frankal Petraponte y Rutgar Glifoforma acampan en el Campamento de Barbabronce, justo al norte de las montañas de la cartera. Interrógalos: recorre toda la conversación de cada uno; no hace falta pelear con ellos.
    .goto 1451,40.8,88.9
    .complete -8304,1 >>Habla con |cMC_FRIENDLY_Frankal Petraponte|r
    .goto 1451,41.3,88.5
    .complete -8304,2 >>Habla con |cMC_FRIENDLY_Rutgar Glifoforma|r
    .goto 1451,41.28,88.45
    .turnin -8308 >>Entrega La carta perdida de Brann Barbabronce - |cMC_FRIENDLY_Rutgar Glifoforma|r
step
    .se onquest,8318
    >>|cffffd100{area:2739=Twilight Base Camp}|r
    .goto 1451,20.6,84.5,40,0
    .goto 1451,18.4,81.7,40,0
    .goto 1451,22.8,68.7,40,0
    .goto 1451,24.9,36.7,40,0
    .goto 1451,27.5,32.8,40,0
    .goto 1451,18,31.2,40,0
    .goto 1451,39,41.7,40,0
    .goto 1451,40.9,44.7,40,0
    .complete -8318,1 >>Recoge |cMC_LOOT_Texto crepuscular codificado|r (Geoseñor Crepuscular, Señor supremo Crepuscular, Clamapiedras Crepuscular)
    .goto 1451,20.6,84.5,40,0
    .goto 1451,18.4,81.7,40,0
    .goto 1451,22.8,68.7,40,0
    .goto 1451,24.9,36.7,40,0
    .goto 1451,27.5,32.8,40,0
    .goto 1451,18,31.2,40,0
    .goto 1451,39,41.7,40,0
    .goto 1451,40.9,44.7,40,0
    .collect 20404,20 >>Recoge |cMC_LOOT_Texto crepuscular codificado|r (20) |cff9a9a9a(diez para cada misión: Bor Bravacrín recibe los suyos antes que Ortell)|r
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
    .complete -8323,1 >>Recoge |cMC_LOOT_Texto crepuscular codificado|r (Geoseñor Crepuscular, Señor supremo Crepuscular, Clamapiedras Crepuscular) |cff9a9a9a(Los textos sobrantes de los fieles)|r
step
    >>|cffffd100Vuelve a {area:3425=Cenarion Hold}|r
    >>Noggle Castaneo está en el piso de arriba de su edificio: sube por dentro, la flecha no distingue los pisos.
    .goto 1451,48.57,37.78
    .turnin -8318 >>Entrega Mensajes secretos - |cMC_FRIENDLY_Bor Bravacrín|r
    .goto 1451,49.2,34.18
    .turnin -8287 >>Entrega Un propósito terrible - |cMC_FRIENDLY_Comandante Mar'alith|r
    .goto 1451,49.2,34.18
    .turnin -8304 >>Entrega Queridísima Natalia - |cMC_FRIENDLY_Comandante Mar'alith|r
    .goto 1451,51.63,38.5
    .turnin -8282 >>Entrega La cartera perdida de Noggle - |cMC_FRIENDLY_Noggle Castaneo|r
    >>El siguiente encargo de Mar'alith, Into the Maw of Madness, te lleva a {area:2744=Hive'Regal} entre élites. Sáltatelo.
step
    .se onquest,8283
    >>|cffffd100Vish Kozus|r
    .goto 1451,50.75,33.65
    .turnin -8283 >>Entrega Se busca: Pinzamorten el Terror de las arenas - |cMC_FRIENDLY_Vish Kozus|r
step
    >>|cffffd100Ermitaño Ortell|r
    .goto 1451,67.19,69.76
    .turnin -8323 >>Entrega El creyente verdadero - |cMC_FRIENDLY_Ermitaño Ortell|r
step
    >>|cffffd100Layo Estrella|r
    >>Cabalga al noreste hasta {area:3077=Valor's Rest}; sales de {zone:1451=Silithus} por el paso que hay al lado.
    .goto 1451,81.76,18.92
    .turnin -1126 >>Entrega Una colmena en la torre - |cMC_FRIENDLY_Layo Estrella|r
    .goto 1451,81.76,18.92
    .accept 6844 >>Acepta Umber, el archivista - |cMC_FRIENDLY_Layo Estrella|r
    .req nivel=54;pre=1126
step
    >>|cffffd100{zone:1449=Un'Goro Crater}|r
    .goto 1449,44.7,8.1,20
step
    .se available,4492,50,,,
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,43.57,8.33
    .accept 4492 >>Acepta ¡Perdido! - |cMC_FRIENDLY_Spraggle Habitus|r
    .req nivel=50
step
    .se available,974,51,,,
    >>|cffffd100Krakle|r
    .goto 1449,30.94,50.25
    .accept 974 >>Acepta Busca la fuente - |cMC_FRIENDLY_Krakle|r
    .req nivel=51
step
    .se onquest,974
    >>|cffffd100Termómetro de Krakle|r
    >>Cabalga hacia el este hasta {area:537=Fire Plume Ridge}, súbelo y usa Termómetro de Krakle en la grieta de lava cerca de la cima; después vuelve al oeste con Krakle.
    .goto 1449,49.7,45.6
    .complete -974 >>Completa Busca la fuente
step
    .se onquest,974
    >>|cffffd100Krakle|r
    .goto 1449,30.94,50.25
    .turnin -974 >>Entrega Busca la fuente - |cMC_FRIENDLY_Krakle|r
    .goto 1449,30.94,50.25
    .accept 980 >>Acepta Nuevos manantiales - |cMC_FRIENDLY_Krakle|r
    .req nivel=51;pre=974
    >>Krakle te envía con Donova Cubilnevado en {zone:1452=Winterspring}: guárdala.
step
    .se onquest,4496
    >>|cffffd100Que jungla tan chunga|r
    >>Solo si aceptaste Que jungla tan chunga en {area:976=Gadgetzan} de camino aquí: los Gorishi de {area:540=Slithering Scar}, al sur de {area:537=Fire Plume Ridge}, sueltan la Glándula de olor, y la mayoría de bestias y plantas del cráter sueltan Tierra de Un'Goro.
    .goto 1449,46.4,73.4,40,0
    .goto 1449,44.4,76.7,40,0
    .goto 1449,47.7,76.5,40,0
    .goto 1449,44,80.8,40,0
    .goto 1449,51.6,73.1,26,0
    .goto 1449,50.9,76.9,40,0
    .complete -4496,1 >>Recoge |cMC_LOOT_Glándula secretora de olor Gorishi|r (Atracador Gorishi, Avispa Gorishi, Aguijonero Gorishi)
    .goto 1449,48.1,76,40,0
    .goto 1449,68.8,77.6,40,0
    .goto 1449,74.2,51,40,0
    .goto 1449,63.8,42.3,40,0
    .goto 1449,52.7,45.5,40,0
    .goto 1449,55.5,28.8,40,0
    .goto 1449,56.1,9.8,40,0
    .goto 1449,70.7,27.7,40,0
    .complete -4496,2 >>Recoge |cMC_LOOT_Tierra de Un'Goro|r (Avispa Gorishi, Guardia de la colmena Gorishi, Trabajador Gorishi)
step
    .se onquest,4507
    >>|cffffd100El señuelo atrapa a la reina|r
    >>Usa el Cebo de reina Gorishi donde marca la flecha, dentro de la colmena Gorishi de {area:540=Slithering Scar}, para llamar a Reina de la colmena Gorishi (nivel 56).
    .goto 1449,43.5,81
    .complete -4507,1 >>Usa |cMC_LOOT_Cebo de reina Gorishi|r
    .use 11833
    .goto 1449,43.9,81.4
    .complete -4507,1 >>Recoge |cMC_LOOT_Cerebro de reina Gorishi|r (Reina de la colmena Gorishi)
step
    >>|cffffd100Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .accept 4292 >>Acepta El cebo para Lar'korwi - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .req nivel=48;pre=4291
    .goto 1449,71.51,76.01
    .accept 4301 >>Acepta El poderoso U'cha - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .req nivel=50;pre=4289
step
    >>|cffffd100Lar'korwi|r
    .goto 1449,79.65,49.83
    .complete -4292,1 >>Recoge |cMC_LOOT_Cabeza de Lar'korwi|r (Lar'korwi)
step
    .se onquest,4492
    >>|cffffd100Ringo|r
    >>Ringo está sentado en la cresta, perdido y agotado.
    .goto 1449,51.84,49.92
    .turnin -4492 >>Entrega ¡Perdido! - |cMC_FRIENDLY_Ringo|r
    .goto 1449,51.84,49.92
    .accept 4491 >>Acepta Un poco de ayuda de mis amigos - |cMC_FRIENDLY_Ringo|r
    .req nivel=50;pre=4492
step
    .se onquest,4491
    >>|cffffd100Escolta a Ringo|r
    >>Lleva a Ringo al norte hasta {area:541=Marshal's Refuge}. Cuando se desmaye, usa Cantimplora de Spraggle en él para despertarlo.
    .complete -4491 >>Completa Un poco de ayuda de mis amigos
step
    .se onquest,4491
    >>|cffffd100{area:541=Marshal's Refuge}|r
    .goto 1449,43.57,8.33
    .turnin -4491 >>Entrega Un poco de ayuda de mis amigos - |cMC_FRIENDLY_Spraggle Habitus|r
step
    .se onquest,4301
    >>|cffffd100El poderoso U'cha|r
    .goto 1449,68.1,12.6
    .complete -4301,1 >>Recoge |cMC_LOOT_Pelambre de U'cha|r (U'cha)
step
    >>|cffffd100Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -4292 >>Entrega El cebo para Lar'korwi - |cMC_FRIENDLY_Abrecaminos Torwa|r
    .goto 1449,71.51,76.01
    .turnin -4301 >>Entrega El poderoso U'cha - |cMC_FRIENDLY_Abrecaminos Torwa|r
step
    >>|cffffd100{zone:1446=Tanaris}|r
    .goto 1446,52.4,27,20
step
    .se has,8564,1
    >>|cffffd100{area:976=Gadgetzan}|r
    .goto 1446,52.34,26.97
    .turnin -2741 >>Entrega El Superhuevomático - |cMC_FRIENDLY_Huevomático|r
step
    .se onquest,4496
    >>|cffffd100Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .turnin -4496 >>Entrega Que jungla tan chunga - |cMC_FRIENDLY_Alquimista Morterozugg|r
step
    .se onquest,4507
    >>|cffffd100Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .turnin -4507 >>Entrega El señuelo atrapa a la reina - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .goto 1446,50.88,26.96
    .accept 4509 >>Acepta La calma que precede a la tormenta - |cMC_FRIENDLY_Alquimista Morterozugg|r
    .req nivel=50;pre=4507
step
    >>|cffffd100Vuela a {area:1637=Orgrimmar}|r
    .fly Orgrimmar,1637 >>Vuela a {area:1637=Orgrimmar}
step << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    >>|cffffd100Instructor de clase|r
    .goto 1454,35.49,87.79 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.33,86.04 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,43.79,54.65 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,48.27,47.08 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,38.68,36.64 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,80.39,32.13 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .goto 1454,66.91,19.95 << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
    .trainer >>Entrena tus hechizos de clase << Warrior/Hunter/Rogue/Priest/Shaman/Mage/Warlock
step << Paladin
    >>|cffffd100Instructor de paladines|r
    .goto 1456,25.08,14.54 << Paladin
    .trainer >>Entrena tus hechizos de clase |cff9a9a9a(Alodan el Esperanzado en {zone:1456=Thunder Bluff}; {zone:1454=Orgrimmar} no tiene instructor de paladines)|r << Paladin
step
    .se onquest,4509
    >>|cffffd100Zilzibin Tambor Sabio|r
    .goto 1454,56.34,46.64
    .turnin -4509 >>Entrega La calma que precede a la tormenta - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
    .goto 1454,56.26,46.8
    .accept 4511 >>Acepta La calma que precede a la tormenta - |cMC_FRIENDLY_Zilzibin Tambor Sabio|r
    .req nivel=50;pre=4509
step
    .se onquest,4511
    >>|cffffd100Karus|r
    .goto 1454,49.59,68.81
    .turnin -4511 >>Entrega La calma que precede a la tormenta - |cMC_FRIENDLY_Karus|r
]===])

MagraoRegisterGuide("es", [===[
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
    >>En Valle de los Espíritus.
    .goto 1454,37.93,87.43
    .turnin -7836 >>Entrega Un donativo de paño rúnico - |cMC_FRIENDLY_Vehena|r
step
    .se has,14047,60
    >>|cffffd100Rashona Straglash|r
    .goto 1454,63.29,51.12
    .turnin -7824 >>Entrega Un donativo de paño rúnico - |cMC_FRIENDLY_Rashona Straglash|r
step
    >>|cffffd100Vuela a {area:431=Splintertree Post}|r
    .fly Splintertree Post,431 >>Vuela a {area:431=Splintertree Post}
step
    >>|cffffd100{zone:1448=Felwood}|r
    .goto 1448,51.2,82.1,20
step
    >>|cffffd100{area:2479=Emerald Sanctuary}|r
    >>Vuela a {area:431=Splintertree Post} y cabalga hacia el noroeste por el camino que sale de {zone:1440=Ashenvale} y entra en {zone:1448=Felwood}. {area:2479=Emerald Sanctuary} es el campamento de los druidas justo pasada la frontera.
    .goto 1448,51.29,81.6
    .turnin -3942 >>Entrega Recuerdos de Linken - |cMC_FRIENDLY_Eridan Vientoazul|r
    .goto 1448,51.29,81.6
    .accept 4084 >>Acepta Corazón de plata - |cMC_FRIENDLY_Eridan Vientoazul|r
    .req nivel=47;pre=3942
step
    .se onquest,5204
    >>|cffffd100Rakaiah|r
    .goto 1448,38.3,50.51
    .complete -5204,1 >>Mata |cMC_ENEMY_Rakaiah|r
    .goto 1448,38.44,50.46
    .turnin -5204 >>Entrega La reprensión de la Luz - |cMC_FRIENDLY_Restos de Trey Forjaluz|r
    .goto 1448,38.44,50.46
    .accept 5385 >>Acepta Restos de Trey Forjaluz - |cMC_FRIENDLY_Restos de Trey Forjaluz|r
    .req nivel=49;pre=5204
step
    .se turnedin,5204
    .se available,5385,49,5204,,
    >>|cffffd100Restos de Trey Forjaluz|r
    .goto 1448,38.44,50.46
    .accept 5385 >>Acepta Restos de Trey Forjaluz - |cMC_FRIENDLY_Restos de Trey Forjaluz|r
    .req nivel=49;pre=5204
step
    .se complete,4741
    >>|cffffd100Trull Fallarruina|r
    >>Cabalga hacia el norte por el camino, dejando atrás {area:1763=Jaedenar}, hasta {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .turnin -4741 >>Entrega Guardianes salvajes - |cMC_FRIENDLY_Trull Fallarruina|r
step
    >>|cffffd100{area:1997=Bloodvenom Post}|r
    >>Cabalga hacia el norte por el camino, dejando atrás {area:1763=Jaedenar}, hasta {area:1997=Bloodvenom Post}.
    .goto 1448,34.68,52.76
    .accept 4721 >>Acepta Guardianes salvajes - |cMC_FRIENDLY_Trull Fallarruina|r
    .req nivel=52;pre=4741
step
    >>|cffffd100Horrores tóxicos|r
    .goto 1448,51.01,23.18,38,0
    .goto 1448,49.38,23.27,40,0
    .complete -5086,1 >>Recoge |cMC_LOOT_Gotita de horror tóxico|r (Horror tóxico)
    .goto 1448,53.7,27.4,40,0
    .goto 1448,48,38.5,40,0
    .goto 1448,39.5,30.9,40,0
    .goto 1448,38,43.7,40,0
    .goto 1448,38.1,56,40,0
    .goto 1448,44,65.3,40,0
    .goto 1448,50,77.1,40,0
    .goto 1448,40.4,80.4,40,0
    .complete -4084,1 >>Recoge |cMC_LOOT_Garras de plata|r (Pardo Zarpira, Oso Zarpira, Aplastador Zarpira)
    .goto 1448,51.8,24.8,40,0
    .goto 1448,53.2,23.4,16,0
    .goto 1448,52.9,21.7,26,0
    .goto 1448,51,20.7,40,0
    .goto 1448,48.8,20.3,37,0
    .goto 1448,47.9,27.2,31,0
    .complete -4084,2 >>Recoge |cMC_LOOT_Corazón Troncoferro|r (Vapuleador Troncoferro, Errante Troncoferro)
step
    >>|cffffd100{zone:1450=Moonglade}|r
    .goto 1450,44.9,35.6,20
step
    >>|cffffd100Umber|r
    >>Cruza el túnel de los Fauces de Madera hasta {zone:1450=Moonglade}. Umber lee en una casa de {area:2361=Nighthaven}.
    .goto 1450,44.88,35.6
    .turnin -6844 >>Entrega Umber, el archivista - |cMC_FRIENDLY_Umber|r
    .goto 1450,44.88,35.6
    .accept 6845 >>Acepta El descubrimiento de los secretos del pasado - |cMC_FRIENDLY_Umber|r
    .req nivel=54;pre=6844
step
    .se complete,5527
    >>|cffffd100Rabine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -5527 >>Entrega Un relicario de pureza - |cMC_FRIENDLY_Rabine Saturna|r
step << Druid
    >>|cffffd100Instructor de clase|r
    .goto 1450,52.3,40.51 << Druid
    .trainer >>Entrena tus hechizos de clase << Druid
step
    >>|cffffd100Rabine Saturna|r
    .goto 1450,51.64,44.99
    .turnin -6845 >>Entrega El descubrimiento de los secretos del pasado - |cMC_FRIENDLY_Rabine Saturna|r
    >>Fragmentos de gangrevid, de Rabine Saturna, requiere {area:2577=Dire Maul}. Omítela.
step
    >>|cffffd100Umber|r
    .goto 1450,44.88,35.6
    .turnin -1185 >>Entrega Debajo de la quitina había… - |cMC_FRIENDLY_Umber|r
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,31.3,45.2,20
step
    >>|cffffd100Donova Cubilnevado|r
    >>Vuelve al túnel de los Fauces de Madera y toma la salida de {zone:1452=Winterspring}; Donova Cubilnevado acampa junto a las aguas termales, justo fuera.
    .goto 1452,31.2,45.13
    .turnin -980 >>Entrega Nuevos manantiales - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .accept 4842 >>Acepta Fuentes extrañas - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=51;pre=980
    .goto 1452,31.2,45.13
    .turnin -5086 >>Entrega Horrores tóxicos - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .accept 5087 >>Acepta Corredores Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=52;pre=5086
step
    >>|cffffd100Corredores Nevada|r
    >>Los mensajeros caminan por el camino de {area:1769=Timbermaw Hold} hacia {area:2244=Winterfall Village} en pequeños grupos; espera junto al camino cerca de Donova Cubilnevado y mátalos al pasar. Cada uno lleva una caja.
    .goto 1452,27.9,34.48
    .complete -5087,1 >>Recoge |cMC_LOOT_Cajón Nevada|r (Corredor Nevada)
step
    >>|cffffd100Salfa|r
    .goto 1452,27.71,34.48
    .accept 8464 >>Acepta Actividad de los Nevada - |cMC_FRIENDLY_Salfa|r
    .req nivel=45
    >>El poblado de Actividad de los Nevada está al noreste de {area:2255=Everlook}, en el camino de vuelta de esta guía desde {area:2256=Darkwhisper Gorge}.
step
    .se complete,6031
    .se rep,576,5
    >>|cffffd100Meilosh|r
    >>Con 30 de Paño rúnico en tus bolsas: sigue el camino hacia el norte hasta {area:1769=Timbermaw Hold}; Meilosh comercia justo al pasar la entrada.
    .goto 1448,65.69,2.81
    .turnin -6031 >>Entrega Paño rúnico - |cMC_FRIENDLY_Meilosh|r
step
    .se onquest,8470
    .se rep,576,4
    >>|cffffd100Kernda|r
    .goto 1448,65.41,2.76
    .turnin -8470 >>Entrega El tótem ritual de los Muertobosque - |cMC_FRIENDLY_Kernda|r
step
    >>|cffffd100Médico bruja Mau'ari|r
    .goto 1452,61.84,38.3
    .turnin -6606 >>Entrega Un poco de suerte - |cMC_FRIENDLY_Médico bruja Mau'ari|r
    .req pronta=1
    .goto 1452,61.84,38.3
    .accept 969 >>Acepta Que la suerte sea contigo - |cMC_FRIENDLY_Médico bruja Mau'ari|r
    .req nivel=55
step
    >>|cffffd100{zone:1452=Winterspring}|r
    .goto 1452,59.8,74.3,20
step
    >>|cffffd100{area:2256=Darkwhisper Gorge}|r
    .complete -4842 >>Completa Fuentes extrañas
step
    .se onquest,969
    >>|cffffd100Esquirlas de Machacahielo|r
    .goto 1452,58.34,67.38,8,0
    .goto 1452,58.38,66.38,8,0
    .goto 1452,58.66,63.58,8,0
    .goto 1452,58.72,69.29,8,0
    .goto 1452,58.93,66.06,8,0
    .goto 1452,59.04,64.47,8,0
    .goto 1452,59.14,67,8,0
    .goto 1452,59.38,67.61,8,0
    .complete -969,1 >>Recoge |cMC_LOOT_Esquirlas de Machacahielo|r (Fragmentos de Fauces de Hielo)
step
    .se level,<,59.72
    .goto 1452,59.9,71.8,40,0
    .goto 1452,58.5,71.7,40,0
    .goto 1452,58.7,74,40,0
    .goto 1452,61.1,72.9,40,0
    .goto 1452,63.4,74.4,40,0
    .goto 1452,66.9,69.7,40,0
    .goto 1452,57,69,40,0
    .goto 1452,57,70.9,40,0
    .xp 59.72 >>Alcanza el nivel 59 |cff9a9a9a(mata Dentoesquirla rabioso)|r
step
    .se onquest,93406
    >>|cffffd100Yetis Cardo Nevado|r
    .goto 1452,66.7,45,40,0
    .goto 1452,66,42.2,40,0
    .goto 1452,67.7,42,40,0
    .goto 1452,69.7,40.4,40,0
    .goto 1452,71.2,39.5,40,0
    .goto 1452,65,39.9,40,0
    .goto 1452,61.4,31.8,40,0
    .goto 1452,58.3,33.6,40,0
    .collect 258323,4 >>Recoge |cMC_LOOT_Correo perdido|r (4)
step
    >>|cffffd100Yeti... ¿ya hemos llegado?|r
    >>Cabalga al norte hasta {area:2255=Everlook}.
    .goto 1452,61.5,38.6
    .complete -5163,1 >>Mata |cMC_ENEMY_Legacki|r
step
    >>|cffffd100{area:2255=Everlook}|r
    .goto 1452,60.88,37.69
    .turnin -5163 >>Entrega Yeti... ¿ya hemos llegado? - |cMC_FRIENDLY_Umi Risitas|r
    .goto 1452,61.31,38.87
    .turnin -93406 >>Entrega Unfrozen Deliveries - |cMC_FRIENDLY_Tabernera Vizzie|r
step
    .se onquest,969
    >>|cffffd100Médico bruja Mau'ari|r
    .goto 1452,61.84,38.3
    .turnin -969 >>Entrega Que la suerte sea contigo - |cMC_FRIENDLY_Médico bruja Mau'ari|r
step
    >>|cffffd100{area:2244=Winterfall Village}|r
    .goto 1452,66.5,34.9,40,0
    .goto 1452,67.6,35.9,40,0
    .goto 1452,68.3,34.7,40,0
    .goto 1452,41.6,42.6,40,0
    .goto 1452,40,43.23,40,0
    .goto 1452,32.84,36.95,40,0
    .goto 1452,30.5,36.3,40,0
    .complete -8464,2 >>Mata |cMC_ENEMY_Vigilante del cubil Nevada|r
    .goto 1452,65.8,37.6,40,0
    .goto 1452,67.2,39.4,40,0
    .goto 1452,68.3,37.6,39,0
    .complete -8464,3 >>Mata |cMC_ENEMY_Ursa Nevada|r
    .goto 1452,67.03,36.35,40,0
    .goto 1452,68,37.5,32,0
    .goto 1452,69.5,38.3,15,0
    .goto 1452,67.5,39.8,15,0
    .complete -8464,1 >>Mata |cMC_ENEMY_Chamán Nevada|r
step
    .goto 1452,63.3,20.7
    .complete -4721,1 >>Mata |cMC_ENEMY_Lechubestia rabiosa|r
step
    >>|cffffd100Donova Cubilnevado|r
    >>Vuelve al oeste por el camino hasta {area:2246=Frostfire Hot Springs}.
    .goto 1452,31.2,45.13
    .turnin -4842 >>Entrega Fuentes extrañas - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .turnin -5087 >>Entrega Corredores Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
step
    .se group
    >>|cffffd100Alto Jefe Nevada|r
    .goto 1452,31.2,45.13
    .accept 5121 >>Acepta Alto Jefe Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=52;pre=5087
    .goto 1452,69.6,38.3
    .complete -5121,1 >>Mata |cMC_ENEMY_Gran Jefe Nevada|r
    .goto 1452,69.56,38.31
    .collect 12842,1 >>Recoge |cMC_LOOT_Registro escrito de forma rudimentaria|r (1)
    .accept 5123 >>Acepta La pieza final
    .req nivel=52;pre=5087;item=12842
    .goto 1452,31.2,45.13
    .turnin -5121 >>Entrega Alto Jefe Nevada - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .turnin -5123 >>Entrega La pieza final - |cMC_FRIENDLY_Donova Cubilnevado|r
    .goto 1452,31.2,45.13
    .accept 5128 >>Acepta Palabras del Gran Jefe - |cMC_FRIENDLY_Donova Cubilnevado|r
    .req nivel=52;pre=5123
step
    >>|cffffd100Salfa|r
    >>Al norte de Donova, en la salida del túnel hacia {zone:1452=Winterspring}.
    .goto 1452,27.71,34.48
    .turnin -8464 >>Entrega Actividad de los Nevada - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Cuentas para Salfa|r
    >>Salfa solo acepta las cuentas una vez entregada Actividad de los Nevada: cualquier fúrbolg Nevada puede llevarlas, y los campamentos justo al sur de Salfa son los más cercanos.
    .goto 1452,31.4,36.3,40,0
    .goto 1452,32.8,37.3,40,0
    .goto 1452,34.7,37,40,0
    .goto 1452,39.6,43.5,40,0
    .goto 1452,41.1,42.9,40,0
    .goto 1452,42.2,44.4,40,0
    .goto 1452,27.9,34.5,40,0
    .goto 1452,65.5,37.8,40,0
    .collect 21383,5 >>Recoge |cMC_LOOT_Cuentas de Espíritu Nevada|r (5)
step
    .se has,21383,5
    >>|cffffd100Salfa|r
    .goto 1452,27.71,34.48
    .turnin -8469 >>Entrega Cuentas para Salfa - |cMC_FRIENDLY_Salfa|r
step
    >>|cffffd100Trull Fallarruina|r
    .goto 1448,34.68,52.76
    .turnin -4721 >>Entrega Guardianes salvajes - |cMC_FRIENDLY_Trull Fallarruina|r
step
    .se onquest,4882
    >>|cffffd100Trull Fallarruina|r
    .goto 1448,34.68,52.76
    .turnin -4882 >>Entrega Guardar un secreto - |cMC_FRIENDLY_Trull Fallarruina|r
step
    .se onquest,5385
    >>|cffffd100Jessir Arcolunar|r
    .goto 1448,51.28,82.06
    .turnin -5385 >>Entrega Restos de Trey Forjaluz - |cMC_FRIENDLY_Jessir Arcolunar|r
step
    .se onquest,5128
    >>|cffffd100Kelek Guardacielo|r
    .goto 1448,51.07,81.81
    .turnin -5128 >>Entrega Palabras del Gran Jefe - |cMC_FRIENDLY_Kelek Guardacielo|r
step
    >>|cffffd100Eridan Vientoazul|r
    .goto 1448,51.29,81.6
    .turnin -4084 >>Entrega Corazón de plata - |cMC_FRIENDLY_Eridan Vientoazul|r
]===])
